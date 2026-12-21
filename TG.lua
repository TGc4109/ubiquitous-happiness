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
win.Size=UDim2.new(0,440,0,344)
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
title.Text="降级TG.V1.32"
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
local contentArea=Instance.new("ScrollingFrame")
contentArea.Size=UDim2.new(1,-40,1,-80)
contentArea.Position=UDim2.fromOffset(20,75)
contentArea.BackgroundTransparency=1
contentArea.BorderSizePixel=0
contentArea.ScrollBarThickness=4
contentArea.ScrollBarImageColor3=Color3.fromRGB(77,255,242)
contentArea.ScrollBarImageTransparency=0.3
contentArea.ScrollingDirection=Enum.ScrollingDirection.Y
contentArea.AutomaticCanvasSize=Enum.AutomaticSize.Y
contentArea.CanvasSize=UDim2.new(0,0,0,0)
contentArea.ElasticBehavior=Enum.ElasticBehavior.Never
contentArea.Parent=win
local pages={}
local tabBtns={}
local activePage=2
local function createPage()
local p=Instance.new("Frame")
p.Size=UDim2.new(1,-12,0,0)
p.AutomaticSize=Enum.AutomaticSize.Y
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
contentArea.CanvasPosition=Vector2.new(0,0)
end)
end
makeTab("视觉",1,0)
makeTab("自瞄",2,120)
makeTab("设置",3,240)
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
local function addSlider(parent,y,text,default,maxVal,callback,minVal)
maxVal=maxVal or 100
minVal=minVal or 0
if maxVal<=minVal then maxVal=minVal+1 end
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
barFill.Size=UDim2.new((default-minVal)/(maxVal-minVal),0,1,0)
barFill.BackgroundColor3=Color3.fromRGB(77,255,242)
barFill.Active=false
barFill.BorderSizePixel=0
Instance.new("UICorner",barFill).CornerRadius=UDim.new(0,3)
barFill.Parent=barBg
local dragging=false
local function updateSlider(input)
local rel=math.clamp((input.Position.X-barBg.AbsolutePosition.X)/math.max(barBg.AbsoluteSize.X,1),0,1)
barFill.Size=UDim2.new(rel,0,1,0)
local val=math.floor(minVal+rel*(maxVal-minVal)+0.5)
if val<minVal then val=minVal end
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
local bullets=Instance.new("Frame")
bullets.Size=UDim2.fromScale(1,1)
bullets.BackgroundTransparency=1
bullets.Active=false
bullets.ZIndex=9
bullets.Parent=gui
local aimLine=Instance.new("Frame")
aimLine.AnchorPoint=Vector2.new(0.5,0.5)
aimLine.BackgroundColor3=Color3.fromRGB(255,60,60)
aimLine.BorderSizePixel=0
aimLine.Visible=false
aimLine.ZIndex=9
aimLine.Parent=gui
local aimDot=Instance.new("Frame")
aimDot.AnchorPoint=Vector2.new(0.5,0.5)
aimDot.BackgroundColor3=Color3.fromRGB(255,60,60)
aimDot.BorderSizePixel=0
aimDot.Visible=false
aimDot.ZIndex=10
Instance.new("UICorner",aimDot).CornerRadius=UDim.new(0.5,0)
aimDot.Parent=gui
local C_TGT=Color3.fromRGB(255,60,60)
local C_TGT2=Color3.fromRGB(255,165,50)
local RAY_MAX=1000
local function tgtColor(d)
if d<=350 then return C_TGT end
if d<=600 then return C_TGT2 end
return C_TGT
end
addToggle(pages[1],0,"方框",true,function(v) espBox=v end)
addToggle(pages[1],26,"玩家名字",true,function(v) espNameOn=v end)
addToggle(pages[1],52,"显示距离",true,function(v) espDistOn=v end)
addToggle(pages[1],78,"血条",true,function(v) espHpOn=v end)
local faded={}
local WALL_ALPHA=0.55
local function applyWallAlpha()
for p,v in pairs(faded) do
if p.Parent then
p.LocalTransparencyModifier=math.max(WALL_ALPHA,v)
end
end
end
local function wallXray(on)
if on then
task.spawn(function()
local hr=lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
local org=hr and hr.Position or Vector3.new()
local n=0
for _,d in ipairs(workspace:GetDescendants()) do
if d:IsA("BasePart") and d.Transparency<0.6 and not faded[d] then
local m=d:FindFirstAncestorOfClass("Model")
if not(m and m:FindFirstChildOfClass("Humanoid")) then
if (d.Position-org).Magnitude<=260 then
faded[d]=d.LocalTransparencyModifier
d.LocalTransparencyModifier=math.max(WALL_ALPHA,d.LocalTransparencyModifier)
end
end
n=n+1
if n%300==0 then task.wait() end
end
end
end)
else
for p,v in pairs(faded) do
if p.Parent then p.LocalTransparencyModifier=v end
end
faded={}
end
end
local xrayOn=false
addToggle(pages[1],96,"X光墙体透视",false,function(v)
xrayOn=v
wallXray(v)
end)
addSlider(pages[1],120,"X光透明度",55,100,function(v)
WALL_ALPHA=v/100
applyWallAlpha()
end)
addToggle(pages[1],144,"子弹轨迹",false,function(v) drawTrail=v end)
local aimrayOn=true
addToggle(pages[1],168,"目标射线",true,function(v) aimrayOn=v end)
local cntOn=false
local snapOn=false
local cntLabel=Instance.new("TextLabel")
cntLabel.AnchorPoint=Vector2.new(0.5,0)
cntLabel.Size=UDim2.fromOffset(240,24)
cntLabel.Position=UDim2.new(0.5,0,0,46)
cntLabel.BackgroundTransparency=1
cntLabel.Font=Enum.Font.GothamBold
cntLabel.TextSize=15
cntLabel.TextColor3=Color3.fromRGB(60,255,120)
cntLabel.TextStrokeColor3=Color3.new(0,0,0)
cntLabel.TextStrokeTransparency=0.4
cntLabel.Text="人数 0"
cntLabel.Visible=false
cntLabel.ZIndex=12
cntLabel.Parent=gui
local SNAP_X=0.5
local SNAP_Y=74
addToggle(pages[1],192,"显示人数",false,function(v)
cntOn=v
cntLabel.Visible=v
end)
addToggle(pages[1],216,"显示射线",false,function(v) snapOn=v end)
addSlider(pages[1],240,"最大距离",900,2000,function(v) espMax=v end)
local aimOn=false
local aimWall=true
local cfg={fov=60,power=55,lead=35,range=300,smooth=40}
addToggle(pages[2],0,"自瞄总开关",false,function(v) aimOn=v end)
addSlider(pages[2],24,"FOV范围",60,200,function(v) cfg.fov=v end)
addSlider(pages[2],48,"自瞄力度",55,100,function(v) cfg.power=v end)
addSlider(pages[2],72,"预判幅度",35,100,function(v) cfg.lead=v end)
addSlider(pages[2],96,"自瞄距离",300,1000,function(v) cfg.range=v end)
addSlider(pages[2],120,"平滑速度",40,100,function(v) cfg.smooth=v end)
addSlider(pages[3],0,"界面不透明度",80,100,function(v) win.BackgroundTransparency=1-v/100 end)
addSlider(pages[3],24,"界面缩放",100,200,function(v)
local s=v/100
win.Size=UDim2.new(0,440*s,0,344*s)
end)
local smoothAim=true
local predictAim=true
addToggle(pages[2],144,"平滑自瞄",true,function(v) smoothAim=v end)
addToggle(pages[2],168,"预判自瞄",true,function(v) predictAim=v end)
addToggle(pages[2],192,"自瞄掩体判断",true,function(v) aimWall=v end)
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
addToggle(pages[3],48,"夜视",false,function(v) setNightVision(v) end)
local bigHead=false
local headSize=2
local dimCache={}
local function headSet(pl)
local ch=pl.Character
if not ch then return end
local hd=ch:FindFirstChild("Head")
if not hd then return end
local m=hd:FindFirstChildOfClass("SpecialMesh")
local o=m or hd
local base=o:GetAttribute("tgBase")
if base==nil then
base=(m and m.Scale) or hd.Size
o:SetAttribute("tgBase",base)
end
local s=bigHead and headSize or 1
if m then
m.Scale=Vector3.new(base.X*s,base.Y*s,base.Z*s)
else
hd.Size=Vector3.new(base.X*s,base.Y*s,base.Z*s)
end
end
local function headAll()
dimCache={}
for _,pl in pairs(P:GetPlayers()) do headSet(pl) end
end
for _,pl in pairs(P:GetPlayers()) do
pl.CharacterAdded:Connect(function()
task.wait(0.3)
headSet(pl)
end)
end
P.PlayerAdded:Connect(function(pl)
pl.CharacterAdded:Connect(function()
task.wait(0.3)
headSet(pl)
end)
end)
addToggle(pages[3],72,"大头",false,function(v)
bigHead=v
headAll()
end)
addSlider(pages[3],96,"头部大小",2,6,function(v)
headSize=v
if bigHead then headAll() end
end,1)
local function addTrail(p1,p2)
if not drawTrail then return end
local d=(p2-p1).Magnitude
if d<1 or d>4000 then return end
local f=Instance.new("Frame")
f.AnchorPoint=Vector2.new(0.5,0.5)
f.Size=UDim2.new(0,d,0,2)
f.Position=UDim2.new(0,(p1.X+p2.X)/2,0,(p1.Y+p2.Y)/2)
f.Rotation=math.deg(math.atan2(p2.Y-p1.Y,p2.X-p1.X))
f.BackgroundColor3=Color3.fromRGB(77,255,242)
f.BorderSizePixel=0
f.ZIndex=1
f.Parent=bullets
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
local shots={}
local trails={}
local function isShot(o)
if not o:IsA("BasePart") then return false end
local n=string.lower(o.Name)
for _,k in ipairs({"bullet","projectile","tracer","ray","beam","arrow","shell","shot"}) do
if string.find(n,k,1,true) then return true end
end
return false
end
local function watch(o)
if o:IsA("Trail") then
table.insert(trails,o)
elseif isShot(o) then
shots[o]={p=o.Position,t=0}
end
end
workspace.DescendantAdded:Connect(watch)
for _,d in ipairs(workspace:GetDescendants()) do
watch(d)
end
local ownRp=RaycastParams.new()
ownRp.FilterType=Enum.RaycastFilterType.Exclude
ownRp.IgnoreWater=true
local function ownShot()
if not drawTrail then return end
local cam=workspace.CurrentCamera
if not cam then return end
local vp=cam.ViewportSize
local ray=cam:ViewportPointToRay(vp.X*0.5,vp.Y*0.5)
if lp.Character then
ownRp.FilterDescendantsInstances={lp.Character}
else
ownRp.FilterDescendantsInstances={}
end
local hit=workspace:Raycast(ray.Origin,ray.Direction*2000,ownRp)
local to=hit and hit.Position or (ray.Origin+ray.Direction*600)
local sx,sy,sz=cam:WorldToViewportPoint(to)
if sz<=0 then return end
addTrail(Vector2.new(vp.X*0.5,vp.Y*0.5),Vector2.new(sx,sy))
end
UIS.InputBegan:Connect(function(i,gpe)
if gpe then return end
if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
ownShot()
end
end)
local function hookTools(ch)
for _,d in ipairs(ch:GetDescendants()) do
if d:IsA("Tool") then
d.Activated:Connect(ownShot)
end
end
end
for _,pl in pairs(P:GetPlayers()) do
if pl.Character then hookTools(pl.Character) end
pl.CharacterAdded:Connect(function(ch)
task.wait(0.3)
hookTools(ch)
end)
end
local rp=RaycastParams.new()
rp.FilterType=Enum.RaycastFilterType.Exclude
rp.IgnoreWater=true
local function canSee(cam,ch)
local head=ch:FindFirstChild("Head")
if not head then return false end
local list={}
if lp.Character then list[#list+1]=lp.Character end
list[#list+1]=ch
rp.FilterDescendantsInstances=list
return workspace:Raycast(cam.CFrame.Position,head.Position-cam.CFrame.Position,rp)==nil
end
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
if ang<=bestAng and (not aimWall or canSee(cam,ch)) then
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
local aimTarget=nil
RunService.RenderStepped:Connect(function(dt)
local cam=workspace.CurrentCamera
if not cam then return end
if not aimOn then
aimTarget=nil
if ring.Visible then ring.Visible=false end
return
end
local half=cam.ViewportSize.Y*0.5
local r=math.tan(math.rad(cfg.fov/2))/math.max(math.tan(math.rad(cam.FieldOfView/2)),1e-3)*half
r=math.clamp(r,4,half*1.6)
local rs=UDim2.fromOffset(r*2,r*2)
if not ring.Visible then ring.Visible=true end
if ring.Size~=rs then ring.Size=rs end
local t=pickTarget(cam)
aimTarget=t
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
local sl=Instance.new("Frame")
sl.AnchorPoint=Vector2.new(0.5,0.5)
sl.BackgroundColor3=Color3.fromRGB(60,255,120)
sl.BorderSizePixel=0
sl.Visible=false
sl.ZIndex=8
sl.Parent=gui
t.line=sl
t.vis=false
return t
end
local function hideEsp(t)
if t.vis then
t.box.Visible=false
t.hpBg.Visible=false
t.name.Visible=false
t.dist.Visible=false
t.line.Visible=false
t.vis=false
end
end
local xrayCh={}
local function setXrayModel(ch,on)
if on then
if xrayCh[ch] then return end
local h=Instance.new("Highlight")
h.Name="DoubaoXray"
h.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
h.FillColor=C_BOX
h.FillTransparency=0.55
h.OutlineColor=Color3.fromRGB(255,0,0)
h.OutlineTransparency=0
h.Adornee=ch
h.Parent=ch
xrayCh[ch]=h
else
local h=xrayCh[ch]
if h then
h:Destroy()
xrayCh[ch]=nil
end
end
end
local function charHeight(ch)
local y=dimCache[ch]
if y then return y end
local ok,yy=pcall(function()
local _,dim=ch:GetBoundingBox()
return dim.Y
end)
y=ok and yy or 6
dimCache[ch]=y
return y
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
local dimY=charHeight(ch)
local center=project(cam,pos)
local topP=project(cam,pos+Vector3.new(0,dimY/2,0))
local botP=project(cam,pos-Vector3.new(0,dimY/2,0))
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
local lineH=math.max(10,math.floor(14*k))
local font=math.clamp(math.floor(12*k+0.5),8,20)
local fontD=math.clamp(math.floor(11*k+0.5),8,18)
local txtW=math.max(60,math.floor(130*k))
local pad=math.max(0,math.floor(3*k))
if t.box.Visible~=espBox then t.box.Visible=espBox end
local bp=UDim2.fromOffset(x-pad,y-pad)
local bsz=UDim2.fromOffset(w+pad*2,h+pad*2)
if t.bp~=bp then
t.box.Position=bp
t.bp=bp
end
if t.bsz~=bsz then
t.box.Size=bsz
t.bsz=bsz
end
if t.strT~=0 then
t.stroke.Transparency=0
t.strT=0
end
local sth=k>1.35 and 2 or 1
if t.sth~=sth then
t.stroke.Thickness=sth
t.sth=sth
end
local scol=hpColor(frac)
if t.scol~=scol then
t.stroke.Color=scol
t.scol=scol
end
local canHp=espHpOn and hum~=nil
if t.hpBg.Visible~=canHp then t.hpBg.Visible=canHp end
if canHp then
local barW=math.max(6,math.floor(9*k))
local hbp=UDim2.fromOffset(x-gap-barW,y-1)
local hbs=UDim2.fromOffset(barW,barW)
if t.hbp~=hbp then
t.hpBg.Position=hbp
t.hbp=hbp
end
if t.hbs~=hbs then
t.hpBg.Size=hbs
t.hbs=hbs
end
if t.hfrac~=frac then
t.hpFill.Size=UDim2.new(1,0,frac,0)
t.hpFill.Position=UDim2.new(0,0,1-frac,0)
t.hfrac=frac
end
if t.hcol~=scol then
t.hpFill.BackgroundColor3=scol
t.hcol=scol
end
end
if t.name.Visible~=espNameOn then t.name.Visible=espNameOn end
if t.nt~=pl.Name then
t.name.Text=pl.Name
t.nt=pl.Name
end
if t.nf~=font then
t.name.TextSize=font
t.nf=font
end
local ns=UDim2.fromOffset(txtW,lineH)
if t.ns~=ns then
t.name.Size=ns
t.ns=ns
end
local np=UDim2.fromOffset(x+w/2-txtW/2,y-lineH-2)
if t.np~=np then
t.name.Position=np
t.np=np
end
if t.dist.Visible~=espDistOn then t.dist.Visible=espDistOn end
local dtxt=math.floor(dist).."m"
if t.dt~=dtxt then
t.dist.Text=dtxt
t.dt=dtxt
end
if t.df~=fontD then
t.dist.TextSize=fontD
t.df=fontD
end
if t.ds~=ns then
t.dist.Size=ns
t.ds=ns
end
local dp=UDim2.fromOffset(x+w/2-txtW/2,y+h+2)
if t.dp~=dp then
t.dist.Position=dp
t.dp=dp
end
if snapOn then
local sx=cam.ViewportSize.X*SNAP_X
local ex=x+w/2
local ey=y
local dx=ex-sx
local dy=ey-SNAP_Y
local len=math.sqrt(dx*dx+dy*dy)
local ls=UDim2.new(0,len,0,1)
local lp2=UDim2.fromOffset((sx+ex)/2,(SNAP_Y+ey)/2)
if t.ls~=ls then
t.line.Size=ls
t.ls=ls
end
if t.lp~=lp2 then
t.line.Position=lp2
t.lp=lp2
end
local lr=math.deg(math.atan2(dy,dx))
if t.lr~=lr then
t.line.Rotation=lr
t.lr=lr
end
if not t.line.Visible then t.line.Visible=true end
elseif t.line.Visible then
t.line.Visible=false
end
t.vis=true
return true
end
local ESP_TICK=0.01
local tk=0
task.spawn(function()
while gui.Parent do
local cam=workspace.CurrentCamera
if cam then
local okT=false
if aimrayOn and aimOn and aimTarget then
local td=(aimTarget.pos-cam.CFrame.Position).Magnitude
local b=td<=RAY_MAX and project(cam,aimTarget.pos) or nil
if b then
local a=Vector2.new(cam.ViewportSize.X*0.5,cam.ViewportSize.Y*0.5)
local d=(b-a).Magnitude
if d>1 then
local tc=tgtColor(td)
aimLine.Size=UDim2.new(0,d,0,1)
aimLine.Position=UDim2.fromOffset((a.X+b.X)/2,(a.Y+b.Y)/2)
aimLine.Rotation=math.deg(math.atan2(b.Y-a.Y,b.X-a.X))
aimLine.BackgroundColor3=tc
aimLine.Visible=true
aimDot.Size=UDim2.fromOffset(4,4)
aimDot.Position=UDim2.fromOffset(b.X,b.Y)
aimDot.BackgroundColor3=tc
aimDot.Visible=true
okT=true
end
end
end
if not okT then
aimLine.Visible=false
aimDot.Visible=false
end
local alive={}
for _,pl in ipairs(P:GetPlayers()) do
if pl~=lp then
local ok=updateEsp(pl,cam)
if ok then alive[pl]=true end
end
end
if cntOn then
local n=0
for _ in pairs(alive) do n=n+1 end
cntLabel.Text="人数 "..n
cntLabel.Visible=true
else
cntLabel.Visible=false
end
for pl,t in pairs(espCache) do
if not alive[pl] then
t.box:Destroy()
t.hpBg:Destroy()
t.name:Destroy()
t.dist:Destroy()
t.line:Destroy()
local ch=pl.Character
if ch then
local hx=ch:FindFirstChild("DoubaoXray")
if hx then hx:Destroy() end
end
espCache[pl]=nil
end
end
if drawTrail then
tk=tk+1
for o,st in pairs(shots) do
if not o.Parent then
shots[o]=nil
else
local cur=o.Position
if (cur-st.p).Magnitude>0.5 then
local a=project(cam,st.p)
local b=project(cam,cur)
if a and b then addTrail(a,b) end
st.p=cur
end
st.t=st.t+ESP_TICK
if st.t>2 then shots[o]=nil end
end
end
if tk%3==0 then
for i=#trails,1,-1 do
local tr=trails[i]
if not tr.Parent then
table.remove(trails,i)
elseif tr.Enabled and tr.Attachment0 and tr.Attachment1 then
local a=project(cam,tr.Attachment0.WorldPosition)
local b=project(cam,tr.Attachment1.WorldPosition)
if a and b then addTrail(a,b) end
end
end
end
end
end
task.wait(ESP_TICK)
end
end)
