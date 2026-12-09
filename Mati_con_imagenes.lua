local lighting = game:GetService("Lighting")
local userInputService = game:GetService("UserInputService")
local virtualUser = game:GetService("VirtualUser")
local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local statsService = game:GetService("Stats")
local virtualInputManager = game:GetService("VirtualInputManager")
local runService = game:GetService("RunService")

-- Mati image intro and menu artwork
local function getGuiParent()
  local ok, hui = pcall(function()
    return gethui and gethui() or game:GetService("CoreGui")
  end)
  if ok and hui then return hui end
  return players.LocalPlayer:WaitForChild("PlayerGui")
end

local imageGuiParent = getGuiParent()

pcall(function()
  local oldIntro = imageGuiParent:FindFirstChild("Mati_Vegeta_Intro")
  if oldIntro then oldIntro:Destroy() end
  local oldBackdrop = imageGuiParent:FindFirstChild("Mati_Goku_Backdrop")
  if oldBackdrop then oldBackdrop:Destroy() end
end)

local introGui = Instance.new("ScreenGui")
introGui.Name = "Mati_Vegeta_Intro"
introGui.IgnoreGuiInset = true
introGui.ResetOnSpawn = false
introGui.DisplayOrder = 9999
introGui.Parent = imageGuiParent

local introImage = Instance.new("ImageLabel")
introImage.Name = "Vegeta"
introImage.BackgroundColor3 = Color3.fromRGB(15, 0, 25)
introImage.BackgroundTransparency = 0
introImage.BorderSizePixel = 0
introImage.Size = UDim2.fromOffset(500, 420)
introImage.AnchorPoint = Vector2.new(0.5, 0.5)
introImage.Position = UDim2.fromScale(0.5, 0.5)
introImage.Image = "rbxassetid://140271758413532"
introImage.ScaleType = Enum.ScaleType.Crop
introImage.Parent = introGui

task.wait(3)
introGui:Destroy()

-- Goku artwork remains behind the Mati window while the script is open.
local backdropGui = Instance.new("ScreenGui")
backdropGui.Name = "Mati_Goku_Backdrop"
backdropGui.IgnoreGuiInset = true
backdropGui.ResetOnSpawn = false
backdropGui.DisplayOrder = 0
backdropGui.Parent = imageGuiParent

local backdropImage = Instance.new("ImageLabel")
backdropImage.Name = "Goku"
backdropImage.BackgroundTransparency = 1
backdropImage.BorderSizePixel = 0
backdropImage.Size = UDim2.fromOffset(500, 420)
backdropImage.AnchorPoint = Vector2.new(0.5, 0.5)
backdropImage.Position = UDim2.fromScale(0.5, 0.5)
backdropImage.Image = "rbxassetid://115821730151594"
backdropImage.ImageTransparency = 0.28
backdropImage.ScaleType = Enum.ScaleType.Crop
backdropImage.Parent = backdropGui

local dist = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"))()

dist:AddTheme({
  Name = "RedTranslucent",
  Accent = Color3.fromHex("B30000"),
  Background = Color3.fromHex("1F0505"),
  Outline = Color3.fromHex("990000"),
  Text = Color3.fromHex("FFFFFF"),
  Placeholder = Color3.fromHex("CCCCCC"),
  Button = Color3.fromHex("4D0808"),
  Icon = Color3.fromHex("FF3333"),
})

dist.TransparencyValue = 0.45
dist:SetTheme("RedTranslucent")

local christianPrivWindow = dist:CreateWindow({
  Title = "Mati",
  Folder = "Mati_Mobile",
  Size = UDim2.fromOffset(500, 420),
  Theme = "RedTranslucent",
  Transparent = true,
  HidePanelBackground = false,
  NewElements = false,
})

christianPrivWindow:EditOpenButton({
  Title = "Mati",
  CornerRadius = UDim.new(0, 12),
  StrokeThickness = 2,
  Color = ColorSequence.new(Color3.fromHex("990000"), Color3.fromHex("1A1A1A")),
  OnlyMobile = false,
  Enabled = true,
  Draggable = true,
})

local localPlayer = players.LocalPlayer
getgenv().ShowHealthBars = true

local v1 = {
  AutoPunch = false,
  AutoAlienMachines = false,
}

local function getText(p1)
  local highest = math.max(0, math.floor(p1 or 0))
  local rounded = math.floor(highest / 86400)
  local rounded2 = math.floor(highest % 86400 / 3600)
  local rounded3 = math.floor(highest % 3600 / 60)
  local rounded4 = math.floor(highest % 60)
  return string.format("%dd %dh %dm %ds", rounded, rounded2, rounded3, rounded4)
end


local function f2(p4)
  local v6 = tonumber(p4) or 0

  for _, value in ipairs({
    { "Qi", 1000000000000000000 }, { "Qa", 1000000000000000 }, { "T", 1000000000000 },
    { "B", 1000000000 }, { "M", 1000000 }, { "K", 1000 },
  }) do
    if math.abs(v6) >= value[2] then
      return string.format("%.2f%s", v6 / value[2], value[1])
    end
  end

  return tostring(math.floor(v6))
end

local function f3(text, status)
  if not text then
    return
  end

  pcall(function()
    if type(text.SetDesc) == "function" then
      text:SetDesc(tostring(status))
      return
    end

    if text.Desc and type(text.Desc) == "userdata" and text.Desc.Text ~= nil then
      text.Desc.Text = tostring(status)
      return
    end

    if text.TextLabel and text.TextLabel.Text ~= nil then
      text.TextLabel.Text = tostring(status)
    end
  end)
end

local function f4()
  local leaderstats = localPlayer:FindFirstChild("leaderstats")

  local durability = leaderstats and leaderstats:FindFirstChild("Durability")
    or localPlayer:FindFirstChild("Durability")

  if durability and tonumber(durability.Value) ~= nil then
    return tonumber(durability.Value) or 0
  end

  return 0
end

local function f5(p5)
  return "Per hour: " .. f2(p5 * 3600) .. "\nPer day: " .. f2(p5 * 86400) .. "\nPer week: "
    .. f2(p5 * 604800) .. "\nPer month: " .. f2(p5 * 2592000)
end

local function f6()
  local leaderstats2 = localPlayer:FindFirstChild("leaderstats")
  local strength = leaderstats2 and leaderstats2:FindFirstChild("Strength")
  local rebirths = leaderstats2 and leaderstats2:FindFirstChild("Rebirths")

  return {
    Str = strength and tonumber(strength.Value) or 0,
    Dur = f4(),
    Reb = rebirths and tonumber(rebirths.Value) or 0,
  }
end

