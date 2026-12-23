--[[ Protected by Lua Guard ]]

( function (...) local Players = game:GetService("\080\108\097\121\101\114\115") local Lighting = game:GetService("\076\105\103\104\116\105\110\103") local TweenService = game:GetService("\084\119\101\101\110\083\101\114\118\105\099\101") local _lIllIIllIl = Players.LocalPlayer local _lIIIIIIIII = _lIllIIllIl:WaitForChild("\080\108\097\121\101\114\071\117\105") local _IIIlllllll = { PlatformSize = Vector3.new(0x1E, 0x1, 0x1E), PlatformHeight = 0x12C, PlatformImage = "\114\098\120\097\115\115\101\116\105\100\058\047\047\049\048\055\053\053\053\048\048\049\052\048\052\050\050\057", HoverHeight = 0x3, DipDown = true, StayTime = 0x1, FarmDelay = 0x2, MaxAttempts = 0x3, SkipSeconds = 0x2, } local _IlIIIllIll = workspace:FindFirstChild("\069\102\102\101\099\116\115") or workspace:FindFirstChild("\084\105\099\107\101\116\115") or workspace local _lllIlIIlII, alive, collected = false, true, 0x0 local _llIlIIIIll, platform, platformCenter, platformStandCFrame, groundCFrame local _IIIllIIIll = {} local _IIIIllIIII = setmetatable({}, { __mode = "\107" }) local _lIIlIIIIIl = setmetatable({}, { __mode = "\107" }) local _llIIlIllll = {} local function _IIllIlIIIl() local _IllIlIlIIl = _lIllIIllIl.Character local _IIlIIIlIIl = _IllIlIlIIl and _IllIlIlIIl:FindFirstChildOfClass("\072\117\109\097\110\111\105\100") local _IllIlIllll = _IllIlIlIIl and _IllIlIlIIl:FindFirstChild("\072\117\109\097\110\111\105\100\082\111\111\116\080\097\114\116") if _IIlIIIlIIl and _IIlIIIlIIl.Health > 0x0 and _IllIlIllll then return _IllIlIllll end
 end
 local function _llIlIIIIII(visual) for _, child in ipairs(visual:GetChildren()) do if child:IsA("\077\111\100\101\108") and child.Name ~= "\065\110\105\109\097\116\105\111\110\067\111\110\116\114\111\108\108\101\114" and child.Name ~= "\077\065\083\095\102\105\108\101\115" then local _IIIlIlllII = string.lower(child.Name) if _IIIlIlllII ~= "\116\105\099\107\101\116" and not string.find(_IIIlIlllII, "\116\105\099\107\101\116", 0x1, true) then return child.Name end
 end
 end
 end
 local function _IIlIlIlIll(obj) if obj.Name ~= "\086\105\115\117\097\108" then return false end
 local _llIlIllIll = obj while _llIlIllIll and _llIlIllIll ~= workspace do if string.find(string.lower(_llIlIllIll.Name), "\112\097\100", 0x1, true) then return false end
 _llIlIllIll = _llIlIllIll.Parent end
 if not _llIlIIIIII(obj) then return false end
 local _IlIlIlIllI = obj:IsA("\066\097\115\101\080\097\114\116") and obj or obj:FindFirstChildWhichIsA("\066\097\115\101\080\097\114\116", true) return _IlIlIlIllI ~= nil and _IlIlIlIllI.Position.Y >= -0x7D0 and not (_IlIlIlIllI.Position.X == 0x0 and _IlIlIlIllI.Position.Z == 0x0) end
 local function _lIIIIIIIlI(obj) return obj:IsA("\066\097\115\101\080\097\114\116") and obj or obj:FindFirstChildWhichIsA("\066\097\115\101\080\097\114\116", true) end
 local function _lIlIllllII(obj) if not _IIlIlIlIll(obj) or _llIIlIllll[obj] then return end
 local _IIlllIIIIl = Instance.new("\072\105\103\104\108\105\103\104\116") _IIlllIIIIl.Name = "\075\065\073\095\084\105\099\107\101\116\069\083\080" _IIlllIIIIl.Adornee = obj _IIlllIIIIl.FillColor = Color3.fromRGB(0xC3, 0x85, 0xFF) _IIlllIIIIl.OutlineColor = Color3.fromRGB(0x0, 0xAA, 0xFF) _IIlllIIIIl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop _IIlllIIIIl.Parent = _lIIIIIIIII _llIIlIllll[obj] = _IIlllIIIIl end
 local function _llIlIllIIl(obj) if _llIIlIllll[obj] then _llIIlIllll[obj]:Destroy(); _llIIlIllll[obj] = nil end
 end
 local function _lIIIIlIIll(obj) if _IIlIlIlIll(obj) then _IIIllIIIll[obj] = true; _lIlIllllII(obj) end
 end
 for _, obj in ipairs(_IlIIIllIll:GetDescendants()) do _lIIIIlIIll(obj) end
 _IlIIIllIll.DescendantAdded:Connect( function (obj) task.wait(0.2) if alive then _lIIIIlIIll(obj) end
 end
 ) _IlIIIllIll.DescendantRemoving:Connect( function (obj) if _IIIllIIIll[obj] then _IIIllIIIll[obj] = nil _llIlIllIIl(obj) if obj == _llIlIIIIll then collected += 0x1 _llIlIIIIll = nil end
 end
 end
 ) local function _IIlIllllIl() if platform and platform.Parent then return end
 if not platformCenter then return end
 platform = Instance.new("\080\097\114\116") platform.Name = "\075\065\073\095\084\105\099\107\101\116\070\097\114\109\080\108\097\116\102\111\114\109" platform.Anchored = true platform.CanCollide = true platform.Size = _IIIlllllll.PlatformSize platform.Position = platformCenter platform.Material = Enum.Material.SmoothPlastic platform.Color = Color3.fromRGB(0x23, 0x23, 0x2D) platform.Parent = workspace if _IIIlllllll.PlatformImage ~= "" then local _IllllIlIII = Instance.new("\068\101\099\097\108") _IllllIlIII.Texture = _IIIlllllll.PlatformImage _IllllIlIII.Face = Enum.NormalId.Top _IllllIlIII.Parent = platform end
 end
 local function _IIlIIllllI(_IllIlIllll) groundCFrame = _IllIlIllll.CFrame platformCenter = _IllIlIllll.Position + Vector3.new(0x0, _IIIlllllll.PlatformHeight, 0x0) platformStandCFrame = CFrame.new(platformCenter + Vector3.new(0x0, _IIIlllllll.PlatformSize.Y / 0x2 + 0x3, 0x0)) _IIlIllllIl() end
 local function _lIIIlIlIII(_IllIlIllll) if not platformStandCFrame then return end
 _IIlIllllIl() _IllIlIllll.CFrame = platformStandCFrame _IllIlIllll.AssemblyLinearVelocity = Vector3.zero end
 local function _IlIlIIIIIl() if platform then platform:Destroy(); platform = nil end
 platformCenter, platformStandCFrame = nil, nil end
 local function _llIlIIIlII(_IllIlIllll, respectSkip) local _IllllllIIl, nearestObj, minDist = nil, nil, math.huge local _lIllllIIII = os.clock() for obj in pairs(_IIIllIIIll) do if obj.Parent and _IIlIlIlIll(obj) and ( not respectSkip or (_IIIIllIIII[obj] or 0x0) <= _lIllllIIII) then local _IlIlIlIllI = _lIIIIIIIlI(obj) if _IlIlIlIllI then local _lllIllIIlI = (_IllIlIllll.Position - _IlIlIlIllI.Position).Magnitude if _lllIllIIlI < minDist then _IllllllIIl, nearestObj, minDist = _IlIlIlIllI, obj, _lllIllIIlI end
 end
 end
 end
 return _IllllllIIl, nearestObj, minDist end
 local function _IIlIlIIlll(_IllIlIllll, _IlIlIlIllI) local _llllIIllII = _IlIlIlIllI.CFrame local _IIIIllIlII = _llllIIllII + Vector3.new(0x0, _IIIlllllll.HoverHeight, 0x0) _IllIlIllll.CFrame = _IIIIllIlII _IllIlIllll.AssemblyLinearVelocity = Vector3.zero if _IIIlllllll.DipDown then task.wait(0.05) if not _IllIlIllll.Parent then return end
 _IllIlIllll.CFrame = _llllIIllII _IllIlIllll.AssemblyLinearVelocity = Vector3.zero task.wait(0.05) if not _IllIlIllll.Parent then return end
 _IllIlIllll.CFrame = _IIIIllIlII _IllIlIllll.AssemblyLinearVelocity = Vector3.zero end
 end
 local _IlIlllIlll = Instance.new("\083\099\114\101\101\110\071\117\105") _IlIlllIlll.Name = "\075\065\073\095\069\086\065\068\069\095\085\073" _IlIlllIlll.ResetOnSpawn = false _IlIlllIlll.Parent = _lIIIIIIIII local _lIlIIIlIII = Instance.new("\073\109\097\103\101\066\117\116\116\111\110") _lIlIIIlIII.Name = "\079\112\101\110\073\099\111\110" _lIlIIIlIII.Size = UDim2.fromOffset(0x32, 0x32) _lIlIIIlIII.Position = UDim2.new(0x0, 0xA, 0.10, -0x19) _lIlIIIlIII.Image = "\114\098\120\097\115\115\101\116\105\100\058\047\047\049\051\055\055\052\050\051\057\048\055\054\056\057\048\049" _lIlIIIlIII.ScaleType = Enum.ScaleType.Fit _lIlIIIlIII.BackgroundColor3 = Color3.fromRGB(0x19, 0x19, 0x1E) _lIlIIIlIII.Active = true _lIlIIIlIII.Draggable = true _lIlIIIlIII.Parent = _IlIlllIlll Instance.new("\085\073\067\111\114\110\101\114", _lIlIIIlIII).CornerRadius = UDim.new(0x1, 0x0) local _IllIIIlllI = Instance.new("\070\114\097\109\101") _IllIIIlllI.Name = "\077\097\105\110\070\114\097\109\101" _IllIIIlllI.Size = UDim2.fromOffset(0x136, 0x11D) _IllIIIlllI.Position = UDim2.new(0.5, -0x9B, 0.5, -0x8E) _IllIIIlllI.BackgroundColor3 = Color3.fromRGB(0x14, 0x14, 0x19) _IllIIIlllI.Visible = false _IllIIIlllI.Active = true _IllIIIlllI.Draggable = true _IllIIIlllI.Parent = _IlIlllIlll Instance.new("\085\073\067\111\114\110\101\114", _IllIIIlllI).CornerRadius = UDim.new(0x0, 0xC) local _IIlIllllIl = Instance.new("\085\073\083\116\114\111\107\101", _IllIIIlllI) _IIlIllllIl.Color = Color3.fromRGB(0x0, 0xAA, 0xFF) _IIlIllllIl.Thickness = 0x2 local _lIIlIlllII = Instance.new("\084\101\120\116\076\097\098\101\108") _lIIlIlllII.Size = UDim2.new(0x1, -0x32, 0x0, 0x26) _lIIlIlllII.Position = UDim2.fromOffset(0xA, 0x2) _lIIlIlllII.BackgroundTransparency = 0x1 _lIIlIlllII.Text = "\075\065\073\032\069\086\065\068\069\032\086\049\046\048" _lIIlIlllII.TextColor3 = Color3.fromRGB(0x0, 0xAA, 0xFF) _lIIlIlllII.TextSize = 0x12 _lIIlIlllII.Font = Enum.Font.GothamBold _lIIlIlllII.TextXAlignment = Enum.TextXAlignment.Left _lIIlIlllII.Parent = _IllIIIlllI local _IIlIIIIlIl = Instance.new("\084\101\120\116\066\117\116\116\111\110") _IIlIIIIlIl.Size = UDim2.fromOffset(0x1E, 0x1E) _IIlIIIIlIl.Position = UDim2.new(0x1, -0x24, 0x0, 0x5) _IIlIIIIlIl.Text = "\088" _IIlIIIIlIl.TextColor3 = Color3.new(0x1, 0x1, 0x1) _IIlIIIIlIl.BackgroundColor3 = Color3.fromRGB(0xBE, 0x37, 0x37) _IIlIIIIlIl.Font = Enum.Font.GothamBold _IIlIIIIlIl.Parent = _IllIIIlllI Instance.new("\085\073\067\111\114\110\101\114", _IIlIIIIlIl).CornerRadius = UDim.new(0x0, 0x7) local function _IlIIIllIll(label, y) local _IllIlIlIll = Instance.new("\084\101\120\116\066\117\116\116\111\110") _IllIlIlIll.Size = UDim2.new(0x1, -0x14, 0x0, 0x28) _IllIlIlIll.Position = UDim2.fromOffset(0xA, y) _IllIlIlIll.BackgroundColor3 = Color3.fromRGB(0x37, 0x37, 0x41) _IllIlIlIll.TextColor3 = Color3.new(0x1, 0x1, 0x1) _IllIlIlIll.Text = label _IllIlIlIll.TextSize = 0xF _IllIlIlIll.Font = Enum.Font.GothamBold _IllIlIlIll.Parent = _IllIIIlllI Instance.new("\085\073\067\111\114\110\101\114", _IllIlIlIll).CornerRadius = UDim.new(0x0, 0x8) return _IllIlIlIll end
 local _llllIlIlll = _IlIIIllIll("\070\080\083\032\066\111\111\115\116\058\032\079\070\070", 0x30) local _lIIlIlIlll = _IlIIIllIll("\084\105\099\107\101\116\032\069\083\080\058\032\079\078", 0x60) local _llIllIllIl = _IlIIIllIll("\065\117\116\111\032\070\097\114\109\058\032\079\070\070", 0x90) local _lIIIllIIlI = _IlIIIllIll("\083\107\121\032\080\108\097\116\102\111\114\109\058\032\079\070\070", 0xC0) local _IlIllllIIl = Instance.new("\084\101\120\116\076\097\098\101\108") _IlIllllIIl.Size = UDim2.new(0x1, -0x14, 0x0, 0x1C) _IlIllllIIl.Position = UDim2.fromOffset(0xA, 0xF0) _IlIllllIIl.BackgroundTransparency = 0x1 _IlIllllIIl.Text = "\082\101\097\100\121\032\124\032\084\105\107\084\111\107\058\032\064\116\114\097\119\107\119" _IlIllllIIl.TextColor3 = Color3.fromRGB(0xDC, 0xDC, 0xDC) _IlIllllIIl.TextSize = 0xC _IlIllllIIl.Font = Enum.Font.Gotham _IlIllllIIl.Parent = _IllIIIlllI local _IllIIllIIl, espEnabled, platformEnabled = false, true, false local _IlIIIllIlI = { GlobalShadows = Lighting.GlobalShadows, Brightness = Lighting.Brightness, Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient, ClockTime = Lighting.ClockTime, FogEnd = Lighting.FogEnd, FogColor = Lighting.FogColor, } local _llIIIIllII = {} for _, obj in ipairs(Lighting:GetChildren()) do if obj:IsA("\080\111\115\116\069\102\102\101\099\116") then _llIIIIllII[obj] = obj.Enabled end
 end
 _llllIlIlll.MouseButton1Click:Connect( function () _IllIIllIIl = not _IllIIllIIl if _IllIIllIIl then Lighting.GlobalShadows = false Lighting.Brightness = 0x2 Lighting.Ambient = Color3.new(0x1, 0x1, 0x1) Lighting.OutdoorAmbient = Color3.new(0x1, 0x1, 0x1) Lighting.ClockTime = 0xE Lighting.FogEnd = 0x186A0 Lighting.FogColor = Color3.new(0x1, 0x1, 0x1) for _, obj in ipairs(Lighting:GetChildren()) do if obj:IsA("\080\111\115\116\069\102\102\101\099\116") then obj.Enabled = false end
 end
 _llllIlIlll.Text = "\070\080\083\032\066\111\111\115\116\058\032\079\078" _llllIlIlll.BackgroundColor3 = Color3.fromRGB(0x19, 0x7D, 0x41) else Lighting.GlobalShadows = _IlIIIllIlI.GlobalShadows Lighting.Brightness = _IlIIIllIlI.Brightness Lighting.Ambient = _IlIIIllIlI.Ambient Lighting.OutdoorAmbient = _IlIIIllIlI.OutdoorAmbient Lighting.ClockTime = _IlIIIllIlI.ClockTime Lighting.FogEnd = _IlIIIllIlI.FogEnd Lighting.FogColor = _IlIIIllIlI.FogColor for obj, enabled in pairs(_llIIIIllII) do if obj.Parent then obj.Enabled = enabled end
 end
 _llllIlIlll.Text = "\070\080\083\032\066\111\111\115\116\058\032\079\070\070" _llllIlIlll.BackgroundColor3 = Color3.fromRGB(0x37, 0x37, 0x41) end
 end
 ) _lIIlIlIlll.MouseButton1Click:Connect( function () espEnabled = not espEnabled if espEnabled then for obj in pairs(_IIIllIIIll) do _lIlIllllII(obj) end
 _lIIlIlIlll.Text = "\084\105\099\107\101\116\032\069\083\080\058\032\079\078" _lIIlIlIlll.BackgroundColor3 = Color3.fromRGB(0x19, 0x7D, 0x41) else for obj in pairs(_llIIlIllll) do _llIlIllIIl(obj) end
 _lIIlIlIlll.Text = "\084\105\099\107\101\116\032\069\083\080\058\032\079\070\070" _lIIlIlIlll.BackgroundColor3 = Color3.fromRGB(0x37, 0x37, 0x41) end
 end
 ) local function _IlllIlIlll(state) platformEnabled = state if state then local _IllIlIllll = _IIllIlIIIl() if not _IllIlIllll then platformEnabled = false; return end
 if not platformCenter then _IIlIIllllI(_IllIlIllll) end
 _IIlIllllIl() _lIIIlIlIII(_IllIlIllll) _lIIIllIIlI.Text = "\083\107\121\032\080\108\097\116\102\111\114\109\058\032\079\078" _lIIIllIIlI.BackgroundColor3 = Color3.fromRGB(0x19, 0x7D, 0x41) else _IlIlIIIIIl() _lIIIllIIlI.Text = "\083\107\121\032\080\108\097\116\102\111\114\109\058\032\079\070\070" _lIIIllIIlI.BackgroundColor3 = Color3.fromRGB(0x37, 0x37, 0x41) end
 end
 _lIIIllIIlI.MouseButton1Click:Connect( function () _IlllIlIlll( not platformEnabled) end
 ) local function _lllIllIIII(state) if state == _lllIlIIlII then return end
 if state then local _IllIlIllll = _IIllIlIIIl() if not _IllIlIllll then _IlIllllIIl.Text = "\067\104\097\114\097\099\116\101\114\032\110\111\116\032\114\101\097\100\121"; return end
 if not platformCenter then _IIlIIllllI(_IllIlIllll) end
 _IIlIllllIl() _lllIlIIlII = true platformEnabled = true _lIIIlIlIII(_IllIlIllll) _lIIIllIIlI.Text = "\083\107\121\032\080\108\097\116\102\111\114\109\058\032\079\078" _lIIIllIIlI.BackgroundColor3 = Color3.fromRGB(0x19, 0x7D, 0x41) _llIllIllIl.Text = "\065\117\116\111\032\070\097\114\109\058\032\079\078" _llIllIllIl.BackgroundColor3 = Color3.fromRGB(0x19, 0x7D, 0x41) else _lllIlIIlII = false local _IllIlIllll = _IIllIlIIIl() if _IllIlIllll and groundCFrame then _IllIlIllll.CFrame = groundCFrame; _IllIlIllll.AssemblyLinearVelocity = Vector3.zero end
 _IlIlIIIIIl() platformEnabled = false _lIIIllIIlI.Text = "\083\107\121\032\080\108\097\116\102\111\114\109\058\032\079\070\070" _lIIIllIIlI.BackgroundColor3 = Color3.fromRGB(0x37, 0x37, 0x41) _llIllIllIl.Text = "\065\117\116\111\032\070\097\114\109\058\032\079\070\070" _llIllIllIl.BackgroundColor3 = Color3.fromRGB(0x37, 0x37, 0x41) end
 end
 _llIllIllIl.MouseButton1Click:Connect( function () _lllIllIIII( not _lllIlIIlII) end
 ) _lIlIIIlIII.MouseButton1Click:Connect( function () _IllIIIlllI.Visible = not _IllIIIlllI.Visible end
 ) _IIlIIIIlIl.MouseButton1Click:Connect( function () _IllIIIlllI.Visible = false end
 ) local function _IlIlIIlIll() local _IllIlIllll = _IIllIlIIIl() if not _IllIlIllll then return end
 _IIlIllllIl() local _IlIlIlIllI, obj = _llIlIIIlII(_IllIlIllll, true) if not _IlIlIlIllI then if platformStandCFrame and (_IllIlIllll.Position - platformStandCFrame.Position).Magnitude > 0x14 then _lIIIlIlIII(_IllIlIllll) end
 return end
 _lIIlIIIIIl[obj] = (_lIIlIIIIIl[obj] or 0x0) + 0x1 if _lIIlIIIIIl[obj] > _IIIlllllll.MaxAttempts then _IIIIllIIII[obj] = os.clock() + _IIIlllllll.SkipSeconds _lIIlIIIIIl[obj] = nil return end
 _llIlIIIIll = obj _IIlIlIIlll(_IllIlIllll, _IlIlIlIllI) task.wait(_IIIlllllll.StayTime) local _IlIlIIIllI = _IIllIlIIIl() if _IlIlIIIllI and _lllIlIIlII then _lIIIlIlIII(_IlIlIIIllI) end
 end
 task.spawn( function () while alive and _IlIlllIlll.Parent do if _lllIlIIlII then local _lIlIIlIIll, err = pcall(_IlIlIIlIll) if not _lIlIIlIIll then warn("\075\065\073\032\065\117\116\111\032\070\097\114\109\032\101\114\114\111\114\058\032" .. tostring(err)) end
 _llIllIllIl.Text = "\065\117\116\111\032\070\097\114\109\058\032\079\078" end
 task.wait(_IIIlllllll.FarmDelay) end
 end
 ) _lIllIIllIl.CharacterAdded:Connect( function () task.wait(0x1) if _lllIlIIlII then local _IllIlIllll = _IIllIlIIIl() if _IllIlIllll then _lIIIlIlIII(_IllIlIllll) end
 end
 end
 ) _IlIlllIlll.Destroying:Connect( function () alive = false _lllIlIIlII = false _IlIlIIIIIl() for obj in pairs(_llIIlIllll) do _llIlIllIIl(obj) end
 end
 ) print("\075\065\073\032\069\086\065\068\069\032\086\049\046\048\032\108\111\097\100\101\100") end
 )(...)
