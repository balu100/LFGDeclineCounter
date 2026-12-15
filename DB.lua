local _, core = ...
core.DB = {}

local DB = core.DB

function DB:init()
	if not LFGDeclineCounterDB then
		LFGDeclineCounterDB = {}
	end

	if not LFGDeclineCounterCharacterDB then
		LFGDeclineCounterCharacterDB = {}
	end

	if  not LFGDeclineCounterDB.theme then
		LFGDeclineCounterDB.theme = {
			r = 0,
			g = 0.8,
			b = 1,
			hex = "00ccff"
		}
	end

	if not LFGDeclineCounterDB.options then
		LFGDeclineCounterDB.options = {
			anchor = "top left",
			orientation = "right",
			xOffset = 0,
			yOffset = 2,
			padding = 2,
			scale = 1,
			font = "Fonts\\FRIZQT__.TTF",
			textSize = 12
		}
	end

	if not LFGDeclineCounterDB.accountLife then
		LFGDeclineCounterDB.accountLife = {
			applyCount = 0,
			declineCount = 0,
			cancelCount = 0,
			delistCount = 0,
			inviteCount = 0,
			acceptCount = 0,
			show = true
		}
	end

	if not LFGDeclineCounterCharacterDB.charLife then
		LFGDeclineCounterCharacterDB.charLife = {
			applyCount = 0,
			declineCount = 0,
			cancelCount = 0,
			delistCount = 0,
			inviteCount = 0,
			acceptCount = 0,
			show = true
		}
	end
	
	if not LFGDeclineCounterDB.showCounters then
		LFGDeclineCounterDB.showCounters = {
		cancel = true,
		delist = true,
		invite = true,
		accept = true
		}
	end

	if not LFGDeclineCounterDB.session then
		LFGDeclineCounterDB.session = {
			applyCount = 0,
			declineCount = 0,
			cancelCount = 0,
			delistCount = 0,
			inviteCount = 0,
			acceptCount = 0,
			crossCharacter = true,
			currentCharacter = {UnitFullName("player")}
		}
	end

	if not LFGDeclineCounterDB.timer then
		LFGDeclineCounterDB.timer = {
			expiresAt = GetServerTime() + 300,
		}
	end

	-- Fill missing settings in older SavedVariables without discarding user preferences.
	local defaults = {anchor="top left", orientation="right", xOffset=0, yOffset=2, padding=2, scale=1, font=STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF", textSize=12}
	for key, value in pairs(defaults) do
		if type(LFGDeclineCounterDB.options[key]) ~= type(value) then LFGDeclineCounterDB.options[key] = value end
	end
	for _, key in ipairs({"cancel", "delist", "invite", "accept"}) do
		if LFGDeclineCounterDB.showCounters[key] == nil then LFGDeclineCounterDB.showCounters[key] = true end
	end
	if LFGDeclineCounterDB.accountLife.show == nil then LFGDeclineCounterDB.accountLife.show = true end
	if LFGDeclineCounterCharacterDB.charLife.show == nil then LFGDeclineCounterCharacterDB.charLife.show = true end
	-- Migrate legacy uptime timestamps and fill missing counters without losing totals.
	local session = LFGDeclineCounterDB.session
	if session.crossCharacter == nil then session.crossCharacter = true end
	for _, stats in ipairs({session, LFGDeclineCounterDB.accountLife, LFGDeclineCounterCharacterDB.charLife}) do
		for _, key in ipairs({"applyCount", "declineCount", "cancelCount", "delistCount", "inviteCount", "acceptCount"}) do
			if type(stats[key]) ~= "number" then stats[key] = 0 end
		end
	end
	if type(LFGDeclineCounterDB.timer.expiresAt) ~= "number" then
		LFGDeclineCounterDB.timer.expiresAt = 0
	end
	LFGDeclineCounterDB.timer.time = nil
	LFGDeclineCounterDB.timer.expiration = nil
	core.DB.options = LFGDeclineCounterDB.options
	core.DB.accountLife = LFGDeclineCounterDB.accountLife
	core.DB.charLife = LFGDeclineCounterCharacterDB.charLife
	core.DB.showCounters = LFGDeclineCounterDB.showCounters
	core.DB.session = LFGDeclineCounterDB.session
	core.DB.timer = LFGDeclineCounterDB.timer

end

function DB:exit()
	LFGDeclineCounterDB.options = core.DB.options
    LFGDeclineCounterDB.accountLife = core.DB.accountLife
	LFGDeclineCounterCharacterDB.charLife = core.DB.charLife
	LFGDeclineCounterDB.showCounters = core.DB.showCounters
	LFGDeclineCounterDB.session = core.DB.session
	core.DB.timer.expiresAt = GetServerTime() + 300
	LFGDeclineCounterDB.timer = core.DB.timer
end