task.spawn(function()
  repeat
    task.wait()
  until game:IsLoaded()

  task.wait(1)

  local function makeTextLabel(waitForChild, instance)
    if not instance:FindFirstChild("Head") then
      return
    end

    local hpBILLBOARD = instance:FindFirstChild("HP_BILLBOARD")

    if hpBILLBOARD then
      hpBILLBOARD:Destroy()
    end

    local hpBILLBOARD2 = Instance.new("BillboardGui")
    hpBILLBOARD2.Name = "HP_BILLBOARD"
    hpBILLBOARD2.Size = UDim2.new(6, 0, 1.3, 0)
    hpBILLBOARD2.StudsOffset = Vector3.new(0, 3.8, 0)
    hpBILLBOARD2.AlwaysOnTop = true
    hpBILLBOARD2.MaxDistance = 200
    hpBILLBOARD2.Parent = instance.Head

    local frame = Instance.new("Frame")
    frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    frame.BackgroundTransparency = 0.25
    frame.Size = UDim2.new(1, 0, 1, 0)
    frame.BorderSizePixel = 0
    frame.Parent = hpBILLBOARD2

    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(0, 6)
    uiCorner.Parent = frame

    local uiStroke = Instance.new("UIStroke")
    uiStroke.Color = Color3.fromRGB(120, 0, 0)
    uiStroke.Transparency = 0.4
    uiStroke.Thickness = 1.5
    uiStroke.Parent = frame

    local frame2 = Instance.new("Frame")
    frame2.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
    frame2.Size = UDim2.new(1, 0, 1, 0)
    frame2.BorderSizePixel = 0
    frame2.Parent = frame

    local uiCorner2 = Instance.new("UICorner")
    uiCorner2.CornerRadius = UDim.new(0, 6)
    uiCorner2.Parent = frame2

    local uiGradient = Instance.new("UIGradient")

    uiGradient.Color = ColorSequence.new({
      ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 30, 30)),
      ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 0, 0)),
    })

    uiGradient.Parent = frame2

    local textLabel = Instance.new("TextLabel")
    textLabel.BackgroundTransparency = 1
    textLabel.Size = UDim2.new(1, 0, 1, 0)
    textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLabel.Font = Enum.Font.GothamBold
    textLabel.TextSize = 16
    textLabel.TextStrokeTransparency = 0.3
    textLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    textLabel.ZIndex = 2
    textLabel.Parent = frame

    local function f7()
      if waitForChild and waitForChild.Parent then
        local health = waitForChild.Health
        local maxHealth = waitForChild.MaxHealth
        frame2.Size = UDim2.new(math.clamp(health / maxHealth, 0, 1), 0, 1, 0)
        textLabel.Text = f2(health) .. " / " .. f2(maxHealth)
      end
    end

    waitForChild.HealthChanged:Connect(f7)
    f7()

    task.spawn(function()
      while hpBILLBOARD2 and hpBILLBOARD2.Parent do
        hpBILLBOARD2.Enabled = getgenv().ShowHealthBars
        task.wait(0.5)
      end
    end)
  end

  local function f8(character2)
    local waitForChild2 = character2:WaitForChild("Humanoid", 5)

    if waitForChild2 then
      makeTextLabel(waitForChild2, character2)
    end
  end

  for _, value2 in ipairs(players:GetPlayers()) do
    if value2.Character then
      f8(value2.Character)
    end

    value2.CharacterAdded:Connect(f8)
  end

  players.PlayerAdded:Connect(function(player) player.CharacterAdded:Connect(f8) end)
end)

do
  local homeTab = christianPrivWindow:Tab({ Title = "Home", Icon = "layout-dashboard" })

  local playerSection = homeTab:Section({ Title = "Player", Icon = "user" })

  playerSection:Paragraph({
    Title = "Player info",
    Desc = "Display name: " .. tostring(localPlayer.DisplayName) .. "\nUsername: "
      .. tostring(localPlayer.Name) .. "\nUser ID: " .. tostring(localPlayer.UserId)
      .. "\nAccount age: " .. tostring(localPlayer.AccountAge) .. " days",
  })

  playerSection:Button({
    Title = "Copy User ID",
    Callback = function()
      local v32 = tostring(localPlayer.UserId)
      local v33 = false

      if type(setclipboard) == "function" then
        v33 = pcall(setclipboard, v32)
      elseif type(toclipboard) == "function" then
        v33 = pcall(toclipboard, v32)
      end

      dist:Notify({
        Title = "Home",
        Content = v33 and "User ID copiado: " .. v32 or "User ID: " .. v32,
        Duration = 3,
      })
    end,
  })

  homeTab:Section({ Title = "Game", Icon = "gamepad-2" }):Paragraph({
    Title = "Game info",
    Desc = [[
Name: Muscle Legends
Place ID: ]] .. tostring(game.PlaceId) .. "\nGame ID: " .. tostring(game.GameId),
  })
end

local speedFarmTab, v34

do
  speedFarmTab = christianPrivWindow:Tab({ Title = "Speed Farm", Icon = "zap" })
  local section = speedFarmTab.Section

  local function f39(p7, str, p8, p9, dur, p10, p11)
    return "Fast Rep Time: " .. getText(p7) .. "\n\nStrength Rate:\n" .. f5(p9)
      .. "\n\nDurability Rate:\n" .. f5(p11) .. "\n\nStrength: " .. f2(str) .. " | Gained: "
      .. f2(p8) .. "\nDurability: " .. f2(dur) .. " | Gained: " .. f2(p10)
  end

  v34 = section(speedFarmTab, { Title = "Farm & Funtions", Icon = "flame" })

  local farmStatsParagraph = v34:Paragraph({
    Title = "Farm Stats",
    Desc = [[
Fast Rep Time: 0d 0h 0m 0s

Strength Rate:
Per hour: 0
Per day: 0
Per week: 0
Per month: 0

Durability Rate:
Per hour: 0
Per day: 0
Per week: 0
Per month: 0

Strength: 0 | Gained: 0
Durability: 0 | Gained: 0]],
  })

  local v35 = 55

  v34:Input({
    Title = "Velocidad de Reps",
    Value = "50",
    Callback = function(value38)
      local v36 = tonumber(tostring(value38 or ""):gsub(",", "."))

      if v36 and v36 > 0 then
        v35 = v36
      end
    end,
  })

  v34:Toggle({
    Title = "Fast Rep",
    Default = false,
    Callback = function(value39) getgenv()._AutoRepFarmEnabled = value39 end,
  })

  local v37 = false

  v34:Toggle({
    Title = "Auto Equip Weight",
    Default = false,
    Callback = function(value40)
      v37 = value40

      if value40 then
        task.spawn(function()
          while v37 do
            local character8 = localPlayer.Character
            local backpack2 = localPlayer:FindFirstChild("Backpack")

            if character8 and backpack2 then
              for _, value41 in ipairs(backpack2:GetChildren()) do
                if value41:IsA("Tool") and string.find(string.lower(value41.Name), "weight") then
                  value41.Parent = character8
                end
              end
            end

            task.wait(1)
          end
        end)
      end
    end,
  })

  task.spawn(function()
    local flag2 = false

    while true do
      if getgenv()._AutoRepFarmEnabled then
        local ok, result = pcall(function()
          return statsService.Network.ServerStatsItem["Data Ping"]:GetValue()
        end)

        local v38 = ok and result or 999

        if v38 > 5000 then
          flag2 = true
        elseif v38 <= 300 then
          flag2 = false
        end

        if not flag2 and localPlayer:FindFirstChild("muscleEvent") then
          for m = 1, v35 do
            if not getgenv()._AutoRepFarmEnabled then
              break
            end

            localPlayer.muscleEvent:FireServer("rep")
          end
        end
      end

      task.wait(0.05)
    end
  end)

  task.spawn(function()
    local v39 = f6()
    local str2 = v39.Str
    local dur2 = v39.Dur
    local v40 = str2
    local v41 = dur2
    local v42 = tick()
    local v43 = tick()
    local v44 = 0
    local v45 = 0

    while true do
      local v46 = tick()
      local v47 = f6()
      local str3 = v47.Str
      local dur3 = v47.Dur
      local v48 = v46 - v42
      local v49 = v46 - v43

      if v49 >= 5 then
        v44 = (str3 - v40) / v49
        v45 = (dur3 - v41) / v49
        v43 = v46
        v41 = dur3
        v40 = str3
      end

      f3(farmStatsParagraph, f39(v48, str3, str3 - str2, v44, dur3, dur3 - dur2, v45))
      task.wait(1)
    end
  end)
