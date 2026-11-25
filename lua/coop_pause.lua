-- Jericho co-op: the "Co-op" row of the pause menu and its screens (owner request 2026-11-22; design:
-- knowledge\pause-menu-coop-settings.md). Built only from the game's own menu items (Menu.VerticalMenu rows,
-- Menu.YesNoMenu, the "!EditText" item, small text lines as the lobby has them): the pause menu's look.
--
-- The pause menu does not stop the world in a session (coop_session.lua), so everything here is live-safe:
--   * players: a line per human (name: character, ping)
--   * split screen: "Player 2" on / off. Off returns his character to the AI at once; on only at a safe moment
--     (no scene, no first-person astral / QTE set, no spirit, no choice card): it waits for one ("when safe")
--   * input device per local human: Auto / Keyboard + mouse / Gamepad n (native: Net.CoopKey(-5, ...)), a pad the
--     other player holds is given up (swap)
--   * host: "Remove player..." (confirm, then removed| and Net.CoopClose(peer)); "Rules..." (enemy toughness, AI
--     squadmates, QTE, special actions, cutscenes: the lobby's rows, broadcast as lset); the guest sees them read-only
--   * own nickname (the lobby's edit line), sent on
-- Rows that do not apply to the mode are not shown. Messages (reliable, "|" separated):
--   removed             host -> peer: you were removed (the peer goes to the main menu)
--   nick|<nick>         client -> host: nickname (in a level: the host rewrites cfg.seats and sends seats|)
--   p2|<char or ->      client -> host: its split screen player 2's seat (the host rewrites cfg.seats)

CoopPause = CoopPause or {}
local CP = CoopPause
local cfg = Coop.cfg

CP.TEXT = {
  en = {
    coop = "Co-op", title = "CO-OP", you = "(you)", on = "on", off = "off",
    p2 = "Player 2 (gamepad)", later = "when safe", none = "none",
    input = "Input device", input_n = "Player %d input", kbm = "Keyboard + mouse", pad = "Gamepad %d",
    remove = "Remove player...", remove_one = "Remove %s", remove_ask = "Remove %s from the session?",
    title_remove = "REMOVE PLAYER", rules = "Rules", title_rules = "RULES", rules_host = "Only the host changes the rules",
    note_p2 = "Player 2 joins once no scene is running", p2_fail = "No free character for player 2",
    act = "Special actions", act_players = "players, then AI", act_humans = "players only", act_ai = "AI at once",
    scaling = "Enemy toughness", scale_off = "as in the game", scale_light = "+15% per player",
    scale_full = "+30% per player",
    qte = "QTE", qte_normal = "as in the game", qte_auto = "automatic", qte_shared = "all players, one success",
    aisquad = "AI squadmates", ai_normal = "as in the game", ai_tough = "take 60% damage", ai_very = "take 30% damage",
    cutscenes = "Cutscenes", pov_off = "original camera", pov_on = "own eyes (experimental)",
  },
  ru = {
    coop = "Совместная игра", title = "СОВМЕСТНАЯ ИГРА", you = "(вы)", on = "вкл", off = "выкл",
    p2 = "Игрок 2 (геймпад)", later = "когда можно", none = "нет",
    input = "Устройство ввода", input_n = "Игрок %d: ввод", kbm = "Клавиатура и мышь", pad = "Геймпад %d",
    remove = "Убрать игрока...", remove_one = "Убрать: %s", remove_ask = "Убрать игрока %s из сессии?",
    title_remove = "УБРАТЬ ИГРОКА", rules = "Правила", title_rules = "ПРАВИЛА",
    rules_host = "Правила меняет только хост",
    note_p2 = "Игрок 2 подключится после сцены", p2_fail = "Нет свободного персонажа для игрока 2",
    act = "Спец. действия", act_players = "игроки, затем ИИ", act_humans = "только игроки", act_ai = "сразу ИИ",
    scaling = "Живучесть врагов", scale_off = "как в игре", scale_light = "+15% за игрока",
    scale_full = "+30% за игрока",
    qte = "QTE", qte_normal = "как в игре", qte_auto = "автоматически", qte_shared = "все, хватит одного успеха",
    aisquad = "Союзники ИИ", ai_normal = "как в игре", ai_tough = "60% урона", ai_very = "30% урона",
    cutscenes = "Сюжетные сцены", pov_off = "камера оригинала", pov_on = "своими глазами (эксп.)",
  },
}
Coop.addLangs(CP.TEXT, "CoopPause.TEXT")

local encoded = {}
function CP.T(key, ...)
  local lang = Coop.lang()
  local c = encoded[lang]
  if not c then c = {}; encoded[lang] = c end
  local s = c[key]
  if s == nil then
    if (CP.TEXT[lang] == nil) then Coop.addLangs(CP.TEXT, "CoopPause.TEXT") end
    s = Coop.enc((CP.TEXT[lang] or CP.TEXT.en)[key] or CP.TEXT.en[key] or key, lang)
    c[key] = s
  end
  if select("#", ...) > 0 then return string.format(s, ...) end
  return s
end
local T = CP.T

------------------------------------------------------------------------------
-- Small helpers
------------------------------------------------------------------------------

local function item(name) return Scorer.GetItem(0, name) end

-- (the lobby's: CentralText recentres from the item's place, so X and Y are put back)
local function setText(it, text)
  if it and it.Text ~= text then
    local y = it.Y
    it.Text = text
    it.X = 320
    it.CentralText = 1
    it.Y = y
  end
end

local function cycle(list, cur)
  for i, m in ipairs(list) do
    if m == cur then return list[i % #list + 1] end
  end
  return list[1]
end
local function cycleBack(list, cur)
  for i, m in ipairs(list) do
    if m == cur then return list[(i - 2) % #list + 1] end
  end
  return list[1]
end

local function split() return CoopSplit end

-- Row layout of the sub-screens: the lobby's (lines from y 122, rows from 244, 28 apart).
CP.LINE0, CP.LINE_STEP = 94, 28
CP.ROWS_Y, CP.ROW_STEP = 208, 28   -- (line 0: the mod's name and version; 1-4 the players; 5 a note)
CP.MAX_ROWS = 10

------------------------------------------------------------------------------
-- The pause menu's row
------------------------------------------------------------------------------

-- Called by coop_session.lua's wrapper of Menu.VerticalMenu for the pause menu (a session is on): one row, before
-- the game's own "Options" (Menu.ConfigProtoSav), else before the last one ("Back to title").
function CP.addRow(options)
  if type(options) ~= "table" or CP.rowAdded == options then return end
  CP.rowAdded = options
  local at = #options
  for i, o in ipairs(options) do
    if o[2] == "Menu.ConfigProtoSav" then at = i break end
  end
  table.insert(options, at, {T("coop"), "CoopPause.Enter"})
end

------------------------------------------------------------------------------
-- Who is playing
------------------------------------------------------------------------------

function CP.nicks()
  return CoopHud and CoopHud.nicks and CoopHud.nicks() or {}
end

function CP.nameOf(owner, nicks)
  if CoopChoice and CoopChoice.playerName then return CoopChoice.playerName(owner, nicks or CP.nicks()) end
  return "#" .. tostring(owner)
end

-- Ping of a peer: the host sees every peer's, a client the host's (Net.CoopStatus " p<id>:rtt=<ms>").
function CP.ping(peer)
  local st = Net.CoopStatus() or ""
  local r = string.match(st, "p" .. tostring(peer) .. ":rtt=(%d+)")
  return r and tonumber(r) or nil
end

-- {owner=, char=, mine=} for each human body, in owner order: this machine's player, its split screen player,
-- the others from the owner table.
function CP.humans()
  local list, seen = {}, {}
  local myId = Coop.myId()
  local function add(owner, char)
    if owner ~= nil and not seen[owner] then
      seen[owner] = true
      list[#list + 1] = {owner = owner, char = char, mine = Coop.isMine(owner), peer = Coop.peerOf(owner)}
    end
  end
  if myId ~= nil then add(myId, Coop.localChar()) end
  local Sp = split()
  if Sp and Sp.on and Sp.owner and Sp.char then add(Sp.owner, Sp.char) end
  for name, o in pairs(Coop.owners or {}) do add(o, name) end
  table.sort(list, function(a, b) return a.owner < b.owner end)
  return list
end

function CP.lineFor(h, nicks)
  local s = CP.nameOf(h.owner, nicks) .. ": " .. Coop.charName(h.char or "")
  if h.mine and h.owner == Coop.myId() then s = s .. " " .. T("you") end
  local p
  if h.peer ~= nil and h.peer ~= Coop.myId() then
    -- (the host knows every peer's ping, a client the host's only)
    if Coop.isHost() then p = CP.ping(h.peer) elseif h.peer == 0 then p = CP.ping(0) end
  end
  if p then s = s .. ", " .. p .. " ms" end
  return s
end

------------------------------------------------------------------------------
-- Seats (cfg.seats = "owner:char:ready:nick;...", the host's list, sent as seats|)
------------------------------------------------------------------------------

function CP.parseSeats()
  local list = {}
  for it in string.gmatch(cfg.seats or "", "[^;]+") do
    local id, char, ready, nick = string.match(it, "^(%d+):(%a*):(%d):?(.*)$")
    if id then list[#list + 1] = {id = tonumber(id), char = char, ready = ready, nick = nick} end
  end
  return list
end

function CP.writeSeats(list)
  local parts = {}
  for _, s in ipairs(list) do parts[#parts + 1] = s.id .. ":" .. s.char .. ":" .. s.ready .. ":" .. s.nick end
  cfg.seats = table.concat(parts, ";")
  if Coop.isHost() then Net.CoopSend(-1, 1, "seats|" .. cfg.seats) end
end

-- A seat for owner id (char nil: none), in the list this machine keeps.
function CP.setSeat(id, char, nick)
  if not cfg.seats then return end
  local list = CP.parseSeats()
  for i, s in ipairs(list) do
    if s.id == id then table.remove(list, i) break end
  end
  if char then list[#list + 1] = {id = id, char = char, ready = "1", nick = nick or ""} end
  CP.writeSeats(list)
end

function CP.setSeatNick(id, nick)
  if not cfg.seats then return end
  local list = CP.parseSeats()
  for _, s in ipairs(list) do
    if s.id == id then s.nick = nick end
  end
  CP.writeSeats(list)
end

function CP.p2Nick(nick)
  nick = Coop.cleanNick(nick)
  return nick ~= "" and (Coop.nickCut and Coop.nickCut(nick, 13) or nick) .. " 2" or ""
end

------------------------------------------------------------------------------
-- Player 2 on this machine (split screen)
------------------------------------------------------------------------------

-- A safe moment for a body to be handed to a second player: a scene, a first-person astral / inactive set (scenes,
-- QTEs), a spirit without a body, a choice card, a story walk of the local body: not now.
function CP.safe()
  local Sp = split()
  if not Sp or not Net.CoopSplit then return false, "nosplit" end
  if Coop.level == "levels/menu" or not Coop.inSession() then return false, "nolevel" end
  if Scene and Scene.IsPlaying then return false, "scene" end
  if Sp.sceneCamUp and Sp.sceneCamUp() then return false, "scene" end
  local set = CP.screen and Menu and Menu.LastMode or (Input.GetActionSet and Input.GetActionSet())
  if set ~= nil and set ~= "Walk" then return false, "set " .. tostring(set) end
  if CoopSpirit and CoopSpirit.active then return false, "spirit" end
  if CoopChoice and CoopChoice.cur then return false, "choice" end
  local usr = Game.UsrEntity(0)
  if usr and Coop.storyDriven and Coop.storyDriven[usr.Name] then return false, "walk" end
  if Coop.levelLoading then return false, "loading" end
  return true
end

function CP.p2Seat(char)
  local owner = (Coop.myId() or 0) + Coop.P2
  if Coop.isHost() then
    CP.setSeat(owner, char, char and CP.p2Nick(cfg.nick) or nil)
  else
    CP.setSeat(owner, char, char and CP.p2Nick(cfg.nick) or nil)   -- (this machine's copy; the host's list wins)
    Net.CoopSend(0, 1, "p2|" .. (char or "-"))
  end
end

-- On, now: the first free body (the same choice the level start makes: Sp.freeBody).
function CP.p2Start()
  local Sp = split()
  local usr = Game.UsrEntity(0)
  local char = Sp.freeBody and Sp.freeBody(usr and usr.Name)
  if not char then
    CP.note = T("p2_fail")
    return false
  end
  if not Sp.start(char, (Coop.myId() or 0) + Coop.P2) then return false end
  Sp.tried = true
  Sp.waiting = nil
  cfg.split2 = char
  CP.p2Seat(char)
  CP.p2pending = nil
  CP.note = nil
  Coop.log("pause menu: player 2 on as " .. char)
  return true
end

-- Off, at once: his body goes back to the AI, his owner entry is dropped, the seat goes.
function CP.p2Stop()
  local Sp = split()
  CP.p2pending = nil
  if not (Sp and Sp.on) then return end
  local owner, char = Sp.owner, Sp.char
  Sp.tried = true
  Sp.stop()
  if Coop.owners then
    for n, p in pairs(Coop.owners) do
      if p == owner then Coop.owners[n] = nil end
    end
  end
  if Coop.isHost() then
    Coop.broadcastOwners()
  elseif cfg.myId then
    Net.CoopSend(0, 1, "claim2|")
    Sp.claimed = nil
  end
  Sp.char = nil
  cfg.split2 = nil
  CP.p2Seat(nil)
  Coop.log("pause menu: player 2 off (" .. tostring(char) .. " back to the AI)")
end

-- Every tick: a requested player 2 starts when a safe moment comes.
function CP.tryP2()
  local Sp = split()
  if not CP.p2pending or not Sp or Sp.on then return end
  local ok, why = CP.safe()
  if not ok then
    CP.why = why
    return
  end
  CP.p2Start()
end

------------------------------------------------------------------------------
-- Input devices
------------------------------------------------------------------------------

CP.pref = {-2, -2}   -- player 1, player 2: -2 auto, -1 keyboard + mouse (no pad), n a connected pad (0 = Gamepad 1)

function CP.pads()
  local ok, m0, m1, n, c0, c1 = pcall(Net.CoopKey, -6)
  if not ok or m0 == nil or n == nil then return nil end   -- (a dinput8.dll of before this page answers -6 as a key: no pad rows)
  local raw = {pcall(Net.CoopKey, -3)}
  local found = {}
  if raw[1] and raw[2] ~= nil then
    for slot = 0, 3 do
      if raw[slot + 2] ~= nil and raw[slot + 2] ~= -1 then found[#found + 1] = slot end
    end
  end
  return {m = {m0, m1}, n = n, found = found}
end

function CP.padName(info, slot)
  if slot == nil or slot < 0 then return nil end
  for i, s in ipairs(info.found) do
    if s == slot then return T("pad", i) end
  end
  return nil   -- (not connected)
end

function CP.devText(u)
  local info = CP.pads()
  if not info then return "" end
  local pref = CP.pref[u + 1]
  if pref >= info.n then pref = -2 end
  if pref == -1 then return u == 0 and T("kbm") or T("none") end
  if pref >= 0 then return T("pad", pref + 1) end
  local cur = info.m[u + 1]
  local what = CP.padName(info, cur) or (u == 0 and T("kbm") or T("none"))
  return Coop.text("auto") .. " (" .. what .. ")"
end

function CP.devStep(u, dir)
  local info = CP.pads()
  if not info then return end
  local list = u == 0 and {-2, -1} or {-2}
  for k = 0, info.n - 1 do list[#list + 1] = k end
  local cur = CP.pref[u + 1]
  if cur >= info.n then cur = -2 end
  CP.pref[u + 1] = dir > 0 and cycle(list, cur) or cycleBack(list, cur)
  -- one pad, both wish it: the one just changed keeps it, the other goes back to auto (the native swap rule)
  local o = 2 - u
  if CP.pref[u + 1] >= 0 and CP.pref[o] == CP.pref[u + 1] then CP.pref[o] = -2 end
  pcall(Net.CoopKey, -5, CP.pref[1], CP.pref[2])
  Coop.log("pause menu: input player 1 " .. CP.pref[1] .. ", player 2 " .. CP.pref[2] .. " -> " .. CP.devText(0) .. " / " .. CP.devText(1))
end

function CP.resetInput()
  CP.pref = {-2, -2}
  if Net and Net.CoopKey then pcall(Net.CoopKey, -5, -2, -2) end
end

------------------------------------------------------------------------------
-- The rules (the lobby's rows, the host's choice, broadcast as lset)
------------------------------------------------------------------------------

CP.CLOSE_DELAY = 0.7   -- seconds between "removed" and closing the peer
CP.ACT_MODES = {"players", "humans", "ai"}
CP.SCALINGS = {"off", "light", "full"}
CP.QTE_MODES = {"normal", "auto", "shared"}
CP.AI_SQUAD = {"normal", "tough", "very"}

function CP.sendRules()
  if not Coop.isHost() then return end
  Net.CoopSend(-1, 1, "lset|" .. tostring(cfg.skill or Game.Get("GameSkill") or 1) .. "|" .. tostring(cfg.scaling or "light") ..
    "|" .. tostring(cfg.qte or "normal") .. "|" .. tostring(cfg.aisquad or "normal") .. "|" ..
    (cfg.povall and "own" or "orig") .. "|" .. (cfg.smod or "-"))
  Coop.log("pause menu: rules sent (scaling " .. tostring(cfg.scaling or "light") .. ", qte " .. tostring(cfg.qte or "normal") ..
    ", ai " .. tostring(cfg.aisquad or "normal") .. ", cutscenes " .. (cfg.povall and "own" or "orig") ..
    ", actions " .. tostring(cfg.actmode or "players") .. ")")
end

function CP.ruleRows()
  local host = Coop.isHost()
  local function mk(label, get, step)
    return {text = function() return label .. ": " .. get() end,
            act = host and function(dir) step(dir); CP.sendRules() end or nil, cyc = host}
  end
  return {
    mk(T("act"), function() return T("act_" .. (cfg.actmode or "players")) end,
       function(d) cfg.actmode = (d > 0 and cycle or cycleBack)(CP.ACT_MODES, cfg.actmode or "players") end),
    mk(T("scaling"), function() return T("scale_" .. (cfg.scaling or "light")) end,
       function(d) cfg.scaling = (d > 0 and cycle or cycleBack)(CP.SCALINGS, cfg.scaling or "light") end),
    mk(T("qte"), function() return T("qte_" .. (cfg.qte or "normal")) end,
       function(d) cfg.qte = (d > 0 and cycle or cycleBack)(CP.QTE_MODES, cfg.qte or "normal") end),
    mk(T("aisquad"), function() return T("ai_" .. (cfg.aisquad or "normal")) end,
       function(d) cfg.aisquad = (d > 0 and cycle or cycleBack)(CP.AI_SQUAD, cfg.aisquad or "normal") end),
    mk(T("cutscenes"), function() return T(cfg.povall and "pov_on" or "pov_off") end,
       function(d) cfg.povall = not cfg.povall or nil end),
  }
end

------------------------------------------------------------------------------
-- Screens
------------------------------------------------------------------------------

-- The generic row handlers a screen's items name (rows are rebuilt per screen).
function CP.hit(i, dir)
  local r = CP.rows and CP.rows[i]
  if not r or not r.act then return end
  if CP.screen == "main" then CP.sel = i end
  r.act(dir)
  CP.refresh(true)
end
for i = 1, CP.MAX_ROWS do
  CoopPause["A" .. i] = function() CP.hit(i, 1) end
  CoopPause["L" .. i] = function() CP.hit(i, -1) end
  CoopPause["R" .. i] = function() CP.hit(i, 1) end
end
function CoopPause.Nothing() end

-- A sub-screen: title, info lines (text), rows (CP.rows), back to `back` (a function path).
function CP.build(screen, title, rows, back)
  CP.screen = screen
  CP.rows = rows
  CP.back = back
  local options = {}
  for i, r in ipairs(rows) do
    if r.edit then
      options[i] = {r.text(), "!EditText"}
    else
      options[i] = {"", r.act and ("CoopPause.A" .. i) or "CoopPause.Nothing"}
    end
  end
  options[#options + 1] = {Menu.GetBackText(), back}
  -- (the menu's background picture is made last: the Scorer draws what is made later first, under the rest, so the
  -- lines below are made before it, or they would sit under the picture, dim)
  Menu.VerticalMenu(title, options, back, nil, CP.ROWS_Y, CP.ROW_STEP, false)
  local a, b = item("Itm1"), item("Itm2")
  CP.top = a and a.Y
  CP.step = a and b and b.Y - a.Y or CP.ROW_STEP
  for i, r in ipairs(rows) do
    local it = item("Itm" .. i)
    if it and r.cyc then
      it.onLeft = "CoopPause.L" .. i
      it.onRight = "CoopPause.R" .. i
    end
    if it and r.edit then it.MaxInput = 16 end
  end
  -- (the marker: the screen exists while the menu has not been rebuilt for another one)
  local mark = Scorer.NewItem(0, "CoopPMark", "Text")
  mark.Text = ""
  mark.Visible = 0
  for i = 0, 5 do
    local t = Scorer.NewItem(0, "CoopPLine" .. i, "Text")
    t.Text = ""
    t.Pos = V2D(320, CP.LINE0 + i * CP.LINE_STEP)
    t.CentralText = 1
    t.Font = Menu.SmallFont
    t.Color = Menu.ItemColor
  end
  CP.nickShown, CP.nickPending = nil, nil
  Menu.DrawBackMenu()
  CP.refresh(true)
end

-- Line 0 of every co-op page: the mod's name, version and link (one version constant, Coop.VERSION); the link only
-- where the line still fits.
function CP.versionLine()
  local name = (Coop.NAME or "Jericho Co-op+") .. " " .. tostring(Coop.VERSION)
  local full = name .. "  " .. (Coop.URL or "")
  local ok, r = pcall(Scorer.SplitString, full, Menu.SmallFont, 600)
  if ok and type(r) == "table" and #r <= 1 then return full end
  return name
end

function CP.setLine(i, text)
  local t = item("CoopPLine" .. i)
  if t and t.Text ~= text then
    setText(t, text)
    t.Y = CP.LINE0 + i * CP.LINE_STEP
  end
end

-- The main screen's rows for this session's mode.
function CP.mainRows()
  local rows = {}
  local Sp = split()
  local canSplit = Sp and Net.CoopSplit and Coop.level ~= "levels/menu"
  if canSplit then
    rows[#rows + 1] = {
      key = "p2", cyc = true,
      text = function()
        local v = (Sp.on and "on") or (CP.p2pending and "later") or "off"
        return T("p2") .. ": " .. T(v)
      end,
      act = function()
        if Sp.on then CP.p2Stop()
        elseif CP.p2pending then CP.p2pending = nil; CP.note = nil
        else
          CP.p2pending = true
          CP.note = nil
          local ok = CP.safe()
          if ok then CP.p2Start() else CP.note = T("note_p2") end
        end
      end,
    }
  end
  if canSplit and Sp.side then
    -- (the split screen layout, the Video screen's row too: kept in coop:display.txt; the pause menu holds the
    -- split, so the new layout shows when the game goes on)
    rows[#rows + 1] = {key = "layout", cyc = true,
      text = function() return Coop.text("splitlayout") .. ": " .. Coop.text("lay" .. Sp.layout()) end,
      act = function(d) CP.layoutStep(d) end}
  end
  local info = CP.pads()
  if info then
    local two = Sp and Sp.on
    rows[#rows + 1] = {key = "in1", cyc = true,
      text = function() return (two and string.format(T("input_n"), 1) or T("input")) .. ": " .. CP.devText(0) end,
      act = function(d) CP.devStep(0, d) end}
    if two then
      rows[#rows + 1] = {key = "in2", cyc = true,
        text = function() return string.format(T("input_n"), 2) .. ": " .. CP.devText(1) end,
        act = function(d) CP.devStep(1, d) end}
    end
  end
  if Coop.isHost() and #CP.remotes() > 0 then
    rows[#rows + 1] = {key = "remove", text = function() return T("remove") end, act = function() CP.OpenRemove() end}
  end
  if Coop.level ~= "levels/menu" then
    rows[#rows + 1] = {key = "rules", text = function() return T("rules") .. "..." end, act = function() CP.OpenRules() end}
  end
  rows[#rows + 1] = {key = "nick", edit = true, text = function() return CP.nickField() end}
  return rows
end

-- The layout row: the next / previous layout, written to coop:display.txt at once (the Video screen's row writes it
-- with Accept) and the Video screen's pending choice kept in step.
function CP.layoutStep(dir)
  local at = Coop.layoutChoice()
  local n = (at - 1 + (dir or 1)) % #Coop.SPLIT_LAYOUTS + 1
  local k = Coop.SPLIT_LAYOUTS[n]
  Coop.saveDisplay("layout", k)
  if Coop.disp then Coop.disp.layout = n end
  if Coop.dispSaved then Coop.dispSaved.layout = n end
  cfg.splitlayout = nil
  Coop.log("pause menu: split screen layout " .. k)
end

function CP.shape()
  local Sp = split()
  local s = (Sp and Sp.on and "1" or "0") .. (CP.pads() and "p" or "-") .. (Coop.isHost() and #CP.remotes() > 0 and "r" or "-")
  return s
end

-- From the pause menu: the first row selected. (Open alone keeps the row last used: back from a sub-screen, a rebuild.)
function CoopPause.Enter()
  CP.sel = nil
  CP.Open()
end

function CP.Open()
  CP.shapeAt = CP.shape()
  local rows = CP.mainRows()
  CP.build("main", T("title"), rows, "Menu.MainMenu")
  if CP.sel and CP.sel <= #rows then Scorer.SetDefault(0, "Itm" .. CP.sel) end
end

-- Rows of the rules screen.
function CP.OpenRules()
  CP.build("rules", T("title_rules"), CP.ruleRows(), "CoopPause.Open")
end

-- Remote machines (peer ids), for the host's "Remove player".
function CP.remotes()
  local list, seen = {}, {}
  for _, h in ipairs(CP.humans()) do
    if h.peer ~= nil and h.peer ~= Coop.myId() and not seen[h.peer] then
      seen[h.peer] = true
      list[#list + 1] = h.peer
    end
  end
  table.sort(list)
  return list
end

function CP.OpenRemove()
  local nicks = CP.nicks()
  local rows = {}
  for _, peer in ipairs(CP.remotes()) do
    if #rows < 4 then
      local p = peer
      rows[#rows + 1] = {text = function() return string.format(T("remove_one"), CP.nameOf(p, nicks)) end,
                         act = function() CP.AskRemove(p) end}
    end
  end
  if #rows == 0 then CP.sel = nil return CP.Open() end
  CP.build("remove", T("title_remove"), rows, "CoopPause.Open")
end

function CP.AskRemove(peer)
  CP.removeTarget = peer
  Menu.YesNoMenu(string.format(T("remove_ask"), CP.nameOf(peer, CP.nicks())), "CoopPause.RemoveYes", "CoopPause.Open")
  CP.screen = "ask"
end

function CoopPause.RemoveYes()
  local peer = CP.removeTarget
  CP.removeTarget = nil
  if peer and Coop.isHost() then
    Coop.log("pause menu: host removes peer " .. peer)
    Net.CoopSend(peer, 1, "removed")
    -- (the send goes through the network thread's queue; Net.CoopClose(peer) acts at once and the message was dropped
    -- by it in the live run 2026-11-25: the close follows a moment later, CP.update)
    CP.closeAt = CP.closeAt or {}
    CP.closeAt[peer] = Net.CoopTime() + CP.CLOSE_DELAY
  end
  CP.sel = nil
  CP.Open()
end

-- The nickname line (the lobby's): the nickname, else the seat's name.
function CP.nickField()
  local n = Coop.cleanNick(cfg.nick)
  if n ~= "" then return Coop.nickShow(n) end
  return CP.nameOf(Coop.myId() or 0, {})
end

function CP.checkNick()
  if CP.screen ~= "main" then return end
  local idx
  for i, r in ipairs(CP.rows or {}) do if r.edit then idx = i end end
  local it = idx and item("Itm" .. idx)
  if not it then return end
  local raw = tostring(it.Text or "")
  CP.nickShown = CP.nickShown or raw
  if raw ~= CP.nickPending then
    CP.nickPending, CP.nickSince = raw, Net.CoopTime()
    return
  end
  if raw == CP.nickShown or Net.CoopTime() - CP.nickSince <= 1 then return end
  CP.nickShown = raw
  local text = Coop.nickFromLocal(raw)
  if text ~= "" and text ~= Coop.cleanNick(cfg.nick) then
    cfg.nick = text
    Coop.log("pause menu: nickname " .. text)
    local me = Coop.myId()
    if Coop.isHost() then
      CP.setSeatNick(0, text)
    elseif me ~= nil then
      CP.setSeatNick(me, text)
      Net.CoopSend(0, 1, "nick|" .. text)
    end
  end
end

-- Texts of the open screen (never the nickname line: it is being edited).
function CP.refresh(force)
  if not CP.screen or not CP.rows then return end
  if CP.screen == "main" and CP.shape() ~= CP.shapeAt then
    return CP.Open()
  end
  for i, r in ipairs(CP.rows) do
    if not r.edit then setText(item("Itm" .. i), r.text()) end
  end
  -- (rows drift in the engine's menu: one step apart from where the first one stands)
  if CP.top and CP.step and CP.step > 0 then
    local i = 1
    while item("Itm" .. i) do
      item("Itm" .. i).Y = CP.top + (i - 1) * CP.step
      i = i + 1
    end
  end
  CP.setLine(0, CP.versionLine())
  if CP.screen == "main" then
    local nicks = CP.nicks()
    local hs = CP.humans()
    for i = 1, 4 do
      CP.setLine(i, hs[i] and CP.lineFor(hs[i], nicks) or "")
    end
    CP.setLine(5, CP.note or "")
  elseif CP.screen == "rules" then
    CP.setLine(5, Coop.isHost() and "" or T("rules_host"))
  end
end

------------------------------------------------------------------------------
-- Messages and the tick
------------------------------------------------------------------------------

-- Called from Coop.onMessage; true when the message was ours.
function CP.onMessage(peer, f)
  local kind = f[1]
  if kind == "removed" and Coop.isClient() then
    Coop.log("pause menu: the host removed this player")
    if CoopSession and CoopSession.removed then CoopSession.removed() end
    return true
  elseif kind == "nick" and Coop.isHost() then
    local nick = Coop.cleanNick(f[2])
    CP.setSeatNick(peer, nick)
    return true
  elseif kind == "p2" and Coop.isHost() then
    local char = f[2]
    if char == "-" or char == "" then char = nil end
    local nick = ""
    for _, s in ipairs(CP.parseSeats()) do
      if s.id == peer then nick = s.nick end
    end
    CP.setSeat(peer + Coop.P2, char, char and CP.p2Nick(nick) or nil)
    return true
  end
  return false
end

function CP.update()
  if CP.screen and not item("CoopPMark") then CP.screen = nil end
  local now = Net.CoopTime()
  if CP.p2pending and now >= (CP.nextTry or 0) then
    CP.nextTry = now + 1
    CP.tryP2()
  end
  if CP.closeAt then
    for peer, t in pairs(CP.closeAt) do
      if now >= t then
        CP.closeAt[peer] = nil
        Net.CoopClose(peer)
        CP.kicked = CP.kicked or {}
        CP.kicked[peer] = now
        Coop.log("pause menu: peer " .. peer .. " closed after the removed message")
      end
    end
  end
  -- a removed peer that no "leave" came for: handled as left after 3 s
  if CP.kicked then
    for peer, t in pairs(CP.kicked) do
      if now - t >= 3 then
        CP.kicked[peer] = nil
        local still = false
        for _, o in pairs(Coop.owners or {}) do if Coop.peerOf(o) == peer then still = true end end
        if still then
          Coop.log("pause menu: no leave event for the removed peer " .. peer .. ", handled as left")
          Coop.onLeave(peer)
        end
      end
    end
  end
  if CP.screen and now >= (CP.nextRefresh or 0) then
    CP.nextRefresh = now + 0.25
    CP.refresh()
    CP.checkNick()
  end
end
