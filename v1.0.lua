--[[ Protected by Lua Guard ]]

( function (...) local Players = game:GetService("\080\108\097\121\101\114\115") local Lighting = game:GetService("\076\105\103\104\116\105\110\103") local TweenService = game:GetService("\084\119\101\101\110\083\101\114\118\105\099\101") local _lIIlIlIIII = Players.LocalPlayer local _llIIIlllIl = _lIIlIlIIII:WaitForChild("\080\108\097\121\101\114\071\117\105") local _IIIIllIlII = { PlatformSize = Vector3.new(0x1E, 0x1, 0x1E), PlatformHeight = 0x12C, PlatformImage = "\114\098\120\097\115\115\101\116\105\100\058\047\047\049\048\055\053\053\053\048\048\049\052\048\052\050\050\057", HoverHeight = 0x3, DipDown = false, StayTime = 0.15, FarmDelay = 0x1, MaxAttempts = 0x3, SkipSeconds = 0x2, } local _llIIlIIIIl = workspace:FindFirstChild("\069\102\102\101\099\116\115") or workspace:FindFirstChild("\084\105\099\107\101\116\115") or workspace local _lIlIlIlIll, alive, collected = false, true, 0x0 local _IIllIlIIIl, platform, platformCenter, platformStandCFrame, groundCFrame local _IllIIlIIll = {} local _IlllIlllIl = setmetatable({}, { __mode = "\107" }) local _llIlIlIlIl = setmetatable({}, { __mode = "\107" }) local _IlIIIIllll = {} local function _lIlIllIlII() local _lIlllllIlI = _lIIlIlIIII.Character local _IIIlIIlllI = _lIlllllIlI and _lIlllllIlI:FindFirstChildOfClass("\072\117\109\097\110\111\105\100") local _llllIlllll = _lIlllllIlI and _lIlllllIlI:FindFirstChild("\072\117\109\097\110\111\105\100\082\111\111\116\080\097\114\116") if _IIIlIIlllI and _IIIlIIlllI.Health > 0x0 and _llllIlllll then return _llllIlllll end
 end
 local function _IIllIlIIlI(visual) for _, child in ipairs(visual:GetChildren()) do if child:IsA("\077\111\100\101\108") and child.Name ~= "\065\110\105\109\097\116\105\111\110\067\111\110\116\114\111\108\108\101\114" and child.Name ~= "\077\065\083\095\102\105\108\101\115" then local _llIlIlIllI = string.lower(child.Name) if _llIlIlIllI ~= "\116\105\099\107\101\116" and not string.find(_llIlIlIllI, "\116\105\099\107\101\116", 0x1, true) then return child.Name end
 end
 end
 end
 local function _lIlllIIlll(obj) if obj.Name ~= "\086\105\115\117\097\108" then return false end
 local _lllIIlIIll = obj while _lllIIlIIll and _lllIIlIIll ~= workspace do if string.find(string.lower(_lllIIlIIll.Name), "\112\097\100", 0x1, true) then return false end
 _lllIIlIIll = _lllIIlIIll.Parent end
 if not _IIllIlIIlI(obj) then return false end
 local _IIllIIlIlI = obj:IsA("\066\097\115\101\080\097\114\116") and obj or obj:FindFirstChildWhichIsA("\066\097\115\101\080\097\114\116", true) return _IIllIIlIlI ~= nil and _IIllIIlIlI.Position.Y >= -0x7D0 and not (_IIllIIlIlI.Position.X == 0x0 and _IIllIIlIlI.Position.Z == 0x0) end
 local function _IIlIIlIIIl(obj) return obj:IsA("\066\097\115\101\080\097\114\116") and obj or obj:FindFirstChildWhichIsA("\066\097\115\101\080\097\114\116", true) end
 local function _IllIIIlIIl(obj) if not _lIlllIIlll(obj) or _IlIIIIllll[obj] then return end
 local _llIlIIllII = Instance.new("\072\105\103\104\108\105\103\104\116") _llIlIIllII.Name = "\075\065\073\095\084\105\099\107\101\116\069\083\080" _llIlIIllII.Adornee = obj _llIlIIllII.FillColor = Color3.fromRGB(0x0, 0xFF, 0x64) _llIlIIllII.OutlineColor = Color3.fromRGB(0x0, 0xAA, 0xFF) _llIlIIllII.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop _llIlIIllII.Parent = _llIIIlllIl _IlIIIIllll[obj] = _llIlIIllII end
 local function _lllIllIlIl(obj) if _IlIIIIllll[obj] then _IlIIIIllll[obj]:Destroy(); _IlIIIIllll[obj] = nil end
 end
 local function _IIIlIlIIIl(obj) if _lIlllIIlll(obj) then _IllIIlIIll[obj] = true; _IllIIIlIIl(obj) end
 end
 for _, obj in ipairs(_llIIlIIIIl:GetDescendants()) do _IIIlIlIIIl(obj) end
 _llIIlIIIIl.DescendantAdded:Connect( function (obj) task.wait(0.2) if alive then _IIIlIlIIIl(obj) end
 end
 ) _llIIlIIIIl.DescendantRemoving:Connect( function (obj) if _IllIIlIIll[obj] then _IllIIlIIll[obj] = nil _lllIllIlIl(obj) if obj == _IIllIlIIIl then collected += 0x1 _IIllIlIIIl = nil end
 end
 end
 ) local function _lllIIlllll() if platform and platform.Parent then return end
 if not platformCenter then return end
 platform = Instance.new("\080\097\114\116") platform.Name = "\075\065\073\095\084\105\099\107\101\116\070\097\114\109\080\108\097\116\102\111\114\109" platform.Anchored = true platform.CanCollide = true platform.Size = _IIIIllIlII.PlatformSize platform.Position = platformCenter platform.Material = Enum.Material.SmoothPlastic platform.Color = Color3.fromRGB(0x23, 0x23, 0x2D) platform.Parent = workspace if _IIIIllIlII.PlatformImage ~= "" then local _IlIIIIIIll = Instance.new("\068\101\099\097\108") _IlIIIIIIll.Texture = _IIIIllIlII.PlatformImage _IlIIIIIIll.Face = Enum.NormalId.Top _IlIIIIIIll.Parent = platform end
 end
 local function _llIlIllIlI(_llllIlllll) groundCFrame = _llllIlllll.CFrame platformCenter = _llllIlllll.Position + Vector3.new(0x0, _IIIIllIlII.PlatformHeight, 0x0) platformStandCFrame = CFrame.new(platformCenter + Vector3.new(0x0, _IIIIllIlII.PlatformSize.Y / 0x2 + 0x3, 0x0)) _lllIIlllll() end
 local function _lIllllIlll(_llllIlllll) if not platformStandCFrame then return end
 _lllIIlllll() _llllIlllll.CFrame = platformStandCFrame _llllIlllll.AssemblyLinearVelocity = Vector3.zero end
 local function _llIlIlIIll() if platform then platform:Destroy(); platform = nil end
 platformCenter, platformStandCFrame = nil, nil end
 local function _llIIIllllI(_llllIlllll, respectSkip) local _IIIIllllIl, nearestObj, minDist = nil, nil, math.huge local _IllIlllllI = os.clock() for obj in pairs(_IllIIlIIll) do if obj.Parent and _lIlllIIlll(obj) and ( not respectSkip or (_IlllIlllIl[obj] or 0x0) <= _IllIlllllI) then local _IIllIIlIlI = _IIlIIlIIIl(obj) if _IIllIIlIlI then local _IlllllIlII = (_llllIlllll.Position - _IIllIIlIlI.Position).Magnitude if _IlllllIlII < minDist then _IIIIllllIl, nearestObj, minDist = _IIllIIlIlI, obj, _IlllllIlII end
 end
 end
 end
 return _IIIIllllIl, nearestObj, minDist end
 local function _IllIlllIIl(_llllIlllll, _IIllIIlIlI) local _IIIIIIlIII = _IIllIIlIlI.CFrame local _IlIIIIllll = _IIIIIIlIII + Vector3.new(0x0, _IIIIllIlII.HoverHeight, 0x0) _llllIlllll.CFrame = _IlIIIIllll _llllIlllll.AssemblyLinearVelocity = Vector3.zero if _IIIIllIlII.DipDown then task.wait(0.05) if not _llllIlllll.Parent then return end
 _llllIlllll.CFrame = _IIIIIIlIII _llllIlllll.AssemblyLinearVelocity = Vector3.zero task.wait(0.05) if not _llllIlllll.Parent then return end
 _llllIlllll.CFrame = _IlIIIIllll _llllIlllll.AssemblyLinearVelocity = Vector3.zero end
 end
 local _lllllIIllI = Instance.new("\083\099\114\101\101\110\071\117\105") _lllllIIllI.Name = "\075\065\073\095\069\086\065\068\069\095\085\073" _lllllIIllI.ResetOnSpawn = false _lllllIIllI.Parent = _llIIIlllIl local UserInputService = game:GetService("\085\115\101\114\073\110\112\117\116\083\101\114\118\105\099\101") local _lIIllIllIl = Instance.new("\070\114\097\109\101") _lIIllIllIl.Name = "\077\097\105\110" _lIIllIllIl.Size = UDim2.fromOffset(0x140, 0x118) _lIIllIllIl.Position = UDim2.new(0.5, -0xA0, 0.5, -0x8C) _lIIllIllIl.BackgroundColor3 = Color3.fromRGB(0x19, 0x19, 0x20) _lIIllIllIl.Visible = false _lIIllIllIl.Parent = _lllllIIllI Instance.new("\085\073\067\111\114\110\101\114", _lIIllIllIl).CornerRadius = UDim.new(0x0, 0xA) local _lllIlIIIIl = Instance.new("\073\109\097\103\101\076\097\098\101\108") _lllIlIIIIl.Name = "\073\099\111\110" _lllIlIIIIl.Image = "\114\098\120\097\115\115\101\116\105\100\058\047\047\049\051\052\051\050\050\051\055\054\048\054\056\053\050\048" _lllIlIIIIl.Size = UDim2.fromOffset(0x40, 0x40) _lllIlIIIIl.Position = UDim2.new(0.5, -0x20, 0.5, -0x20) _lllIlIIIIl.BackgroundTransparency = 0x1 _lllIlIIIIl.ScaleType = Enum.ScaleType.Fit _lllIlIIIIl.Parent = _lllllIIllI local _IIIlIIllIl = Instance.new("\085\073\067\111\114\110\101\114") _IIIlIIllIl.CornerRadius = UDim.new(0x1, 0x0) _IIIlIIllIl.Parent = _lllIlIIIIl local _IlllIIllII = false local _IlIIIIllIl = nil local _llIIIllIIl = nil local _lIIIIIlllI = nil local _IlIIllllII = 0x0 _lllIlIIIIl.InputBegan:Connect( function (input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then _IlllIIllII = true _llIIIllIIl = input.Position _lIIIIIlllI = _lllIlIIIIl.Position _IlIIllllII = 0x0 input.Changed:Connect( function () if input.UserInputState == Enum.UserInputState.End then _IlllIIllII = false end
 end
 ) end
 end
 ) _lllIlIIIIl.InputChanged:Connect( function (input) if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then _IlIIIIllIl = input end
 end
 ) UserInputService.InputChanged:Connect( function (input) if input == _IlIIIIllIl and _IlllIIllII then local _IIllIllIIl = input.Position - _llIIIllIIl _IlIIllllII = _IlIIllllII + _IIllIllIIl.Magnitude _lllIlIIIIl.Position = UDim2.new( _lIIIIIlllI.X.Scale, _lIIIIIlllI.X.Offset + _IIllIllIIl.X, _lIIIIIlllI.Y.Scale, _lIIIIIlllI.Y.Offset + _IIllIllIIl.Y ) end
 end
 ) _lllIlIIIIl.InputEnded:Connect( function (input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then if _IlIIllllII < 0xA then _lIIllIllIl.Visible = not _lIIllIllIl.Visible end
 end
 end
 ) local _lIlIIlIIIl = Instance.new("\084\101\120\116\076\097\098\101\108") _lIlIIlIIIl.Size = UDim2.new(0x1, -0x32, 0x0, 0x26) _lIlIIlIIIl.Position = UDim2.fromOffset(0xA, 0x2) _lIlIIlIIIl.BackgroundTransparency = 0x1 _lIlIIlIIIl.Text = "\075\065\073\032\069\086\065\068\069\032\086\049\046\048" _lIlIIlIIIl.TextColor3 = Color3.fromRGB(0x0, 0xAA, 0xFF) _lIlIIlIIIl.TextSize = 0x12 _lIlIIlIIIl.Font = Enum.Font.GothamBold _lIlIIlIIIl.TextXAlignment = Enum.TextXAlignment.Left _lIlIIlIIIl.Parent = _lIIllIllIl local _llIlIllIII = Instance.new("\084\101\120\116\066\117\116\116\111\110") _llIlIllIII.Size = UDim2.fromOffset(0x1E, 0x1E) _llIlIllIII.Position = UDim2.new(0x1, -0x24, 0x0, 0x5) _llIlIllIII.Text = "\088" _llIlIllIII.TextColor3 = Color3.new(0x1, 0x1, 0x1) _llIlIllIII.BackgroundColor3 = Color3.fromRGB(0xBE, 0x37, 0x37) _llIlIllIII.Font = Enum.Font.GothamBold _llIlIllIII.Parent = _lIIllIllIl Instance.new("\085\073\067\111\114\110\101\114", _llIlIllIII).CornerRadius = UDim.new(0x0, 0x7) local function _llIIllIIll(label, y) local _lIIIIIlIll = Instance.new("\084\101\120\116\066\117\116\116\111\110") _lIIIIIlIll.Size = UDim2.new(0x1, -0x14, 0x0, 0x28) _lIIIIIlIll.Position = UDim2.fromOffset(0xA, y) _lIIIIIlIll.BackgroundColor3 = Color3.fromRGB(0x37, 0x37, 0x41) _lIIIIIlIll.TextColor3 = Color3.new(0x1, 0x1, 0x1) _lIIIIIlIll.Text = label _lIIIIIlIll.TextSize = 0xF _lIIIIIlIll.Font = Enum.Font.GothamBold _lIIIIIlIll.Parent = _lIIllIllIl Instance.new("\085\073\067\111\114\110\101\114", _lIIIIIlIll).CornerRadius = UDim.new(0x0, 0x8) return _lIIIIIlIll end
 local _IIlllIIlll = _llIIllIIll("\070\080\083\032\066\111\111\115\116\058\032\079\070\070", 0x30) local _IIIllllIII = _llIIllIIll("\084\105\099\107\101\116\032\069\083\080\058\032\079\078", 0x60) local _lllIIIllll = _llIIllIIll("\083\107\121\032\080\108\097\116\102\111\114\109\058\032\079\070\070", 0x90) local _IlIIlIlIll = _llIIllIIll("\065\117\116\111\032\070\097\114\109\058\032\079\070\070", 0xC0) local _IIlIIIIIlI = Instance.new("\084\101\120\116\076\097\098\101\108") _IIlIIIIIlI.Size = UDim2.new(0x1, -0x14, 0x0, 0x1C) _IIlIIIIIlI.Position = UDim2.fromOffset(0xA, 0xF0) _IIlIIIIIlI.BackgroundTransparency = 0x1 _IIlIIIIIlI.Text = "\082\101\097\100\121\032\124\032\067\114\101\100\105\116\058\032\064\116\114\097\119\107\119" _IIlIIIIIlI.TextColor3 = Color3.fromRGB(0xDC, 0xDC, 0xDC) _IIlIIIIIlI.TextSize = 0xC _IIlIIIIIlI.Font = Enum.Font.Gotham _IIlIIIIIlI.Parent = _lIIllIllIl local _llIIIllIll, espEnabled, platformEnabled = false, true, false local _IIIlIlIlIl = { GlobalShadows = Lighting.GlobalShadows, Brightness = Lighting.Brightness, Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient, FogEnd = Lighting.FogEnd, ClockTime = Lighting.ClockTime, ExposureCompensation = Lighting.ExposureCompensation, } local _lllIIIlllI = {} for _, obj in ipairs(Lighting:GetChildren()) do if obj:IsA("\080\111\115\116\069\102\102\101\099\116") then _lllIIIlllI[obj] = obj.Enabled end
 end
 _IIlllIIlll.MouseButton1Click:Connect( function () _llIIIllIll = not _llIIIllIll if _llIIIllIll then Lighting.GlobalShadows = false Lighting.Brightness = 0x2 Lighting.Ambient = Color3.fromRGB(0xFF, 0xFF, 0xFF) Lighting.OutdoorAmbient = Color3.fromRGB(0xFF, 0xFF, 0xFF) Lighting.FogEnd = 0x186A0 Lighting.ClockTime = 0xE Lighting.ExposureCompensation = 0.3 for _, obj in ipairs(Lighting:GetChildren()) do if obj:IsA("\080\111\115\116\069\102\102\101\099\116") then obj.Enabled = false end
 end
 _IIlllIIlll.Text = "\070\080\083\032\066\111\111\115\116\058\032\079\078" _IIlllIIlll.BackgroundColor3 = Color3.fromRGB(0x19, 0x7D, 0x41) else Lighting.GlobalShadows = _IIIlIlIlIl.GlobalShadows Lighting.Brightness = _IIIlIlIlIl.Brightness Lighting.Ambient = _IIIlIlIlIl.Ambient Lighting.OutdoorAmbient = _IIIlIlIlIl.OutdoorAmbient Lighting.FogEnd = _IIIlIlIlIl.FogEnd Lighting.ClockTime = _IIIlIlIlIl.ClockTime Lighting.ExposureCompensation = _IIIlIlIlIl.ExposureCompensation for obj, enabled in pairs(_lllIIIlllI) do if obj.Parent then obj.Enabled = enabled end
 end
 _IIlllIIlll.Text = "\070\080\083\032\066\111\111\115\116\058\032\079\070\070" _IIlllIIlll.BackgroundColor3 = Color3.fromRGB(0x37, 0x37, 0x41) end
 end
 ) _IIIllllIII.MouseButton1Click:Connect( function () espEnabled = not espEnabled if espEnabled then for obj in pairs(_IllIIlIIll) do _IllIIIlIIl(obj) end
 _IIIllllIII.Text = "\084\105\099\107\101\116\032\069\083\080\058\032\079\078" else for obj in pairs(_IlIIIIllll) do _lllIllIlIl(obj) end
 _IIIllllIII.Text = "\084\105\099\107\101\116\032\069\083\080\058\032\079\070\070" end
 end
 ) local function _lllIIIIIIl(state) platformEnabled = state if state then local _llllIlllll = _lIlIllIlII() if not _llllIlllll then platformEnabled = false; return end
 if not platformCenter then _llIlIllIlI(_llllIlllll) end
 _lllIIlllll() _lIllllIlll(_llllIlllll) _lllIIIllll.Text = "\083\107\121\032\080\108\097\116\102\111\114\109\058\032\079\078" _lllIIIllll.BackgroundColor3 = Color3.fromRGB(0x19, 0x7D, 0x41) else _llIlIlIIll() _lllIIIllll.Text = "\083\107\121\032\080\108\097\116\102\111\114\109\058\032\079\070\070" _lllIIIllll.BackgroundColor3 = Color3.fromRGB(0x37, 0x37, 0x41) end
 end
 _lllIIIllll.MouseButton1Click:Connect( function () _lllIIIIIIl( not platformEnabled) end
 ) local function _lIllIIIllI(state) if state == _lIlIlIlIll then return end
 if state then local _llllIlllll = _lIlIllIlII() if not _llllIlllll then _IIlIIIIIlI.Text = "\067\104\097\114\097\099\116\101\114\032\110\111\116\032\114\101\097\100\121"; return end
 if not platformCenter then _llIlIllIlI(_llllIlllll) end
 _lllIIlllll() _lIlIlIlIll = true platformEnabled = true _lIllllIlll(_llllIlllll) _lllIIIllll.Text = "\083\107\121\032\080\108\097\116\102\111\114\109\058\032\079\078" _lllIIIllll.BackgroundColor3 = Color3.fromRGB(0x19, 0x7D, 0x41) _IlIIlIlIll.Text = "\065\117\116\111\032\070\097\114\109\058\032\079\078" _IlIIlIlIll.BackgroundColor3 = Color3.fromRGB(0x19, 0x7D, 0x41) else _lIlIlIlIll = false local _llllIlllll = _lIlIllIlII() if _llllIlllll and groundCFrame then _llllIlllll.CFrame = groundCFrame; _llllIlllll.AssemblyLinearVelocity = Vector3.zero end
 _llIlIlIIll() platformEnabled = false _lllIIIllll.Text = "\083\107\121\032\080\108\097\116\102\111\114\109\058\032\079\070\070" _lllIIIllll.BackgroundColor3 = Color3.fromRGB(0x37, 0x37, 0x41) _IlIIlIlIll.Text = "\065\117\116\111\032\070\097\114\109\058\032\079\070\070" _IlIIlIlIll.BackgroundColor3 = Color3.fromRGB(0x37, 0x37, 0x41) end
 end
 _IlIIlIlIll.MouseButton1Click:Connect( function () _lIllIIIllI( not _lIlIlIlIll) end
 ) _llIlIllIII.MouseButton1Click:Connect( function () _lIIllIllIl.Visible = false end
 ) local function _IIIllIIlIl() local _llllIlllll = _lIlIllIlII() if not _llllIlllll then return end
 _lllIIlllll() local _IIllIIlIlI, obj = _llIIIllllI(_llllIlllll, true) if not _IIllIIlIlI then if platformStandCFrame and (_llllIlllll.Position - platformStandCFrame.Position).Magnitude > 0x14 then _lIllllIlll(_llllIlllll) end
 return end
 _llIlIlIlIl[obj] = (_llIlIlIlIl[obj] or 0x0) + 0x1 if _llIlIlIlIl[obj] > _IIIIllIlII.MaxAttempts then _IlllIlllIl[obj] = os.clock() + _IIIIllIlII.SkipSeconds _llIlIlIlIl[obj] = nil return end
 _IIllIlIIIl = obj _IllIlllIIl(_llllIlllll, _IIllIIlIlI) task.wait(_IIIIllIlII.StayTime) local _lIIIlIlIll = _lIlIllIlII() if _lIIIlIlIll and _lIlIlIlIll then _lIllllIlll(_lIIIlIlIll) end
 end
 task.spawn( function () while alive and _lllllIIllI.Parent do if _lIlIlIlIll then local _IIIlIlIIlI, err = pcall(_IIIllIIlIl) if not _IIIlIlIIlI then warn("\075\065\073\032\065\117\116\111\032\070\097\114\109\032\101\114\114\111\114\058\032" .. tostring(err)) end
 _IlIIlIlIll.Text = "\065\117\116\111\032\070\097\114\109\058\032\079\078" end
 task.wait(_IIIIllIlII.FarmDelay) end
 end
 ) _lIIlIlIIII.CharacterAdded:Connect( function () task.wait(0x1) if _lIlIlIlIll then local _llllIlllll = _lIlIllIlII() if _llllIlllll then _lIllllIlll(_llllIlllll) end
 end
 end
 ) _lllllIIllI.Destroying:Connect( function () alive = false _lIlIlIlIll = false _llIlIlIIll() for obj in pairs(_IlIIIIllll) do _lllIllIlIl(obj) end
 end
 ) print("\075\065\073\032\069\086\065\068\069\032\086\049\046\048\032\108\111\097\100\101\100") end
 )(...)