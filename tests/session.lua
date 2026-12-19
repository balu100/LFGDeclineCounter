local now, name = 1000, "One"
function GetServerTime() return now end
function UnitFullName() return name, "Realm" end
local core = {}
assert(loadfile("DB.lua"))("LFGDeclineCounter", core)
assert(loadfile("Counter.lua"))("LFGDeclineCounter", core)
core.DB.init()
core.Counter.initSession()
assert(core.DB.session.crossCharacter == true)
core.DB.session.applyCount = 7
core.DB.accountLife.applyCount = 12
core.DB.exit()
now = now + 60
name = "Two"
core.DB.init()
core.Counter.initSession()
assert(core.DB.session.applyCount == 7)
now = now + 300
core.Counter.initSession()
assert(core.DB.session.applyCount == 0 and core.DB.session.crossCharacter == true)
assert(core.DB.accountLife.applyCount == 12)
core.DB.session.crossCharacter = false
core.DB.session.applyCount = 9
core.DB.exit()
name = "Three"
core.DB.init()
core.Counter.initSession()
assert(core.DB.session.applyCount == 0 and core.DB.session.crossCharacter == false)
print("Session tests passed")

-- Keep the existing CI entry point; run the independent UI/event harness too.
dofile("tests/interface.lua")
