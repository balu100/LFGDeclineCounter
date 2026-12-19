-- Load the shipped TOC in order and exercise the real event and options handlers.
-- Widgets below model only the UI scripts and values used by those handlers.
local noop = function() end
local widgets = {}
widgets.__index = function(_, k) return rawget(widgets, k) or noop end
local function widget(name, parent)
    return setmetatable({name=name, parent=parent, scripts={}, shown=true}, widgets)
end
function widgets:SetScript(k, f) self.scripts[k] = f end
function widgets:HookScript(k, f)
    local old = self.scripts[k]
    self.scripts[k] = function(...) if old then old(...) end; f(...) end
end
function widgets:SetText(v, userInput)
    self.textValue = tostring(v)
    if self.scripts.OnTextChanged then self.scripts.OnTextChanged(self, userInput or false) end
end
function widgets:GetText() return self.textValue end
function widgets:GetName() return self.name end
function widgets:GetParent() return self.parent end
function widgets:SetID(v) self.id = v end
function widgets:GetID() return self.id end
function widgets:SetScrollChild(v) self.child = v end
function widgets:GetScrollChild() return rawget(self, "child") end
function widgets:GetStringWidth() return #self.textValue end
function widgets:SetMinMaxValues(lo, hi) self.lo, self.hi = lo, hi end
function widgets:SetValueStep(v) self.step = v end
function widgets:GetValueStep() return self.step end
function widgets:SetValue(v)
    self.valueCalls = (rawget(self, "valueCalls") or 0) + 1
    v = math.max(self.lo, math.min(self.hi, tonumber(v)))
    if v == self.value then return end
    self.value = v
    if self.scripts.OnValueChanged then self.scripts.OnValueChanged(self, v) end
end
function widgets:GetValue() return self.value end
function widgets:SetShown(shown) self.shown = shown end
function widgets:Show() self.shown = true end
function widgets:Hide() self.shown = false end
function widgets:IsShown() return self.shown end
function widgets:HasFocus() return rawget(self, "focus") == true end
function widgets:ClearFocus()
    if self:HasFocus() then
        self.focus = false
        if self.scripts.OnEditFocusLost then self.scripts.OnEditFocusLost(self) end
    end
end
function widgets:CreateFontString() return widget(nil, self) end
widgets.CreateTexture = widgets.CreateFontString
local events
function CreateFrame(kind, name, parent, template)
    local f = widget(name, parent)
    if name then _G[name] = f end
    if template == "UICheckButtonTemplate" then _G[name .. "Text"] = widget() end
    if template == "OptionsSliderTemplate" then
        for _, suffix in ipairs({"Low", "High", "Text"}) do _G[name .. suffix] = widget() end
    end
    if kind == "ScrollFrame" then f.ScrollBar = widget() end
    if not events then events = f end
    return f
end
UIParent, PVEFrame, UISpecialFrames, SlashCmdList = widget(), widget(), {}, {}
C_Timer = {After=noop}
PanelTemplates_SetTab, UIDropDownMenu_SetWidth, UIDropDownMenu_SetText = noop, noop, noop
UIDropDownMenu_Initialize, UIDropDownMenu_SetSelectedValue, UIDropDownMenu_SetSelectedName = noop, noop, noop
GetServerTime, UnitFullName = function() return 1000 end, function() return "One", "Realm" end
floor = math.floor
function string.split(_, s)
    local t = {}
    for x in s:gmatch("%S+") do t[#t+1] = x end
    return unpack(t)
end
LFGDeclineCounterDB, LFGDeclineCounterCharacterDB = nil, nil
local core = {}
for path in io.lines("LFGDeclineCounter.toc") do
    path = path:match("^%s*(.-)%s*$")
    if path:match("%.lua$") then assert(loadfile(path))("LFGDeclineCounter", core) end
end
local onEvent = assert(events.scripts.OnEvent)
onEvent(events, "ADDON_LOADED", "LFGDeclineCounter")
local transitions = {{"applied", "applyCount"}, {"declined", "declineCount"},
    {"declined_full", "declineCount"}, {"timedout", "declineCount"},
    {"cancelled", "cancelCount"}, {"declined_delisted", "delistCount"},
    {"invited", "inviteCount"}, {"inviteaccepted", "acceptCount"}}
for _, t in ipairs(transitions) do
    local before = core.DB.session[t[2]]
    onEvent(events, "LFG_LIST_APPLICATION_STATUS_UPDATED", 42, t[1], "prior")
    onEvent(events, "LFG_LIST_APPLICATION_STATUS_UPDATED", 42, t[1], t[1])
    for _, stats in ipairs({core.DB.session, core.DB.charLife, core.DB.accountLife}) do
        assert(stats[t[2]] == before + 1)
    end
end
SlashCmdList.LFGDeclineCounter("options")
assert(LFGDeclineCounterConfig:IsShown())
local s, box = scaleSlider, scaleSlider.editbox
s:SetValue(1.15)
assert(math.abs(core.DB.options.scale - 1.15) < 0.000001, "1.15 scale must not fall to 1.14")
assert(tonumber(box:GetText()) == 1.15, "editor must show selected step")
local calls = s.valueCalls
s:SetValue(0.58)
assert(s.valueCalls == calls + 1, "programmatic text updates must not feed back into slider")
box.focus = true
box:SetText("1.", true)
assert(box:GetText() == "1.", "editing a decimal must preserve unfinished input")
box:SetText("1.15", true)
box.scripts.OnEnterPressed(box)
assert(math.abs(core.DB.options.scale - 1.15) < 0.000001)
box.focus = true
box:SetText("bad", true)
box:ClearFocus()
assert(tonumber(box:GetText()) == 1.15, "invalid text must revert on blur")
for tick = 50, 200 do
    s:SetValue(tick / 100)
    assert(math.abs(core.DB.options.scale - tick / 100) < 0.000001,
        "incorrect scale at tick " .. tick)
end
print("Interface and event tests passed")
