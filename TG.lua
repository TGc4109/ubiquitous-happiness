local P=game:GetService("Players")
local lp=P.LocalPlayer
local UIS=game:GetService("UserInputService")
local RunService=game:GetService("RunService")
local gui=Instance.new("ScreenGui")
gui.ResetOnSpawn=false
gui.IgnoreGuiInset=true
gui.Parent=lp.PlayerGui
local uiOpen=true
local drawTrail=false
local bulletLines={}
local C_ON=Color3.fromRGB(38,179,166)
local C_OFF=Color3.fromRGB(20,31,36)
local C_TXT=Color3.fromRGB(217,242,242)
local toggleBtn=Instance.new("TextButton")
toggleBtn.Size=UDim2.fromOffset(40,40)
toggleBtn.Position=UDim2.fromOffset(50,50)
toggleBtn.BackgroundTransparency=1
toggleBtn.Text="⚙"
toggleBtn.TextColor3=Color3.fromRGB(153,77,204)
toggleBtn.TextSize=22
toggleBtn.Parent=gui
local win=Instance.new("Frame")
win.Size=UDim2.new(0,440,0,320)
win.Position=UDim2.new(0,100,0,100)
win.BackgroundColor3=Color3.fromRGB(13,15,20)
win.Active=true
Instance.new("UICorner",win).CornerRadius=UDim.new(0,8)
win.Visible=true
win.Parent=gui
local title=Instance.new("TextLabel")
title.Size=UDim2.new(1,-20,0,30)
title.Position=UDim2.fromOffset(10,0)
title.BackgroundTransparency=1
title.Text="降级TG.V1.31"
title.TextColor3=Color3.fromRGB(77,255,242)
title.Font=Enum.Font.GothamBold
title.TextSize=15
title.TextXAlignment=Enum.TextXAlignment.Left
title.Active=true
title.Parent=win
local tabHolder=Instance.new("Frame")
tabHolder.Size=UDim2.new(1,-40,0,26)
tabHolder.Position=UDim2.fromOffset(20,40)
tabHolder.BackgroundTransparency=1
tabHolder.Parent=win
local contentArea=Instance.new("Frame")
contentArea.Size=UDim2.new(1,-40,1,-80)
contentArea.Position=UDim2.fromOffset(20,75)
contentArea.BackgroundTransparency=1
contentArea.Parent=win
local pages={}
local tabBtns={}
local activePage=2
local function createPage()
local p=Instance.new("Frame")
p.Size=UDim2.new(1,0,1,0)
p.BackgroundTransparency=1
p.Visible=false
p.Parent=contentArea
return p
end
pages[1]=createPage()
pages[2]=createPage()
pages[3]=createPage()
pages[activePage].Visible=true
local function makeTab(name,index,x)
local tab=Instance.new("TextButton")
tab.Size=UDim2.new(0,110,1,0)
tab.Position=UDim2.fromOffset(x,0)
tab.BackgroundColor3=index==activePage and C_ON or C_OFF
tab.Text=name
tab.TextColor3=Color3.new(1,1,1)
tab.TextSize=11
Instance.new("UICorner",tab).CornerRadius=UDim.new(0,4)
tab.Parent=tabHolder
tabBtns[index]=tab
tab.Activated:Connect(function()
activePage=index
for i,b in ipairs(tabBtns) do
b.BackgroundColor3=i==activePage and C_ON or C_OFF
end
for i,p in ipairs(pages) do
p.Visible=i==activePage
end
end)
end
makeTab("视觉",1,0)
makeTab("自瞄",2,120)
makeTab("通用",3,240)
toggleBtn.Activated:Connect(function()
uiOpen=not uiOpen
win.Visible=uiOpen
end)
local function addToggle(parent,y,txt,default,callback)
local row=Instance.new("Frame")
row.Size=UDim2.new(1,0,0,26)
row.Position=UDim2.fromOffset(0,y)
row.BackgroundTransparency=1
row.Parent=parent
local check=Instance.new("TextButton")
check.Size=UDim2.fromOffset(20,20)
check.Position=UDim2.fromOffset(0,3)
check.Text=default and "✓" or ""
check.TextSize=12
check.TextColor3=Color3.new(1,1,1)
check.BackgroundColor3=default and C_ON or C_OFF
Instance.new("UICorner",check).CornerRadius=UDim.new(0,4)
check.Parent=row
local label=Instance.new("TextLabel")
label.Size=UDim2.new(1,-30,1,0)
label.Position=UDim2.fromOffset(28,0)
label.BackgroundTransparency=1
label.Text=txt
label.TextColor3=C_TXT
label.TextSize=11
label.TextXAlignment=Enum.TextXAlignment.Left
label.Parent=row
check.Activated:Connect(function()
local on=check.Text~="✓"
check.Text=on and "✓" or ""
check.BackgroundColor3=on and C_ON or C_OFF
if callback then callback(on) end
end)
end
local function addSlider(parent,y,text,default,maxVal,callback)
maxVal=maxVal or 100
local row=Instance.new("Frame")
row.Size=UDim2.new(1,0,0,26)
row.Position=UDim2.fromOffset(0,y)
row.BackgroundTransparency=1
row.Parent=parent
local label=Instance.new("TextLabel")
label.Size=UDim2.new(0,160,1,0)
label.BackgroundTransparency=1
label.Text=text..": "..default
label.TextColor3=C_TXT
label.TextSize=11
label.TextXAlignment=Enum.TextXAlignment.Left
label.Parent=row
local barBg=Instance.new("Frame")
barBg.Size=UDim2.new(1,-170,0,6)
barBg.Position=UDim2.fromOffset(165,10)
barBg.BackgroundColor3=C_OFF
barBg.Active=true
Instance.new("UICorner",barBg).CornerRadius=UDim.new(0,3)
barBg.Parent=row
local barFill=Instance.new("Frame")
barFill.Size=UDim2.new(default/maxVal,0,1,0)
barFill.BackgroundColor3=Color3.fromRGB(77,255,242)
barFill.Active=false
barFill.BorderSizePixel=0
Instance.new("UICorner",barFill).CornerRadius=UDim.new(0,3)
barFill.Parent=barBg
local dragging=false
local function updateSlider(input)
local rel=math.clamp((input.Position.X-barBg.AbsolutePosition.X)/math.max(barBg.AbsoluteSize.X,1),0,1)
barFill.Size=UDim2.new(rel,0,1,0)
local val=math.floor(rel*maxVal+0.5)
label.Text=text..": "..val
if callback then callback(val) end
end
local function isDown(i)
return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch
end
barBg.InputBegan:Connect(function(i)
if isDown(i) then
dragging=true
updateSlider(i)
end
end)
UIS.InputChanged:Connect(function(i)
if dragging and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
updateSlider(i)
end
end)
UIS.InputEnded:Connect(function(i)
if isDown(i) then
dragging=false
end
end)
end
local function bindDrag(handle,getPos,setPos)
local start,base
handle.InputBegan:Connect(function(i)
if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
start=i.Position
base=getPos()
i.Changed:Connect(function()
if i.UserInputState==Enum.UserInputState.End then
start,base=nil,nil
end
end)
end
end)
UIS.InputChanged:Connect(function(i)
if start and base and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
local d=i.Position-start
setPos(UDim2.new(base.X.Scale,base.X.Offset+d.X,base.Y.Scale,base.Y.Offset+d.Y))
end
end)
end
bindDrag(title,function() return win.Position end,function(p) win.Position=p end)
bindDrag(toggleBtn,function() return toggleBtn.Position end,function(p) toggleBtn.Position=p end)
local espBox=true
local espNameOn=true
local espDistOn=true
local espHpOn=true
local espMax=900
local espLayer=Instance.new("Frame")
espLayer.Size=UDim2.fromScale(1,1)
espLayer.BackgroundTransparency=1
espLayer.ZIndex=10
espLayer.Parent=gui
local ring=Instance.new("Frame")
ring.AnchorPoint=Vector2.new(0.5,0.5)
ring.Position=UDim2.fromScale(0.5,0.5)
ring.BackgroundTransparency=1
ring.BorderSizePixel=0
ring.Visible=false
ring.ZIndex=13
Instance.new("UICorner",ring).CornerRadius=UDim.new(0.5,0)
local ringStroke=Instance.new("UIStroke")
ringStroke.Color=Color3.fromRGB(77,255,242)
ringStroke.Thickness=1.5
ringStroke.Transparency=0.2
ringStroke.Parent=ring
ring.Parent=espLayer
addToggle(pages[1],0,"方框",true,function(v) espBox=v end)
addToggle(pages[1],30,"玩家名字",true,function(v) espNameOn=v end)
addToggle(pages[1],60,"显示距离",true,function(v) espDistOn=v end)
addToggle(pages[1],90,"血条",true,function(v) espHpOn=v end)
local xrayOn=false
addToggle(pages[1],120,"X光",false,function(v) xrayOn=v end)
addToggle(pages[1],150,"子弹轨迹",false,function(v) drawTrail=v end)
addSlider(pages[1],185,"最大距离",900,2000,function(v) espMax=v end)
local aimOn=false
local cfg={fov=60,power=55,lead=35,range=300,smooth=40}
addToggle(pages[2],0,"自瞄总开关",false,function(v) aimOn=v end)
addSlider(pages[2],35,"FOV范围",60,200,function(v) cfg.fov=v end)
addSlider(pages[2],65,"自瞄力度",55,100,function(v) cfg.power=v end)
addSlider(pages[2],95,"预判幅度",35,100,function(v) cfg.lead=v end)
addSlider(pages[2],125,"自瞄距离",300,1000,function(v) cfg.range=v end)
addSlider(pages[2],155,"平滑速度",40,100,function(v) cfg.smooth=v end)
addSlider(pages[3],0,"界面不透明度",80,100,function(v) win.BackgroundTransparency=1-v/100 end)
addSlider(pages[3],30,"界面缩放",100,200,function(v)
local s=v/100
win.Size=UDim2.new(0,440*s,0,320*s)
end)
local smoothAim=true
local predictAim=true
addToggle(pages[2],188,"平滑自瞄",true,function(v) smoothAim=v end)
addToggle(pages[2],214,"预判自瞄",true,function(v) predictAim=v end)
local function setNightVision(on)
local L=game:GetService("Lighting")
local cc=L:FindFirstChild("DoubaoNV")
if on then
if not cc then
cc=Instance.new("ColorCorrectionEffect")
cc.Name="DoubaoNV"
cc.Brightness=0.12
cc.Contrast=0.15
cc.Saturation=-0.15
cc.TintColor=Color3.fromRGB(205,255,220)
cc.Parent=L
end
elseif cc then
cc:Destroy()
end
end
addToggle(pages[3],60,"夜视",false,function(v) setNightVision(v) end)
local function addTrail(p1,p2)
if not drawTrail then return end
local d=(p2-p1).Magnitude
if d<1 then return end
local f=Instance.new("Frame")
f.AnchorPoint=Vector2.new(0.5,0.5)
f.Size=UDim2.new(0,d,0,2)
f.Position=UDim2.new(0,(p1.X+p2.X)/2,0,(p1.Y+p2.Y)/2)
f.Rotation=math.deg(math.atan2(p2.Y-p1.Y,p2.X-p1.X))
f.BackgroundColor3=Color3.fromRGB(77,255,242)
f.BorderSizePixel=0
f.ZIndex=2
f.Parent=gui
table.insert(bulletLines,f)
end
RunService.RenderStepped:Connect(function(dt)
for idx=#bulletLines,1,-1 do
local f=bulletLines[idx]
if f and f.Parent then
f.BackgroundTransparency=f.BackgroundTransparency+dt*4
if f.BackgroundTransparency>=1 then
f:Destroy()
table.remove(bulletLines,idx)
end
else
table.remove(bulletLines,idx)
end
end
end)
local function pickTarget(cam)
local best,bestAng=nil,math.rad(cfg.fov/2)
local eye=cam.CFrame.Position
for _,pl in ipairs(P:GetPlayers()) do
if pl~=lp then
local ch=pl.Character
if ch then
local head=ch:FindFirstChild("Head")
local root=ch:FindFirstChild("HumanoidRootPart")
local hum=ch:FindFirstChildOfClass("Humanoid")
if head and root and hum and hum.Health>0 then
local d=head.Position-eye
local dist=d.Magnitude
if dist>0.5 and dist<=cfg.range then
local ang=math.acos(math.clamp(cam.CFrame.LookVector:Dot(d.Unit),-1,1))
if ang<=bestAng then
bestAng=ang
best={pos=head.Position,vel=root.AssemblyLinearVelocity}
end
end
end
end
end
end
return best
end
RunService.RenderStepped:Connect(function(dt)
if not aimOn then return end
local cam=workspace.CurrentCamera
if not cam then return end
local t=pickTarget(cam)
if not t then return end
local lead=predictAim and (cfg.lead/100*0.18) or 0
local goal=t.pos+t.vel*lead
local target=CFrame.lookAt(cam.CFrame.Position,goal)
local blend=1
if smoothAim then
local resp=1-math.exp(-(cfg.smooth/100*12+2)*dt)
blend=math.clamp(cfg.power/100*resp,0,1)
end
cam.CFrame=cam.CFrame:Lerp(target,blend)
end)
RunService.RenderStepped:Connect(function()
local cam=workspace.CurrentCamera
if not cam then return end
if aimOn then
local half=cam.ViewportSize.Y*0.5
local r=math.tan(math.rad(cfg.fov/2))/math.max(math.tan(math.rad(cam.FieldOfView/2)),1e-3)*half
r=math.clamp(r,4,half*1.6)
ring.Visible=true
ring.Size=UDim2.fromOffset(r*2,r*2)
else
ring.Visible=false
end
end)
local C_BOX=Color3.fromRGB(255,43,43)
local espCache={}
local function project(cam,p)
local v=cam:WorldToViewportPoint(p)
if v.Z<=0 then return nil end
return Vector2.new(v.X,v.Y)
end
local function hpColor(f)
if f>0.5 then
return Color3.fromRGB(60,220,110)
elseif f>0.25 then
return Color3.fromRGB(255,165,50)
else
return Color3.fromRGB(255,60,60)
end
end
local function newEsp()
local t={}
local box=Instance.new("Frame")
box.BackgroundTransparency=1
box.BorderSizePixel=0
box.Visible=false
box.ZIndex=11
local stroke=Instance.new("UIStroke")
stroke.Thickness=1
stroke.Color=C_BOX
stroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
stroke.Parent=box
box.Parent=espLayer
t.box=box
t.stroke=stroke
local hpBg=Instance.new("Frame")
hpBg.BackgroundColor3=Color3.fromRGB(20,20,20)
hpBg.BackgroundTransparency=0.35
hpBg.BorderSizePixel=0
hpBg.Visible=false
hpBg.ZIndex=11
hpBg.Parent=espLayer
local hpFill=Instance.new("Frame")
hpFill.BackgroundColor3=C_BOX
hpFill.BorderSizePixel=0
hpFill.Size=UDim2.new(1,0,1,0)
hpFill.ZIndex=12
hpFill.Parent=hpBg
t.hpBg=hpBg
t.hpFill=hpFill
local nm=Instance.new("TextLabel")
nm.BackgroundTransparency=1
nm.Font=Enum.Font.Gotham
nm.TextSize=12
nm.TextColor3=Color3.new(1,1,1)
nm.TextStrokeColor3=Color3.new(0,0,0)
nm.TextStrokeTransparency=0.25
nm.TextXAlignment=Enum.TextXAlignment.Center
nm.Visible=false
nm.ZIndex=12
nm.Parent=espLayer
t.name=nm
local ds=Instance.new("TextLabel")
ds.BackgroundTransparency=1
ds.Font=Enum.Font.Gotham
ds.TextSize=11
ds.TextColor3=Color3.new(1,1,1)
ds.TextStrokeColor3=Color3.new(0,0,0)
ds.TextStrokeTransparency=0.25
ds.TextXAlignment=Enum.TextXAlignment.Center
ds.Visible=false
ds.ZIndex=12
ds.Parent=espLayer
t.dist=ds
t.vis=false
return t
end
local function hideEsp(t)
if t.vis then
t.box.Visible=false
t.hpBg.Visible=false
t.name.Visible=false
t.dist.Visible=false
t.vis=false
end
end
local function setXrayModel(ch,on)
local h=ch:FindFirstChild("DoubaoXray")
if on then
if not h then
h=Instance.new("Highlight")
h.Name="DoubaoXray"
h.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
h.FillColor=C_BOX
h.FillTransparency=0.55
h.OutlineColor=Color3.fromRGB(255,0,0)
h.OutlineTransparency=0
h.Adornee=ch
h.Parent=ch
end
h.Enabled=true
elseif h then
h:Destroy()
end
end
local function updateEsp(pl,cam)
local ch=pl.Character
if not ch then return false end
local root=ch:FindFirstChild("HumanoidRootPart")
local head=ch:FindFirstChild("Head")
local hum=ch:FindFirstChildOfClass("Humanoid")
if not(root and head) then return false end
local t=espCache[pl]
if not t then
t=newEsp()
espCache[pl]=t
end
setXrayModel(ch,xrayOn)
local frac=1
if hum then
frac=math.clamp(hum.Health/math.max(hum.MaxHealth,1),0,1)
end
local pos=root.Position
local dist=(cam.CFrame.Position-pos).Magnitude
if dist>espMax then
hideEsp(t)
return false
end
local cf,dim=ch:GetBoundingBox()
local center=project(cam,pos)
local topP=project(cam,pos+Vector3.new(0,dim.Y/2,0))
local botP=project(cam,pos-Vector3.new(0,dim.Y/2,0))
if not(center and topP and botP) then
hideEsp(t)
return false
end
local h=math.max(math.abs(botP.Y-topP.Y),6)
local w=math.max(h*0.44,4)
local x=center.X-w/2
local y=math.min(topP.Y,botP.Y)
if w>2000 or h>2000 or w<1 then
hideEsp(t)
return false
end
local k=math.clamp(h/60,0.5,1.9)
local gap=math.max(2,math.floor(2+6*k))
local hpW=math.max(2,math.floor(3*k))
local lineH=math.max(10,math.floor(14*k))
local font=math.clamp(math.floor(12*k+0.5),8,20)
local fontD=math.clamp(math.floor(11*k+0.5),8,18)
local txtW=math.max(60,math.floor(130*k))
local pad=math.max(0,math.floor(3*k))
t.box.Visible=espBox
t.box.Position=UDim2.fromOffset(x-pad,y-pad)
t.box.Size=UDim2.fromOffset(w+pad*2,h+pad*2)
t.stroke.Transparency=0
t.stroke.Thickness=k>1.35 and 2 or 1
t.stroke.Color=hpColor(frac)
local canHp=espHpOn and hum~=nil
t.hpBg.Visible=canHp
if canHp then
local barW=math.max(6,math.floor(9*k))
t.hpBg.Position=UDim2.fromOffset(x-gap-barW,y-1)
t.hpBg.Size=UDim2.fromOffset(barW,barW)
t.hpFill.Size=UDim2.new(1,0,frac,0)
t.hpFill.Position=UDim2.new(0,0,1-frac,0)
t.hpFill.BackgroundColor3=hpColor(frac)
end
t.name.Visible=espNameOn
t.name.Text=pl.Name
t.name.TextSize=font
t.name.Size=UDim2.fromOffset(txtW,lineH)
t.name.Position=UDim2.fromOffset(x+w/2-txtW/2,y-lineH-2)
t.dist.Visible=espDistOn
t.dist.Text=math.floor(dist).."m"
t.dist.TextSize=fontD
t.dist.Size=UDim2.fromOffset(txtW,lineH)
t.dist.Position=UDim2.fromOffset(x+w/2-txtW/2,y+h+2)
t.vis=true
return true
end
local ESP_TICK=0.01
task.spawn(function()
while gui.Parent do
local cam=workspace.CurrentCamera
if cam then
local alive={}
for _,pl in ipairs(P:GetPlayers()) do
if pl~=lp then
local ok=updateEsp(pl,cam)
if ok then alive[pl]=true end
end
end
for pl,t in pairs(espCache) do
if not alive[pl] then
t.box:Destroy()
t.hpBg:Destroy()
t.name:Destroy()
t.dist:Destroy()
local ch=pl.Character
if ch then
local hx=ch:FindFirstChild("DoubaoXray")
if hx then hx:Destroy() end
end
espCache[pl]=nil
end
end
end
task.wait(ESP_TICK)
end
end)