end

do
  local v50 = false

  v34:Toggle({
    Title = "Auto Egg 30Min",
    Default = false,
    Callback = function(value42) v50 = value42 end,
  })

  task.spawn(function()
    while true do
      if v50 then
        pcall(function()
          local backpack3 = localPlayer:FindFirstChild("Backpack")
          local character9 = localPlayer.Character
          local muscleEvent2 = localPlayer:FindFirstChild("muscleEvent")

          if backpack3 and character9 and muscleEvent2 then
            local proteinEgg = backpack3:FindFirstChild("Protein Egg")
              or character9:FindFirstChild("Protein Egg")

            if proteinEgg then
              if proteinEgg.Parent ~= character9 then
                proteinEgg.Parent = character9
              end

              muscleEvent2:FireServer("proteinEgg", proteinEgg)
            end
          end
        end)

        task.wait(1800)
      else
        task.wait(1)
      end
    end
  end)

  local seleccionarSquat = "Industrial Squat"

  v34:Dropdown({
    Title = "Seleccionar Squat",
    Values = {
      "Industrial Squat", "Jungle Squat", "Zero Degrees Squat 1", "Zero Degrees Squat 2",
    },
    Default = "Industrial Squat",
    Callback = function(value43) seleccionarSquat = value43 end,
  })

  v34:Button({
    Title = "Usar Squat Seleccionado",
    Callback = function()
      local character10 = localPlayer.Character

      if not character10 then
        return
      end

      local humanoidRootPart6 = character10:FindFirstChild("HumanoidRootPart")

      if not humanoidRootPart6 then
        return
      end

      if seleccionarSquat == "Industrial Squat" then
        humanoidRootPart6.CFrame = CFrame.new(-5217.11523, 61.0028, 5418.07715)
      elseif seleccionarSquat == "Jungle Squat" then
        humanoidRootPart6.CFrame = CFrame.new(-8371.4336, 6.7981, 2858.8853)
      elseif seleccionarSquat == "Zero Degrees Squat 1" then
        humanoidRootPart6.CFrame = CFrame.new(-5304.29443, 43.5012, 11121.3379)
      elseif seleccionarSquat == "Zero Degrees Squat 2" then
        humanoidRootPart6.CFrame = CFrame.new(-5099.27734, 43.5012, 11096.1963)
      end

      task.wait(0.2)
      virtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
      task.wait(0.05)
      virtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
    end,
  })
end

do
  local toolsSection = speedFarmTab:Section({ Title = "Tools", Icon = "hammer" })

  local function f40(character11, humanoid5, instance13)
    if not (character11 and humanoid5 and instance13) then
      return
    end

    if instance13.Parent ~= character11 then
      humanoid5:EquipTool(instance13)
    end
  end

  local list13 = {}
  local v51 = false
  local fastTools = false

  local function f41(p12)
    local character12 = localPlayer.Character
    local backpack4 = localPlayer:FindFirstChild("Backpack")
    local list14 = {}

    if p12 == "Pesa" or p12 == "Pesa de Mano" then
      list14 = { "weight" }
    elseif p12 == "Puño" then
      list14 = { "punch" }
    elseif p12 == "Abdominales" then
      list14 = { "situps", "situp", "ab" }
    elseif p12 == "Flexiones" then
      list14 = { "pushups", "pushup", "push" }
    end

    local list15 = {}

    if character12 then
      table.insert(list15, character12)
    end

    if backpack4 then
      table.insert(list15, backpack4)
    end

    for _, value44 in ipairs(list15) do
      for _, value45 in ipairs(value44:GetChildren()) do
        if value45:IsA("Tool") then
          local lower9 = string.lower(value45.Name)

          for _, value46 in ipairs(list14) do
            if string.find(lower9, value46) then
              return value45
            end
          end
        end
      end
    end

    return nil
  end

  local v52

  local function f42()
    if v52 then
      task.cancel(v52)
      v52 = nil
    end

    v52 = task.spawn(function()
      while v51 or fastTools do
        pcall(function()
          local character13 = localPlayer.Character
          local humanoid6 = character13 and character13:FindFirstChildOfClass("Humanoid")

          local muscleEvent3 = localPlayer:FindFirstChild("muscleEvent")
            or localPlayer:FindFirstChild("MuscleEvent")

          local v53 = fastTools and 6 or 1

          for _, value47 in ipairs(list13) do
            if not (v51 or fastTools) then
              break
            end

            local instance14 = f41(value47)

            if instance14 and character13 and humanoid6 and humanoid6.Health > 0 then
              f40(character13, humanoid6, instance14)

              if instance14:FindFirstChild("attackTime") then
                instance14.attackTime.Value = 0
              end

              for n = 1, v53 do
                pcall(function() instance14:Activate() end)
              end
            end

            if value47 == "Puño" and muscleEvent3 then
              for i6 = 1, v53 do
                pcall(function()
                  muscleEvent3:FireServer("punch", "leftHand")
                  muscleEvent3:FireServer("punch", "rightHand")
                end)
              end
            elseif muscleEvent3 then
              for i7 = 1, v53 do
                pcall(function() muscleEvent3:FireServer("rep") end)
              end
            end
          end
        end)

        task.wait(fastTools and 0.01 or 0.1)
      end
    end)
  end

  local function f43()
    if not v51 and not fastTools then
      if v52 then
        task.cancel(v52)
        v52 = nil
      end

      local character14 = localPlayer.Character
      local backpack5 = localPlayer:FindFirstChild("Backpack")

      if character14 and backpack5 then
        for _, value48 in ipairs(character14:GetChildren()) do
          if value48:IsA("Tool") then
            value48.Parent = backpack5
          end
        end
      end
    end
  end

  toolsSection:Dropdown({
    Title = "Seleccionar Tools",
    Values = { "Pesa", "Puño", "Abdominales", "Flexiones" },
    Default = "",
    Callback = function(value49)
      if type(value49) == "string" and value49 ~= "" and not table.find(list13, value49) then
        table.insert(list13, value49)
      end
    end,
  })

  toolsSection:Toggle({
    Title = "Ejecutar Tools Seleccionadas",
    Default = false,
    Callback = function(value50)
      v51 = value50

      if value50 then
        if #list13 == 0 then
          dist:Notify({
            Title = "Tools",
            Content = "Selecciona al menos una tool primero",
            Duration = 3,
          })
        end

        f42()
      else
        f43()
      end
    end,
  })

  toolsSection:Toggle({
    Title = "Fast Tools",
    Default = false,
    Callback = function(value51)
      fastTools = value51

      if value51 then
        if #list13 == 0 then
          dist:Notify({
            Title = "Fast Tools",
            Content = "Selecciona al menos una tool primero",
            Duration = 3,
          })
        end

        f42()
      elseif v51 then
        f42()
      else
        f43()
      end
    end,
  })

  toolsSection:Button({
    Title = "Limpiar Tools Seleccionadas",
    Callback = function()
      table.clear(list13)
      dist:Notify({ Title = "Tools", Content = "Selección limpiada", Duration = 2 })
    end,
  })
