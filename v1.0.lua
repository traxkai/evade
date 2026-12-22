--[[ Protected by Kai Guard ]]

( function (...) local Players = game:GetService("\080\108\097\121\101\114\115") local Lighting = game:GetService("\076\105\103\104\116\105\110\103") local TweenService = game:GetService("\084\119\101\101\110\083\101\114\118\105\099\101") local _lllIlIlIlI = Players.LocalPlayer local _llIlIllIII = _lllIlIlIlI:WaitForChild("\080\108\097\121\101\114\071\117\105") local _llIlIlIIlI = { PlatformSize = Vector3.new(0x1E, 0x1, 0x1E), PlatformHeight = 0x12C, PlatformImage = "\114\098\120\097\115\115\101\116\105\100\058\047\047\049\048\055\053\053\053\048\048\049\052\048\052\050\050\057", HoverHeight = 0x3, DipDown = false, StayTime = 0x1, FarmDelay = 0x2, MaxAttempts = 0x3, SkipSeconds = 0x2, } local _llIllIlIlI = workspace:FindFirstChild("\069\102\102\101\099\116\115") or workspace:FindFirstChild("\084\105\099\107\101\116\115") or workspace local _llIllllIII, alive, collected = false, true, 0x0 local _lIllIIlIlI, platform, platformCenter, platformStandCFrame, groundCFrame local _IIIIIllIlI = {} local _llllllIIll = setmetatable({}, { __mode = "\107" }) local _IlllllIlIl = setmetatable({}, { __mode = "\107" }) local _lIIIllllII = {} local function _llllIIllIl() local _lIlIlIIlll = _lllIlIlIlI.Character local _lIlIIllllI = _lIlIlIIlll and _lIlIlIIlll:FindFirstChildOfClass("\072\117\109\097\110\111\105\100") local _lIIlIIIIlI = _lIlIlIIlll and _lIlIlIIlll:FindFirstChild("\072\117\109\097\110\111\105\100\082\111\111\116\080\097\114\116") if _lIlIIllllI and _lIlIIllllI.Health > 0x0 and _lIIlIIIIlI then return _lIIlIIIIlI end
 end
 local function _lIllIlllll(visual) for _, child in ipairs(visual:GetChildren()) do if child:IsA("\077\111\100\101\108") and child.Name ~= "\065\110\105\109\097\116\105\111\110\067\111\110\116\114\111\108\108\101\114" and child.Name ~= "\077\065\083\095\102\105\108\101\115" then local _IlllllIIIl = string.lower(child.Name) if _IlllllIIIl ~= "\116\105\099\107\101\116" and not string.find(_IlllllIIIl, "\116\105\099\107\101\116", 0x1, true) then return child.Name end
 end
 end
 end
 local function _lIlIlllIll(obj) if obj.Name ~= "\086\105\115\117\097\108" then return false end
 local _lllIlIlIII = obj while _lllIlIlIII and _lllIlIlIII ~= workspace do if string.find(string.lower(_lllIlIlIII.Name), "\112\097\100", 0x1, true) then return false end
 _lllIlIlIII = _lllIlIlIII.Parent end
 if not _lIllIlllll(obj) then return false end
 local _IIllIIIIll = obj:IsA("\066\097\115\101\080\097\114\116") and obj or obj:FindFirstChildWhichIsA("\066\097\115\101\080\097\114\116", true) return _IIllIIIIll ~= nil and _IIllIIIIll.Position.Y >= -0x7D0 and not (_IIllIIIIll.Position.X == 0x0 and _IIllIIIIll.Position.Z == 0x0) end
 local function _IlllIIIIll(obj) return obj:IsA("\066\097\115\101\080\097\114\116") and obj or obj:FindFirstChildWhichIsA("\066\097\115\101\080\097\114\116", true) end
 local function _lIIIIIIIII(obj) if not _lIlIlllIll(obj) or _lIIIllllII[obj] then return end
 local _IlIIlIIlII = Instance.new("\072\105\103\104\108\105\103\104\116") _IlIIlIIlII.Name = "\075\065\073\095\084\105\099\107\101\116\069\083\080" _IlIIlIIlII.Adornee = obj _IlIIlIIlII.FillColor = Color3.fromRGB(0x0, 0xFF, 0x64) _IlIIlIIlII.OutlineColor = Color3.fromRGB(0x0, 0xAA, 0xFF) _IlIIlIIlII.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop _IlIIlIIlII.Parent = _llIlIllIII _lIIIllllII[obj] = _IlIIlIIlII end
 local function _llIIIIlIIl(obj) if _lIIIllllII[obj] then _lIIIllllII[obj]:Destroy(); _lIIIllllII[obj] = nil end
 end
 local function _lllIIIIIIl(obj) if _lIlIlllIll(obj) then _IIIIIllIlI[obj] = true; _lIIIIIIIII(obj) end
 end
 for _, obj in ipairs(_llIllIlIlI:GetDescendants()) do _lllIIIIIIl(obj) end
 _llIllIlIlI.DescendantAdded:Connect( function (obj) task.wait(0.2) if alive then _lllIIIIIIl(obj) end
 end
 ) _llIllIlIlI.DescendantRemoving:Connect( function (obj) if _IIIIIllIlI[obj] then _IIIIIllIlI[obj] = nil _llIIIIlIIl(obj) if obj == _lIllIIlIlI then collected += 0x1 _lIllIIlIlI = nil end
 end
 end
 ) local function _llIlIIllll() if platform and platform.Parent then return end
 if not platformCenter then return end
 platform = Instance.new("\080\097\114\116") platform.Name = "\075\065\073\095\084\105\099\107\101\116\070\097\114\109\080\108\097\116\102\111\114\109" platform.Anchored = true platform.CanCollide = true platform.Size = _llIlIlIIlI.PlatformSize platform.Position = platformCenter platform.Material = Enum.Material.SmoothPlastic platform.Color = Color3.fromRGB(0x23, 0x23, 0x2D) platform.Parent = workspace if _llIlIlIIlI.PlatformImage ~= "" then local _IlllIIIlIl = Instance.new("\068\101\099\097\108") _IlllIIIlIl.Texture = _llIlIlIIlI.PlatformImage _IlllIIIlIl.Face = Enum.NormalId.Top _IlllIIIlIl.Parent = platform end
 end
 local function _IIlIIIIIlI(_lIIlIIIIlI) groundCFrame = _lIIlIIIIlI.CFrame platformCenter = _lIIlIIIIlI.Position + Vector3.new(0x0, _llIlIlIIlI.PlatformHeight, 0x0) platformStandCFrame = CFrame.new(platformCenter + Vector3.new(0x0, _llIlIlIIlI.PlatformSize.Y / 0x2 + 0x3, 0x0)) _llIlIIllll() end
 local function _IlIIIIIIII(_lIIlIIIIlI) if not platformStandCFrame then return end
 _llIlIIllll() _lIIlIIIIlI.CFrame = platformStandCFrame _lIIlIIIIlI.AssemblyLinearVelocity = Vector3.zero end
 local function _IlIllllIII() if platform then platform:Destroy(); platform = nil end
 platformCenter, platformStandCFrame = nil, nil end
 local function _lIIllIllll(_lIIlIIIIlI, respectSkip) local _lllllIIlll, nearestObj, minDist = nil, nil, math.huge local _IIlllIIllI = os.clock() for obj in pairs(_IIIIIllIlI) do if obj.Parent and _lIlIlllIll(obj) and ( not respectSkip or (_llllllIIll[obj] or 0x0) <= _IIlllIIllI) then local _IIllIIIIll = _IlllIIIIll(obj) if _IIllIIIIll then local _IlllIlIIII = (_lIIlIIIIlI.Position - _IIllIIIIll.Position).Magnitude if _IlllIlIIII < minDist then _lllllIIlll, nearestObj, minDist = _IIllIIIIll, obj, _IlllIlIIII end
 end
 end
 end
 return _lllllIIlll, nearestObj, minDist end
 local function _lIIIIlIIlI(_lIIlIIIIlI, _IIllIIIIll) local _IIlIIlIlll = _IIllIIIIll.CFrame local _IllllIIIlI = _IIlIIlIlll + Vector3.new(0x0, _llIlIlIIlI.HoverHeight, 0x0) _lIIlIIIIlI.CFrame = _IllllIIIlI _lIIlIIIIlI.AssemblyLinearVelocity = Vector3.zero if _llIlIlIIlI.DipDown then task.wait(0.05) if not _lIIlIIIIlI.Parent then return end
 _lIIlIIIIlI.CFrame = _IIlIIlIlll _lIIlIIIIlI.AssemblyLinearVelocity = Vector3.zero task.wait(0.05) if not _lIIlIIIIlI.Parent then return end
 _lIIlIIIIlI.CFrame = _IllllIIIlI _lIIlIIIIlI.AssemblyLinearVelocity = Vector3.zero end
 end
 local _lIIIllIlII = Instance.new("\083\099\114\101\101\110\071\117\105") _lIIIllIlII.Name = "\075\065\073\095\069\086\065\068\069\095\085\073" _lIIIllIlII.ResetOnSpawn = false _lIIIllIlII.Parent = _llIlIllIII local _IIIIlIlIII = Instance.new("\073\109\097\103\101\066\117\116\116\111\110") _IIIIlIlIII.Name = "\079\112\101\110\073\099\111\110" _IIIIlIlIII.Size = UDim2.fromOffset(0x32, 0x32) _IIIIlIlIII.Position = UDim2.new(0x0, 0xA, 0.10, -0x19) _IIIIlIlIII.Image = "\114\098\120\097\115\115\101\116\105\100\058\047\047\049\051\055\055\052\050\051\057\048\055\054\056\057\048\049" _IIIIlIlIII.ScaleType = Enum.ScaleType.Fit _IIIIlIlIII.BackgroundColor3 = Color3.fromRGB(0x19, 0x19, 0x1E) _IIIIlIlIII.Active = true _IIIIlIlIII.Draggable = true _IIIIlIlIII.Parent = _lIIIllIlII Instance.new("\085\073\067\111\114\110\101\114", _IIIIlIlIII).CornerRadius = UDim.new(0x1, 0x0) local _IIIIIIllIl = Instance.new("\070\114\097\109\101") _IIIIIIllIl.Name = "\077\097\105\110\070\114\097\109\101" _IIIIIIllIl.Size = UDim2.fromOffset(0x136, 0x14A) _IIIIIIllIl.Position = UDim2.new(0.5, -0x9B, 0.5, -0x8E) _IIIIIIllIl.BackgroundColor3 = Color3.fromRGB(0x14, 0x14, 0x19) _IIIIIIllIl.Visible = false _IIIIIIllIl.Active = true _IIIIIIllIl.Draggable = true _IIIIIIllIl.Parent = _lIIIllIlII Instance.new("\085\073\067\111\114\110\101\114", _IIIIIIllIl).CornerRadius = UDim.new(0x0, 0xC) local _llIlIIlIll = Instance.new("\085\073\083\116\114\111\107\101", _IIIIIIllIl) _llIlIIlIll.Color = Color3.fromRGB(0x0, 0xAA, 0xFF) _llIlIIlIll.Thickness = 0x2 local _IIlIIIIIlI = Instance.new("\084\101\120\116\076\097\098\101\108") _IIlIIIIIlI.Size = UDim2.new(0x1, -0x32, 0x0, 0x26) _IIlIIIIIlI.Position = UDim2.fromOffset(0xA, 0x2) _IIlIIIIIlI.BackgroundTransparency = 0x1 _IIlIIIIIlI.Text = "\075\065\073\032\069\086\065\068\069\032\086\049\046\048" _IIlIIIIIlI.TextColor3 = Color3.fromRGB(0x0, 0xAA, 0xFF) _IIlIIIIIlI.TextSize = 0x12 _IIlIIIIIlI.Font = Enum.Font.GothamBold _IIlIIIIIlI.TextXAlignment = Enum.TextXAlignment.Left _IIlIIIIIlI.Parent = _IIIIIIllIl local _IlllIlIlll = Instance.new("\084\101\120\116\066\117\116\116\111\110") _IlllIlIlll.Size = UDim2.fromOffset(0x1E, 0x1E) _IlllIlIlll.Position = UDim2.new(0x1, -0x24, 0x0, 0x5) _IlllIlIlll.Text = "\088" _IlllIlIlll.TextColor3 = Color3.new(0x1, 0x1, 0x1) _IlllIlIlll.BackgroundColor3 = Color3.fromRGB(0xBE, 0x37, 0x37) _IlllIlIlll.Font = Enum.Font.GothamBold _IlllIlIlll.Parent = _IIIIIIllIl Instance.new("\085\073\067\111\114\110\101\114", _IlllIlIlll).CornerRadius = UDim.new(0x0, 0x7) local function _lIIllIIIII(label, y) local _IlllllIIll = Instance.new("\084\101\120\116\066\117\116\116\111\110") _IlllllIIll.Size = UDim2.new(0x1, -0x14, 0x0, 0x28) _IlllllIIll.Position = UDim2.fromOffset(0xA, y) _IlllllIIll.BackgroundColor3 = Color3.fromRGB(0x37, 0x37, 0x41) _IlllllIIll.TextColor3 = Color3.new(0x1, 0x1, 0x1) _IlllllIIll.Text = label _IlllllIIll.TextSize = 0xF _IlllllIIll.Font = Enum.Font.GothamBold _IlllllIIll.Parent = _IIIIIIllIl Instance.new("\085\073\067\111\114\110\101\114", _IlllllIIll).CornerRadius = UDim.new(0x0, 0x8) return _IlllllIIll end
 local _IllIllllll = _lIIllIIIII("\070\080\083\032\066\111\111\115\116\058\032\079\070\070", 0x30) local _IlIIIlIlII = _lIIllIIIII("\084\105\099\107\101\116\032\069\083\080\058\032\079\078", 0x60) local _IllIllllII = _lIIllIIIII("\065\117\116\111\032\070\097\114\109\058\032\079\070\070", 0x90) local _IIIlIlIlll = _lIIllIIIII("\083\107\121\032\080\108\097\116\102\111\114\109\058\032\079\070\070", 0xC0) local _lIIIIlIllI = _lIIllIIIII("\074\111\105\110\032\068\105\115\099\111\114\100", 0xF0) _lIIIIlIllI.BackgroundColor3 = Color3.fromRGB(0x58, 0x65, 0xF2) local _IlIIIlIIll = Instance.new("\084\101\120\116\076\097\098\101\108") _IlIIIlIIll.Size = UDim2.new(0x1, -0x14, 0x0, 0x1C) _IlIIIlIIll.Position = UDim2.fromOffset(0xA, 0x120) _IlIIIlIIll.BackgroundTransparency = 0x1 _IlIIIlIIll.Text = "\082\101\097\100\121\032\124\032\084\105\107\084\111\107\058\032\064\116\114\097\119\107\119" _IlIIIlIIll.TextColor3 = Color3.fromRGB(0xDC, 0xDC, 0xDC) _IlIIIlIIll.TextSize = 0xC _IlIIIlIIll.Font = Enum.Font.Gotham _IlIIIlIIll.Parent = _IIIIIIllIl local _lIlllIlIII, espEnabled, platformEnabled = false, true, false local _lIllIlllIl = { GlobalShadows = Lighting.GlobalShadows, Brightness = Lighting.Brightness, Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient, ClockTime = Lighting.ClockTime, FogEnd = Lighting.FogEnd, FogColor = Lighting.FogColor, } local _IlllllIIII = {} for _, obj in ipairs(Lighting:GetChildren()) do if obj:IsA("\080\111\115\116\069\102\102\101\099\116") then _IlllllIIII[obj] = obj.Enabled end
 end
 _IllIllllll.MouseButton1Click:Connect( function () _lIlllIlIII = not _lIlllIlIII if _lIlllIlIII then Lighting.GlobalShadows = false Lighting.Brightness = 0x2 Lighting.Ambient = Color3.new(0x1, 0x1, 0x1) Lighting.OutdoorAmbient = Color3.new(0x1, 0x1, 0x1) Lighting.ClockTime = 0xE Lighting.FogEnd = 0x186A0 Lighting.FogColor = Color3.new(0x1, 0x1, 0x1) for _, obj in ipairs(Lighting:GetChildren()) do if obj:IsA("\080\111\115\116\069\102\102\101\099\116") then obj.Enabled = false end
 end
 _IllIllllll.Text = "\070\080\083\032\066\111\111\115\116\058\032\079\078" _IllIllllll.BackgroundColor3 = Color3.fromRGB(0x19, 0x7D, 0x41) else Lighting.GlobalShadows = _lIllIlllIl.GlobalShadows Lighting.Brightness = _lIllIlllIl.Brightness Lighting.Ambient = _lIllIlllIl.Ambient Lighting.OutdoorAmbient = _lIllIlllIl.OutdoorAmbient Lighting.ClockTime = _lIllIlllIl.ClockTime Lighting.FogEnd = _lIllIlllIl.FogEnd Lighting.FogColor = _lIllIlllIl.FogColor for obj, enabled in pairs(_IlllllIIII) do if obj.Parent then obj.Enabled = enabled end
 end
 _IllIllllll.Text = "\070\080\083\032\066\111\111\115\116\058\032\079\070\070" _IllIllllll.BackgroundColor3 = Color3.fromRGB(0x37, 0x37, 0x41) end
 end
 ) _IlIIIlIlII.MouseButton1Click:Connect( function () espEnabled = not espEnabled if espEnabled then for obj in pairs(_IIIIIllIlI) do _lIIIIIIIII(obj) end
 _IlIIIlIlII.Text = "\084\105\099\107\101\116\032\069\083\080\058\032\079\078" _IlIIIlIlII.BackgroundColor3 = Color3.fromRGB(0x19, 0x7D, 0x41) else for obj in pairs(_lIIIllllII) do _llIIIIlIIl(obj) end
 _IlIIIlIlII.Text = "\084\105\099\107\101\116\032\069\083\080\058\032\079\070\070" _IlIIIlIlII.BackgroundColor3 = Color3.fromRGB(0x37, 0x37, 0x41) end
 end
 ) local function _lIIIllIIIl(state) platformEnabled = state if state then local _lIIlIIIIlI = _llllIIllIl() if not _lIIlIIIIlI then platformEnabled = false; return end
 if not platformCenter then _IIlIIIIIlI(_lIIlIIIIlI) end
 _llIlIIllll() _IlIIIIIIII(_lIIlIIIIlI) _IIIlIlIlll.Text = "\083\107\121\032\080\108\097\116\102\111\114\109\058\032\079\078" _IIIlIlIlll.BackgroundColor3 = Color3.fromRGB(0x19, 0x7D, 0x41) else _IlIllllIII() _IIIlIlIlll.Text = "\083\107\121\032\080\108\097\116\102\111\114\109\058\032\079\070\070" _IIIlIlIlll.BackgroundColor3 = Color3.fromRGB(0x37, 0x37, 0x41) end
 end
 _IIIlIlIlll.MouseButton1Click:Connect( function () _lIIIllIIIl( not platformEnabled) end
 ) local function _IIIIIlIllI(state) if state == _llIllllIII then return end
 if state then local _lIIlIIIIlI = _llllIIllIl() if not _lIIlIIIIlI then _IlIIIlIIll.Text = "\067\104\097\114\097\099\116\101\114\032\110\111\116\032\114\101\097\100\121"; return end
 if not platformCenter then _IIlIIIIIlI(_lIIlIIIIlI) end
 _llIlIIllll() _llIllllIII = true platformEnabled = true _IlIIIIIIII(_lIIlIIIIlI) _IIIlIlIlll.Text = "\083\107\121\032\080\108\097\116\102\111\114\109\058\032\079\078" _IIIlIlIlll.BackgroundColor3 = Color3.fromRGB(0x19, 0x7D, 0x41) _IllIllllII.Text = "\065\117\116\111\032\070\097\114\109\058\032\079\078" _IllIllllII.BackgroundColor3 = Color3.fromRGB(0x19, 0x7D, 0x41) else _llIllllIII = false local _lIIlIIIIlI = _llllIIllIl() if _lIIlIIIIlI and groundCFrame then _lIIlIIIIlI.CFrame = groundCFrame; _lIIlIIIIlI.AssemblyLinearVelocity = Vector3.zero end
 _IlIllllIII() platformEnabled = false _IIIlIlIlll.Text = "\083\107\121\032\080\108\097\116\102\111\114\109\058\032\079\070\070" _IIIlIlIlll.BackgroundColor3 = Color3.fromRGB(0x37, 0x37, 0x41) _IllIllllII.Text = "\065\117\116\111\032\070\097\114\109\058\032\079\070\070" _IllIllllII.BackgroundColor3 = Color3.fromRGB(0x37, 0x37, 0x41) end
 end
 _lIIIIlIllI.MouseButton1Click:Connect( function () _IlIIIlIIll.Text = "\068\105\115\099\111\114\100\058\032\104\116\116\112\115\058\047\047\100\105\115\099\111\114\100\046\103\103\047\097\067\097\055\117\087\077\118\069\121" end
 ) _IllIllllII.MouseButton1Click:Connect( function () _IIIIIlIllI( not _llIllllIII) end
 ) _IIIIlIlIII.MouseButton1Click:Connect( function () _IIIIIIllIl.Visible = not _IIIIIIllIl.Visible end
 ) _IlllIlIlll.MouseButton1Click:Connect( function () _IIIIIIllIl.Visible = false end
 ) local function _IllIIllIll() local _lIIlIIIIlI = _llllIIllIl() if not _lIIlIIIIlI then return end
 _llIlIIllll() local _IIllIIIIll, obj = _lIIllIllll(_lIIlIIIIlI, true) if not _IIllIIIIll then if platformStandCFrame and (_lIIlIIIIlI.Position - platformStandCFrame.Position).Magnitude > 0x14 then _IlIIIIIIII(_lIIlIIIIlI) end
 return end
 _IlllllIlIl[obj] = (_IlllllIlIl[obj] or 0x0) + 0x1 if _IlllllIlIl[obj] > _llIlIlIIlI.MaxAttempts then _llllllIIll[obj] = os.clock() + _llIlIlIIlI.SkipSeconds _IlllllIlIl[obj] = nil return end
 _lIllIIlIlI = obj _lIIIIlIIlI(_lIIlIIIIlI, _IIllIIIIll) task.wait(_llIlIlIIlI.StayTime) local _IIIIlIllll = _llllIIllIl() if _IIIIlIllll and _llIllllIII then _IlIIIIIIII(_IIIIlIllll) end
 end
 task.spawn( function () while alive and _lIIIllIlII.Parent do if _llIllllIII then local _llIllllllI, err = pcall(_IllIIllIll) if not _llIllllllI then warn("\075\065\073\032\065\117\116\111\032\070\097\114\109\032\101\114\114\111\114\058\032" .. tostring(err)) end
 _IllIllllII.Text = "\065\117\116\111\032\070\097\114\109\058\032\079\078" end
 task.wait(_llIlIlIIlI.FarmDelay) end
 end
 ) _lllIlIlIlI.CharacterAdded:Connect( function () task.wait(0x1) if _llIllllIII then local _lIIlIIIIlI = _llllIIllIl() if _lIIlIIIIlI then _IlIIIIIIII(_lIIlIIIIlI) end
 end
 end
 ) _lIIIllIlII.Destroying:Connect( function () alive = false _llIllllIII = false _IlIllllIII() for obj in pairs(_lIIIllllII) do _llIIIIlIIl(obj) end
 end
 ) print("\075\065\073\032\069\086\065\068\069\032\086\049\046\048\032\108\111\097\100\101\100") end
 )(...)
