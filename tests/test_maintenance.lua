package.path = "tests/?.lua;" .. package.path
local W = require("mock_wow"); W.install()
local S = W.S
local ns = W.loadAddon(".", "ScrollCall")
local SC = ns.SC
local check = W.check
local SCROLL, COMP, ITEM = 211780, 1296017, 900001
W.bags = { [0] = {} }
W.fire("PLAYER_LOGIN")
local function bags(t) W.bags = { [0] = t }; W.fire("BAG_UPDATE_DELAYED") end
local function clean()
  SC.pending, SC.held, SC.lastBags = nil, nil, nil
  W.timers = {}
  W.bags = { [0] = {} }
  W.fire("PLAYER_LOGIN")
  SC.Slash("reset")
end

-- A pending cast predates a deliberate reset; a later result must not repopulate it.
bags({{SCROLL,1}})
S.cast(COMP)
bags({})
SC.Slash("reset")
bags({{ITEM,1}})
check(#KennyScrollCallDB.log == 0, "reset invalidates pending reads")

-- When a timer runs late, a bag update after the attribution window must not attribute unrelated loot.
clean()
bags({{SCROLL,1}})
bags({})
W.clock = W.clock + 6
bags({{ITEM,1}})
check(#KennyScrollCallDB.log == 0, "expired held snapshot cannot attribute later unrelated loot")

-- Only a Mage can read these scrolls.
clean()
W.class = "WARRIOR"
W.fire("PLAYER_LOGIN")
bags({{SCROLL,1}})
bags({{ITEM,1}})
check(#KennyScrollCallDB.log == 0, "non-Mage bag changes are not reads")
W.class = nil

-- A failed container API must never masquerade as a successful empty snapshot.
clean()
bags({{SCROLL,1}})
local original = C_Container.GetContainerNumSlots
C_Container.GetContainerNumSlots = function(bag)
  if bag == 0 then error("temporarily unavailable") end
  return original(bag)
end
check(SC.ReadBags() == nil, "failed bag read is not an empty snapshot")
C_Container.GetContainerNumSlots = original

-- A legacy hub quote contains no realm/market evidence and invalid negative prices are not meaningful.
local record = {p=-500, t=1}
KennyPriceLog = { GetTrustedPrice = function() return record end }
check(SC.Price(ITEM) == nil, "negative quote is unavailable")
record = {p=10000, t=1}
check(SC.Price(ITEM) == nil, "unscoped old quote is unavailable for valuation")

-- If one old bound copy remains and a tradable copy is gained, classify the gained copy accurately.
clean()
bags({{SCROLL,1},{ITEM,1,true}})
S.cast(COMP)
bags({{ITEM,1,true},{ITEM,1,false}})
check(SC.last and not SC.last.items[1].bound, "old bound stack does not mark gained tradable copy as bound")
W.done("ScrollCall maintenance repro")