end

local rebirthsTab = christianPrivWindow:Tab({ Title = "Rebirths", Icon = "repeat" })
local rebirthsPacksSection = rebirthsTab:Section({ Title = "Rebirths Packs", Icon = "sparkles" })

local v54 = {
  "Swift Samurai", "Omega Overlord", "Mythic Boss Pet", "Legendary Boss Pet",
  "Rainbow Boss Pet", "Zeus Spark", "Epic Boss Pet",
}

local function getRounded()
  return math.floor(5000 + 2500 * f6().Reb)
end

local v55 = { "Tribal Overlord", "Titanium Hydra", "Eclipse Devourer" }

local function f44(p13, p14, reb, p15, p16, str4, p17)
  local highest2 = math.max(0, p17 - str4)

  local v56 = highest2 > 0
      and "Required Strength: " .. f2(p17) .. " | Missing: " .. f2(highest2)
    or "Required Strength: " .. f2(p17) .. " | Ready!"

  return p13 .. " Time: " .. getText(p14) .. "\nRebirths: " .. f2(reb) .. " | Gained: "
    .. f2(p15) .. "\n" .. v56 .. "\n\nRebirths Rate:\n" .. f5(p16)
end

do
  local paragraph = rebirthsPacksSection:Paragraph({
    Title = "Rebirth Stats (Packs)",
    Desc = f44("Rebirths Packs", 0, 0, 0, 0, 0, getRounded()),
  })

  task.spawn(function()
    task.wait(1)
    local reb2 = f6().Reb
    local v57 = reb2
    local v58 = tick()
    local v59 = v58
    local v60 = 0

    while true do
      local v61 = tick()
      local v62 = f6()
      local reb3 = v62.Reb
      local v63 = reb3 - reb2
      local v64 = v61 - v58
      local v65 = v61 - v59

      if v65 >= 5 then
        local v66 = reb3 - v57
        v59 = v61
        v57 = reb3
        v60 = v66 / v65
      end

      f3(paragraph, f44("Rebirths Packs", v64, reb3, v63, v60, v62.Str, getRounded()))
      task.wait(1)
    end
  end)

  local function f45()
    local petsFolder3 = localPlayer:FindFirstChild("petsFolder")

    if not petsFolder3 then
      return
    end

    for _, value52 in pairs(petsFolder3:GetChildren()) do
      if value52:IsA("Folder") then
        for _, value53 in pairs(value52:GetChildren()) do
          replicatedStorage.rEvents.equipPetEvent:FireServer("unequipPet", value53)
        end
      end
    end

    task.wait(0.1)
  end

  local function f46(list16, p18)
    local petsFolder4 = localPlayer:FindFirstChild("petsFolder")

    if not petsFolder4 then
      return
    end

    local count = 0

    for _, value54 in ipairs(list16) do
      for _, value55 in pairs(petsFolder4:GetChildren()) do
        if value55:IsA("Folder") then
          for _, value56 in pairs(value55:GetChildren()) do
            if value56.Name == value54 then
              replicatedStorage.rEvents.equipPetEvent:FireServer("equipPet", value56)
              count = count + 1

              if count >= p18 then
                return
              end
            end
          end
        end
      end
    end
  end

  getgenv().AutoFarming = false

  task.spawn(function()
    while true do
      if getgenv().AutoFarming then
        pcall(function()
          f45()
          f46(v54, 12)
          local v67

          while getgenv().AutoFarming do
            local rounded5 = getRounded()

            while f6().Str < rounded5 and getgenv().AutoFarming do
              if localPlayer:FindFirstChild("muscleEvent") then
                for i8 = 1, 31 do
                  localPlayer.muscleEvent:FireServer("rep")
                end
              end

              task.wait()
            end

            if not getgenv().AutoFarming then
              break
            end

            f45()
            f46(v55, 12)
            local reb4 = f6().Reb

            repeat
              replicatedStorage.rEvents.rebirthRemote:InvokeServer("rebirthRequest")
              task.wait(0.2)
              v67 = f6().Reb > reb4 or not getgenv().AutoFarming
            until v67

            if getgenv().AutoFarming then
              f45()
              f46(v54, 12)
            end
          end
        end)
      end

      task.wait(0.5)
    end
  end)

  rebirthsPacksSection:Toggle({
    Title = "Rebirths Packs",
    Default = false,
    Callback = function(value57) getgenv().AutoFarming = value57 end,
  })

  local seleccionarLift = "Industrial Lift"

  rebirthsPacksSection:Dropdown({
    Title = "Seleccionar Lift",
    Values = { "Industrial Lift", "Zero Degrees Bar Lift 1", "Jungle Lift" },
    Default = "Industrial Lift",
    Callback = function(value58) seleccionarLift = value58 end,
  })

  rebirthsPacksSection:Button({
    Title = "Usar Lift Seleccionado",
    Callback = function()
      local character15 = localPlayer.Character

      if not character15 then
        return
      end

      local humanoidRootPart7 = character15:FindFirstChild("HumanoidRootPart")

      if not humanoidRootPart7 then
        return
      end

      if seleccionarLift == "Industrial Lift" then
        humanoidRootPart7.CFrame = CFrame.new(-5492.70068, 61.0028, 4643.64258)
      elseif seleccionarLift == "Zero Degrees Bar Lift 1" then
        humanoidRootPart7.CFrame = CFrame.new(-5374.86719, 43.5012, 10321.7617)
      elseif seleccionarLift == "Jungle Lift" then
        humanoidRootPart7.CFrame = CFrame.new(-8652.8672, 29.2667, 2089.2617)
      end

      task.wait(0.2)
      virtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
      task.wait(0.05)
      virtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
    end,
  })
end

