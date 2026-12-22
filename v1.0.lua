--[[ Protected by Lua Guard ]]

( function (...) local Players = game:GetService("\080\108\097\121\101\114\115") local Lighting = game:GetService("\076\105\103\104\116\105\110\103") local TweenService = game:GetService("\084\119\101\101\110\083\101\114\118\105\099\101") local _IlIlIIIlIl = Players.LocalPlayer local _IIIllIlIlI = _IlIlIIIlIl:WaitForChild("\080\108\097\121\101\114\071\117\105") local _IllIlIlIlI = { PlatformSize = Vector3.new(0x1E, 0x1, 0x1E), PlatformHeight = 0x12C, PlatformImage = "\114\098\120\097\115\115\101\116\105\100\058\047\047\049\048\055\053\053\053\048\048\049\052\048\052\050\050\057", HoverHeight = 0x3, DipDown = false, StayTime = 0.15, FarmDelay = 0x2, MaxAttempts = 0x3, SkipSeconds = 0x2, } local _IlIIIIllIl = workspace:FindFirstChild("\069\102\102\101\099\116\115") or workspace:FindFirstChild("\084\105\099\107\101\116\115") or workspace local _llIlIIlllI, alive, collected = false, true, 0x0 local _IllllIllll, platform, platformCenter, platformStandCFrame, groundCFrame local _IIlIllIIll = {} local _lllIIIllIl = setmetatable({}, { __mode = "\107" }) local _lIIIIIlllI = setmetatable({}, { __mode = "\107" }) local _llIIllllII = {} local function _lIIIIIIlIl() local _IIIIIlIIll = _IlIlIIIlIl.Character local _lIIlllIlll = _IIIIIlIIll and _IIIIIlIIll:FindFirstChildOfClass("\072\117\109\097\110\111\105\100") local _lllIIIlIIl = _IIIIIlIIll and _IIIIIlIIll:FindFirstChild("\072\117\109\097\110\111\105\100\082\111\111\116\080\097\114\116") if _lIIlllIlll and _lIIlllIlll.Health > 0x0 and _lllIIIlIIl then return _lllIIIlIIl end
 end
 local function _lIIllIlllI(visual) for _, child in ipairs(visual:GetChildren()) do if child:IsA("\077\111\100\101\108") and child.Name ~= "\065\110\105\109\097\116\105\111\110\067\111\110\116\114\111\108\108\101\114" and child.Name ~= "\077\065\083\095\102\105\108\101\115" then local _lIIIlIIlII = string.lower(child.Name) if _lIIIlIIlII ~= "\116\105\099\107\101\116" and not string.find(_lIIIlIIlII, "\116\105\099\107\101\116", 0x1, true) then return child.Name end
 end
 end
 end
 local function _IllIIlllIl(obj) if obj.Name ~= "\086\105\115\117\097\108" then return false end
 local _IIlIlIIIll = obj while _IIlIlIIIll and _IIlIlIIIll ~= workspace do if string.find(string.lower(_IIlIlIIIll.Name), "\112\097\100", 0x1, true) then return false end
 _IIlIlIIIll = _IIlIlIIIll.Parent end
 if not _lIIllIlllI(obj) then return false end
 local _lllIlIllII = obj:IsA("\066\097\115\101\080\097\114\116") and obj or obj:FindFirstChildWhichIsA("\066\097\115\101\080\097\114\116", true) return _lllIlIllII ~= nil and _lllIlIllII.Position.Y >= -0x7D0 and not (_lllIlIllII.Position.X == 0x0 and _lllIlIllII.Position.Z == 0x0) end
 local function _IIlIllllII(obj) return obj:IsA("\066\097\115\101\080\097\114\116") and obj or obj:FindFirstChildWhichIsA("\066\097\115\101\080\097\114\116", true) end
 local function _llIIIllIIl(obj) if not _IllIIlllIl(obj) or _llIIllllII[obj] then return end
 local _IIIlllIIll = Instance.new("\072\105\103\104\108\105\103\104\116") _IIIlllIIll.Name = "\075\065\073\095\084\105\099\107\101\116\069\083\080" _IIIlllIIll.Adornee = obj _IIIlllIIll.FillColor = Color3.fromRGB(0x0, 0xFF, 0x64) _IIIlllIIll.OutlineColor = Color3.fromRGB(0x0, 0xAA, 0xFF) _IIIlllIIll.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop _IIIlllIIll.Parent = _IIIllIlIlI _llIIllllII[obj] = _IIIlllIIll end
 local function _llllllIIIl(obj) if _llIIllllII[obj] then _llIIllllII[obj]:Destroy(); _llIIllllII[obj] = nil end
 end
 local function _lIllIIlllI(obj) if _IllIIlllIl(obj) then _IIlIllIIll[obj] = true; _llIIIllIIl(obj) end
 end
 for _, obj in ipairs(_IlIIIIllIl:GetDescendants()) do _lIllIIlllI(obj) end
 _IlIIIIllIl.DescendantAdded:Connect( function (obj) task.wait(0.2) if alive then _lIllIIlllI(obj) end
 end
 ) _IlIIIIllIl.DescendantRemoving:Connect( function (obj) if _IIlIllIIll[obj] then _IIlIllIIll[obj] = nil _llllllIIIl(obj) if obj == _IllllIllll then collected += 0x1 _IllllIllll = nil end
 end
 end
 ) local function _IlIlllllIl() if platform and platform.Parent then return end
 if not platformCenter then return end
 platform = Instance.new("\080\097\114\116") platform.Name = "\075\065\073\095\084\105\099\107\101\116\070\097\114\109\080\108\097\116\102\111\114\109" platform.Anchored = true platform.CanCollide = true platform.Size = _IllIlIlIlI.PlatformSize platform.Position = platformCenter platform.Material = Enum.Material.SmoothPlastic platform.Color = Color3.fromRGB(0x23, 0x23, 0x2D) platform.Parent = workspace if _IllIlIlIlI.PlatformImage ~= "" then local _IlIIIllIII = Instance.new("\068\101\099\097\108") _IlIIIllIII.Texture = _IllIlIlIlI.PlatformImage _IlIIIllIII.Face = Enum.NormalId.Top _IlIIIllIII.Parent = platform end
 end
 local function _lllIllIIlI(_lllIIIlIIl) groundCFrame = _lllIIIlIIl.CFrame platformCenter = _lllIIIlIIl.Position + Vector3.new(0x0, _IllIlIlIlI.PlatformHeight, 0x0) platformStandCFrame = CFrame.new(platformCenter + Vector3.new(0x0, _IllIlIlIlI.PlatformSize.Y / 0x2 + 0x3, 0x0)) _IlIlllllIl() end
 local function _IIIllIIIlI(_lllIIIlIIl) if not platformStandCFrame then return end
 _IlIlllllIl() _lllIIIlIIl.CFrame = platformStandCFrame _lllIIIlIIl.AssemblyLinearVelocity = Vector3.zero end
 local function _IllIIIIllI() if platform then platform:Destroy(); platform = nil end
 platformCenter, platformStandCFrame = nil, nil end
 local function _lllllIlIlI(_lllIIIlIIl, respectSkip) local _IIIlllllIl, nearestObj, minDist = nil, nil, math.huge local _IIlIIlIIIl = os.clock() for obj in pairs(_IIlIllIIll) do if obj.Parent and _IllIIlllIl(obj) and ( not respectSkip or (_lllIIIllIl[obj] or 0x0) <= _IIlIIlIIIl) then local _lllIlIllII = _IIlIllllII(obj) if _lllIlIllII then local _IlIIIlIllI = (_lllIIIlIIl.Position - _lllIlIllII.Position).Magnitude if _IlIIIlIllI < minDist then _IIIlllllIl, nearestObj, minDist = _lllIlIllII, obj, _IlIIIlIllI end
 end
 end
 end
 return _IIIlllllIl, nearestObj, minDist end
 local function _IIIIlIlllI(_lllIIIlIIl, _lllIlIllII) local _IIIlIlIlll = _lllIlIllII.CFrame local _llllIIIlII = _IIIlIlIlll + Vector3.new(0x0, _IllIlIlIlI.HoverHeight, 0x0) _lllIIIlIIl.CFrame = _llllIIIlII _lllIIIlIIl.AssemblyLinearVelocity = Vector3.zero if _IllIlIlIlI.DipDown then task.wait(0.05) if not _lllIIIlIIl.Parent then return end
 _lllIIIlIIl.CFrame = _IIIlIlIlll _lllIIIlIIl.AssemblyLinearVelocity = Vector3.zero task.wait(0.05) if not _lllIIIlIIl.Parent then return end
 _lllIIIlIIl.CFrame = _llllIIIlII _lllIIIlIIl.AssemblyLinearVelocity = Vector3.zero end
 end
 local _lIllIIIIII = Instance.new("\083\099\114\101\101\110\071\117\105") _lIllIIIIII.Name = "\075\065\073\095\069\086\065\068\069\095\085\073" _lIllIIIIII.ResetOnSpawn = false _lIllIIIIII.Parent = _IIIllIlIlI local _lIllIlIlII = Instance.new("\073\109\097\103\101\066\117\116\116\111\110") _lIllIlIlII.Name = "\079\112\101\110\073\099\111\110" _lIllIlIlII.Size = UDim2.fromOffset(0x32, 0x32) _lIllIlIlII.Position = UDim2.new(0x0, 0xA, 0.10, -0x19) _lIllIlIlII.Image = "\114\098\120\097\115\115\101\116\105\100\058\047\047\049\048\055\053\053\053\048\048\049\052\048\052\050\050\057" _lIllIlIlII.ScaleType = Enum.ScaleType.Fit _lIllIlIlII.BackgroundColor3 = Color3.fromRGB(0x19, 0x19, 0x1E) _lIllIlIlII.Active = true _lIllIlIlII.Draggable = true _lIllIlIlII.Parent = _lIllIIIIII Instance.new("\085\073\067\111\114\110\101\114", _lIllIlIlII).CornerRadius = UDim.new(0x1, 0x0) local _IIlIllllIl = Instance.new("\085\073\083\116\114\111\107\101", _lIllIlIlII) _IIlIllllIl.Color = Color3.fromRGB(0x0, 0xAA, 0xFF) _IIlIllllIl.Thickness = 0x2 local _IIlIIlllII = Instance.new("\070\114\097\109\101") _IIlIIlllII.Name = "\077\097\105\110\070\114\097\109\101" _IIlIIlllII.Size = UDim2.fromOffset(0x136, 0x11D) _IIlIIlllII.Position = UDim2.new(0.5, -0x9B, 0.5, -0x8E) _IIlIIlllII.BackgroundColor3 = Color3.fromRGB(0x14, 0x14, 0x19) _IIlIIlllII.Visible = false _IIlIIlllII.Active = true _IIlIIlllII.Draggable = true _IIlIIlllII.Parent = _lIllIIIIII Instance.new("\085\073\067\111\114\110\101\114", _IIlIIlllII).CornerRadius = UDim.new(0x0, 0xC) local _llIllIIIIl = Instance.new("\085\073\083\116\114\111\107\101", _IIlIIlllII) _llIllIIIIl.Color = Color3.fromRGB(0x0, 0xAA, 0xFF) _llIllIIIIl.Thickness = 0x2 local _IllIIlIlIl = Instance.new("\084\101\120\116\076\097\098\101\108") _IllIIlIlIl.Size = UDim2.new(0x1, -0x32, 0x0, 0x26) _IllIIlIlIl.Position = UDim2.fromOffset(0xA, 0x2) _IllIIlIlIl.BackgroundTransparency = 0x1 _IllIIlIlIl.Text = "\075\065\073\032\069\086\065\068\069\032\086\049\046\048" _IllIIlIlIl.TextColor3 = Color3.fromRGB(0x0, 0xAA, 0xFF) _IllIIlIlIl.TextSize = 0x12 _IllIIlIlIl.Font = Enum.Font.GothamBold _IllIIlIlIl.TextXAlignment = Enum.TextXAlignment.Left _IllIIlIlIl.Parent = _IIlIIlllII local _lllIIlIIIl = Instance.new("\084\101\120\116\066\117\116\116\111\110") _lllIIlIIIl.Size = UDim2.fromOffset(0x1E, 0x1E) _lllIIlIIIl.Position = UDim2.new(0x1, -0x24, 0x0, 0x5) _lllIIlIIIl.Text = "\088" _lllIIlIIIl.TextColor3 = Color3.new(0x1, 0x1, 0x1) _lllIIlIIIl.BackgroundColor3 = Color3.fromRGB(0xBE, 0x37, 0x37) _lllIIlIIIl.Font = Enum.Font.GothamBold _lllIIlIIIl.Parent = _IIlIIlllII Instance.new("\085\073\067\111\114\110\101\114", _lllIIlIIIl).CornerRadius = UDim.new(0x0, 0x7) local function _llIlIlIllI(label, y) local _lIlIllIllI = Instance.new("\084\101\120\116\066\117\116\116\111\110") _lIlIllIllI.Size = UDim2.new(0x1, -0x14, 0x0, 0x28) _lIlIllIllI.Position = UDim2.fromOffset(0xA, y) _lIlIllIllI.BackgroundColor3 = Color3.fromRGB(0x37, 0x37, 0x41) _lIlIllIllI.TextColor3 = Color3.new(0x1, 0x1, 0x1) _lIlIllIllI.Text = label _lIlIllIllI.TextSize = 0xF _lIlIllIllI.Font = Enum.Font.GothamBold _lIlIllIllI.Parent = _IIlIIlllII Instance.new("\085\073\067\111\114\110\101\114", _lIlIllIllI).CornerRadius = UDim.new(0x0, 0x8) return _lIlIllIllI end
 local _llllIIIIll = _llIlIlIllI("\070\080\083\032\066\111\111\115\116\058\032\079\070\070", 0x30) local _IIIIIIIlII = _llIlIlIllI("\084\105\099\107\101\116\032\069\083\080\058\032\079\078", 0x60) local _IIlIIlIIII = _llIlIlIllI("\083\107\121\032\080\108\097\116\102\111\114\109\058\032\079\070\070", 0x90) local _IIlIllIIII = _llIlIlIllI("\065\117\116\111\032\070\097\114\109\058\032\079\070\070", 0xC0) local _IlIlIIIIIl = Instance.new("\084\101\120\116\076\097\098\101\108") _IlIlIIIIIl.Size = UDim2.new(0x1, -0x14, 0x0, 0x1C) _IlIlIIIIIl.Position = UDim2.fromOffset(0xA, 0xF0) _IlIlIIIIIl.BackgroundTransparency = 0x1 _IlIlIIIIIl.Text = "\082\101\097\100\121\032\124\032\084\105\107\084\111\107\058\032\064\116\114\097\119\107\119" _IlIlIIIIIl.TextColor3 = Color3.fromRGB(0xDC, 0xDC, 0xDC) _IlIlIIIIIl.TextSize = 0xC _IlIlIIIIIl.Font = Enum.Font.Gotham _IlIlIIIIIl.Parent = _IIlIIlllII local _IlIIIlIllI, espEnabled, platformEnabled = false, true, false local _lllIllIlII = { GlobalShadows = Lighting.GlobalShadows, Brightness = Lighting.Brightness, Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient, ClockTime = Lighting.ClockTime, FogEnd = Lighting.FogEnd, FogColor = Lighting.FogColor, } local _IIIIlIIllI = {} for _, obj in ipairs(Lighting:GetChildren()) do if obj:IsA("\080\111\115\116\069\102\102\101\099\116") then _IIIIlIIllI[obj] = obj.Enabled end
 end
 _llllIIIIll.MouseButton1Click:Connect( function () _IlIIIlIllI = not _IlIIIlIllI if _IlIIIlIllI then Lighting.GlobalShadows = false Lighting.Brightness = 0x2 Lighting.Ambient = Color3.new(0x1, 0x1, 0x1) Lighting.OutdoorAmbient = Color3.new(0x1, 0x1, 0x1) Lighting.ClockTime = 0xE Lighting.FogEnd = 0x186A0 Lighting.FogColor = Color3.new(0x1, 0x1, 0x1) for _, obj in ipairs(Lighting:GetChildren()) do if obj:IsA("\080\111\115\116\069\102\102\101\099\116") then obj.Enabled = false end
 end
 _llllIIIIll.Text = "\070\080\083\032\066\111\111\115\116\058\032\079\078" _llllIIIIll.BackgroundColor3 = Color3.fromRGB(0x19, 0x7D, 0x41) else Lighting.GlobalShadows = _lllIllIlII.GlobalShadows Lighting.Brightness = _lllIllIlII.Brightness Lighting.Ambient = _lllIllIlII.Ambient Lighting.OutdoorAmbient = _lllIllIlII.OutdoorAmbient Lighting.ClockTime = _lllIllIlII.ClockTime Lighting.FogEnd = _lllIllIlII.FogEnd Lighting.FogColor = _lllIllIlII.FogColor for obj, enabled in pairs(_IIIIlIIllI) do if obj.Parent then obj.Enabled = enabled end
 end
 _llllIIIIll.Text = "\070\080\083\032\066\111\111\115\116\058\032\079\070\070" _llllIIIIll.BackgroundColor3 = Color3.fromRGB(0x37, 0x37, 0x41) end
 end
 ) _IIIIIIIlII.MouseButton1Click:Connect( function () espEnabled = not espEnabled if espEnabled then for obj in pairs(_IIlIllIIll) do _llIIIllIIl(obj) end
 _IIIIIIIlII.Text = "\084\105\099\107\101\116\032\069\083\080\058\032\079\078" else for obj in pairs(_llIIllllII) do _llllllIIIl(obj) end
 _IIIIIIIlII.Text = "\084\105\099\107\101\116\032\069\083\080\058\032\079\070\070" end
 end
 ) local function _IlIlIIIlll(state) platformEnabled = state if state then local _lllIIIlIIl = _lIIIIIIlIl() if not _lllIIIlIIl then platformEnabled = false; return end
 if not platformCenter then _lllIllIIlI(_lllIIIlIIl) end
 _IlIlllllIl() _IIIllIIIlI(_lllIIIlIIl) _IIlIIlIIII.Text = "\083\107\121\032\080\108\097\116\102\111\114\109\058\032\079\078" _IIlIIlIIII.BackgroundColor3 = Color3.fromRGB(0x19, 0x7D, 0x41) else _IllIIIIllI() _IIlIIlIIII.Text = "\083\107\121\032\080\108\097\116\102\111\114\109\058\032\079\070\070" _IIlIIlIIII.BackgroundColor3 = Color3.fromRGB(0x37, 0x37, 0x41) end
 end
 _IIlIIlIIII.MouseButton1Click:Connect( function () _IlIlIIIlll( not platformEnabled) end
 ) local function _lIlllIlIIl(state) if state == _llIlIIlllI then return end
 if state then local _lllIIIlIIl = _lIIIIIIlIl() if not _lllIIIlIIl then _IlIlIIIIIl.Text = "\067\104\097\114\097\099\116\101\114\032\110\111\116\032\114\101\097\100\121"; return end
 if not platformCenter then _lllIllIIlI(_lllIIIlIIl) end
 _IlIlllllIl() _llIlIIlllI = true platformEnabled = true _IIIllIIIlI(_lllIIIlIIl) _IIlIIlIIII.Text = "\083\107\121\032\080\108\097\116\102\111\114\109\058\032\079\078" _IIlIIlIIII.BackgroundColor3 = Color3.fromRGB(0x19, 0x7D, 0x41) _IIlIllIIII.Text = "\065\117\116\111\032\070\097\114\109\058\032\079\078" _IIlIllIIII.BackgroundColor3 = Color3.fromRGB(0x19, 0x7D, 0x41) else _llIlIIlllI = false local _lllIIIlIIl = _lIIIIIIlIl() if _lllIIIlIIl and groundCFrame then _lllIIIlIIl.CFrame = groundCFrame; _lllIIIlIIl.AssemblyLinearVelocity = Vector3.zero end
 _IllIIIIllI() platformEnabled = false _IIlIIlIIII.Text = "\083\107\121\032\080\108\097\116\102\111\114\109\058\032\079\070\070" _IIlIIlIIII.BackgroundColor3 = Color3.fromRGB(0x37, 0x37, 0x41) _IIlIllIIII.Text = "\065\117\116\111\032\070\097\114\109\058\032\079\070\070" _IIlIllIIII.BackgroundColor3 = Color3.fromRGB(0x37, 0x37, 0x41) end
 end
 _IIlIllIIII.MouseButton1Click:Connect( function () _lIlllIlIIl( not _llIlIIlllI) end
 ) _lIllIlIlII.MouseButton1Click:Connect( function () _IIlIIlllII.Visible = not _IIlIIlllII.Visible end
 ) _lllIIlIIIl.MouseButton1Click:Connect( function () _IIlIIlllII.Visible = false end
 ) local function _IIllIIIIIl() local _lllIIIlIIl = _lIIIIIIlIl() if not _lllIIIlIIl then return end
 _IlIlllllIl() local _lllIlIllII, obj = _lllllIlIlI(_lllIIIlIIl, true) if not _lllIlIllII then if platformStandCFrame and (_lllIIIlIIl.Position - platformStandCFrame.Position).Magnitude > 0x14 then _IIIllIIIlI(_lllIIIlIIl) end
 return end
 _lIIIIIlllI[obj] = (_lIIIIIlllI[obj] or 0x0) + 0x1 if _lIIIIIlllI[obj] > _IllIlIlIlI.MaxAttempts then _lllIIIllIl[obj] = os.clock() + _IllIlIlIlI.SkipSeconds _lIIIIIlllI[obj] = nil return end
 _IllllIllll = obj _IIIIlIlllI(_lllIIIlIIl, _lllIlIllII) task.wait(_IllIlIlIlI.StayTime) local _llIllIlIlI = _lIIIIIIlIl() if _llIllIlIlI and _llIlIIlllI then _IIIllIIIlI(_llIllIlIlI) end
 end
 task.spawn( function () while alive and _lIllIIIIII.Parent do if _llIlIIlllI then local _IlIIIIIlIl, err = pcall(_IIllIIIIIl) if not _IlIIIIIlIl then warn("\075\065\073\032\065\117\116\111\032\070\097\114\109\032\101\114\114\111\114\058\032" .. tostring(err)) end
 _IIlIllIIII.Text = "\065\117\116\111\032\070\097\114\109\058\032\079\078" end
 task.wait(_IllIlIlIlI.FarmDelay) end
 end
 ) _IlIlIIIlIl.CharacterAdded:Connect( function () task.wait(0x1) if _llIlIIlllI then local _lllIIIlIIl = _lIIIIIIlIl() if _lllIIIlIIl then _IIIllIIIlI(_lllIIIlIIl) end
 end
 end
 ) _lIllIIIIII.Destroying:Connect( function () alive = false _llIlIIlllI = false _IllIIIIllI() for obj in pairs(_llIIllllII) do _llllllIIIl(obj) end
 end
 ) print("\075\065\073\032\069\086\065\068\069\032\086\049\046\048\032\108\111\097\100\101\100") end
 )(...)