do
  local rebirthNormalSection = rebirthsTab:Section({
    Title = "Rebirth Normal",
    Icon = "refresh-cw",
  })

  local paragraph2 = rebirthNormalSection:Paragraph({
    Title = "Rebirth Stats (Normal)",
    Desc = f44("Rebirth Normal", 0, 0, 0, 0, 0, getRounded()),
  })

  task.spawn(function()
    task.wait(1)
    local reb5 = f6().Reb
    local v68 = reb5
    local v69 = tick()
    local v70 = v69
    local v71 = 0

    while true do
      local v72 = tick()
      local v73 = f6()
      local reb6 = v73.Reb
      local v74 = reb6 - reb5
      local v75 = v72 - v69
      local v76 = v72 - v70

      if v76 >= 5 then
        v71 = (reb6 - v68) / v76
        v68 = reb6
        v70 = v72
      end

      f3(paragraph2, f44("Rebirth Normal", v75, reb6, v74, v71, v73.Str, getRounded()))
      task.wait(1)
    end
  end)

  getgenv().AutoFarmingNormal = false

  rebirthNormalSection:Toggle({
    Title = "Rebirth Normal",
    Default = false,
    Callback = function(value59)
      getgenv().AutoFarmingNormal = value59

      if value59 then
        task.spawn(function()
          local v77

          while getgenv().AutoFarmingNormal do
            local backpack6 = localPlayer:FindFirstChild("Backpack")
            local character16 = localPlayer.Character

            if backpack6 and character16 then
              local tool = character16:FindFirstChildWhichIsA("Tool")

              if not (tool and string.find(string.lower(tool.Name), "weight")) then
                for _, value60 in ipairs(backpack6:GetChildren()) do
                  if value60:IsA("Tool") and string.find(string.lower(value60.Name), "weight") then
                    value60.Parent = character16
                    break
                  end
                end
              end
            end

            local rounded6 = getRounded()

            while f6().Str < rounded6 and getgenv().AutoFarmingNormal do
              if localPlayer:FindFirstChild("muscleEvent") then
                for i9 = 1, 31 do
                  localPlayer.muscleEvent:FireServer("rep")
                end
              end

              task.wait()
            end

            if not getgenv().AutoFarmingNormal then
              break
            end

            local reb7 = f6().Reb

            repeat
              replicatedStorage.rEvents.rebirthRemote:InvokeServer("rebirthRequest")
              task.wait(0.2)
              v77 = f6().Reb > reb7 or not getgenv().AutoFarmingNormal
            until v77
          end
        end)
      end
    end,
  })
end

local s

do
  local section2 = christianPrivWindow:Tab({
    Title = "Estadisticas",
    Icon = "trending-up",
  }):Section({
    Title = "Player Stats & Damage",
    Icon = "activity",
  })

  s = ""

  local function f47()
    local list17 = {}

    for _, value61 in ipairs(players:GetPlayers()) do
      table.insert(list17, value61.DisplayName .. " | " .. value61.Name)
    end

    return list17
  end

  local selectPlayerDropdown = section2:Dropdown({
    Title = "Select Player",
    Values = f47(),
    Default = "",
    Callback = function(value62)
      if type(value62) == "string" then
        s = value62:match("|%s*(.+)$") or value62
      end
    end,
  })

  local function f48()
    pcall(function()
      if type(selectPlayerDropdown.Refresh) == "function" then
        selectPlayerDropdown:Refresh(f47())
      elseif type(selectPlayerDropdown.SetValues) == "function" then
        selectPlayerDropdown:SetValues(f47())
      end
    end)
  end

  section2:Button({
    Title = "Actualizar Jugadores",
    Callback = function()
      f48()

      dist:Notify({
        Title = "Estadisticas",
        Content = "Lista de jugadores actualizada (" .. tostring(#players:GetPlayers()) .. ")",
        Duration = 2,
      })
    end,
  })

  players.PlayerAdded:Connect(f48)
  local playerRemoving = players.PlayerRemoving

  local function f49(instance15)
    if not instance15 then
      return 0
    end

    local durability2 = instance15:FindFirstChild("Durability")
      or instance15:FindFirstChild("leaderstats")
        and instance15.leaderstats:FindFirstChild("Durability")

    local v78 = durability2 and tonumber(durability2.Value) or 0
    local ultimatesFolder = instance15:FindFirstChild("ultimatesFolder")
    local v79 = 1

    if ultimatesFolder and ultimatesFolder:FindFirstChild("Infernal Health") then
      v79 = v79 + 0.15 * (tonumber(ultimatesFolder["Infernal Health"].Value) or 0)
    end

    return v78 * v79
  end

  local connect = playerRemoving.Connect

  local function f50(localPlayer2, p19)
    local equippedPets2 = localPlayer2 and localPlayer2:FindFirstChild("equippedPets")

    if not equippedPets2 then
      return 0
    end

    local count2 = 0

    for _, value63 in ipairs(equippedPets2:GetChildren()) do
      local petReference = value63:FindFirstChild("petReference")

      if petReference and petReference.Value and petReference.Value.Name == p19 then
        count2 = count2 + 1
      end
    end

    return count2
  end

  connect(playerRemoving, f48)

  local function f51(p20)
    local v80 = tonumber(p20) or 0

    for _, value64 in ipairs({
      { 1000000000000000000, "Qi" }, { 1000000000000000, "Qa" }, { 1000000000000, "T" },
      { 1000000000, "B" }, { 1000000, "M" }, { 1000, "K" },
    }) do
      if math.abs(v80) >= value64[1] then
        return string.format("%.2f%s", v80 / value64[1], value64[2])
      end
    end

    return tostring(math.floor(v80))
  end

  local function getGsub(p21)
    return tostring(math.floor(tonumber(p21) or 0)):reverse():gsub(
      "(%d%d%d)", "%1,"
    ):reverse():gsub(
      "^,", ""
    )
  end

  local function f52(p22)
    if p22 == nil then
      return "N/A"
    end

    if type(p22) == "number" then
      return "[ " .. getGsub(p22) .. " | " .. f51(p22) .. " ]"
    end

    return tostring(p22)
  end

  local paragraph3 = section2:Paragraph({
    Title = "Wild Wizard Bonus",
    Desc = "Wild Wizard equipped: 0 (0 bonus)",
  })

  local function f53(p23, p24)
    if p24 <= 0 then
      return "∞"
    end

    local rounded7 = math.ceil(p23 / p24)

    if rounded7 > 50 then
      return "∞"
    end

    if rounded7 < 1 then
      return 1
    end

    return rounded7
  end

  local function f54()
    local strength2 = localPlayer:FindFirstChild("leaderstats")
      and localPlayer.leaderstats:FindFirstChild("Strength")

    if not strength2 then
      f3(paragraph3, "Wild Wizard equipped: 0 (0 bonus)")
      return 0
    end

    local v81 = (tonumber(strength2.Value) or 0) * 0.1
    local v82 = f50(localPlayer, "Wild Wizard")
    local v83 = v82 * 0.33

    f3(
      paragraph3,
      "Wild Wizard equipped: " .. tostring(v82) .. " (" .. f52(v81 * v83) .. " bonus)"
    )

    return v81 * (1 + v83)
  end

  local playerStatsParagraph = section2:Paragraph({
    Title = "Player Stats",
    Desc = [[
Strength: N/A
Gems: N/A
Rebirth: N/A
Agility: N/A
Durability: N/A
Kills: N/A
Muscle King Time: N/A
Current Map: N/A
Custom Size: N/A
Custom Speed: N/A
Evil Karma: N/A
Good Karma: N/A]],
  })

  local statsAdvancedParagraph = section2:Paragraph({
    Title = "Stats Advanced",
    Desc = [[
Enemy life: N/A
Your damage: N/A
Blows to kill him: N/A]],
  })

  local function f55(findFirstChild14)
    if not findFirstChild14 then
      f3(playerStatsParagraph, [[
Strength: N/A
Gems: N/A
Rebirth: N/A
Agility: N/A
Durability: N/A
Kills: N/A
Muscle King Time: N/A
Current Map: N/A
Custom Size: N/A
Custom Speed: N/A
Evil Karma: N/A
Good Karma: N/A]])

      f3(statsAdvancedParagraph, [[
Enemy life: N/A
Your damage: N/A
Blows to kill him: N/A]])

      f3(paragraph3, "Wild Wizard equipped: 0 (0 bonus)")

      return
    end

    local leaderstats3 = findFirstChild14:FindFirstChild("leaderstats")

    local value65 = leaderstats3 and leaderstats3:FindFirstChild("Strength")
        and leaderstats3.Strength.Value
      or nil

    local value66 = findFirstChild14:FindFirstChild("Gems") and findFirstChild14.Gems.Value
    local value67 = leaderstats3
    local v84 = value66 or nil

    if leaderstats3 then
      value67 = leaderstats3:FindFirstChild("Rebirths") and leaderstats3.Rebirths.Value
    end

    local v85 = value67 or nil

    local value68 = findFirstChild14:FindFirstChild("Agility")
        and findFirstChild14.Agility.Value
      or nil

    local value69 = findFirstChild14:FindFirstChild("Durability")
        and findFirstChild14.Durability.Value
      or leaderstats3 and leaderstats3:FindFirstChild("Durability")
        and leaderstats3.Durability.Value
      or nil

    local value70 = leaderstats3 and leaderstats3:FindFirstChild("Kills")
        and leaderstats3.Kills.Value
      or nil

    local value71 = findFirstChild14:FindFirstChild("muscleKingTime")
        and findFirstChild14.muscleKingTime.Value
      or nil

    local value72 = findFirstChild14:FindFirstChild("currentMap")
        and findFirstChild14.currentMap.Value
      or nil

    local value73 = findFirstChild14:FindFirstChild("customSize")
        and findFirstChild14.customSize.Value
      or nil

    local value74 = findFirstChild14:FindFirstChild("customSpeed")
        and findFirstChild14.customSpeed.Value
      or nil

    local value75 = findFirstChild14:FindFirstChild("evilKarma")
        and findFirstChild14.evilKarma.Value
      or nil

    local value76 = findFirstChild14:FindFirstChild("goodKarma")
        and findFirstChild14.goodKarma.Value
      or nil

    local v86 = f49(findFirstChild14)
    local v87 = f54()
    local v88 = f53(v86, v87)

    f3(playerStatsParagraph, "Strength: " .. f52(value65) .. "\nGems: " .. f52(v84) .. "\nRebirth: " .. f52(v85)
      .. "\nAgility: " .. f52(value68) .. "\nDurability: " .. f52(value69) .. "\nKills: "
      .. f52(value70) .. "\nMuscle King Time: " .. f52(value71) .. "\nCurrent Map: "
      .. (value72 ~= nil and tostring(value72) or "N/A") .. "\nCustom Size: " .. f52(value73)
      .. "\nCustom Speed: " .. f52(value74) .. "\nEvil Karma: " .. f52(value75)
      .. "\nGood Karma: " .. f52(value76))

    f3(statsAdvancedParagraph, "Enemy life: " .. (v86 > 0 and f52(v86) or "N/A") .. "\nYour damage: "
      .. (v87 > 0 and f52(v87) or "N/A") .. "\nBlows to kill him: " .. tostring(v88))
  end

  task.spawn(function()
    while true do
      pcall(function() f55(s ~= "" and players:FindFirstChild(s) or nil) end)
      task.wait(0.25)
    end
  end)
end

do
  local section5 = christianPrivWindow:Tab({ Title = "Brawl", Icon = "swords" }):Section({
    Title = "Controles de Brawl",
    Icon = "flame",
  })

  getgenv().AutoJoinBrawl = false

  section5:Toggle({
    Title = "Join Brawl",
    Default = false,
    Callback = function(value102) getgenv().AutoJoinBrawl = value102 end,
  })

  getgenv().AutoBrawlKill = false

  section5:Toggle({
    Title = "Win Brawl",
    Default = false,
    Callback = function(value103) getgenv().AutoBrawlKill = value103 end,
  })
end

local killContenidoSection

do
  local flag3 = false

  local function f59()
    if not flag3 then
      return nil
    end

    local character17 = localPlayer.Character
    local humanoidRootPart8 = character17 and character17:FindFirstChild("HumanoidRootPart")

    for _, value104 in ipairs(players:GetPlayers()) do
      if value104 ~= localPlayer and value104.Character then
        local humanoid7 = value104.Character:FindFirstChildOfClass("Humanoid")
        local humanoidRootPart9 = value104.Character:FindFirstChild("HumanoidRootPart")

        if humanoid7 and humanoid7.Health > 0 and humanoidRootPart9 then
          local inBrawl = value104:FindFirstChild("inBrawl") or value104:GetAttribute("inBrawl")

          if inBrawl == true
            or typeof(inBrawl) == "Instance" and inBrawl.Value == true
            or humanoidRootPart8
              and (humanoidRootPart8.Position - humanoidRootPart9.Position).Magnitude < 130 then
            return value104
          end
        end
      end
    end

    return nil
  end

  local v97 = { SavedPosition = nil, ActiveToolName = nil }

  replicatedStorage.rEvents.brawlEvent.OnClientEvent:Connect(function(p25)
    if p25 == "brawlStarting" then
      if getgenv().AutoJoinBrawl and not flag3 then
        flag3 = true
        local character18 = localPlayer.Character

        local humanoidRootPart10 = character18
          and character18:FindFirstChild("HumanoidRootPart")

        local humanoid8 = character18 and character18:FindFirstChildOfClass("Humanoid")

        if humanoidRootPart10 then
          v97.SavedPosition = humanoidRootPart10.CFrame
        end

        v97.ActiveToolName = nil

        if character18 then
          for _, value105 in ipairs(character18:GetChildren()) do
            if value105:IsA("Tool") then
              v97.ActiveToolName = value105.Name
              value105.Parent = localPlayer:FindFirstChild("Backpack")
              break
            end
          end
        end

        if humanoid8 then
          humanoid8:ChangeState(Enum.HumanoidStateType.Jumping)
        end

        pcall(function() replicatedStorage.rEvents.brawlEvent:FireServer("joinBrawl") end)
      end
    elseif p25 == "endBrawl" and flag3 then
      task.wait(1.5)
      local character19 = localPlayer.Character
      local humanoidRootPart11 = character19 and character19:FindFirstChild("HumanoidRootPart")

      if humanoidRootPart11 and v97.SavedPosition then
        humanoidRootPart11.CFrame = v97.SavedPosition
        humanoidRootPart11.AssemblyLinearVelocity = Vector3.zero
      end

      task.wait(0.3)

      if v97.ActiveToolName then
        local backpack7 = localPlayer:FindFirstChild("Backpack")
        local findFirstChild17 = backpack7 and backpack7:FindFirstChild(v97.ActiveToolName)
        local humanoid9 = character19 and character19:FindFirstChildOfClass("Humanoid")

        if findFirstChild17 and humanoid9 then
          humanoid9:EquipTool(findFirstChild17)
        end
      end

      flag3 = false
    end
  end)

  task.spawn(function()
    while true do
      if getgenv().AutoBrawlKill and flag3 then
        pcall(function()
          local character20 = localPlayer.Character

          local humanoidRootPart12 = character20
            and character20:FindFirstChild("HumanoidRootPart")

          local v98 = f59()

          if humanoidRootPart12 and v98 and v98.Character then
            local humanoidRootPart13 = v98.Character:FindFirstChild("HumanoidRootPart")
            local humanoid10 = v98.Character:FindFirstChildOfClass("Humanoid")

            if humanoidRootPart13 and humanoid10 and humanoid10.Health > 0 then
              humanoidRootPart12.CFrame = humanoidRootPart13.CFrame * CFrame.new(0, 0, 2.5)
              humanoidRootPart12.AssemblyLinearVelocity = Vector3.zero
              humanoidRootPart12.AssemblyAngularVelocity = Vector3.zero

              local backpack8 = localPlayer:FindFirstChild("Backpack")

              local punch2 = character20:FindFirstChild("Punch")
                or backpack8 and backpack8:FindFirstChild("Punch")

              local humanoid11 = character20 and character20:FindFirstChildOfClass("Humanoid")

              if punch2 and punch2.Parent == backpack8 and humanoid11 then
                humanoid11:EquipTool(punch2)
              end

              if punch2 and punch2.Parent == character20 then
                if punch2:FindFirstChild("attackTime") then
                  punch2.attackTime.Value = 0
                end

                punch2:Activate()
              end

              local muscleEvent4 = localPlayer:FindFirstChild("muscleEvent")

              if muscleEvent4 then
                muscleEvent4:FireServer("punch", "leftHand")
                muscleEvent4:FireServer("punch", "rightHand")
              end
            end
          end
        end)
      end

      task.wait(0.02)
    end
  end)

  killContenidoSection = christianPrivWindow:Tab({ Title = "Kills", Icon = "skull" }):Section({
    Title = "Kill Contenido",
    Icon = "crosshair",
  })
end

local map6, list18, v99, v100, v101, v102, list19, list20, seleccionarObjetivoDropdown,
  dropdown3

do
  map6 = {}
  list18 = {}
  v99 = false
  v100 = false
  v101 = false
  v102 = {}
  local v103 = {}
  list19 = {}
  list20 = {}

  local function f60()
    table.clear(list19)
    table.clear(list20)
    table.clear(v102)
    table.clear(v103)

    for _, value106 in ipairs(players:GetPlayers()) do
      if value106 ~= localPlayer then
        table.insert(list19, value106.DisplayName)
        table.insert(list20, value106.DisplayName)

        v102[value106.Name] = value106.DisplayName
        v103[value106.Name] = value106.DisplayName
      end
    end

    pcall(function()
      if seleccionarObjetivoDropdown then
        if type(seleccionarObjetivoDropdown.Refresh) == "function" then
          seleccionarObjetivoDropdown:Refresh(list19)
        elseif type(seleccionarObjetivoDropdown.SetValues) == "function" then
          seleccionarObjetivoDropdown:SetValues(list19)
        end
      end

      if dropdown3 then
        if type(dropdown3.Refresh) == "function" then
          dropdown3:Refresh(list20)
        elseif type(dropdown3.SetValues) == "function" then
          dropdown3:SetValues(list20)
        end
      end
    end)
  end

  f60()

  killContenidoSection:Button({
    Title = "Actualizar Jugadores",
    Callback = function()
      f60()
      dist:Notify({ Title = "Kills", Content = "Lista de jugadores actualizada", Duration = 2 })
    end,
  })
end

do
  local v104 = false

  killContenidoSection:Toggle({
    Title = "Auto Lista Blanca Amigos",
    Default = false,
    Callback = function(value107)
      v104 = value107

      if value107 then
        for _, value108 in ipairs(players:GetPlayers()) do
          if value108 ~= localPlayer and localPlayer:IsFriendsWith(value108.UserId) then
            map6[value108.Name] = true
          end
        end

        players.PlayerAdded:Connect(function(player2)
          if v104 and player2 ~= localPlayer and localPlayer:IsFriendsWith(player2.UserId) then
            map6[player2.Name] = true
          end
        end)
      else
        for key4 in pairs(map6) do
          local findFirstChild18 = players:FindFirstChild(key4)

          if findFirstChild18 and localPlayer:IsFriendsWith(findFirstChild18.UserId) then
            map6[key4] = nil
          end
        end
      end
    end,
  })

  killContenidoSection:Input({
    Title = "Whitelist",
    Value = "",
    Callback = function(value109)
      local findFirstChild19 = players:FindFirstChild(value109)

      if findFirstChild19 then
        map6[findFirstChild19.Name] = true
      end
    end,
  })

  killContenidoSection:Input({
    Title = "UnWhitelist",
    Value = "",
    Callback = function(value110)
      local findFirstChild20 = players:FindFirstChild(value110)

      if findFirstChild20 then
        map6[findFirstChild20.Name] = nil
      end
    end,
  })
end

do
  killContenidoSection:Toggle({
    Title = "Auto Kill",
    Default = false,
    Callback = function(value111)
      v99 = value111

      task.spawn(function()
        local v105 = 0
        local instance16

        while v99 do
          local character21 = localPlayer.Character

          local humanoidRootPart14 = character21
            and character21:FindFirstChild("HumanoidRootPart")

          local rightHand2 = character21 and character21:FindFirstChild("RightHand")
          local leftHand2 = character21 and character21:FindFirstChild("LeftHand")

          local punch3 = localPlayer.Backpack:FindFirstChild("Punch")
            or character21 and character21:FindFirstChild("Punch")

          if punch3 and character21 then
            if punch3.Parent ~= character21 then
              punch3.Parent = character21
            end

            if punch3:FindFirstChild("attackTime") then
              punch3.attackTime.Value = 0
            end

            punch3:Activate()
          end

          if character21 and humanoidRootPart14 and rightHand2 and leftHand2 then
            local character22 = instance16 and instance16.Character

            local humanoidRootPart15 = character22
              and character22:FindFirstChild("HumanoidRootPart")

            local humanoid12 = character22
            humanoid12 = character22 and character22:FindFirstChildOfClass("Humanoid")

            local parent3 = instance16
            local v106 = humanoid12

            if instance16 then
              parent3 = instance16.Parent and not map6[instance16.Name] and humanoidRootPart15
                and v106 and v106.Health > 0
            end

            if not parent3 or tick() - v105 >= 2 then
              instance16 = nil

              for _, value112 in ipairs(players:GetPlayers()) do
                if value112 ~= localPlayer and not map6[value112.Name] then
                  local character23 = value112.Character

                  local humanoidRootPart16 = character23
                    and character23:FindFirstChild("HumanoidRootPart")

                  local humanoid13 = character23
                    and character23:FindFirstChildOfClass("Humanoid")

                  if humanoidRootPart16 and humanoid13 and humanoid13.Health > 0 then
                    instance16 = value112
                    local v107 = tick()
                    humanoidRootPart15 = humanoidRootPart16
                    v105 = v107
                    break
                  end
                end
              end
            end

            if instance16 and humanoidRootPart15 then
              pcall(function()
                humanoidRootPart14.CFrame = humanoidRootPart15.CFrame * CFrame.new(0, 0, 2)

                firetouchinterest(rightHand2, humanoidRootPart15, 1)
                firetouchinterest(leftHand2, humanoidRootPart15, 1)
                firetouchinterest(rightHand2, humanoidRootPart15, 0)
                firetouchinterest(leftHand2, humanoidRootPart15, 0)
              end)
            end
          end

          task.wait(0.01)
        end

        local punch4 = localPlayer.Character and localPlayer.Character:FindFirstChild("Punch")

        if punch4 then
          punch4.Parent = localPlayer.Backpack
        end
      end)
    end,
  })

  local name3

  seleccionarObjetivoDropdown = killContenidoSection:Dropdown({
    Title = "Seleccionar objetivo",
    Values = list19,
    Default = "",
    Callback = function(value113)
      for _, value114 in ipairs(players:GetPlayers()) do
        if value114.DisplayName == value113 then
          if not table.find(list18, value114.Name) then
            table.insert(list18, value114.Name)
          end

          name3 = value114.Name
          break
        end
      end
    end,
  })

  players.PlayerAdded:Connect(function(player3)
    if player3 ~= localPlayer then
      v102[player3.Name] = player3.DisplayName
    end
  end)

  players.PlayerRemoving:Connect(function(player4)
    if v102[player4.Name] then
      v102[player4.Name] = nil
    end

    for i10 = #list18, 1, -1 do
      if list18[i10] == player4.Name then
        table.remove(list18, i10)
      end
    end
  end)

  killContenidoSection:Button({
    Title = "Remove Selected Target",
    Callback = function()
      if name3 then
        for index, value115 in ipairs(list18) do
          if value115 == name3 then
            table.remove(list18, index)
            break
          end
        end

        name3 = nil
      end
    end,
  })
end

do
  killContenidoSection:Toggle({
    Title = "Start Kill Target",
    Default = false,
    Callback = function(value116)
      v100 = value116

      task.spawn(function()
        while v100 do
          local character24 = localPlayer.Character
          local humanoid14 = character24 and character24:FindFirstChildOfClass("Humanoid")

          local humanoidRootPart17 = character24
            and character24:FindFirstChild("HumanoidRootPart")

          local rightHand3 = character24 and character24:FindFirstChild("RightHand")
          local leftHand3 = character24 and character24:FindFirstChild("LeftHand")

          if character24 and humanoidRootPart17 and humanoid14 and humanoid14.Health > 0 then
            local punch5 = localPlayer.Backpack:FindFirstChild("Punch")

            if punch5 then
              punch5.Parent = character24
            end

            local punch6 = character24:FindFirstChild("Punch")

            if punch6 then
              if punch6:FindFirstChild("attackTime") then
                punch6.attackTime.Value = 0
              end

              punch6:Activate()
            end

            if rightHand3 and leftHand3 then
              for _, value117 in ipairs(list18) do
                local findFirstChild21 = players:FindFirstChild(value117)

                if findFirstChild21 and findFirstChild21 ~= localPlayer
                  and findFirstChild21.Character then
                  local character25 = findFirstChild21.Character
                  local humanoidRootPart18 = character25:FindFirstChild("HumanoidRootPart")
                  local humanoid15 = character25:FindFirstChildOfClass("Humanoid")

                  if humanoidRootPart18 and humanoid15 and humanoid15.Health > 0 then
                    pcall(function()
                      humanoidRootPart17.CFrame = humanoidRootPart18.CFrame
                        * CFrame.new(0, 0, 2)

                      firetouchinterest(rightHand3, humanoidRootPart18, 1)
                      firetouchinterest(leftHand3, humanoidRootPart18, 1)
                      firetouchinterest(rightHand3, humanoidRootPart18, 0)
                      firetouchinterest(leftHand3, humanoidRootPart18, 0)
                    end)
                  end
                end
              end
            end
          end

          task.wait(0.01)
        end

        local punch7 = localPlayer.Character and localPlayer.Character:FindFirstChild("Punch")

        if punch7 then
          punch7.Parent = localPlayer.Backpack
        end
      end)
    end,
  })

  local name4

  dropdown3 = killContenidoSection:Dropdown({
    Title = "Seleccionar Ver objetivo",
    Values = list20,
    Default = "",
    Callback = function(value118)
      for _, value119 in ipairs(players:GetPlayers()) do
        if value119.DisplayName == value118 then
          name4 = value119.Name
          break
        end
      end
    end,
  })

  killContenidoSection:Toggle({
    Title = "Ver jugador",
    Default = false,
    Callback = function(value120)
      v101 = value120

      if not v101 then
        workspace.CurrentCamera.CameraSubject = localPlayer.Character
            and localPlayer.Character:FindFirstChildOfClass("Humanoid")
          or localPlayer

        return
      end

      task.spawn(function()
        while v101 do
          local findFirstChild22 = players:FindFirstChild(name4)

          if findFirstChild22 and findFirstChild22 ~= localPlayer then
            local humanoid16 = findFirstChild22.Character
              and findFirstChild22.Character:FindFirstChildOfClass("Humanoid")

            if humanoid16 then
              workspace.CurrentCamera.CameraSubject = humanoid16
            end
          end

          task.wait(0.1)
        end
      end)
    end,
  })
end

christianPrivWindow:Tab({ Title = "Emotes", Icon = "smile" }):Section({
  Title = "Emotes",
  Icon = "sparkles",
}):Button({
  Title = "Menú Emotes",
  Callback = function()
    pcall(function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/rb0644162-cmd/Private-Chris/refs/heads/main/emotes"))()

      dist:Notify({
        Title = "Menú de Emotes",
        Content = "¡Abierto correctamente!",
        Duration = 3,
      })
    end)
  end,
})

local extrasTab = christianPrivWindow:Tab({ Title = "Extras", Icon = "settings" })
local section6 = extrasTab:Section({ Title = "Misc y Utilidades", Icon = "wrench" })

do
  section6:Toggle({
    Title = "Mostrar Barra de Vida",
    Default = true,
    Callback = function(value121)
      getgenv().ShowHealthBars = value121

      dist:Notify({
        Title = "Barra de Vida",
        Content = value121 and "Mostrando barras de vida" or "Barras de vida ocultas",
        Duration = 3,
      })
    end,
  })

end
