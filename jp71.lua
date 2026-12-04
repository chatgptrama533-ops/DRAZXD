local function __jpErr(msg)
pcall(function()local o=game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("JP_Loading")if o then o:Destroy()end end)
pcall(function()if writefile then writefile("JoodPiece_Log_FATAL.txt",os.date("%H:%M:%S").." [FATAL] "..tostring(msg))end end)
pcall(function()
local g=Instance.new("ScreenGui")
g.Name="JP_Err"; g.ResetOnSpawn=false; g.DisplayOrder=1000; g.IgnoreGuiInset=true
g.Parent=game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local t=Instance.new("TextButton")
t.Size=UDim2.new(1,-20,0,110); t.Position=UDim2.new(0,10,0,10)
t.BackgroundColor3=Color3.fromRGB(170,40,40); t.TextColor3=Color3.new(1,1,1)
t.TextWrapped=true; t.TextSize=15; t.Font=Enum.Font.SourceSansBold
t.Text=msg .. "\n(แตะเพื่อปิด)"; t.Parent=g
t.MouseButton1Click:Connect(function()g:Destroy()end)
end)
end
local __ok,__err=pcall(function()
local Players=game:GetService("Players")
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local RunService=game:GetService("RunService")
local UserInputService=game:GetService("UserInputService")
local HttpService=game:GetService("HttpService")
local VIM,VirtualUser
pcall(function()VIM=game:GetService("VirtualInputManager")end)
pcall(function()VirtualUser=game:GetService("VirtualUser")end)
local LP=Players.LocalPlayer
while not LP do
task.wait()
LP=Players.LocalPlayer
end
local GENV=(getgenv and getgenv())or _G
if type(GENV.__JoodAuto)=="table" and type(GENV.__JoodAuto.Destroy)=="function" then
pcall(GENV.__JoodAuto.Destroy)
end
local JP={Alive=true,Conns={}}
GENV.__JoodAuto=JP
local TweenService=game:GetService("TweenService")
local LOAD_SECS=10
local T_START=os.clock()
do
local function mk(class,props,parent)
local o=Instance.new(class)
for k,v in pairs(props)do o[k]=v end
if parent then o.Parent=parent end
return o
end
local TS=TweenService
local acc,acc2=Color3.fromRGB(92,140,255),Color3.fromRGB(170,110,255)
local good=Color3.fromRGB(80,220,150)
local WH=Color3.new(1,1,1)
local GR=Color3.fromRGB(150,158,180)
local function T(o,props,t,style,dir,delay)
pcall(function()TS:Create(o,TweenInfo.new(t,style or Enum.EasingStyle.Quad,dir or Enum.EasingDirection.Out,0,false,delay or 0),props):Play()end)
end
local function L(o,props,t,rev,style,delay)
pcall(function()TS:Create(o,TweenInfo.new(t,style or Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,rev and true or false,delay or 0),props):Play()end)
end
local g=mk("ScreenGui",{Name="JP_Loading",ResetOnSpawn=false,DisplayOrder=1001,IgnoreGuiInset=true},LP:WaitForChild("PlayerGui"))
JP.LoadGui=g
pcall(function()g.ScreenInsets=Enum.ScreenInsets.None end)
local root=mk("CanvasGroup",{Name="Root",Size=UDim2.new(1,0,1,0),BackgroundColor3=Color3.fromRGB(7,9,18),BackgroundTransparency=0.04,BorderSizePixel=0,GroupTransparency=1},g)
JP.LoadCard=root
T(root,{GroupTransparency=0},0.5)
local bgg=mk("UIGradient",{Rotation=35,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(8,10,22)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(22,16,46)),ColorSequenceKeypoint.new(1,Color3.fromRGB(8,12,28))})},root)
L(bgg,{Rotation=215},9,true,Enum.EasingStyle.Sine)
-- aurora blobs
local blobs={
{Color3.fromRGB(70,110,255),0.18,0.25,0.55},
{Color3.fromRGB(170,90,255),0.82,0.7,0.5},
{Color3.fromRGB(40,200,200),0.6,0.15,0.4},
}
for i,b in ipairs(blobs)do
local sz=b[4]
local bl=mk("Frame",{Size=UDim2.new(sz,0,sz * 1.6,0),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(b[2],0,b[3],0),BackgroundColor3=b[1],BackgroundTransparency=0.88,BorderSizePixel=0},root)
mk("UICorner",{CornerRadius=UDim.new(1,0)},bl)
L(bl,{Position=UDim2.new(b[2]+ (i % 2==0 and 0.12 or -0.12),0,b[3]+ (i==2 and -0.2 or 0.2),0),BackgroundTransparency=0.8},5 + i * 1.5,true)
end
-- rising particles
for i=1,46 do
local s=math.random(2,6)
local x=math.random()
local dot=mk("Frame",{Size=UDim2.new(0,s,0,s),Position=UDim2.new(x,0,1.05,0),BackgroundColor3=(i % 3==0)and WH or((i % 2==0)and acc or acc2),BackgroundTransparency=0.25 + math.random()* 0.5,BorderSizePixel=0},root)
mk("UICorner",{CornerRadius=UDim.new(1,0)},dot)
pcall(function()
TS:Create(dot,TweenInfo.new(4 + math.random()* 6,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1,false,math.random()* 5),{Position=UDim2.new(x + (math.random()- 0.5)* 0.1,0,-0.05,0)}):Play()
end)
end
-- scan line
local scan=mk("Frame",{Size=UDim2.new(1,0,0,2),Position=UDim2.new(0,0,-0.02,0),BackgroundColor3=acc,BackgroundTransparency=0.8,BorderSizePixel=0},root)
pcall(function()TS:Create(scan,TweenInfo.new(3.2,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1,false,0),{Position=UDim2.new(0,0,1.02,0)}):Play()end)
-- card
local glow=mk("Frame",{Name="Glow",Size=UDim2.new(0,516,0,326),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,0),BackgroundColor3=acc2,BackgroundTransparency=0.9,BorderSizePixel=0},root)
mk("UICorner",{CornerRadius=UDim.new(0,26)},glow)
L(glow,{BackgroundTransparency=0.78,Size=UDim2.new(0,540,0,344)},1.6,true)
local card=mk("Frame",{Name="Card",Size=UDim2.new(0,500,0,310),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,0),BackgroundColor3=Color3.fromRGB(13,15,24),BackgroundTransparency=0.05,BorderSizePixel=0},root)
mk("UICorner",{CornerRadius=UDim.new(0,22)},card)
local cs=mk("UIStroke",{Thickness=2.5,Color=WH},card)
local cg=mk("UIGradient",{Color=ColorSequence.new(acc,acc2)},cs)
L(cg,{Rotation=360},3,false,Enum.EasingStyle.Linear)
local csc=mk("UIScale",{Scale=0.7},card)
T(csc,{Scale=1},0.7,Enum.EasingStyle.Back)
-- logo
local logo=mk("Frame",{Size=UDim2.new(0,84,0,84),Position=UDim2.new(0.5,-42,0,14),BackgroundTransparency=1,BorderSizePixel=0},card)
local ring=mk("Frame",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,BorderSizePixel=0},logo)
mk("UICorner",{CornerRadius=UDim.new(1,0)},ring)
local rs=mk("UIStroke",{Thickness=4,Color=WH},ring)
local rg=mk("UIGradient",{Color=ColorSequence.new(acc,acc2),Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.7,0.9),NumberSequenceKeypoint.new(1,1)})},rs)
L(rg,{Rotation=360},1.1,false,Enum.EasingStyle.Linear)
local ring2=mk("Frame",{Size=UDim2.new(0.74,0,0.74,0),Position=UDim2.new(0.13,0,0.13,0),BackgroundTransparency=1,BorderSizePixel=0},logo)
mk("UICorner",{CornerRadius=UDim.new(1,0)},ring2)
local rs2=mk("UIStroke",{Thickness=2,Color=WH},ring2)
local rg2=mk("UIGradient",{Color=ColorSequence.new(acc2,acc),Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.5,1),NumberSequenceKeypoint.new(1,0.6)})},rs2)
L(rg2,{Rotation=-360},1.7,false,Enum.EasingStyle.Linear)
local orbit=mk("Frame",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,BorderSizePixel=0},logo)
for i=0,5 do
local a=math.rad(i * 60)
local d=mk("Frame",{Size=UDim2.new(0,6,0,6),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5 + math.cos(a)* 0.58,0,0.5 + math.sin(a)* 0.58,0),BackgroundColor3=(i % 2==0)and acc or acc2,BorderSizePixel=0},orbit)
mk("UICorner",{CornerRadius=UDim.new(1,0)},d)
end
L(orbit,{Rotation=360},4,false,Enum.EasingStyle.Linear)
local jl=mk("TextLabel",{BackgroundTransparency=1,Size=UDim2.new(1,0,1,0),Text="J",Font=Enum.Font.SourceSansBold,TextSize=40,TextColor3=WH,BorderSizePixel=0},logo)
mk("UIGradient",{Color=ColorSequence.new(acc,acc2),Rotation=90},jl)
local jsc=mk("UIScale",{Scale=1},jl)
L(jsc,{Scale=1.16},0.8,true)
-- title (letter by letter)
local tf=mk("Frame",{Size=UDim2.new(1,0,0,40),Position=UDim2.new(0,0,0,104),BackgroundTransparency=1,BorderSizePixel=0},card)
mk("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Center,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,1)},tf)
local word="JOOD PIECE"
local letters={}
for i=1,#word do
local ch=string.sub(word,i,i)
local w=(ch==" ")and 14 or 25
local holder=mk("Frame",{LayoutOrder=i,BackgroundTransparency=1,Size=UDim2.new(0,w,0,38),BorderSizePixel=0},tf)
local lb=mk("TextLabel",{BackgroundTransparency=1,Size=UDim2.new(1,0,1,0),Text=ch,Font=Enum.Font.SourceSansBold,TextSize=34,TextColor3=WH,TextTransparency=1,BorderSizePixel=0},holder)
local t=i / #word
mk("UIGradient",{Color=ColorSequence.new(Color3.fromRGB(110 + math.floor(t * 60),150 - math.floor(t * 30),255),Color3.fromRGB(150 + math.floor(t * 40),120,255)),Rotation=90},lb)
letters[#letters + 1]=lb
task.delay(0.5 + i * 0.06,function()
if lb.Parent then T(lb,{TextTransparency=0},0.3)end
end)
end
task.spawn(function()
task.wait(1.4)
local t0=os.clock()
while JP.Alive and not JP.Ready and root.Parent do
local now=os.clock()- t0
for i,lb in ipairs(letters)do
local y=math.sin(now * 3 + i * 0.55)* 2.5
lb.Position=UDim2.new(0,0,0,y)
end
task.wait()
end
end)
mk("TextLabel",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,16),Position=UDim2.new(0,0,0,146),Text="ออโต้ฟาร์ม  •  ตกปลา  •  บอส  •  เสกบอส   |   by DRAZ_RAGE",Font=Enum.Font.SourceSans,TextSize=13,TextColor3=GR,BorderSizePixel=0},card)
-- step pills
local pf=mk("Frame",{Size=UDim2.new(1,-30,0,28),Position=UDim2.new(0,15,0,172),BackgroundTransparency=1,BorderSizePixel=0},card)
mk("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Center,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6)},pf)
local steps={"โหลดข้อมูลเกม","เชื่อมต่อระบบ","สร้างหน้าต่าง","เกือบพร้อมแล้ว"}
local pills={}
for i,name in ipairs(steps)do
local pl=mk("Frame",{LayoutOrder=i,Size=UDim2.new(0,108,0,26),BackgroundColor3=Color3.fromRGB(26,30,44),BorderSizePixel=0},pf)
mk("UICorner",{CornerRadius=UDim.new(1,0)},pl)
local st=mk("UIStroke",{Thickness=1.5,Color=Color3.fromRGB(50,56,78)},pl)
local tl=mk("TextLabel",{BackgroundTransparency=1,Size=UDim2.new(1,0,1,0),Text="○  " .. name,Font=Enum.Font.SourceSansBold,TextSize=12,TextColor3=GR,BorderSizePixel=0},pl)
pills[i]={frame=pl,stroke=st,label=tl,name=name,state=0}
end
local function setPill(i,state)
local p=pills[i]
if p.state==state then return end
p.state=state
if state==1 then
p.label.Text="◉  " .. p.name
T(p.label,{TextColor3=WH},0.2)
T(p.stroke,{Color=acc},0.2)
T(p.frame,{BackgroundColor3=Color3.fromRGB(34,44,82)},0.2)
elseif state==2 then
p.label.Text="✔  " .. p.name
T(p.label,{TextColor3=good},0.2)
T(p.stroke,{Color=good},0.2)
T(p.frame,{BackgroundColor3=Color3.fromRGB(22,48,40)},0.2)
local sc=mk("UIScale",{Scale=1.12},p.frame)
T(sc,{Scale=1},0.3,Enum.EasingStyle.Back)
end
end
-- bar
local status=mk("TextLabel",{BackgroundTransparency=1,Size=UDim2.new(0.7,0,0,18),Position=UDim2.new(0,22,0,208),Text="กำลังโหลด...",Font=Enum.Font.SourceSansBold,TextSize=15,TextColor3=Color3.fromRGB(240,243,250),TextXAlignment=Enum.TextXAlignment.Left,BorderSizePixel=0},card)
local pct=mk("TextLabel",{BackgroundTransparency=1,Size=UDim2.new(0,90,0,22),Position=UDim2.new(1,-112,0,206),Text="0%",Font=Enum.Font.SourceSansBold,TextSize=22,TextColor3=WH,TextXAlignment=Enum.TextXAlignment.Right,BorderSizePixel=0},card)
mk("UIGradient",{Color=ColorSequence.new(acc,acc2),Rotation=0},pct)
local FIRE1,FIRE2,FIRE3=Color3.fromRGB(255,200,60),Color3.fromRGB(255,120,40),Color3.fromRGB(230,50,50)
local track=mk("Frame",{Size=UDim2.new(1,-44,0,6),Position=UDim2.new(0,22,0,276),BackgroundColor3=Color3.fromRGB(32,36,54),BorderSizePixel=0},card)
mk("UICorner",{CornerRadius=UDim.new(0,3)},track)
local fill=mk("Frame",{Size=UDim2.new(0,0,1,0),BackgroundColor3=WH,BorderSizePixel=0},track)
mk("UICorner",{CornerRadius=UDim.new(0,3)},fill)
local fg=mk("UIGradient",{Color=ColorSequence.new({ColorSequenceKeypoint.new(0,FIRE3),ColorSequenceKeypoint.new(0.6,FIRE2),ColorSequenceKeypoint.new(1,FIRE1)})},fill)
L(fg,{Offset=Vector2.new(0.12,0)},0.5,true)
local glowB=mk("Frame",{Size=UDim2.new(0,70,0,70),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,0,0.5,0),BackgroundColor3=FIRE2,BackgroundTransparency=0.82,BorderSizePixel=0},track)
mk("UICorner",{CornerRadius=UDim.new(1,0)},glowB)
L(glowB,{BackgroundTransparency=0.7,Size=UDim2.new(0,82,0,82)},0.35,true)
local vp=mk("ViewportFrame",{Name="PhoenixVP",Size=UDim2.new(0,128,0,88),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,0,0.5,-30),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,Ambient=Color3.fromRGB(255,215,190),LightColor=Color3.new(1,1,1)},track)
local pcam=Instance.new("Camera")
pcam.FieldOfView=42
pcam.CFrame=CFrame.lookAt(Vector3.new(0,1.6,11.5),Vector3.new(0,0.2,0))
pcam.Parent=vp
vp.CurrentCamera=pcam
local function bp(size,col,mesh,mat)
local p=Instance.new("Part")
p.Anchored=true
p.CanCollide=false
p.CanQuery=false
p.CanTouch=false
p.Size=size
p.Color=col
p.Material=mat or Enum.Material.Neon
p.TopSurface=Enum.SurfaceType.Smooth
p.BottomSurface=Enum.SurfaceType.Smooth
if mesh then
local m=Instance.new("SpecialMesh")
m.MeshType=mesh
m.Parent=p
end
p.Parent=vp
return p
end
local SPH=Enum.MeshType.Sphere
local V3=Vector3.new
local body=bp(V3(3.0,1.5,1.5),Color3.fromRGB(255,110,40),SPH)
local head=bp(V3(1.1,1.0,1.0),Color3.fromRGB(255,200,60),SPH)
local beak=bp(V3(0.8,0.3,0.3),Color3.fromRGB(255,170,30),SPH,Enum.Material.SmoothPlastic)
local eyeA=bp(V3(0.24,0.24,0.24),Color3.fromRGB(20,10,10),SPH,Enum.Material.SmoothPlastic)
local eyeB=bp(V3(0.24,0.24,0.24),Color3.fromRGB(20,10,10),SPH,Enum.Material.SmoothPlastic)
local crest={}
for k=1,3 do
crest[k]=bp(V3(1.2,0.12,0.22),Color3.fromRGB(255,230 - k * 35,60),nil)
end
local wings={}
for _,sd in ipairs({1,-1})do
wings[sd]={}
for k=0,5 do
local L=3.4 - k * 0.42
wings[sd][k]={part=bp(V3(1.0,0.09,L),Color3.fromRGB(255,215 - k * 32,50),nil),L=L}
end
end
local tails={}
for j=1,4 do
local len=2.8 - j * 0.25
tails[j]={part=bp(V3(len,0.1,0.34),Color3.fromRGB(255,150 - j * 22,45),nil),len=len}
end
local function birdUpdate(t)
local base=CFrame.new(0,0.25 * math.sin(t * 4.5),0)*CFrame.Angles(0,math.rad(-24),math.rad(5)* math.sin(t * 9))
body.CFrame=base
head.CFrame=base*CFrame.new(1.75,0.55,0)
beak.CFrame=base*CFrame.new(2.45,0.5,0)
eyeA.CFrame=base*CFrame.new(2.0,0.78,0.42)
eyeB.CFrame=base*CFrame.new(2.0,0.78,-0.42)
for k=1,3 do
crest[k].CFrame=base*CFrame.new(1.25 - 0.18 * k,1.1 + 0.1 * k,0)*CFrame.Angles(0,0,math.rad(-18 - k * 12 + math.sin(t * 6 + k)* 6))
end
for sd,list in pairs(wings)do
for k=0,5 do
local w=list[k]
local phi=math.rad(50)* math.sin(t * 9 - k * 0.45)+ math.rad(6)
w.part.CFrame=base*CFrame.new(0.4,0.45,0)*CFrame.Angles(sd * phi,0,0)*CFrame.new(-0.2 - k * 0.42,0,sd *(w.L / 2 + 0.3))
end
end
for j=1,4 do
local tl=tails[j]
local yaw=math.rad((j - 2.5)* 13 + math.sin(t * 5 + j)* 5)
tl.part.CFrame=base*CFrame.new(-1.4,-0.05,0)*CFrame.Angles(0,yaw,0)*CFrame.new(-tl.len / 2,0,0)
end
end
birdUpdate(0)
local birdT0=os.clock()
local birdConn
birdConn=RunService.RenderStepped:Connect(function()
if not JP.Alive or JP.Ready or not vp.Parent then
birdConn:Disconnect()
return
end
birdUpdate(os.clock()- birdT0)
end)
local function ember(p)
local sz=math.random(3,7)
local col=(math.random(1,3)==1)and FIRE1 or((math.random(1,2)==1)and FIRE2 or FIRE3)
local e=mk("Frame",{Size=UDim2.new(0,sz,0,sz),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(p,-30,0.5,-26 + math.random(-10,10)),BackgroundColor3=col,BackgroundTransparency=0.1,BorderSizePixel=0,ZIndex=4},track)
mk("UICorner",{CornerRadius=UDim.new(1,0)},e)
local dur=0.5 + math.random()* 0.4
T(e,{Position=UDim2.new(p,-30 - math.random(25,60),0.5,-26 + math.random(-34,6)),BackgroundTransparency=1,Size=UDim2.new(0,1,0,1)},dur,Enum.EasingStyle.Quad)
task.delay(dur + 0.05,function()pcall(function()e:Destroy()end)end)
end
local tip=mk("TextLabel",{BackgroundTransparency=1,Size=UDim2.new(1,-20,0,16),Position=UDim2.new(0,10,0,292),Text="",Font=Enum.Font.SourceSans,TextSize=13,TextColor3=GR,BorderSizePixel=0},card)
local ver=mk("TextLabel",{BackgroundTransparency=1,Size=UDim2.new(1,-24,0,14),Position=UDim2.new(0,12,1,-22),Text="JOOD PIECE  •  DRAZ_RAGE",Font=Enum.Font.SourceSansBold,TextSize=11,TextColor3=Color3.fromRGB(90,98,126),TextXAlignment=Enum.TextXAlignment.Right,BorderSizePixel=0},root)
ver.AnchorPoint=Vector2.new(0,0)
ver.Position=UDim2.new(0,12,1,-22)
local tips={"ลากมุมขวาล่างของหน้าต่างเพื่อปรับขนาด","แตะปุ่ม JP เพื่อซ่อน/แสดงเมนู","แตะปุ่มวงกลมสีที่หัวหน้าต่างเพื่อเปลี่ยนธีม","เปิด \"ออโต้รวมมอน\" ให้ฟาร์มเร็วขึ้น","ออโต้ตกปลากดเข้า FishingSpot ให้เอง"}
task.spawn(function()
local shown,tn,lastTip=0,1,os.clock()
local phxDone=false
tip.Text="💡 " .. tips[1]
while JP.Alive and not JP.Ready and root.Parent do
local p=math.clamp((os.clock()- T_START)/ LOAD_SECS,0,1)
shown=shown +(p - shown)* 0.2
fill.Size=UDim2.new(shown,0,1,0)
local px=math.clamp(shown,0.03,0.97)
vp.Position=UDim2.new(px,0,0.5,-30)
glowB.Position=UDim2.new(px,0,0.5,-20)
if p < 1 then ember(px)end
local idx=(p < 0.3)and 1 or(p < 0.6)and 2 or(p < 0.9)and 3 or 4
if p >=1 then idx=5 end
for i=1,4 do
setPill(i,(i < idx)and 2 or((i==idx)and 1 or 0))
end
local pc=math.floor(p * 100)
pct.Text=pc .. "%"
status.Text=(p >=1)and "พร้อมแล้ว!" or(steps[idx].. "...")
if p >=1 and not phxDone then
phxDone=true
for _=1,16 do ember(0.97)end
end
if os.clock()- lastTip > 2.6 then
lastTip=os.clock()
tn=tn % #tips + 1
T(tip,{TextTransparency=1},0.2)
task.delay(0.22,function()
tip.Text="💡 " .. tips[tn]
T(tip,{TextTransparency=0},0.25)
end)
end
task.wait(0.03)
end
end)
end
local X={}
X.THAI={
["Starter Island"]="เกาะเริ่มต้น",["Buggy Island"]="เกาะบากี้",["Minecraft Island"]="เกาะมายคราฟ",
["Tree Island"]="เกาะต้นไม้",["Event Rerun"]="เกาะอีเวนต์รีรัน",["Halloween Island"]="เกาะฮาโลวีน",
["Rock Island"]="เกาะหิน",["Cave Island"]="เกาะถ้ำ",["Event Island"]="เกาะอีเวนต์",
["AllNew Island"]="เกาะออลนิว",["SixSeven Island"]="เกาะซิกซ์เซเว่น",["Morioh Island"]="เกาะโมริโอ",
["DIO Island"]="เกาะดีโอ",["Dark Island"]="เกาะมืด",["Beast Island"]="เกาะสัตว์ร้าย",
["Boss Island"]="เกาะบอส",["City Island"]="เกาะเมือง",["Ninja Island"]="เกาะนินจา",
["Test Island"]="เกาะเทสต์",["Adam Island"]="เกาะอดัม",["Rush Island"]="เกาะรัช",
["Key Island"]="เกาะกุญแจ",["Werewolf Island"]="เกาะมนุษย์หมาป่า",["Slayer Island"]="เกาะนักล่าอสูร",
["CurseWomb Island"]="เกาะครรภ์สาป",["USA Island"]="เกาะอเมริกา",["Clover Island"]="เกาะโคลเวอร์",
["Cosmic Island"]="เกาะจักรวาล",["Colosseum Island"]="เกาะโคลอสเซียม",["April Island"]="เกาะเมษา",
}
X.ICON={
["Starter Island"]="🌱",["Buggy Island"]="🤡",["Minecraft Island"]="⛏️",["Tree Island"]="🌳",
["Event Rerun"]="🎪",["Halloween Island"]="🎃",["Rock Island"]="⛰️",["Cave Island"]="🦇",
["Event Island"]="🎉",["AllNew Island"]="🆕",["SixSeven Island"]="🔢",["Morioh Island"]="🏘️",
["DIO Island"]="🧛",["Dark Island"]="🌑",["Beast Island"]="🐗",["Boss Island"]="👹",
["City Island"]="🏙️",["Ninja Island"]="🍥",["Test Island"]="🧪",["Adam Island"]="🍎",
["Rush Island"]="🏃",["Key Island"]="🔑",["Werewolf Island"]="🐺",["Slayer Island"]="🗡️",
["CurseWomb Island"]="👁️",["USA Island"]="🗽",["Clover Island"]="🍀",["Cosmic Island"]="🌌",
["Colosseum Island"]="🏛️",["April Island"]="🃏",
}
X.islLabel=function(isl)
return (X.ICON[isl.name]or "🏝️") .. " " .. (X.THAI[isl.name]or isl.name)
end
X.DEFAULT_SPOT=Vector3.new(2208,9,1798)
X.ISLAND_CAP={["Rock Island"]=2}
X.VON_ISLAND="April Island"
X.vonMode=false
X.vonStats={summoned=0,coolUntil=0}
local function track(conn)
JP.Conns[#JP.Conns + 1]=conn
return conn
end
local FILE="JoodPiece_AutoFarmFish.json"
local CFG={
weapon="",
skills={"Z","X","C","V"},
islands={},
distance=4,
height=0,
spawnWait=5,
noDamageTimeout=15,
mobTimeout=300,
verifyTimeout=1.0,
biteInterval=0.08,
enterKey="E",
uiW=0,
uiH=0,
theme=1,
fontScale=1.1,
phoenixOrbit=true,
phoenixFlip=false,
fishSpot=nil,
groupOverride={},
holdTime=5.5,
warpWait=1.5,
storeInterval=5,
autoStore=false,
storeProtect=true,
bossTour=true,
bossNoDamage=40,
bossMaxTime=900,
autoRod=false,
autoChest=false,
autoCodes=true,
chestBulk=1,
chestInterval=3,
chestReserve=0,
respawnWait=45,
autoGather=false,
gatherInterval=0.1,
jpMovable=false,
jpPos=nil,
smooth=false,
antiAfk=true,
autoRejoin=true,rejoinMove=true,musicId="",musicVol=0.6,musicLoop=true,musicList={},musicNames={},musicDead={},musicSeeded=false,musicSeedVer=0,rejoinDelay=4,resumeAt=0,resumeMode="",
noShake=false,
hideDmg=false,
muteMusic=false,
fullbright=false,
hidePlayers=false,
autoBuso=false,
fpsCap=0,
jpShowFps=true,
lapCountdown=5,
islandStay=7,
lockNearest=true,
timedBoss=true,
timedBossEvery=300,
vonPos=nil,
vonNeed=1,
noGather={},
autoStats=false,
statAmount=100,
statInterval=0.25,
statTarget={Melee=0,Health=0,Weapon=0,Special=0},
oreSell=false,
lang="th",
oreSellMin=1,
rareOres={["Gold Ore"]=true,["Diamond Ore"]=true,["Iron Ore"]=false,["Coal Ore"]=false},
}
local function loadCfg()
if not(isfile and readfile)then return end
local okExists,exists=pcall(isfile,FILE)
if not(okExists and exists)then return end
local ok,data=pcall(function()return HttpService:JSONDecode(readfile(FILE))end)
if not ok or type(data)~="table" then return end
for k,v in pairs(data)do
if CFG[k] ~=nil or k=="fishSpot" or k=="jpPos" or k=="vonPos" then
CFG[k]=v
end
end
if type(CFG.skills)~="table" then CFG.skills={"Z","X","C","V"}end
for i=1,4 do
if type(CFG.skills[i])~="string" then CFG.skills[i]="" end
end
if type(CFG.islands)~="table" then CFG.islands={}end
if type(CFG.groupOverride)~="table" then CFG.groupOverride={}end
if type(CFG.weapon)~="string" then CFG.weapon="" end
if type(CFG.fishSpot)~="table" or type(CFG.fishSpot.x)~="number" then CFG.fishSpot=nil end
if type(CFG.jpPos)~="table" then CFG.jpPos=nil end
if type(CFG.vonPos)~="table" then CFG.vonPos=nil end
CFG.vonNeed=math.clamp(math.floor(tonumber(CFG.vonNeed)or 1),1,100)
CFG.fontScale=math.clamp(tonumber(CFG.fontScale)or 1.1,1,1.4)
if type(CFG.phoenixOrbit)~="boolean" then CFG.phoenixOrbit=true end
if type(CFG.lockNearest)~="boolean" then CFG.lockNearest=true end
if type(CFG.timedBoss)~="boolean" then CFG.timedBoss=true end
CFG.timedBossEvery=math.clamp(tonumber(CFG.timedBossEvery)or 300,30,1800)
if type(CFG.noGather)~="table" then CFG.noGather={}end
if type(CFG.jpMovable)~="boolean" then CFG.jpMovable=false end
if type(CFG.autoGather)~="boolean" then CFG.autoGather=false end
if type(CFG.smooth)~="boolean" then CFG.smooth=false end
if type(CFG.antiAfk)~="boolean" then CFG.antiAfk=true end
if type(CFG.autoRejoin)~="boolean" then CFG.autoRejoin=true end
if type(CFG.musicId)~="string" then CFG.musicId="" end
if type(CFG.musicList)~="table" then CFG.musicList={}end
if type(CFG.musicNames)~="table" then CFG.musicNames={}end
if type(CFG.musicDead)~="table" then CFG.musicDead={}end
if type(CFG.musicVol)~="number" then CFG.musicVol=0.6 end
if type(CFG.musicLoop)~="boolean" then CFG.musicLoop=true end
if type(CFG.musicSeedVer)~="number" then CFG.musicSeedVer=0 end
if type(CFG.rejoinDelay)~="number" or CFG.rejoinDelay < 1 then CFG.rejoinDelay=4 end
if type(CFG.resumeAt)~="number" then CFG.resumeAt=0 end
if type(CFG.resumeMode)~="string" then CFG.resumeMode="" end
for _,k in ipairs({"noShake","hideDmg","muteMusic","fullbright","hidePlayers","autoBuso","jpShowFps"})do
if type(CFG[k])~="boolean" then CFG[k]=(k=="jpShowFps")end
end
if type(CFG.fpsCap)~="number" or CFG.fpsCap < 0 then CFG.fpsCap=0 end
if type(CFG.gatherInterval)~="number" or CFG.gatherInterval < 0.03 then CFG.gatherInterval=0.1 end
if type(CFG.respawnWait)~="number" or CFG.respawnWait < 1 then CFG.respawnWait=45 end
if type(CFG.statTarget)~="table" then CFG.statTarget={}end
for _,k in ipairs({"Melee","Health","Weapon","Special"})do
if type(CFG.statTarget[k])~="number" then CFG.statTarget[k]=0 end
end
if type(CFG.statAmount)~="number" or CFG.statAmount < 1 then CFG.statAmount=1 end
if type(CFG.statInterval)~="number" or CFG.statInterval < 0.1 then CFG.statInterval=0.25 end
if type(CFG.oreSell)~="boolean" then CFG.oreSell=false end
if CFG.lang~="en" then CFG.lang="th" end
if type(CFG.oreSellMin)~="number" or CFG.oreSellMin < 1 then CFG.oreSellMin=1 end
if type(CFG.rareOres)~="table" then CFG.rareOres={["Gold Ore"]=true,["Diamond Ore"]=true,["Iron Ore"]=false,["Coal Ore"]=false}end
end
local saveQueued=false
local function saveCfg()
if not writefile or saveQueued then return end
saveQueued=true
task.delay(0.5,function()
saveQueued=false
pcall(function()writefile(FILE,HttpService:JSONEncode(CFG))end)
end)
end
loadCfg()
local S={
farmTok=nil,fishTok=nil,bossTok=nil,storeTok=nil,
bossStatus="ปิดอยู่",storeStatus="ปิดอยู่",bossKills=0,stored=0,
rodTok=nil,chestTok=nil,rodStatus="ปิดอยู่",chestStatus="ปิดอยู่",rodBought=0,chestOpened=0,
target=nil,
black={},
kills=0,
farmStatus="ปิดอยู่",
fishStatus="ปิดอยู่",
island="-",group="-",
skillFail={},
enterMethod=nil,
autoSpot=nil,
spotSource="จุดคงที่",
islandIdx=0,islandTotal=0,lap=0,farmed={},curIsl=nil,vonStatus="ปิดอยู่",
gatherTok=nil,gatherStatus="ปิดอยู่",
oreTok=nil,oreStatus="ปิดอยู่",oreKills=0,oreSold=0,oreSellBusy=false,
statTok=nil,statStatus="ปิดอยู่",statSpent=0,statUpgraded=0,statLast="-",
}
local LOG={}
X.LOGFILE="JoodPiece_Log.txt"
X.lines={"=== Jood Piece Auto  by DRAZ_RAGE  ("..os.date("%Y-%m-%d %H:%M:%S")..") ==="}
X.fq=false
X.errCount=0
X.errSeen={}
pcall(function()
if isfile and readfile and writefile and isfile(X.LOGFILE)then
writefile("JoodPiece_Log_prev.txt",readfile(X.LOGFILE))
end
end)
X.flush=function()
if not writefile or X.fq then return end
X.fq=true
task.delay(2,function()
X.fq=false
pcall(function()writefile(X.LOGFILE,table.concat(X.lines,"\n"))end)
end)
end
local function log(msg)
msg=tostring(msg)
local line=os.date("%H:%M:%S").. "  " .. msg
LOG[#LOG + 1]=line
if #LOG > 120 then table.remove(LOG,1)end
X.lines[#X.lines + 1]=line
if #X.lines > 600 then table.remove(X.lines,2)end
X.flush()
pcall(print,"[JoodAuto] " .. msg)
if JP.OnLog then pcall(JP.OnLog)end
end
X.err=function(where,msg)
msg=tostring(msg)
local key=where .. msg
local now=os.clock()
if X.errSeen[key] and now - X.errSeen[key] < 30 then return end
X.errSeen[key]=now
X.errCount=X.errCount + 1
local first=string.match(msg,"^[^\n]*")or msg
log("[ERROR] " .. where .. ": " .. first)
X.lines[#X.lines + 1]=os.date("%H:%M:%S").. "  [TRACE] " .. msg
X.flush()
end
X.run=function(name,fn)
task.spawn(function()
local ok,e=xpcall(fn,function(m)return debug.traceback(tostring(m),2)end)
if not ok then X.err(name,e)end
end)
end
local ISLANDS={
{name="Starter Island",pos=Vector3.new(-8.63,15.096,176.5),range=400},
{name="Buggy Island",pos=Vector3.new(867.15,15.096,-594.77),range=300},
{name="Minecraft Island",pos=Vector3.new(-1232.053,-8.394,-36.747),range=366},
{name="Tree Island",pos=Vector3.new(732.095,-10.941,-1656.65),range=300},
{name="Event Rerun",pos=Vector3.new(-1164.246,39.003,-3680.127),range=550},
{name="Halloween Island",pos=Vector3.new(-28.335,128.593,-1000.368),range=500},
{name="Rock Island",pos=Vector3.new(-61.055,59.88,1793.393),range=750},
{name="Cave Island",pos=Vector3.new(1649.885,5.158,907.794),range=250,noFarm=true},
{name="Event Island",pos=Vector3.new(-1164.247,100,-1727.017),range=450},
{name="AllNew Island",pos=Vector3.new(-1332.185,0.383,1105.469),range=350},
{name="SixSeven Island",pos=Vector3.new(1472.452,-6.973,-1185.167),range=250},
{name="Morioh Island",pos=Vector3.new(1948.452,10.389,-151.699),range=312.5},
{name="DIO Island",pos=Vector3.new(-2576.193,1.732,328.578),range=625},
{name="Dark Island",pos=Vector3.new(859.36,1.958,743.852),range=200},
{name="Beast Island",pos=Vector3.new(-346.255,3.305,-2546.584),range=250},
{name="Boss Island",pos=Vector3.new(-2979.216,28.81,-1177.119),range=750},
{name="City Island",pos=Vector3.new(-2281.704,-75,1702.805),range=325},
{name="Ninja Island",pos=Vector3.new(-763.745,40.557,2133.543),range=400},
{name="Test Island",pos=Vector3.new(981.671,37.319,2704.225),range=250,noFarm=true},
{name="Adam Island",pos=Vector3.new(1314.248,40.995,-2362.448),range=300},
{name="Rush Island",pos=Vector3.new(873.281,76.681,1734.63),range=400},
{name="Key Island",pos=Vector3.new(2313.289,7.826,-1014.034),range=350},
{name="Werewolf Island",pos=Vector3.new(2457.561,87.074,908.246),range=450},
{name="Slayer Island",pos=Vector3.new(-3364.365,114.799,1089.683),range=350},
{name="CurseWomb Island",pos=Vector3.new(-2734.06,131.19,-2869.087),range=350},
{name="USA Island",pos=Vector3.new(2153.169,73.94,-1775.907),range=275},
{name="Clover Island",pos=Vector3.new(395.628,205.195,-3002.611),range=500},
{name="Cosmic Island",pos=Vector3.new(-1767.132,5.295,3129.89),range=400},
{name="Colosseum Island",pos=Vector3.new(2683.546,78.881,-190.336),range=375},
{name="April Island",pos=Vector3.new(-1908.018,6.087,2796.14),range=450},
}
local function norm(s)
return(string.gsub(string.lower(tostring(s)),"[^%w]",""))
end
for _,isl in ipairs(ISLANDS)do
local n=norm(isl.name)
local short=string.gsub(n,"island$","")
isl.keys={[n]=true}
if short ~="" and short ~=n then isl.keys[short]=true end
end
local function islandAt(pos)
local best,bestD=nil,math.huge
for _,isl in ipairs(ISLANDS)do
local d=(isl.pos - pos).Magnitude
if d < isl.range and d < bestD then
best,bestD=isl,d
end
end
return best
end
local function islandEnabled(isl)
if isl.noFarm then return false end
return CFG.islands[isl.name] ~=false
end
local function selectedIslands()
local out={}
if X.vonMode then
for _,isl in ipairs(ISLANDS)do
if isl.name==X.VON_ISLAND then return{isl}end
end
end
for _,isl in ipairs(ISLANDS)do
if islandEnabled(isl)then out[#out + 1]=isl end
end
return out
end
local function hrpOf(c)
c=c or LP.Character
return c and c:FindFirstChild("HumanoidRootPart")
end
local function humOf(c)
c=c or LP.Character
return c and c:FindFirstChildOfClass("Humanoid")
end
local function isAlive()
local h,r=humOf(),hrpOf()
return h ~=nil and r ~=nil and h.Health > 0
end
local function lookAt(from,to)
local ok,cf=pcall(function()return CFrame.lookAt(from,to)end)
if ok and cf then return cf end
return CFrame.new(from,to)
end
local function hardTeleport(pos,lookPos)
local hrp=hrpOf()
if not hrp then return false end
local cf=lookPos and lookAt(pos,lookPos)or CFrame.new(pos)
hrp.CFrame=cf
hrp.AssemblyLinearVelocity=Vector3.new(0,0,0)
hrp.AssemblyAngularVelocity=Vector3.new(0,0,0)
return true
end
local function groundY(x,z,fromY)
local params=RaycastParams.new()
pcall(function()params.FilterType=Enum.RaycastFilterType.Exclude end)
local ignore={}
if LP.Character then ignore[#ignore + 1]=LP.Character end
local mobs=workspace:FindFirstChild("Mobs")
if mobs then ignore[#ignore + 1]=mobs end
params.FilterDescendantsInstances=ignore
pcall(function()params.RespectCanCollide=true end)
local res=workspace:Raycast(Vector3.new(x,fromY + 300,z),Vector3.new(0,-1500,0),params)
return res and res.Position.Y or nil
end
local function warpToIsland(isl)
local p=isl.pos
pcall(function()LP:RequestStreamAroundAsync(p,2)end)
local gy=groundY(p.X,p.Z,p.Y)
hardTeleport(Vector3.new(p.X,(gy and gy + 4)or(p.Y + 25),p.Z))
task.wait(0.4)
local gy2=groundY(p.X,p.Z,p.Y)
local hrp=hrpOf()
if gy2 and hrp and(hrp.Position.Y - gy2)> 8 then
hardTeleport(Vector3.new(p.X,gy2 + 4,p.Z))
end
end
local function mobsRoot()
return workspace:FindFirstChild("Mobs")
end
local function mobInfo(m)
if not m or not m.Parent then return false end
local hum=m:FindFirstChildOfClass("Humanoid")
local e=m:FindFirstChild("Enemy")
if e and e:IsA("Humanoid")then hum=e end
if not hum or hum.Health <=0 then return false end
local root=m:FindFirstChild("HumanoidRootPart")or m.PrimaryPart
if not root then return false end
if m:FindFirstChild("Safe_Activated")or m:GetAttribute("SafeZone")then return false end
local ally=LP:FindFirstChild("Ally")
if ally and ally:FindFirstChild(m.Name)then return false end
local b=S.black[m]
if b and b > os.clock()then return false end
return true,hum,root
end
local function eachMob(fn)
local root=mobsRoot()
if not root then return end
local function scan(container,group,depth)
for _,ch in ipairs(container:GetChildren())do
if ch:IsA("Model")and ch:FindFirstChildOfClass("Humanoid")then
fn(ch,group)
elseif depth < 3 and(ch:IsA("Folder")or ch:IsA("Model"))then
scan(ch,group or ch.Name,depth + 1)
end
end
end
scan(root,nil,1)
end
local function groupMatchesIsland(groupName,isl)
local ov=CFG.groupOverride and CFG.groupOverride[isl.name]
if ov then
if type(ov)=="table" then
for _,g in ipairs(ov)do
if g==groupName then return true end
end
return false
end
return ov==groupName
end
if not groupName then return false end
return isl.keys[norm(groupName)]==true
end
local function islandMobs(isl)
local list,named={},false
local root=mobsRoot()
if not root then return list,false end
for _,g in ipairs(root:GetChildren())do
if groupMatchesIsland(g.Name,isl)then
named=true
break
end
end
eachMob(function(m,group)
local ok,_,rp=mobInfo(m)
if not ok then return end
local belongs
if named then
belongs=groupMatchesIsland(group,isl)
else
belongs=(islandAt(rp.Position)==isl)
end
if not belongs and X.vonMode and isl.name==X.VON_ISLAND and m.Name=="Jester" then belongs=true end
if belongs then list[#list + 1]=m end
end)
return list,named
end
local function nearestMob(list)
local hrp=hrpOf()
if not hrp then return list[1] end
local best,bestD
for _,m in ipairs(list)do
local ok,_,rp=mobInfo(m)
if ok then
local d=(rp.Position - hrp.Position).Magnitude
if not bestD or d < bestD then best,bestD=m,d end
end
end
return best
end
local function scanGroups()
local root=mobsRoot()
if not root then
log("ไม่พบ workspace.Mobs (ยังไม่โหลด? ลองวาร์ปไปเกาะก่อน)")
return
end
local order,info={},{}
eachMob(function(m,group)
group=group or "(ตัวเดี่ยว)"
if not info[group] then
info[group]={total=0,alive=0,isl={}}
order[#order + 1]=group
end
local c=info[group]
c.total=c.total + 1
local ok,_,rp=mobInfo(m)
if ok then c.alive=c.alive + 1 end
local rootPart=rp or m:FindFirstChild("HumanoidRootPart")or m.PrimaryPart
if rootPart then
local at=islandAt(rootPart.Position)
local nm=at and at.name or "Ocean"
c.isl[nm]=(c.isl[nm] or 0)+ 1
end
end)
if #order==0 then
log("workspace.Mobs ว่าง (ยังไม่มีมอนโหลดอยู่ใกล้ตัว)")
return
end
log("พบกลุ่มมอนสเตอร์ " .. #order .. " กลุ่ม:")
for _,g in ipairs(order)do
local c=info[g]
local parts={}
for nm,n in pairs(c.isl)do parts[#parts + 1]=nm .. " x" .. n end
table.sort(parts)
log(string.format("  [%s] ทั้งหมด %d / ยังมีชีวิต %d  -> %s",g,c.total,c.alive,table.concat(parts,", ")))
end
for _,isl in ipairs(ISLANDS)do
local _,named=islandMobs(isl)
if named then log("  เกาะ " .. isl.name .. " = โฟลเดอร์ชื่อตรงกัน")end
end
end
local SkillFolder=ReplicatedStorage:FindFirstChild("Skill")
local SkillBridge=nil
task.spawn(function()
local ok,err=pcall(function()
local modules=ReplicatedStorage:WaitForChild("Modules",15)
local bn=modules and modules:WaitForChild("BridgeNet2",15)
local lib=bn and require(bn)
if lib and lib.ReferenceBridge then
SkillBridge=lib.ReferenceBridge("SkillBridge")
end
end)
if SkillBridge then
log("เชื่อมบริดจ์ SkillBridge สำเร็จ")
else
log("ใช้การจำลองกดคีย์แทนบริดจ์ (" .. tostring(ok and "ไม่พบ BridgeNet2" or err).. ")")
end
end)
local KEY_ORDER={Z=1,X=2,C=3,V=4,F=5}
local function skillKeysOf(toolName)
local out={}
SkillFolder=SkillFolder or ReplicatedStorage:FindFirstChild("Skill")
local f=SkillFolder and SkillFolder:FindFirstChild(toolName)
if not f then return out end
for _,ch in ipairs(f:GetChildren())do
if ch.Name ~="A" and #ch.Name==1 then
local ok=pcall(function()return Enum.KeyCode[ch.Name] end)
if ok then out[#out + 1]=ch.Name end
end
end
table.sort(out,function(a,b)
local oa,ob=KEY_ORDER[a] or 99,KEY_ORDER[b] or 99
if oa ~=ob then return oa < ob end
return a < b
end)
return out
end
local function hasBasicAttack(toolName)
SkillFolder=SkillFolder or ReplicatedStorage:FindFirstChild("Skill")
local f=SkillFolder and SkillFolder:FindFirstChild(toolName)
return f ~=nil and f:FindFirstChild("A")~=nil
end
local function allTools()
local list={}
local bp=LP:FindFirstChildOfClass("Backpack")
if bp then
for _,t in ipairs(bp:GetChildren())do
if t:IsA("Tool")then list[#list + 1]=t end
end
end
if LP.Character then
for _,t in ipairs(LP.Character:GetChildren())do
if t:IsA("Tool")then list[#list + 1]=t end
end
end
return list
end
local function findToolByName(name)
for _,t in ipairs(allTools())do
if t.Name==name then return t end
end
return nil
end
local function wantedTool()
if X.forceTool then
local ft=findToolByName(X.forceTool)
if ft then return ft end
end
if CFG.weapon ~="" then
local t=findToolByName(CFG.weapon)
if t then return t end
end
local held=LP.Character and LP.Character:FindFirstChildOfClass("Tool")
if held then return held end
local using=LP:FindFirstChild("ItemUsing")
if using then
for _,k in ipairs({"Melee","Sword","Fruit","Special"})do
local v=using:FindFirstChild(k)
if v and v:IsA("StringValue")and v.Value ~="" and v.Value ~="None" then
local t=findToolByName(v.Value)
if t and #skillKeysOf(t.Name)> 0 then return t end
end
end
end
for _,t in ipairs(allTools())do
if #skillKeysOf(t.Name)> 0 then return t end
end
return allTools()[1]
end
local function ensureWeapon()
local c=LP.Character
if not c then return nil end
local tool=wantedTool()
if not tool then return nil end
if tool.Parent ~=c then
local hum=humOf(c)
if not hum then return nil end
pcall(function()hum:EquipTool(tool)end)
local t0=os.clock()
while tool.Parent ~=c and os.clock()- t0 < 1.5 do
task.wait(0.05)
end
if tool.Parent ~=c then return nil end
task.wait(0.25)
end
return tool
end
local function pressKey(name,hold)
if not VIM then return false end
local okKey,kc=pcall(function()return Enum.KeyCode[name] end)
if not okKey or not kc then return false end
if not pcall(function()VIM:SendKeyEvent(true,kc,false,game)end)then return false end
task.wait(hold or 0.05)
pcall(function()VIM:SendKeyEvent(false,kc,false,game)end)
return true
end
local function fireSkill(tool,key)
local hrp=hrpOf()
if not hrp then return false end
if SkillBridge and(key ~="A" or hasBasicAttack(tool.Name))then
local ok=pcall(function()SkillBridge:Fire({"Skill",key,hrp.CFrame})end)
if ok then return true end
end
if key=="A" then
return pcall(function()tool:Activate()end)
end
return pressKey(key,0.05)
end
local function useSkillVerified(tool,key)
if tool:GetAttribute(key)then return "cooldown" end
local fails=S.skillFail[key] or 0
local limit=(fails >=3)and 0.3 or CFG.verifyTimeout
for _=1,2 do
fireSkill(tool,key)
local t0=os.clock()
while os.clock()- t0 < limit do
if tool:GetAttribute(key)then
S.skillFail[key]=0
return "ok"
end
if not tool.Parent then return "fail" end
task.wait(0.05)
end
if fails >=3 then break end
end
S.skillFail[key]=fails + 1
return "fail"
end
local function chosenSkillKeys(tool)
local have,seen,out={},{},{}
for _,k in ipairs(skillKeysOf(tool.Name))do have[k]=true end
for i=1,4 do
local k=CFG.skills[i]
if k and k ~="" and have[k] and not seen[k] then
seen[k]=true
out[#out + 1]=k
end
end
return out
end
local function farmRunning(tok)return JP.Alive and tok~=nil and(S.farmTok==tok or S.bossTok==tok or S.oreTok==tok)end
local function fishRunning(tok)return JP.Alive and S.fishTok==tok end
track(RunService.Heartbeat:Connect(function()
local t=S.target
if not t or not(S.farmTok or S.bossTok or S.oreTok)then return end
local hrp=hrpOf()
if not hrp then return end
local ok,_,root=mobInfo(t)
if not ok then return end
if S.oreTok and t:FindFirstChild("Ore")then
local aim=X.oreAim
if not aim or aim.m~=t or os.clock()-aim.at > 1 then
local c=root.Position
pcall(function()
local bcf,bsz=t:GetBoundingBox()
if bsz.Magnitude < 60 then c=bcf.Position end
end)
aim={m=t,pos=c,at=os.clock()}
X.oreAim=aim
end
local c=aim.pos
hrp.CFrame=lookAt(Vector3.new(c.X,c.Y,c.Z + 3.5),c)
hrp.AssemblyLinearVelocity=Vector3.new(0,0,0)
hrp.AssemblyAngularVelocity=Vector3.new(0,0,0)
return
end
local d=math.max(CFG.distance,1)
local pos=root.Position + Vector3.new(0,CFG.height,d)
hrp.CFrame=lookAt(pos,root.Position)
hrp.AssemblyLinearVelocity=Vector3.new(0,0,0)
hrp.AssemblyAngularVelocity=Vector3.new(0,0,0)
end))
local function targetAlive(m)
local ok=mobInfo(m)
return ok
end
local function attackRound(tok,tool,target)
local keys=chosenSkillKeys(tool)
for _,k in ipairs(keys)do
if not farmRunning(tok)or not isAlive()or not tool.Parent or not targetAlive(target)then return end
useSkillVerified(tool,k)
end
if farmRunning(tok)and tool.Parent and targetAlive(target)and not tool:GetAttribute("A")then
fireSkill(tool,"A")
end
end
local function killMob(tok,isl,target,limits,repick)
local ok,hum=mobInfo(target)
if not ok then return "dead" end
S.target=target
local t0,lastHp,lastHit=os.clock(),hum.Health,os.clock()
local result="dead"
local lastPick=os.clock()
local lastVon=0
while true do
if not farmRunning(tok)then result="stop" break end
if not isAlive()then result="died" break end
if S.farmTok==tok and S.islandDeadline and os.clock()> S.islandDeadline then result="timeup" break end
if X.vonMode and not X.vonFighting and S.farmTok==tok and os.clock()- lastVon > 0.25 then
lastVon=os.clock()
if X.vonReady()then result="timeup" break end
end
if repick and CFG.lockNearest and os.clock()- lastPick > 0.3 then
lastPick=os.clock()
local cand=repick()
if cand and cand ~=target then
local okN,hN,rN=mobInfo(cand)
local okC,_,rC=mobInfo(target)
local me=hrpOf()
if okN and me and(not okC or(rN.Position - me.Position).Magnitude + 3 <(rC.Position - me.Position).Magnitude)then
target=cand
S.target=cand
lastHp,lastHit=hN.Health,os.clock()
end
end
end
local ok2,h2=mobInfo(target)
if not ok2 then break end
local stxt=string.format("ตี %s  HP %d/%d",target.Name,math.floor(h2.Health),math.floor(h2.MaxHealth))
if S.bossTok==tok then S.bossStatus=stxt elseif S.oreTok==tok then S.oreStatus=stxt else S.farmStatus=stxt end
if h2.Health < lastHp - 0.001 then
lastHp,lastHit=h2.Health,os.clock()
end
local noDmg,maxT=CFG.noDamageTimeout,CFG.mobTimeout
if limits then noDmg,maxT=limits[1],limits[2] end
if os.clock()- lastHit > noDmg or os.clock()- t0 > maxT then
S.black[target]=os.clock()+ 90
log("ข้าม " .. target.Name .. " (ตีไม่เข้า/ใช้เวลานานเกินไป)")
result="skip"
break
end
local tool=ensureWeapon()
if tool then
attackRound(tok,tool,target)
else
S.farmStatus="ไม่พบอาวุธที่เลือก (ตรวจกระเป๋า)"
task.wait(0.5)
end
task.wait()
end
S.target=nil
if result=="dead" then
if S.bossTok==tok then S.bossKills=S.bossKills + 1 elseif S.oreTok==tok then S.oreKills=S.oreKills + 1 else S.kills=S.kills + 1 end
end
return result
end
local function farmIsland(tok,isl)
local snap,groups,t0={},{},os.clock()
local function repick()
local lst,mineL=islandMobs(isl),{}
for _,m in ipairs(lst)do
if snap[m]then mineL[#mineL + 1]=m end
end
return nearestMob(mineL)
end
while farmRunning(tok)do
if not isAlive()then return "retry" end
local now=os.clock()
for m,t in pairs(S.black)do
if t < now or not m.Parent then S.black[m]=nil end
end
if X.vonMode and X.vonReady()then return "next" end
if X.timedCheck then X.timedCheck(tok,isl)end
local list=islandMobs(isl)
if os.clock()- t0 < 2 then
for _,m in ipairs(list)do
if not snap[m]then
snap[m]=true
groups[m.Name]=true
end
end
end
local mine={}
for _,m in ipairs(list)do
if snap[m]then mine[#mine + 1]=m end
end
if #mine==0 then
if os.clock()- t0 < 2 then
task.wait(0.2)
else
break
end
else
local ng=0
for _ in pairs(groups)do ng=ng + 1 end
S.group=string.format("%d กลุ่ม (เหลือ %d ตัว)",ng,#mine)
local target=nearestMob(mine)
if not target then break end
if S.islandDeadline and os.clock()> S.islandDeadline then return "next" end
local res=killMob(tok,isl,target,nil,repick)
if res=="died" then return "retry" end
if res=="timeup" then return "next" end
if res=="stop" then return "stop" end
end
end
S.target=nil
return "next"
end
local function processIsland(tok,isl,idx,total)
while farmRunning(tok)and not isAlive()do
S.farmStatus="รอเกิดใหม่..."
task.wait(0.5)
end
if not farmRunning(tok)then return "stop" end
S.island,S.group,S.curIsl=isl.name,"-",isl
S.islandIdx,S.islandTotal=idx,total
local tag=string.format("เกาะที่ %d/%d %s",idx,total,isl.name)
S.farmStatus="วาร์ปไป " .. tag
S.islandDeadline=nil
if X.vonMode and X.vonReady()then return "next" end
local lockE=(X.vonMode==true and isl.name==X.VON_ISLAND)
local hrp0=hrpOf()
if not(lockE and hrp0 and(hrp0.Position - isl.pos).Magnitude < isl.range)then warpToIsland(isl)end
local cap=X.vonMode and 1e9 or X.ISLAND_CAP[isl.name]or math.max(tonumber(CFG.islandStay)or 7,1)
local tStart=os.clock()
S.islandDeadline=tStart + cap
local seen=S.farmed[isl.name]==true
local baseWait=math.max(tonumber(CFG.spawnWait)or 5,1)
local maxWait=math.min(baseWait,cap)
if lockE then maxWait=math.max(baseWait,30)end
local t0,found,lastStream=os.clock(),false,os.clock()
if X.timedCheck then X.timedCheck(tok,isl,true)end
while farmRunning(tok)and os.clock()- t0 < maxWait do
if not isAlive()then return "retry" end
if X.vonMode and X.vonReady()then return "next" end
local list=islandMobs(isl)
if #list > 0 then found=true break end
S.farmStatus=string.format("%s: %s (%d วิ)",tag,seen and "รอมอนเกิดใหม่" or "รอมอนเกิด",math.ceil(maxWait -(os.clock()- t0)))
if os.clock()- lastStream > 3 then
lastStream=os.clock()
pcall(function()LP:RequestStreamAroundAsync(isl.pos,1)end)
end
task.wait(0.25)
end
if not farmRunning(tok)then return "stop" end
if not found then
log(string.format("%s: ไม่พบมอนสเตอร์%s -> ไปเกาะถัดไป",tag,seen and " (รอเกิดใหม่ครบเวลาแล้ว)" or ""))
return "next"
end
log(tag .. ": พบมอนสเตอร์ เริ่มฟาร์มทั้งกลุ่ม")
local k0=S.kills
local res=farmIsland(tok,isl)
S.islandDeadline=nil
S.target=nil
if S.kills > k0 then S.farmed[isl.name]=true end
if res=="next" then
log(string.format("%s: ฟาร์มเสร็จ (ฆ่า %d ตัว ใช้เวลา %d วิ)%s",tag,S.kills - k0,os.clock()- tStart,(os.clock()- tStart >=cap - 1)and " [ครบเวลาสูงสุดต่อเกาะ จึงข้าม]" or ""))
end
return res
end
local function farmMain(tok)
log("เริ่มออโต้ฟาร์ม")
S.farmed={}
S.lap=0
X.timedNext=os.clock()+ math.max(tonumber(CFG.timedBossEvery)or 300,30)
while farmRunning(tok)do
local list=selectedIslands()
if #list==0 then
S.farmStatus="ยังไม่ได้เลือกเกาะ"
task.wait(1)
else
S.lap=S.lap + 1
local i=1
while farmRunning(tok)and i <=#list do
if X.vonMode then X.vonTick(tok)end
if X.timedCheck then X.timedCheck(tok,nil)end
local res=processIsland(tok,list[i],i,#list)
if res=="stop" then break end
if X.vonMode then X.vonTick(tok)end
if res ~="retry" then i=i + 1 end
end
if farmRunning(tok)then
log(string.format("ครบ %d เกาะ (รอบที่ %d) -> กลับไปเกาะที่ 1 แล้วฟาร์มต่อทีละเกาะ",#list,S.lap))
local secs=(#list > 1)and math.max(math.floor(tonumber(CFG.lapCountdown)or 5),0)or 0
local t1=os.clock()
while farmRunning(tok)and os.clock()- t1 < secs do
local left=math.ceil(secs -(os.clock()- t1))
S.farmStatus=string.format("ครบทุกเกาะ กลับเกาะที่ 1 ใน %d วิ",left)
if JP.ShowCount then JP.ShowCount("กลับเกาะที่ 1 ใน " .. left .. " วิ")end
task.wait(0.1)
end
if JP.ShowCount then JP.ShowCount(nil)end
end
end
task.wait(0.2)
end
S.target=nil
S.curIsl=nil
S.islandIdx=0
if JP.ShowCount then JP.ShowCount(nil)end
log("หยุดออโต้ฟาร์ม")
end
local FS={
inFishing=false,phase=nil,
lastEvent=0,lastEnd=0,lastClick=0,
waitTotal=10,need=0,progress=0,
biteClicks=0,biteProgress=0,
rounds=0,lastName="-",lastRarity="-",
clickMode="remote",
}
local FishingEvent=nil
task.spawn(function()
local ev=ReplicatedStorage:WaitForChild("FishingEvent",20)
if not ev then
FS.clickMode="mouse"
log("ไม่พบ ReplicatedStorage.FishingEvent -> ใช้การจำลองคลิกเมาส์แทน")
return
end
FishingEvent=ev
track(ev.OnClientEvent:Connect(function(kind,a,b)
FS.lastEvent=os.clock()
if kind=="Start" then
FS.inFishing,FS.phase=true,"wait"
elseif kind=="Wait" then
FS.inFishing,FS.phase=true,"wait"
FS.waitTotal=tonumber(a)or FS.waitTotal
FS.biteClicks,FS.biteProgress,FS.progress=0,0,0
elseif kind=="Speed" then
FS.waitTotal=tonumber(a)or FS.waitTotal
elseif kind=="Bite" then
FS.inFishing,FS.phase=true,"bite"
FS.need=tonumber(a)or 0
FS.biteClicks,FS.biteProgress,FS.progress=0,0,0
elseif kind=="Progress" then
FS.progress=tonumber(a)or FS.progress
FS.biteProgress=FS.biteProgress + 1
elseif kind=="Result" then
FS.phase="result"
FS.rounds=FS.rounds + 1
FS.lastRarity,FS.lastName=tostring(a),tostring(b)
log(string.format("ตกปลาสำเร็จ #%d: %s (%s)",FS.rounds,FS.lastName,FS.lastRarity))
elseif kind=="End" then
FS.inFishing,FS.phase=false,nil
FS.lastEnd=os.clock()
end
end))
end)
local function fishingFrame()
local pg=LP:FindFirstChild("PlayerGui")
local pop=pg and pg:FindFirstChild("PopUp")
return pop and pop:FindFirstChild("FishingFrame")
end
local function uiFishingVisible()
local f=fishingFrame()
return f ~=nil and f.Visible==true
end
local function uiPhase()
local f=fishingFrame()
if not(f and f.Visible)then return nil end
local count=f:FindFirstChild("ClickCount")
if count and count.Visible then return "bite" end
return "wait"
end
local function mouseClick()
if not VIM then return false end
local cam=workspace.CurrentCamera
local vs=cam and cam.ViewportSize or Vector2.new(800,600)
return pcall(function()
VIM:SendMouseButtonEvent(vs.X * 0.5,vs.Y * 0.5,0,true,game,0)
VIM:SendMouseButtonEvent(vs.X * 0.5,vs.Y * 0.5,0,false,game,0)
end)
end
local function sendClick()
FS.lastClick=os.clock()
if FS.clickMode=="remote" and FishingEvent then
if pcall(function()FishingEvent:FireServer("Click")end)then return true end
end
return mouseClick()
end
local function promptPos(p)
local par=p.Parent
if not par then return nil end
if par:IsA("BasePart")then return par.Position end
if par:IsA("Attachment")then return par.WorldPosition end
if par:IsA("Model")then
local ok,cf=pcall(function()return par:GetPivot()end)
if ok and cf then return cf.Position end
end
local bp=par:FindFirstAncestorWhichIsA("BasePart")
if bp then return bp.Position end
return nil
end
local function promptIsFishing(p)
local txt=string.lower(tostring(p.ActionText).. " " .. tostring(p.ObjectText).. " " .. tostring(p.Name)
.. " " ..(p.Parent and p.Parent.Name or ""))
return string.find(txt,"fish",1,true)~=nil or string.find(txt,"cast",1,true)~=nil
or string.find(txt,"rod",1,true)~=nil or string.find(txt,"ตก",1,true)~=nil
or string.find(txt,"เบ็ด",1,true)~=nil
end
local function isGreen(c)
return c.G > 0.45 and c.G > c.R * 1.25 and c.G > c.B * 1.25
end
local function detectFishSpot()
local fz=workspace:FindFirstChild("Fishing")
if fz then
local me=hrpOf()
local bestPos,bestD
for _,sp in ipairs(fz:GetChildren())do
local pr=sp:FindFirstChildWhichIsA("ProximityPrompt",true)
if pr and pr.Enabled then
local pp=promptPos(pr)
if pp then
local d=me and(pp - me.Position).Magnitude or 0
if not bestD or d < bestD then bestPos,bestD=pp,d end
end
end
end
if bestPos then return bestPos + Vector3.new(0,3,0),"จุดตกปลา (Workspace.Fishing) ที่ใกล้สุด",true end
end
local isl=workspace:FindFirstChild("Island")
local fi=isl and isl:FindFirstChild("Fishing Island")
if fi then
local bestPrompt,bestPart,bestScore=nil,nil,nil
for _,d in ipairs(fi:GetDescendants())do
if d:IsA("ProximityPrompt")and d.Enabled and promptIsFishing(d)and not bestPrompt then
bestPrompt=d
elseif d:IsA("BasePart")and isGreen(d.Color)then
local area=d.Size.X * d.Size.Z
if area >=6 and area <=3000 and d.Size.Y <=8 then
local nm=string.lower(d.Name)
local score=-area
if string.find(nm,"fish",1,true)or string.find(nm,"zone",1,true)
or string.find(nm,"spot",1,true)or string.find(nm,"area",1,true)
or string.find(nm,"pad",1,true)or string.find(nm,"stand",1,true)then
score=score + 100000
end
if not bestScore or score > bestScore then bestPart,bestScore=d,score end
end
end
end
if bestPrompt then
local p=promptPos(bestPrompt)
if p then return p + Vector3.new(0,3,0),"พรอมต์ตกปลาบนเกาะตกปลา" end
end
if bestPart then
return bestPart.Position + Vector3.new(0,bestPart.Size.Y * 0.5 + 3,0),"พื้นที่สีเขียว (" .. bestPart.Name .. ")"
end
end
local npc=workspace:FindFirstChild("NPC")
local rod=npc and npc:FindFirstChild("RodNPC")
if rod then
local ok,cf=pcall(function()return rod:GetPivot()end)
if ok and cf then return cf.Position + Vector3.new(0,3,8),"ใกล้ NPC คันเบ็ด (RodNPC)" end
end
return nil
end
local function resolveFishSpot()
S.autoSpot,S.spotSource=X.DEFAULT_SPOT,"จุดคงที่"
return X.DEFAULT_SPOT,S.spotSource
end
local function nearbyPrompt()
local hrp=hrpOf()
if not hrp then return nil end
local parts={}
pcall(function()parts=workspace:GetPartBoundsInRadius(hrp.Position,35)end)
local found={}
for _,part in ipairs(parts)do
for _,ch in ipairs(part:GetChildren())do
local p=nil
if ch:IsA("ProximityPrompt")then
p=ch
elseif ch:IsA("Attachment")then
p=ch:FindFirstChildWhichIsA("ProximityPrompt")
end
if p and p.Enabled then found[#found + 1]=p end
end
end
local bestP,bestD
for _,p in ipairs(found)do
if promptIsFishing(p)then
local pp=promptPos(p)
local d=pp and(pp - hrp.Position).Magnitude or 1e9
if not bestD or d < bestD then bestP,bestD=p,d end
end
end
if bestP then return bestP end
if #found==1 then return found[1] end
return nil
end
X.inFish=function()return FS.inFishing or uiFishingVisible()end
X.holdFor=function(tok,sec)
local t0=os.clock()
while os.clock()- t0 < sec do
if tok and not fishRunning(tok)then return false end
if not isAlive()then return false end
task.wait(0.1)
end
return true
end
X.holdKey=function(name,sec,tok)
if not VIM then return false end
local okKey,kc=pcall(function()return Enum.KeyCode[name] end)
if not okKey or not kc then return false end
if not pcall(function()VIM:SendKeyEvent(true,kc,false,game)end)then return false end
X.holdFor(tok,sec)
pcall(function()VIM:SendKeyEvent(false,kc,false,game)end)
return true
end
local function triggerPrompt(p,tok)
local need=tonumber(p.HoldDuration)or 0
local hold=math.max(tonumber(X.holdOverride)or 5,0.1)
if X.holdOverride then pcall(function()p.HoldDuration=0 end)end
if pcall(function()p:InputHoldBegin()end)then
X.holdFor(tok,hold)
pcall(function()p:InputHoldEnd()end)
if X.holdOverride then pcall(function()p.HoldDuration=need end)end
if X.inFish()then return true end
end
if fireproximityprompt then
local old=p.HoldDuration
pcall(function()p.HoldDuration=0 end)
pcall(fireproximityprompt,p)
task.wait(0.4)
pcall(function()p.HoldDuration=old end)
end
return true
end
local function findRodTool()
local using=LP:FindFirstChild("ItemUsing")
local rv=using and using:FindFirstChild("Rod")
if rv and rv:IsA("StringValue")and rv.Value ~="" then
local t=findToolByName(rv.Value)
if t then return t end
end
for _,t in ipairs(allTools())do
if string.find(string.lower(t.Name),"rod",1,true)then return t end
end
return nil
end
local function pressEnterOnce(attempt,tok)
local methods={}
local prompt=nearbyPrompt()
if prompt then methods[#methods + 1]="prompt" end
methods[#methods + 1]="key"
if findRodTool()then methods[#methods + 1]="rod" end
for i,m in ipairs(methods)do
if m==S.enterMethod and i > 1 then
table.remove(methods,i)
table.insert(methods,1,m)
break
end
end
local kind=methods[((attempt - 1)% #methods)+ 1]
if kind=="prompt" and prompt then
triggerPrompt(prompt,tok)
elseif kind=="rod" then
local rod=findRodTool()
local hum=humOf()
if rod and hum then
if rod.Parent ~=LP.Character then
pcall(function()hum:EquipTool(rod)end)
task.wait(0.4)
end
pcall(function()rod:Activate()end)
end
else
kind="key"
X.holdKey(CFG.enterKey,math.max(tonumber(X.holdOverride)or 5,0.3),tok)
end
return kind
end
function X.fishLock(on)
on=on and true or false
if on==(X.fishLocked or false)then return end
X.fishLocked=on
local hum=humOf()
if on then
local hrp=hrpOf()
if hrp then X.holdPin=hrp.Position end
if hum then
X.lockSave={hum.WalkSpeed,hum.JumpPower,hum.JumpHeight}
pcall(function()hum.WalkSpeed=0;hum.JumpPower=0;hum.JumpHeight=0 end)
end
pcall(function()
if not X.controls then
X.controls=require(LP:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetControls()
end
X.controls:Disable()
end)
else
X.holdPin=nil
if hum and X.lockSave then
local v=X.lockSave
pcall(function()hum.WalkSpeed=v[1];hum.JumpPower=v[2];hum.JumpHeight=v[3]end)
end
X.lockSave=nil
pcall(function()if X.controls then X.controls:Enable()end end)
end
end
track(RunService.Heartbeat:Connect(function()
if X.fishLocked then
local h=humOf()
if h and h.WalkSpeed ~=0 then pcall(function()h.WalkSpeed=0 end)end
end
local sp=X.holdPin
if not sp then return end
local hrp=hrpOf()
if not hrp then return end
if(hrp.Position - sp).Magnitude > 2 then hrp.CFrame=CFrame.new(sp)end
hrp.AssemblyLinearVelocity=Vector3.new(0,0,0)
end))
function X.findSpotPrompt()
local hrp=hrpOf()
if not hrp then return nil end
local best,bd
local function consider(d)
if d:IsA("ProximityPrompt")then
local pos=promptPos(d)
if pos then
local m=(pos - hrp.Position).Magnitude
if not d.Enabled then m=m + 500 end
if not bd or m < bd then best,bd=d,m end
end
end
end
local fol=workspace:FindFirstChild("Fishing")
if fol then
for _,d in ipairs(fol:GetDescendants())do consider(d)end
end
if best and bd < 500 then return best end
best,bd=nil,nil
for _,d in ipairs(workspace:GetDescendants())do
if d:IsA("ProximityPrompt")then
local pos=promptPos(d)
if pos and(pos - hrp.Position).Magnitude <=60 then consider(d)end
end
end
return best
end
function X.holdEnter(fp,spot,tok)
local need=math.max(tonumber(fp.HoldDuration)or 0,5)
do
local pp=promptPos(fp)
local h0=hrpOf()
local reach=(tonumber(fp.MaxActivationDistance)or 10)- 2
if pp and h0 and(h0.Position - pp).Magnitude > reach then
hardTeleport(pp + Vector3.new(0,3,0))
task.wait(0.2)
end
h0=hrpOf()
if h0 then spot=h0.Position end
end
local limit=5
local interrupted,mine,trig=false,false,false
local conns={}
local function cn(sig,f)
local ok,c=pcall(function()return sig:Connect(f)end)
if ok and c then conns[#conns + 1]=c end
end
cn(fp.PromptButtonHoldEnded,function()if not mine then interrupted=true end end)
cn(fp.Triggered,function()trig=true end)
local result=false
for round=1,6 do
if not fishRunning(tok)then result=nil;break end
interrupted,trig,mine=false,false,false
X.holdPin=spot
local t0=os.clock()
S.fishStatus=string.format("กดค้างที่ FishingSpot (รอบ %d / ต้องใช้ %.1f วิ)",round,need)
pcall(function()fp:InputHoldBegin()end)
local why="slow"
local det=""
while true do
local el=os.clock()- t0
if not fishRunning(tok)then why="stop";break end
if FS.inFishing then why="ok";det="FS.inFishing";break end
if uiFishingVisible()then why="ok";det="uiFishingVisible";break end
if trig then why="trig";det="Triggered";break end
if interrupted then why="int";det="PromptButtonHoldEnded";break end
if not fp.Enabled then why="int";det="prompt ปิดอยู่";break end
local h=hrpOf()
if h and(h.Position - spot).Magnitude > 4 then why="int";det="ตัวละครห่างจุดเกิน 4 studs";break end
if el > limit then why="slow";break end
S.fishStatus=string.format("กดค้างที่ FishingSpot %.1f วิ (สูงสุด %d วิ / สำเร็จแล้วปล่อยทันที)",el,limit)
task.wait(0.03)
end
mine=true
pcall(function()fp:InputHoldEnd()end)
local el=os.clock()- t0
if why=="stop" then result=nil;break end
if why=="ok" or why=="trig" then
local w=os.clock()
while not(FS.inFishing or uiFishingVisible())and os.clock()- w < 1.5 do
if not fishRunning(tok)then break end
task.wait(0.05)
end
if FS.inFishing or uiFishingVisible()then
X.holdLast=el
if not X.holdBest or el < X.holdBest then X.holdBest=el end
log(string.format("กดค้างสำเร็จใน %.2f วิ (รอบที่ %d | เร็วสุด %.2f วิ | สัญญาณ: %s)",el,round,X.holdBest,det))
result=true
break
end
log(string.format("กดครบ %.2f วิ แต่ยังไม่เข้าโหมดตกปลา -> กดใหม่ทันที",el))
elseif why=="int" then
log(string.format("ถูกขัดตอนกดค้างที่ %.2f วิ (สาเหตุ: %s) -> กดใหม่ทันที",el,det))
local h=hrpOf()
if h and(h.Position - spot).Magnitude > 4 then hardTeleport(spot)end
else
log(string.format("กดค้าง %.2f วิ แล้วยังไม่สำเร็จ -> กดใหม่ทันที",el))
end
end
X.holdPin=nil
for _,c in ipairs(conns)do pcall(function()c:Disconnect()end)end
return result
end
local function enterFishing(tok)
local spot=resolveFishSpot()
if not spot then
local hrp=hrpOf()
if not hrp then return false end
S.autoSpot,S.spotSource=hrp.Position,"ตำแหน่งที่ยืนตอนกดเปิด (ชั่วคราว)"
spot=S.autoSpot
log("หาพื้นที่สีเขียวอัตโนมัติไม่เจอ -> ใช้ตำแหน่งปัจจุบันชั่วคราว (ยืนบนพื้นสีเขียวแล้วกด 'บันทึกจุดตกปลา' เพื่อจำถาวร)")
end
local hrp=hrpOf()
if not hrp then return false end
if(hrp.Position - spot).Magnitude > 6 then
S.fishStatus="วาร์ปไปจุดตกปลา แล้วกดเข้าทันที"
pcall(function()LP:RequestStreamAroundAsync(spot,2)end)
hardTeleport(spot)
local tw=os.clock()
while os.clock()- tw < 0.15 do
if not fishRunning(tok)then return false end
task.wait(0.1)
end
end
for attempt=1,6 do
if not fishRunning(tok)then return false end
if FS.inFishing or uiFishingVisible()then return true end
local how="auto"
local fp=X.findSpotPrompt()or nearbyPrompt()
if attempt==1 then
if fp then
log("เจอ prompt: " .. fp:GetFullName().." | Enabled="..tostring(fp.Enabled).." | HoldDuration="..tostring(fp.HoldDuration).." | ระยะกด="..tostring(fp.MaxActivationDistance))
else
log("ไม่เจอ ProximityPrompt เลยในรัศมี 60 studs (fireproximityprompt="..tostring(fireproximityprompt~=nil)..")")
end
end
if fp and attempt==1 then
local r=X.holdEnter(fp,spot,tok)
if r then return true end
if r==nil then return false end
end
if fp and fireproximityprompt then
S.fishStatus=string.format("กดเข้า FishingSpot อัตโนมัติ (ครั้งที่ %d)",attempt)
local hrp2=hrpOf()
local pp=promptPos(fp)
if hrp2 and pp and(hrp2.Position - pp).Magnitude > 8 then
hardTeleport(pp + Vector3.new(0,3,0))
task.wait(0.3)
end
local old=fp.HoldDuration
pcall(function()fp.HoldDuration=0 end)
if attempt==1 or attempt==4 then log("กดเข้า prompt: " .. fp:GetFullName())end
pcall(fireproximityprompt,fp)
pcall(fireproximityprompt,fp)
task.wait(0.1)
if not(FS.inFishing or uiFishingVisible())then
pcall(function()fp:InputHoldBegin()end)
task.wait(0.05)
pcall(function()fp:InputHoldEnd()end)
end
pcall(function()fp.HoldDuration=old end)
else
if attempt==1 then log("ไม่เจอ ProximityPrompt/ไม่มี fireproximityprompt -> ใช้วิธีสำรอง")end
X.holdOverride=0.2
how=pressEnterOnce(attempt,tok)
X.holdOverride=nil
end
if not fishRunning(tok)then return false end
S.fishStatus=string.format("รอเข้าโหมดตกปลา (%s) ครั้งที่ %d",how,attempt)
local t0=os.clock()
while os.clock()- t0 < 0.8 do
if not fishRunning(tok)then return false end
if FS.inFishing or uiFishingVisible()then
if S.enterMethod ~=how then
S.enterMethod=how
log("เข้าโหมดตกปลาสำเร็จด้วยวิธี: " .. how)
end
return true
end
task.wait(0.1)
end
end
return false
end
local function driveClicks()
local phase=FS.phase or uiPhase()or "wait"
if phase=="bite" then
S.fishStatus=string.format("มินิเกม: กำลังคลิก (%d%%)",math.floor((FS.progress or 0)* 100 + 0.5))
sendClick()
FS.biteClicks=FS.biteClicks + 1
if FS.biteClicks >=25 and FS.biteProgress==0 then
FS.clickMode=(FS.clickMode=="remote")and "mouse" or "remote"
FS.biteClicks=0
log("คลิกแล้วไม่มี Progress -> สลับวิธีคลิกเป็น: " .. FS.clickMode)
end
task.wait(math.max(CFG.biteInterval,0.03))
elseif phase=="wait" then
S.fishStatus="รอปลากิน (คลิกเร่งเวลา)"
if os.clock()- FS.lastClick >=0.26 then sendClick()end
task.wait(0.05)
else
S.fishStatus="ได้ปลา: " .. FS.lastName
task.wait(0.15)
end
end
X.fishEnsureRod=function()
if os.clock()-(X.rodChkAt or 0)< 1 then return end
X.rodChkAt=os.clock()
local c=LP.Character
if not c then return end
for _,t in ipairs(c:GetChildren())do
if t:IsA("Tool")and string.find(string.lower(t.Name),"rod",1,true)then return end
end
local rod=findRodTool()
local hum=humOf()
if rod and hum then
S.fishStatus="ไม่ได้ถือเบ็ด -> ถือเบ็ดให้อัตโนมัติ"
pcall(function()hum:EquipTool(rod)end)
end
end
local function fishMain(tok)
log("เริ่มออโต้ตกปลา")
local failStreak=0
while fishRunning(tok)do
if isAlive()and not X.fishPause then X.fishEnsureRod()end
if X.fishPause then
S.fishStatus="หยุดตกปลาชั่วคราว (ไปซื้อเบ็ด)"
task.wait(0.2)
elseif not isAlive()then
S.fishStatus="รอเกิดใหม่..."
FS.inFishing,FS.phase=false,nil
X.fishLock(false)
task.wait(0.5)
elseif FS.inFishing or uiFishingVisible()then
failStreak=0
X.fishLock(true)
driveClicks()
local quiet=os.clock()- FS.lastEvent
local limit=(FS.phase=="wait")and((FS.waitTotal or 10)+ 25)or 45
if FS.lastEvent > 0 and quiet > limit then
log("มินิเกมไม่ตอบสนองนาน -> รีเซ็ตแล้วเข้าโหมดใหม่")
if FishingEvent then pcall(function()FishingEvent:FireServer("Cancel")end)end
FS.inFishing,FS.phase=false,nil
FS.lastEvent=0
task.wait(1.5)
end
elseif os.clock()- FS.lastEnd < 0.4 then
S.fishStatus="จบรอบ รอเริ่มรอบใหม่..."
task.wait(0.2)
else
X.fishLock(false)
S.fishStatus="ไม่ได้อยู่ในโหมดตกปลา -> กลับไปพื้นที่สีเขียวแล้วเริ่มใหม่"
if enterFishing(tok)then
failStreak=0
else
failStreak=failStreak + 1
if failStreak % 3==0 then
log("เข้าโหมดตกปลาไม่สำเร็จหลายครั้ง: ลองบันทึกจุดยืนใหม่ / เปลี่ยน 'ปุ่มเข้าโหมด' / หรือเปิดโหมดคลิกอย่างเดียว")
end
if fishRunning(tok)then hardTeleport((resolveFishSpot()))end
task.wait(2)
end
end
task.wait()
end
X.fishLock(false)
log("หยุดออโต้ตกปลา")
end
JP.refreshUI=function()end
local function stopFarm()
S.farmTok=nil
X.vonMode=false
S.target=nil
if X.gatherRelease then X.gatherRelease()end
S.farmStatus="ปิดอยู่"
end
local function stopFish()
S.fishTok=nil
X.fishPause=false
S.fishStatus="ปิดอยู่"
end
local function startFarm()
stopFish()
X.stopBoss()
if X.oreStop then X.oreStop()end
local tok={}
S.farmTok=tok
S.farmStatus="เริ่มทำงาน"
X.run("farmMain",function()farmMain(tok)end)
end
local function startFish()
stopFarm()
X.stopBoss()
if X.oreStop then X.oreStop()end
local tok={}
S.fishTok=tok
S.fishStatus="เริ่มทำงาน"
X.run("fishMain",function()fishMain(tok)end)
end
local function setFarm(on)
if on then
X.vonMode=false
startFarm()
else
stopFarm()
end
JP.refreshUI()
end
local function setFish(on)
if on then startFish()else stopFish()end
JP.refreshUI()
end
X.MINE={name="Mining Island",pos=Vector3.new(1539,10,925),range=300}
X.PICK_NAMES={"Super Pickaxe","Pickaxe"}
X.RARE_LIST={"Gold Ore","Diamond Ore","Iron Ore","Coal Ore"}
X.orePickaxe=function()
for _,n in ipairs(X.PICK_NAMES)do
local t=findToolByName(n)
if t then return t end
end
return nil
end
X.oreRareSet=function()
local set={}
for _,n in ipairs(X.RARE_LIST)do
if CFG.rareOres and CFG.rareOres[n]==true then set[n]=true end
end
return set
end
X.oreRareCount=function()
local set,c=X.oreRareSet(),0
for _,t in ipairs(allTools())do
if set[t.Name]then c=c + 1 end
end
return c
end
X.orePickRare=function()
local set=X.oreRareSet()
local c=LP.Character
if c then
for _,t in ipairs(c:GetChildren())do
if t:IsA("Tool")and set[t.Name]then return t end
end
end
local bp=LP:FindFirstChildOfClass("Backpack")
if bp then
for _,t in ipairs(bp:GetChildren())do
if t:IsA("Tool")and set[t.Name]then return t end
end
end
return nil
end
X.oreStored=function(name)
local inv=LP:FindFirstChild("InvData")
local v=inv and inv:FindFirstChild(name)
if not v then return 0 end
return X.num(v)
end
X.orePull=function(alive)
local sys=ReplicatedStorage:FindFirstChild("System")
local invF=sys and sys:FindFirstChild("Inv")
local remote=invF and invF:FindFirstChild("Inventory")
if not remote then
log("ไม่พบระบบ Inventory -> ดึงแรร์จาก Storage ไม่ได้")
return 0
end
local pulled=0
for _,name in ipairs(X.RARE_LIST)do
if CFG.rareOres and CFG.rareOres[name]==true then
local stuck=0
while alive()do
local have=X.oreStored(name)
if have <=0 then break end
S.oreStatus=string.format("ดึง %s ออกจาก Storage (เหลือ %d)",name,have)
local n=math.min(have,50)
pcall(function()
if remote:IsA("RemoteFunction")then
remote:InvokeServer("Remove",name,n)
else
remote:FireServer("Remove",name,n)
end
end)
task.wait(0.4)
local after=X.oreStored(name)
if after < have then
pulled=pulled + (have - after)
stuck=0
else
stuck=stuck + 1
if stuck >=3 then
log("ดึง " .. name .. " ออกจาก Storage ไม่สำเร็จ")
break
end
end
end
end
end
return pulled
end
X.oreSellPart=function()
local nf=workspace:FindFirstChild("NPC")
local s=nf and nf:FindFirstChild("Sell Ore")
if not s then return nil end
local tt=s:FindFirstChildWhichIsA("TouchTransmitter",true)
if tt and tt.Parent and tt.Parent:IsA("BasePart")then return tt.Parent end
if s:IsA("BasePart")then return s end
return s:FindFirstChildWhichIsA("BasePart",true)
end
X.oreTouch=function(part)
local hrp=hrpOf()
if not hrp or not part then return end
local top=part.Position + Vector3.new(0,part.Size.Y / 2 + 3,0)
hardTeleport(top + Vector3.new(0,6,0))
task.wait(0.1)
hardTeleport(top)
if firetouchinterest then
pcall(firetouchinterest,hrp,part,0)
task.wait(0.05)
pcall(firetouchinterest,hrp,part,1)
end
end
X.oreSellAll=function(alive)
local part=X.oreSellPart()
if not part then
log("ไม่พบจุดขายแรร์ (workspace.NPC[\"Sell Ore\"])")
return 0
end
pcall(function()LP:RequestStreamAroundAsync(part.Position,2)end)
local sold,fails=0,0
while alive()and isAlive()do
local tool=X.orePickRare()
if not tool then break end
if tool.Parent ~=LP.Character then
local hum=humOf()
if hum then pcall(function()hum:EquipTool(tool)end)end
local t0=os.clock()
while tool.Parent and tool.Parent ~=LP.Character and os.clock()- t0 < 1.5 do task.wait(0.05)end
end
local before=X.oreRareCount()
S.oreStatus=string.format("ขายแรร์ %s (เหลือ %d ชิ้น)",tool.Name,before)
X.oreTouch(part)
local t1=os.clock()
local after=before
while alive()and os.clock()- t1 < 2 do
task.wait(0.1)
after=X.oreRareCount()
if after < before then break end
end
if after < before then
sold=sold + (before - after)
S.oreSold=S.oreSold + (before - after)
fails=0
else
fails=fails + 1
if fails >=5 then
log("ขายแรร์ไม่ออก (ลอง 5 ครั้งแล้ว) -> หยุดขาย")
break
end
end
end
return sold
end
X.oreSellPhase=function(alive)
S.oreSellBusy=true
S.oreStatus="เช็คแรร์ใน Storage"
local pulled=X.orePull(alive)
if pulled > 0 then log(string.format("ดึงแรร์ออกจาก Storage แล้ว %d ชิ้น",pulled))end
local total=0
if alive()and X.oreRareCount()> 0 then
log("ไปจุดขายแรร์ แล้วถือขายจนหมด")
total=X.oreSellAll(alive)
end
S.oreSellBusy=false
if total > 0 then
S.oreStatus=string.format("ขายแรร์ครบแล้ว %d ชิ้น",total)
log(string.format("ขายแรร์แล้ว %d ชิ้น -> แรร์หมดแล้วหยุดขายเอง",total))
elseif alive()then
S.oreStatus="ไม่มีแรร์ให้ขาย"
end
return total
end
X.oreGetPickaxe=function(alive)
if X.orePickaxe()then return true end
local nf=workspace:FindFirstChild("NPC")
local npc=nf and nf:FindFirstChild("PickaxeNPC")
if not npc then
log("ไม่พบ workspace.NPC.PickaxeNPC (รับ Pickaxe ไม่ได้)")
return false
end
local root=npc:FindFirstChild("HumanoidRootPart")or npc.PrimaryPart or npc:FindFirstChildWhichIsA("BasePart",true)
if not root then
log("ไม่พบตัวของ PickaxeNPC (ยังไม่โหลด?)")
return false
end
log("ไม่มี Pickaxe -> ไปหยิบจาก PickaxeNPC")
S.oreStatus="ไม่มี Pickaxe -> ไปหยิบจาก NPC"
pcall(function()LP:RequestStreamAroundAsync(root.Position,2)end)
local cd=npc:FindFirstChildWhichIsA("ClickDetector",true)
for _=1,4 do
if not alive()or not isAlive()then return false end
hardTeleport(root.Position + Vector3.new(0,1,4),root.Position)
task.wait(0.4)
if cd and fireclickdetector then
pcall(fireclickdetector,cd)
elseif VIM then
local cam=workspace.CurrentCamera
if cam then
pcall(function()
cam.CFrame=lookAt(cam.CFrame.Position,root.Position)
local v=cam:WorldToViewportPoint(root.Position)
VIM:SendMouseButtonEvent(v.X,v.Y,0,true,game,0)
task.wait(0.05)
VIM:SendMouseButtonEvent(v.X,v.Y,0,false,game,0)
end)
end
end
local t0=os.clock()
while alive()and os.clock()- t0 < 2.5 do
if X.orePickaxe()then
log("ได้ Pickaxe แล้ว")
return true
end
task.wait(0.1)
end
end
return false
end
X.oreTargets=function()
local list,seen={},{}
local me=LP.Character
local function consider(m)
if seen[m]or m==me then return end
seen[m]=true
if m:IsA("Model")and m:FindFirstChild("Ore")and not m:FindFirstChild("SuperOre")and(mobInfo(m))then
list[#list + 1]=m
end
end
eachMob(consider)
if #list==0 and os.clock()-(X.oreScanAt or 0)> 3 then
X.oreScanAt=os.clock()
for _,d in ipairs(workspace:GetDescendants())do
if d.Name=="Ore" and d.Parent and d.Parent:IsA("Model")then consider(d.Parent)end
end
end
return list
end
X.oreStop=function()
if not S.oreTok then return end
S.oreTok=nil
S.oreStatus="ปิดอยู่"
S.oreSellBusy=false
X.forceTool=nil
end
X.oreMain=function(tok)
log("เริ่มออโต้หาแรร์")
local function alive()return JP.Alive and S.oreTok==tok end
local pickFails,firstSell,needWarp,emptyAt,nextSell=0,true,true,nil,0
while alive()do
if not isAlive()then
S.oreStatus="รอเกิดใหม่..."
needWarp=true
task.wait(0.5)
else
local pick=X.orePickaxe()
if not pick then
if X.oreGetPickaxe(alive)then
pickFails=0
needWarp=true
else
pickFails=pickFails + 1
S.oreStatus=string.format("รับ Pickaxe ไม่สำเร็จ (%d/3)",pickFails)
if pickFails >=3 then
log("รับ Pickaxe ไม่สำเร็จ 3 ครั้ง -> หยุดออโต้หาแรร์ (ลองกดรับที่ NPC เอง)")
break
end
task.wait(3)
end
else
X.forceTool=pick.Name
if CFG.oreSell and os.clock()>=nextSell and(firstSell or X.oreRareCount()>=math.max(tonumber(CFG.oreSellMin)or 1,1))then
firstSell=false
local got=X.oreSellPhase(alive)
if got <=0 and X.oreRareCount()> 0 then nextSell=os.clock()+ 60 end
needWarp=true
end
if alive()and isAlive()then
if needWarp then
S.oreStatus="วาร์ปไปเกาะขุดแร่"
warpToIsland(X.MINE)
needWarp=false
task.wait(0.3)
end
local list=X.oreTargets()
if #list==0 then
S.oreStatus="รอแร่เกิดใหม่..."
emptyAt=emptyAt or os.clock()
if os.clock()- emptyAt > 20 then
needWarp=true
emptyAt=nil
end
task.wait(0.5)
else
emptyAt=nil
local target=nearestMob(list)
if target then
if X.oreLogged ~=target then
X.oreLogged=target
local hh,mx=0,0
local okh,hum=mobInfo(target)
if okh and hum then hh,mx=hum.Health,hum.MaxHealth end
log(string.format("ตีแร่ %s HP %d/%d ใช้ %s",target.Name,math.floor(hh),math.floor(mx),tostring(X.forceTool)))
end
local res=killMob(tok,nil,target,{25,180},function()return nearestMob(X.oreTargets())end)
if res=="stop" then break end
if res=="died" then needWarp=true end
end
end
end
end
end
task.wait()
end
if S.oreTok==tok or S.oreTok==nil then
S.target=nil
X.forceTool=nil
end
if S.oreTok==tok then
S.oreTok=nil
S.oreStatus="ปิดอยู่"
end
S.oreSellBusy=false
log("หยุดออโต้หาแรร์")
JP.refreshUI()
end
X.setOre=function(on)
if on then
if S.oreTok then return end
stopFarm()
stopFish()
X.stopBoss()
local tok={}
S.oreTok=tok
S.oreStatus="เริ่มทำงาน"
X.run("oreMain",function()X.oreMain(tok)end)
else
X.oreStop()
end
JP.refreshUI()
end
X.oreSellNow=function()
if S.oreTok then
log("กำลังออโต้หาแรร์อยู่ (จะขายแรร์ตามเงื่อนไขให้เอง)")
return
end
if S.farmTok or S.bossTok or S.fishTok then
log("หยุดฟาร์ม/บอส/ตกปลาก่อน แล้วค่อยกดขายแรร์")
return
end
if S.oreSellOneTok then return end
local tok={}
S.oreSellOneTok=tok
local function alive()return JP.Alive and S.oreSellOneTok==tok and not S.oreTok end
X.oreSellPhase(alive)
if S.oreSellOneTok==tok then S.oreSellOneTok=nil end
JP.refreshUI()
end
X.gatherCache={}
X.gatherCC=setmetatable({},{__mode="k"})
X.gatherAcc=0
X.gatherWarn=0
X.simAt=0
X.simRadius=function()
pcall(function()
if sethiddenproperty then
sethiddenproperty(LP,"SimulationRadius",1e9)
sethiddenproperty(LP,"MaximumSimulationRadius",1e9)
end
end)
end
X.gatherRelease=function()
for p,cc in pairs(X.gatherCC)do
pcall(function()if p.Parent then p.CanCollide=cc end end)
X.gatherCC[p]=nil
end
X.gatherCache={}
end
X.gatherHook=function()
if X.gatherConn then return end
local root=mobsRoot()
if not root then return end
X.gatherConn=track(root.DescendantAdded:Connect(function()
if S.gatherTok then
X.gatherAcc=1e9
task.delay(0.05,function()X.gatherAcc=1e9 end)
end
end))
end
X.gatherRescan=function(anchor)
local isl=S.curIsl
if not isl then return end
if os.clock()- X.simAt > 2 then
X.simAt=os.clock()
X.simRadius()
end
local list=islandMobs(isl)
local keep,n={},0
for _,m in ipairs(list)do
if m ~=anchor then
keep[m]=true
if not X.gatherCache[m]then
local ok,_,rp=mobInfo(m)
if ok then
n=n + 1
local ang=n * 2.399
local r=math.min(0.5 + n * 0.08,2.5)
X.gatherCache[m]={root=rp,off=Vector3.new(math.cos(ang)* r,0,math.sin(ang)* r)}
for _,p in ipairs(m:GetDescendants())do
if p:IsA("BasePart")then
if X.gatherCC[p]==nil then X.gatherCC[p]=p.CanCollide end
p.CanCollide=false
end
end
end
end
end
end
local pinned,owned=0,0
for m,e in pairs(X.gatherCache)do
if keep[m]then
pinned=pinned + 1
if isnetworkowner then
local okO,isO=pcall(isnetworkowner,e.root)
if okO and isO then owned=owned + 1 end
end
else
X.gatherCache[m]=nil
end
end
local txt=string.format("รวมแล้ว %d / %d ตัว",pinned,#list)
if isnetworkowner and pinned > 0 then txt=txt .. string.format("  (เครื่องเราคุมได้ %d)",owned)end
S.gatherStatus=txt
if isnetworkowner and pinned >=3 and owned==0 and os.clock()- X.gatherWarn > 30 then
X.gatherWarn=os.clock()
log("เตือน: มอนที่รวมไม่ได้อยู่ในการควบคุมของเครื่องเรา เซิร์ฟเวอร์อาจไม่เห็นว่ามอนมารวมกัน")
end
end
track(RunService.Heartbeat:Connect(function(dt)
if not(S.gatherTok and S.farmTok)then return end
local okA,_,aroot=mobInfo(S.target)
if not okA then return end
X.gatherAcc=X.gatherAcc + dt
if X.gatherAcc >=math.max(tonumber(CFG.gatherInterval)or 0.1,0.03)then
X.gatherAcc=0
X.gatherHook()
local ok,e=pcall(X.gatherRescan,S.target)
if not ok then X.err("gather",e)end
end
local ap=aroot.Position
for m,e in pairs(X.gatherCache)do
local r=e.root
if m.Parent and r.Parent then
r.CFrame=CFrame.new(ap + e.off)
r.AssemblyLinearVelocity=Vector3.new(0,0,0)
else
X.gatherCache[m]=nil
end
end
end))
X.setGather=function(on)
on=on and true or false
CFG.autoGather=on
if on then
if not S.gatherTok then S.gatherTok={}end
S.gatherStatus="เปิดอยู่"
X.simRadius()
X.gatherHook()
log("เปิดออโต้รวมมอน (รวมทุก " .. tostring(CFG.gatherInterval).. " วิ)")
else
S.gatherTok=nil
S.gatherStatus="ปิดอยู่"
if X.gatherConn then
pcall(function()X.gatherConn:Disconnect()end)
X.gatherConn=nil
end
X.gatherRelease()
log("ปิดออโต้รวมมอน")
end
saveCfg()
JP.refreshUI()
end
X.perf={on=false,saved=setmetatable({},{__mode="k"}),conns={}}
X.perfStatus="ปิดอยู่"
X.perfIsFx=function(d)
return d:IsA("ParticleEmitter")or d:IsA("Trail")or d:IsA("Beam")or d:IsA("Smoke")or d:IsA("Fire")
or d:IsA("Sparkles")or d:IsA("PostEffect")or d:IsA("Light")
end
X.perfOne=function(d,remember)
if not X.perfIsFx(d)then return end
local ok,en=pcall(function()return d.Enabled end)
if ok and en==true then
if remember then X.perf.saved[d]=true end
pcall(function()d.Enabled=false end)
end
end
X.perfSet=function(on,silent)
on=on and true or false
local P=X.perf
if not silent then
CFG.smooth=on
saveCfg()
end
if on==P.on then
JP.refreshUI()
return
end
P.on=on
local Lighting=game:GetService("Lighting")
if on then
X.perfStatus="กำลังเปิด..."
pcall(function()
local r=settings().Rendering
P.quality=r.QualityLevel
r.QualityLevel=Enum.QualityLevel.Level01
end)
pcall(function()
P.shadows=Lighting.GlobalShadows
Lighting.GlobalShadows=false
end)
pcall(function()
local T=workspace.Terrain
P.water={T.WaterWaveSize,T.WaterWaveSpeed,T.WaterReflectance}
T.WaterWaveSize=0
T.WaterWaveSpeed=0
T.WaterReflectance=0
end)
pcall(function()
if gethiddenproperty and sethiddenproperty then
P.deco=gethiddenproperty(workspace.Terrain,"Decoration")
sethiddenproperty(workspace.Terrain,"Decoration",false)
end
end)
P.conns[#P.conns + 1]=workspace.DescendantAdded:Connect(function(d)X.perfOne(d,false)end)
P.conns[#P.conns + 1]=Lighting.DescendantAdded:Connect(function(d)X.perfOne(d,false)end)
task.spawn(function()
local n=0
for _,root in ipairs({Lighting,workspace})do
for _,d in ipairs(root:GetDescendants())do
if not P.on then return end
X.perfOne(d,true)
n=n + 1
if n % 1500==0 then task.wait()end
end
end
if P.on then X.perfStatus="เปิดอยู่ (ปิดเงา/เอฟเฟกต์/ลดคุณภาพภาพแล้ว)" end
JP.refreshUI()
end)
log("เปิดโหมดลื่น")
else
for _,c in ipairs(P.conns)do pcall(function()c:Disconnect()end)end
P.conns={}
for d in pairs(P.saved)do
pcall(function()if d.Parent then d.Enabled=true end end)
P.saved[d]=nil
end
pcall(function()if P.quality then settings().Rendering.QualityLevel=P.quality end end)
pcall(function()if P.shadows ~=nil then Lighting.GlobalShadows=P.shadows end end)
pcall(function()
if P.water then
local T=workspace.Terrain
T.WaterWaveSize,T.WaterWaveSpeed,T.WaterReflectance=P.water[1],P.water[2],P.water[3]
end
end)
pcall(function()
if P.deco ~=nil and sethiddenproperty then sethiddenproperty(workspace.Terrain,"Decoration",P.deco)end
end)
X.perfStatus="ปิดอยู่"
if not silent then log("ปิดโหมดลื่น (คืนค่ากราฟิกเดิมแล้ว)")end
end
JP.refreshUI()
end
X.vonCount=function()
local n=0
for _,t in ipairs(allTools())do
if t.Name=="Von Soul" then n=n + 1 end
end
return n
end
X.vonPartPos=function(inst)
local p=inst.Parent
if p and p:IsA("BasePart")then return p.Position end
if p and p:IsA("Model")then
local ok,cf=pcall(function()return p:GetPivot()end)
if ok and cf then return cf.Position end
end
local bp=p and p:FindFirstChildWhichIsA("BasePart",true)
return bp and bp.Position
end
X.vonAllCDs=function()
local out={}
for _,d in ipairs(workspace:GetDescendants())do
if d:IsA("ClickDetector")then out[#out + 1]=d end
end
return out
end
X.vonNearest=function(cds,pos,maxd)
local best,bd
for _,cd in ipairs(cds)do
local p=X.vonPartPos(cd)
if p then
local dd=(p - pos).Magnitude
if dd <=maxd and(not bd or dd < bd)then best,bd=cd,dd end
end
end
return best
end
X.vonFind=function()
if X.vonCD and X.vonCD.Parent then return X.vonCD end
local npcF=workspace:FindFirstChild("NPC")
local svN=npcF and npcF:FindFirstChild("SummonVon")
local cd0=svN and svN:FindFirstChildWhichIsA("ClickDetector",true)
if cd0 then
X.vonCD=cd0
return cd0
end
local cds=X.vonAllCDs()
local sp=CFG.vonPos
if type(sp)=="table" and tonumber(sp.x)and tonumber(sp.y)and tonumber(sp.z)then
local cd=X.vonNearest(cds,Vector3.new(sp.x,sp.y,sp.z),25)
if cd then
X.vonCD=cd
return cd
end
end
local anchors={}
local function scan(root)
for _,d in ipairs(root:GetDescendants())do
if(d:IsA("TextLabel")or d:IsA("TextButton"))and d.Text ~="" then
local tx=string.lower(d.Text)
if string.find(tx,"joestar",1,true)and string.find(tx,"summon",1,true)then
local g=d:FindFirstAncestorWhichIsA("BillboardGui")or d:FindFirstAncestorWhichIsA("SurfaceGui")
local a=g and(g.Adornee or g.Parent)
if a and a:IsA("BasePart")then
anchors[#anchors + 1]=a.Position
elseif a and a:IsA("Model")then
local ok,cf=pcall(function()return a:GetPivot()end)
if ok and cf then anchors[#anchors + 1]=cf.Position end
end
end
end
end
end
scan(workspace)
pcall(function()scan(LP.PlayerGui)end)
for _,pos in ipairs(anchors)do
local cd=X.vonNearest(cds,pos,40)
if cd then
X.vonCD=cd
return cd
end
end
for _,cd in ipairs(cds)do
local a=cd
for _=1,3 do
a=a and a.Parent
if not a or a==workspace then break end
if string.find(string.lower(a.Name),"joestar",1,true)then
X.vonCD=cd
return cd
end
end
end
return nil
end
X.vonRememberCD=function(cd)
local p=X.vonPartPos(cd)
local sp=CFG.vonPos
if p and type(sp)=="table" and tonumber(sp.x)and(Vector3.new(sp.x,sp.y,sp.z)- p).Magnitude < 1 then return end
if p then
CFG.vonPos={x=p.X,y=p.Y,z=p.Z}
saveCfg()
end
end
X.vonUnequip=function()
for _=1,10 do
local hum=humOf()
if not hum then return false end
pcall(function()hum:UnequipTools()end)
local held=false
local ch=LP.Character
if ch then
for _,t in ipairs(ch:GetChildren())do
if t:IsA("Tool")then held=true end
end
end
if not held then return true end
task.wait(0.05)
end
return false
end
X.vonWanted=function()
local c=X.vonCount()
local need=math.clamp(math.floor(tonumber(CFG.vonNeed)or 1),1,100)
if X.vonBurst then
if c <=0 then
X.vonBurst=false
log("Von Soul หมด -> กลับไปฟาร์ม")
return false
end
return true
end
if c >=need then
X.vonBurst=true
log(string.format("ครบ %d ชิ้น -> เริ่มเสกบอสต่อเนื่อง",c))
return true
end
return false
end
X.vonReady=function()
if os.clock()<=X.vonStats.coolUntil then return false end
return X.vonWanted()
end
X.vonSummon=function(tok)
if X.vonBusy then return false end
X.vonBusy=true
local ok,res=pcall(function()
local cnt0=X.vonCount()
if cnt0 <=0 then
if not tok then
S.vonStatus="ไม่มี Von Soul ในตัว เสกไม่ได้"
log("เสกไม่ได้: ไม่มี Von Soul ในตัวผู้เล่น")
end
return false
end
if not fireclickdetector then
S.vonStatus="ตัวรันไม่รองรับ fireclickdetector"
log("เสกไม่ได้: ตัวรันนี้ไม่มีฟังก์ชัน fireclickdetector")
X.vonStats.coolUntil=os.clock()+ 60
return false
end
if not isAlive()then return false end
S.vonStatus="เช็กจุดเสก"
local cd=X.vonFind()
if not cd then
local sp=CFG.vonPos
if type(sp)=="table" and tonumber(sp.x)then
pcall(function()LP:RequestStreamAroundAsync(Vector3.new(sp.x,sp.y,sp.z),2)end)
cd=X.vonFind()
end
end
if not cd then
S.vonStatus="ไม่มีจุดเสก (ยังไม่ไป)"
log("ไม่พบจุดเสก -> ไม่วาร์ป ฟาร์มต่อ")
X.vonStats.coolUntil=os.clock()+ 30
return false
end
S.vonStatus="กำลังไปจุดเสก"
X.vonRememberCD(cd)
X.vonBossBefore={}
for _,m in ipairs(X.bossList())do X.vonBossBefore[m]=true end
local pos=X.vonPartPos(cd)
if not pos then return false end
S.target=nil
X.vonUnequip()
local hrp=hrpOf()
if not hrp then return false end
hrp.CFrame=lookAt(pos + Vector3.new(0,4,6),pos)
task.wait(0.1)
local clicked=false
for try=1,4 do
if not isAlive()then return false end
X.vonUnequip()
S.vonStatus=string.format("คลิกเสก (ครั้งที่ %d) ไม่ถืออาวุธ",try)
pcall(fireclickdetector,cd)
local tc=os.clock()
repeat task.wait(0.05)until X.vonCount()< cnt0 or os.clock()- tc >=0.8
if X.vonCount()< cnt0 then
clicked=true
break
end
end
if clicked then
X.vonStats.summoned=X.vonStats.summoned + 1
S.vonStatus="เสก Von Joestar สำเร็จ"
log("เสก Von Joestar สำเร็จ (ครั้งที่ " .. X.vonStats.summoned .. ")")
else
S.vonStatus="คลิกแล้วแต่ Von Soul ไม่ลด (อาจมีบอสอยู่แล้ว) รอสักครู่ก่อนลองใหม่"
log("คลิกเสกแล้วแต่ Von Soul ไม่ลด")
X.vonStats.coolUntil=os.clock()+ 20
end
return clicked
end)
X.vonBusy=false
if not ok then
X.err("vonSummon",res)
return false
end
return res
end
X.vonFindBoss=function()
local function isVon(m)
local n=string.lower(m.Name)
return string.find(n,"von",1,true)~=nil or string.find(n,"joestar",1,true)~=nil
end
local list=X.bossList()
for _,m in ipairs(list)do
if isVon(m)then return m end
end
local found
eachMob(function(m)
if not found and isVon(m)and mobInfo(m)then found=m end
end)
if found then return found end
local before=X.vonBossBefore or {}
local fresh={}
for _,m in ipairs(list)do
if not before[m]then fresh[#fresh + 1]=m end
end
if #fresh==1 then return fresh[1]end
return nil
end
X.vonFightBoss=function(tok)
X.vonFighting=true
local ok,err=pcall(function()
S.vonStatus="เสกแล้ว รอบอสเกิด..."
local boss
local t0=os.clock()
while farmRunning(tok)and os.clock()- t0 < 15 do
if not isAlive()then return end
boss=X.vonFindBoss()
if boss then break end
task.wait(0.2)
end
if not boss then
S.vonStatus="ไม่พบบอสหลังเสก กลับไปฟาร์ม"
log("ไม่พบบอส Von Joestar หลังเสก -> กลับไปฟาร์ม")
return
end
log("เจอบอส " .. boss.Name .. " -> วาร์ปไปตี")
S.group="บอส"
local res=killMob(tok,nil,boss,{tonumber(CFG.bossNoDamage)or 40,tonumber(CFG.bossMaxTime)or 900})
if res=="dead" then
X.vonStats.bossKilled=(X.vonStats.bossKilled or 0)+ 1
S.vonStatus="ฆ่าบอสแล้ว กลับไปฟาร์ม Von Soul"
log("บอสตายแล้ว (ครั้งที่ " .. X.vonStats.bossKilled .. ") -> กลับไปฟาร์ม Von Soul")
else
S.vonStatus="จบการตีบอส (" .. tostring(res).. ") กลับไปฟาร์ม"
log("จบการตีบอส: " .. tostring(res))
end
end)
X.vonFighting=false
S.target=nil
if not ok then X.err("vonFight",err)end
end
X.vonTick=function(tok)
if not X.vonMode then return end
if X.vonReady()then
local done=X.vonSummon(tok)
if done and farmRunning(tok)then X.vonFightBoss(tok)end
elseif not X.vonBusy and not X.vonFighting then
local c,need=X.vonCount(),math.clamp(math.floor(tonumber(CFG.vonNeed)or 1),1,100)
if X.vonBurst then
S.vonStatus="กำลังเสกบอส"
else
S.vonStatus=string.format("ฟาร์มหา Von Soul %d/%d",c,need)
end
end
end
X.setVon=function(on)
if on then
X.vonMode=true
X.vonBurst=false
X.vonStats.coolUntil=0
S.vonStatus="เริ่ม"
startFarm()
else
stopFarm()
X.vonBurst=false
S.vonStatus="ปิดอยู่"
end
JP.refreshUI()
end
X.stopBoss=function()
S.bossTok=nil
S.target=nil
S.bossStatus="ปิดอยู่"
end
X.bossList=function()
local list={}
eachMob(function(m)
local okA,isB=pcall(function()return m:GetAttribute("BossBar")end)
if okA and isB and mobInfo(m)then list[#list + 1]=m end
end)
return list
end
X.timedNext=0
X.timedNearAt=0
X.bossIsl={}
X.timedFight=function(tok)
local killed=0
for _=1,8 do
if not farmRunning(tok)or not isAlive()then break end
local target=nearestMob(X.bossList())
if not target then break end
S.group="บอส"
log("เจอบอส: " .. target.Name .. " -> ไปตี")
local dl=S.islandDeadline
S.islandDeadline=nil
local t0=os.clock()
local res=killMob(tok,nil,target,{tonumber(CFG.bossNoDamage)or 40,tonumber(CFG.bossMaxTime)or 900})
if dl then S.islandDeadline=dl + (os.clock()- t0)end
if res=="dead" then
killed=killed + 1
elseif res=="stop" or res=="died" then
break
end
end
S.target=nil
return killed
end
X.timedSweep=function(tok)
local order,seen={},{}
for _,isl in ipairs(ISLANDS)do
if X.bossIsl[isl.name]then order[#order + 1]=isl seen[isl.name]=true end
end
for _,isl in ipairs(ISLANDS)do
if not seen[isl.name]then order[#order + 1]=isl end
end
local onlyKnown,total=false,0
S.farmStatus="ค้นหาบอสที่เกิดทุก 5 นาที"
for _,isl in ipairs(order)do
if not farmRunning(tok)or not isAlive()then return total end
if not(onlyKnown and not X.bossIsl[isl.name])then
S.island=isl.name
S.farmStatus="หาบอสที่ " .. isl.name
warpToIsland(isl)
local t0=os.clock()
while farmRunning(tok)and os.clock()- t0 < 1.6 and #X.bossList()==0 do task.wait(0.2)end
if #X.bossList()> 0 then
X.bossIsl[isl.name]=true
local k=X.timedFight(tok)
if k > 0 then
total=total + k
onlyKnown=true
end
end
end
end
return total
end
X.timedCheck=function(tok,isl,justArrived)
if not CFG.timedBoss or X.vonMode or X.timedBusy then return end
if not S.farmTok or S.farmTok ~=tok then return end
if not isAlive()then return end
local now=os.clock()
local due=now >=X.timedNext
if not due and not justArrived and now - X.timedNearAt < 1 then return end
X.timedNearAt=now
X.timedBusy=true
local okRun,err=pcall(function()
local near=#X.bossList()> 0
if near then
if isl then X.bossIsl[isl.name]=true end
X.timedFight(tok)
end
if due then
log("ถึงรอบค้นบอสที่เกิดทุก 5 นาที -> วาร์ปค้นทั้งแมพ")
local dl=S.islandDeadline
S.islandDeadline=nil
local t0=os.clock()
local n=X.timedSweep(tok)
log(string.format("ค้นบอสเสร็จ ฆ่าได้ %d ตัว -> กลับไปฟาร์มต่อ",n))
if dl then S.islandDeadline=dl + (os.clock()- t0)end
if isl and farmRunning(tok)and isAlive()then warpToIsland(isl)end
end
end)
if due then X.timedNext=os.clock()+ math.max(tonumber(CFG.timedBossEvery)or 300,30)end
X.timedBusy=false
S.target=nil
if not okRun then X.err("timedBoss",err)end
end
X.bossMain=function(tok)
log("เริ่มออโต้ตีบอสทั้งแมพ")
local idx=0
local function running()return JP.Alive and S.bossTok==tok end
while running()do
if not isAlive()then
S.bossStatus="รอเกิดใหม่..."
task.wait(0.5)
else
local now=os.clock()
for m,t in pairs(S.black)do
if t < now or not m.Parent then S.black[m]=nil end
end
local target=nearestMob(X.bossList())
if target then
S.group="บอส"
S.bossStatus="พบบอส " .. target.Name
log("เจอบอส: " .. target.Name)
local res=killMob(tok,nil,target,{tonumber(CFG.bossNoDamage)or 40,tonumber(CFG.bossMaxTime)or 900})
if res=="stop" then break end
elseif CFG.bossTour then
idx=idx % #ISLANDS + 1
local isl=ISLANDS[idx]
S.island=isl.name
S.bossStatus=string.format("วาร์ปหาบอสที่ %s (%d/%d)",isl.name,idx,#ISLANDS)
warpToIsland(isl)
local t0=os.clock()
while running()and os.clock()- t0 < 2.5 and #X.bossList()==0 do task.wait(0.25)end
if running()and idx==#ISLANDS and #X.bossList()==0 then
S.bossStatus="ไม่พบบอสทั้งแมพ รอ 10 วิแล้วค้นรอบใหม่"
local t1=os.clock()
while running()and os.clock()- t1 < 10 do task.wait(0.25)end
end
else
S.bossStatus="ไม่พบบอสในระยะ (เปิด 'วาร์ปค้นหาบอส' เพื่อค้นทั้งแมพ)"
task.wait(1)
end
end
task.wait()
end
S.target=nil
log("หยุดออโต้ตีบอส")
end
X.setBoss=function(on)
if on then
stopFarm()
stopFish()
if X.oreStop then X.oreStop()end
local tok={}
S.bossTok=tok
S.bossStatus="เริ่มทำงาน"
X.run("bossMain",function()X.bossMain(tok)end)
else
X.stopBoss()
end
JP.refreshUI()
end
X.protectedNames=function()
local p={}
if(S.oreTok and CFG.oreSell)or S.oreSellBusy then
for n in pairs(X.oreRareSet())do p[n]=true end
end
if CFG.storeProtect then
if CFG.weapon ~="" then p[CFG.weapon]=true end
local using=LP:FindFirstChild("ItemUsing")
if using then
for _,v in ipairs(using:GetChildren())do
if v:IsA("StringValue")and v.Value ~="" and v.Value ~="None" then p[v.Value]=true end
end
end
local c=LP.Character
if c then
for _,t in ipairs(c:GetChildren())do
if t:IsA("Tool")then p[t.Name]=true end
end
end
local okR,rod=pcall(findRodTool)
if okR and rod then p[rod.Name]=true end
if S.farmTok or S.bossTok then
local okW,w=pcall(wantedTool)
if okW and w then p[w.Name]=true end
end
end
return p
end
X.storeOnce=function()
local sys=ReplicatedStorage:FindFirstChild("System")
local invF=sys and sys:FindFirstChild("Inv")
local remote=invF and invF:FindFirstChild("Inventory")
local items=ReplicatedStorage:FindFirstChild("Items")
local bp=LP:FindFirstChildOfClass("Backpack")
if not remote or not items or not bp then return 0,0,"ไม่พบระบบ Inventory" end
local prot=X.protectedNames()
if X.vonMode then prot["Von Soul"]=true end
local counts,order={},{}
for _,t in ipairs(bp:GetChildren())do
if t:IsA("Tool")and not prot[t.Name]and items:FindFirstChild(t.Name)then
if not counts[t.Name]then
counts[t.Name]=0
order[#order + 1]=t.Name
end
counts[t.Name]=counts[t.Name]+ 1
end
end
local total=0
for _,name in ipairs(order)do
local n=counts[name]
local ok=pcall(function()
if remote:IsA("RemoteFunction")then
remote:InvokeServer("Add",name,n)
else
remote:FireServer("Add",name,n)
end
end)
if ok then total=total + n end
task.wait(0.15)
end
return total,#order
end
X.storeNow=function()
X.run("storeNow",function()
local total,kinds,err=X.storeOnce()
if err then
S.storeStatus=err
log(err)
elseif total > 0 then
S.stored=S.stored + total
S.storeStatus=string.format("เก็บเข้า Storage แล้ว %d ชิ้น (%d ชนิด)",total,kinds)
log(S.storeStatus)
else
S.storeStatus="ไม่มีของให้เก็บ"
end
JP.refreshUI()
end)
end
X.storeMain=function(tok)
log("เริ่มออโต้เก็บของเข้า Storage")
while JP.Alive and S.storeTok==tok do
if isAlive()then
local total,kinds,err=X.storeOnce()
if err then
S.storeStatus=err
elseif total > 0 then
S.stored=S.stored + total
S.storeStatus=string.format("เก็บแล้ว %d ชิ้น (%d ชนิด)",total,kinds)
log(S.storeStatus)
else
S.storeStatus="เฝ้ารอของใหม่ในกระเป๋า"
end
end
local t0=os.clock()
local wait_=math.max(tonumber(CFG.storeInterval)or 5,2)
while JP.Alive and S.storeTok==tok and os.clock()- t0 < wait_ do task.wait(0.25)end
end
log("หยุดออโต้เก็บของ")
end
X.setStore=function(on)
if on then
if S.storeTok then return end
local tok={}
S.storeTok=tok
S.storeStatus="เริ่มทำงาน"
X.run("storeMain",function()X.storeMain(tok)end)
else
S.storeTok=nil
S.storeStatus="ปิดอยู่"
end
CFG.autoStore=on and true or false
saveCfg()
JP.refreshUI()
end
X.num=function(v)
local ok,n=pcall(function()return v.Value end)
return(ok and tonumber(n))or 0
end
X.fmt=function(n)
local s=tostring(math.floor(tonumber(n)or 0))
local r=string.reverse(s)
r=string.gsub(r,"(%d%d%d)","%1,")
r=string.reverse(r)
r=string.gsub(r,"^,","")
return r
end
X.toggle=function(tokKey,statusKey,cfgKey,mainFn)
return function(on)
if on then
if S[tokKey]then return end
local tok={}
S[tokKey]=tok
S[statusKey]="เริ่มทำงาน"
X.run(tokKey,function()mainFn(tok)end)
else
S[tokKey]=nil
S[statusKey]="ปิดอยู่"
end
CFG[cfgKey]=on and true or false
saveCfg()
JP.refreshUI()
end
end
X.sys=function(name)
local sys=ReplicatedStorage:FindFirstChild("System")
return sys and sys:FindFirstChild(name)
end
X.callRemote=function(remote,...)
local args={...}
if remote:IsA("RemoteFunction")then
task.spawn(function()
pcall(function()remote:InvokeServer(table.unpack(args))end)
end)
return true
end
local ok,e=pcall(function()remote:FireServer(table.unpack(args))end)
if not ok then X.err("remote " .. tostring(remote.Name),e)end
return ok
end
X.RODS={
{name="Wooden Rod",fish=0,gems=0},
{name="Silver Rod",fish=250},
{name="Golden Rod",fish=750},
{name="Diamond Rod",fish=2500,gems=100000},
{name="Emerald Rod",fish=7500,gems=250000},
}
X.parseGems=function(text)
local num,suf=string.match(tostring(text),"([%d%.,]+)%s*([KkMmBb]?)%s*[Gg]ems")
if not num then return nil end
num=tonumber((string.gsub(num,",","")))
if not num then return nil end
local mul={K=1000,M=1000000,B=1000000000}
return num *(mul[string.upper(suf)]or 1)
end
X.rodGems=function(r)
local pg=LP:FindFirstChild("PlayerGui")
local f=pg and pg:FindFirstChild("MainGui")
f=f and f:FindFirstChild("FishingRod")
f=f and f:FindFirstChild("Main")
f=f and f:FindFirstChild(r.name)
if f then
for _,d in ipairs(f:GetDescendants())do
if d:IsA("TextLabel")or d:IsA("TextButton")then
local g=X.parseGems(d.Text)
if g then return g end
end
end
end
return r.gems
end
X.rodOnceCore=function()
local data=LP:FindFirstChild("Data")
local fish=X.num(data and data:FindFirstChild("Fish"))
local gems=X.num(data and data:FindFirstChild("Gems"))
local own=LP:FindFirstChild("AlreadyBuy")
own=own and own:FindFirstChild("Rod")
if not data or not own then return "รอโหลดข้อมูลผู้เล่น","wait" end
local target
for _,r in ipairs(X.RODS)do
local v=own:FindFirstChild(r.name)
if not(v and v.Value==true)then target=r break end
end
if not target then return "มีเบ็ดครบทุกชนิดแล้ว","done" end
local cost=X.rodGems(target)
if cost==nil then
return "ไม่พบราคา " .. target.name .. " (เปิดหน้าร้านเบ็ดจาก NPC 1 ครั้งเพื่อให้สคริปต์อ่านราคา)","wait"
end
if fish < target.fish or gems < cost then
return string.format("รอของครบเพื่อซื้อ %s: Fish %s/%s  Gems %s/%s",target.name,X.fmt(fish),X.fmt(target.fish),X.fmt(gems),X.fmt(cost)),"wait"
end
local remote=X.sys("RodShop")
if not remote then return "ไม่พบระบบร้านเบ็ด (RodShop)","wait" end
X.callRemote(remote,"Buy",target.name)
local t0=os.clock()
while os.clock()- t0 < 3 do
local v=own:FindFirstChild(target.name)
if v and v.Value==true then
S.rodBought=S.rodBought + 1
local using=LP:FindFirstChild("ItemUsing")
local rv=using and using:FindFirstChild("Rod")
local equipped=(rv and rv.Value==target.name)and true or false
for _=1,4 do
if equipped then break end
S.rodStatus="ซื้อ " .. target.name .. " สำเร็จ กำลังกดใส่..."
X.callRemote(remote,"Equip",target.name)
local t1=os.clock()
while os.clock()- t1 < 1 do
if rv and rv.Value==target.name then equipped=true break end
task.wait(0.1)
end
end
if equipped then
log("ใส่ " .. target.name .. " ให้แล้ว")
return "ซื้อ " .. target.name .. " สำเร็จ และใส่ให้แล้ว","bought"
end
log("ซื้อ " .. target.name .. " แล้วแต่ใส่ไม่สำเร็จ")
return "ซื้อ " .. target.name .. " สำเร็จ แต่ใส่ให้ไม่สำเร็จ (กดใส่เองที่ร้านเบ็ด)","bought"
end
task.wait(0.2)
end
return "สั่งซื้อ " .. target.name .. " แล้วแต่ยังไม่ได้รับ (รอลองใหม่)","wait"
end
X.rodReady=function()
if os.clock()<(X.rodTripCool or 0)then return false end
local data=LP:FindFirstChild("Data")
local fish=X.num(data and data:FindFirstChild("Fish"))
local gems=X.num(data and data:FindFirstChild("Gems"))
local own=LP:FindFirstChild("AlreadyBuy")
own=own and own:FindFirstChild("Rod")
if not data or not own then return false end
for _,r in ipairs(X.RODS)do
local v=own:FindFirstChild(r.name)
if not(v and v.Value==true)then
local cost=X.rodGems(r)
return cost ~=nil and fish >=r.fish and gems >=cost and X.sys("RodShop")~=nil
end
end
return false
end
X.rodTripBegin=function()
S.rodStatus="ของครบแล้ว -> หยุดตกปลา กระโดดออก แล้ววาร์ปไปร้านเบ็ด"
log("ของซื้อเบ็ดครบแล้ว -> หยุดตกปลา กระโดดออก แล้ววาร์ปไปร้านเบ็ด")
X.fishPause=true
local t0=os.clock()
repeat
if FishingEvent then pcall(function()FishingEvent:FireServer("Cancel")end)end
FS.inFishing,FS.phase=false,nil
X.fishLock(false)
local hum=humOf()
if hum then
pcall(function()hum.Jump=true end)
pcall(function()hum:ChangeState(Enum.HumanoidStateType.Jumping)end)
end
task.wait(0.5)
until not X.inFish()or os.clock()- t0 > 3
local nf=workspace:FindFirstChild("NPC")
local npc=nf and nf:FindFirstChild("RodNPC")
local okp,cf=false,nil
if npc then okp,cf=pcall(function()return npc:GetPivot()end)end
if okp and cf then
pcall(function()LP:RequestStreamAroundAsync(cf.Position,2)end)
hardTeleport(cf.Position + Vector3.new(0,3,6))
task.wait(0.5)
else
log("ไม่พบ RodNPC -> ซื้อจากตำแหน่งปัจจุบัน")
end
end
X.rodTripEnd=function(state)
if state ~="bought" then X.rodTripCool=os.clock()+ 30 end
local hum=humOf()
local t0=os.clock()
while os.clock()- t0 < 1.5 do
local rod=findRodTool()
if rod then
if rod.Parent ~=LP.Character and hum then pcall(function()hum:EquipTool(rod)end)end
break
end
task.wait(0.1)
end
S.rodStatus="ซื้อเบ็ดเสร็จ -> กลับไปตกปลาต่อ"
X.fishPause=false
end
X.rodOnce=function()
if S.fishTok and X.rodReady()then
X.rodTripBegin()
local ok,msg,state=pcall(X.rodOnceCore)
if not ok then
X.err("rodTrip",msg)
msg,state="ซื้อเบ็ดผิดพลาด","wait"
end
X.rodTripEnd(state)
return msg,state
end
return X.rodOnceCore()
end
X.rodMain=function(tok)
log("เริ่มออโต้ซื้อเบ็ด")
while JP.Alive and S.rodTok==tok do
local msg,state=X.rodOnce()
S.rodStatus=msg
if state=="bought" then log(msg)end
if state=="done" then
log(msg)
X.setRod(false)
S.rodStatus=msg
break
end
local t0=os.clock()
local w=(state=="bought")and 1 or 3
while JP.Alive and S.rodTok==tok and os.clock()- t0 < w do task.wait(0.25)end
end
X.fishPause=false
log("หยุดออโต้ซื้อเบ็ด")
end
X.setRod=X.toggle("rodTok","rodStatus","autoRod",X.rodMain)
X.chestOnce=function()
local data=LP:FindFirstChild("Data")
local gemsV=data and data:FindFirstChild("Gems")
if not gemsV then return "รอโหลดข้อมูลผู้เล่น",false end
local gems=X.num(gemsV)
local n=(tonumber(CFG.chestBulk)==5)and 5 or 1
local cost=(n==5)and 250 or 50
local reserve=math.max(tonumber(CFG.chestReserve)or 0,0)
if gems < cost + reserve then
return string.format("เงินม่วงไม่พอ: มี %s ต้องใช้ %s (สำรองไว้ %s)",X.fmt(gems),X.fmt(cost),X.fmt(reserve)),false
end
local remote=X.sys("RandomItem")
if not remote then return "ไม่พบระบบกล่อง (RandomItem)",false end
local ok=X.callRemote(remote,n)
if not ok then return "ส่งคำสั่งเปิดกล่องไม่สำเร็จ",false end
S.chestOpened=S.chestOpened + n
return string.format("เปิดกล่อง x%d แล้ว (เงินม่วงเหลือประมาณ %s)",n,X.fmt(gems - cost)),true
end
X.chestMain=function(tok)
log("เริ่มออโต้เปิดกล่อง")
while JP.Alive and S.chestTok==tok do
local msg,opened=X.chestOnce()
S.chestStatus=msg
local t0=os.clock()
local w=opened and math.max(tonumber(CFG.chestInterval)or 3,1.5)or 3
while JP.Alive and S.chestTok==tok and os.clock()- t0 < w do task.wait(0.25)end
end
log("หยุดออโต้เปิดกล่อง")
end
X.setChest=X.toggle("chestTok","chestStatus","autoChest",X.chestMain)
X.CODES={"100KVisits","1KCCU","250KVisits","25KVisits","50KVisits","DragonFruit","FixBugs","FreeRewards2","FreeRewards3","FreeRewards4","FreeRewards5","HalloweenPart1","HalloweenPart2","JoodIsBack","ReRelease","Relic","SPOH","SorryForBugs","VonRerun"}
X.codes={status="ยังไม่ได้ใส่",ok=0,have=0,fail=0,busy=false}
X.codesRun=function()
if X.codes.busy then return end
local remote=X.sys("Code")
if not remote then
X.codes.status="ไม่พบระบบโค้ด"
return
end
X.codes.busy=true
local ok,have,fail=0,0,0
local total=#X.CODES
for i,code in ipairs(X.CODES)do
if not JP.Alive then break end
local folder=LP:FindFirstChild("Codes")
if folder and folder:FindFirstChild(code)then
have=have + 1
else
X.codes.status=string.format("กำลังใส่โค้ด %d/%d",i,total)
X.callRemote(remote,code)
local t0=os.clock()
local got=false
while os.clock()- t0 < 1.3 do
local f2=LP:FindFirstChild("Codes")
if f2 and f2:FindFirstChild(code)then got=true break end
task.wait(0.1)
end
if got then ok=ok + 1 else fail=fail + 1 end
task.wait(0.2)
end
end
X.codes.ok,X.codes.have,X.codes.fail=ok,have,fail
X.codes.busy=false
X.codes.status=string.format("ใส่ใหม่ %d  |  เคยใส่แล้ว %d  |  ใช้ไม่ได้ %d",ok,have,fail)
log("โค้ดเกม: " .. X.codes.status)
end
X.STAT_ROWS={
{remote="Strength",label="Melee",base="MeleeP",mastery="MLP2"},
{remote="Defense",label="Health",base="HealthP",mastery="HPP2"},
{remote="Sword",label="Weapon",base="SwordP",mastery="SWP2"},
{remote="DF",label="Special",base="DevilFruitP",mastery="DFP2"},
}
X.statValues=function()
local d=LP:FindFirstChild("Data")
local m=LP:FindFirstChild("Mastery")
local out={points=0,stats={},ready=d~=nil}
if d then out.points=X.num(d:FindFirstChild("Points"))end
for _,r in ipairs(X.STAT_ROWS)do
local base=d and X.num(d:FindFirstChild(r.base))or 0
local mast=m and X.num(m:FindFirstChild(r.mastery))or 0
out.stats[#out.stats + 1]={remote=r.remote,label=r.label,base=base,mastery=mast,total=base + mast}
end
return out
end
X.statTargetOf=function(label)
local t=CFG.statTarget and tonumber(CFG.statTarget[label])
return math.floor(t or 0)
end
X.statOnce=function()
local v=X.statValues()
if not v.ready then return "รอโหลดข้อมูลผู้เล่น (Data)",false end
if v.points<=0 then return "ไม่มีพอยต์ให้อัป (Points 0)",false end
local remote=X.sys("UpgradeStats")
if not remote then return "ไม่พบระบบอัปสเตตัส (System.UpgradeStats)",false end
local pick,remain
for _,s in ipairs(v.stats)do
local tgt=X.statTargetOf(s.label)
if tgt<=0 or s.total<tgt then
pick=s
remain=(tgt<=0)and nil or(tgt - s.total)
break
end
end
if not pick then return string.format("อัปครบทุกเป้าหมายแล้ว (เหลือพอยต์ %s)",X.fmt(v.points)),"done" end
local amount=math.max(math.floor(tonumber(CFG.statAmount)or 1),1)
local n=math.min(amount,v.points)
if remain then n=math.min(n,remain)end
if n<=0 then return "พอยต์ไม่พอสำหรับ " .. pick.label,false end
if not X.callRemote(remote,pick.remote,tostring(n))then
return "ส่งคำสั่งอัป " .. pick.label .. " ไม่สำเร็จ",false
end
local t0=os.clock()
while os.clock()- t0 < 1.5 do
local v2=X.statValues()
local after=pick.total
for _,s in ipairs(v2.stats)do
if s.remote==pick.remote then after=s.total break end
end
if after > pick.total or v2.points < v.points then
S.statUpgraded=(S.statUpgraded or 0)+ 1
S.statSpent=(S.statSpent or 0)+ n
S.statLast=string.format("+%s %s",X.fmt(n),pick.label)
return string.format("อัป %s +%s (เหลือพอยต์ %s)",pick.label,X.fmt(n),X.fmt(v2.points)),true
end
task.wait(0.1)
end
return "อัป " .. pick.label .. " แล้ว แต่ค่าไม่เปลี่ยน (ลองใหม่)",false
end
X.statMain=function(tok)
log("เริ่มอัปสเตตัสอัตโนมัติ")
while JP.Alive and S.statTok==tok do
local msg,state=X.statOnce()
S.statStatus=msg
if state=="done" then
X.setStats(false)
S.statStatus=msg
log(msg)
break
end
local t0=os.clock()
local w=(state==true)and math.max(tonumber(CFG.statInterval)or 0.25,0.1)or 2
while JP.Alive and S.statTok==tok and os.clock()- t0 < w do task.wait(0.1)end
end
log("หยุดอัปสเตตัสอัตโนมัติ")
end
X.setStats=X.toggle("statTok","statStatus","autoStats",X.statMain)
X.statRefund=function()
local remote=X.sys("ResetStats")
if not remote then
S.statStatus="ไม่พบระบบคืนพอยต์ (System.ResetStats)"
log(S.statStatus)
return false
end
local ok=X.callRemote(remote)
S.statStatus=ok and "คืนพอยต์ทั้งหมดแล้ว (ค่าสเตตัสกลับเป็น 0)" or "ส่งคำสั่งคืนพอยต์ไม่สำเร็จ"
if ok then S.statLast="Refund" end
log(S.statStatus)
return ok
end
local function saveFishSpotHere()
local hrp=hrpOf()
if not hrp then log("ยังไม่มีตัวละคร")return end
local p=hrp.Position
CFG.fishSpot={x=p.X,y=p.Y,z=p.Z}
saveCfg()
log(string.format("บันทึกจุดตกปลาแล้ว (%.0f, %.0f, %.0f)",p.X,p.Y,p.Z))
end
track(LP.CharacterAdded:Connect(function()
FS.inFishing,FS.phase=false,nil
S.target=nil
end))
X.afk={count=0,last="-"}
X.afkPulse=function()
if not CFG.antiAfk then return false end
local ok=false
if VirtualUser then
ok=pcall(function()
VirtualUser:CaptureController()
VirtualUser:ClickButton2(Vector2.new())
end)
end
if not ok and VIM then
ok=pcall(function()VIM:SendMouseMoveEvent(2,2,game)end)
end
if ok then
X.afk.count=X.afk.count + 1
X.afk.last=os.date("%H:%M:%S")
end
return ok
end
track(LP.Idled:Connect(function()X.afkPulse()end))
X.run("antiAfk",function()
while JP.Alive do
local t0=os.clock()
while JP.Alive and os.clock()- t0 < 50 do task.wait(1)end
if JP.Alive then X.afkPulse()end
end
end)
local C={
bg=Color3.fromRGB(14,16,23),
panel=Color3.fromRGB(22,25,35),
card=Color3.fromRGB(31,35,48),
card2=Color3.fromRGB(45,50,68),
stroke=Color3.fromRGB(56,62,84),
text=Color3.fromRGB(240,243,250),
sub=Color3.fromRGB(180,188,208),
accent=Color3.fromRGB(92,140,255),
accent2=Color3.fromRGB(150,110,255),
good=Color3.fromRGB(46,190,115),
bad=Color3.fromRGB(232,84,84),
}
local THEMES={
{"🔵 ฟ้า",Color3.fromRGB(92,140,255),Color3.fromRGB(150,110,255)},
{"🟣 ม่วง",Color3.fromRGB(170,110,255),Color3.fromRGB(255,110,200)},
{"🟢 เขียว",Color3.fromRGB(46,200,130),Color3.fromRGB(70,190,240)},
{"🟠 ส้ม",Color3.fromRGB(255,160,60),Color3.fromRGB(255,90,110)},
{"🌸 ชมพู",Color3.fromRGB(255,105,175),Color3.fromRGB(255,175,90)},
{"🌈 รุ้ง (วิ่งเปลี่ยนสี)",Color3.fromRGB(255,90,90),Color3.fromRGB(255,200,80),true},
{"💚 นีออนเขียว",Color3.fromRGB(0,255,150),Color3.fromRGB(0,210,255)},
{"💖 นีออนชมพู",Color3.fromRGB(255,40,200),Color3.fromRGB(110,110,255)},
{"🌌 ออโรร่า",Color3.fromRGB(60,255,170),Color3.fromRGB(160,90,255)},
{"🌅 ซันเซ็ต",Color3.fromRGB(255,130,60),Color3.fromRGB(255,60,150)},
{"🌊 ทะเล",Color3.fromRGB(0,210,255),Color3.fromRGB(40,110,230)},
{"🔥 ไฟ",Color3.fromRGB(255,70,40),Color3.fromRGB(255,200,50)},
{"❄️ น้ำแข็ง",Color3.fromRGB(170,235,255),Color3.fromRGB(120,150,255)},
{"🏆 ทอง",Color3.fromRGB(255,215,90),Color3.fromRGB(255,150,40)},
{"🩸 แดงเลือด",Color3.fromRGB(255,50,70),Color3.fromRGB(150,20,70)},
{"🍬 พาสเทล",Color3.fromRGB(255,170,210),Color3.fromRGB(170,200,255)},
{"🕶️ ไซเบอร์พังก์",Color3.fromRGB(255,235,0),Color3.fromRGB(255,0,170)},
{"⚪ โมโนโครม",Color3.fromRGB(235,235,245),Color3.fromRGB(130,135,155)},
{"🔥💙 ฟีนิกซ์ไฟสีฟ้า",Color3.fromRGB(60,170,255),Color3.fromRGB(0,235,255),false,{Color3.fromRGB(70,170,255),Color3.fromRGB(0,235,255),Color3.fromRGB(235,250,255)}},
{"🔥🧡 ฟีนิกซ์เพลิงทอง",Color3.fromRGB(255,120,40),Color3.fromRGB(255,200,60),false,{Color3.fromRGB(255,120,40),Color3.fromRGB(255,190,60),Color3.fromRGB(255,245,200)}},
{"🔥💜 ฟีนิกซ์ม่วงเวท",Color3.fromRGB(170,110,255),Color3.fromRGB(255,110,230),false,{Color3.fromRGB(170,110,255),Color3.fromRGB(255,110,230),Color3.fromRGB(245,230,255)}},
{"🌙 มิดไนท์",Color3.fromRGB(80,100,255),Color3.fromRGB(0,200,255)},
{"🍵 มัทฉะ",Color3.fromRGB(150,210,90),Color3.fromRGB(60,170,120)},
}
local themeIdx=math.clamp(math.floor(tonumber(CFG.theme)or 1),1,#THEMES)
C.accent,C.accent2=THEMES[themeIdx][2],THEMES[themeIdx][3]
local themed={}
local function themeReg(f)
themed[#themed + 1]=f
pcall(f)
end
local FONT,FONTB=Enum.Font.SourceSans,Enum.Font.SourceSansBold
local WHITE=Color3.new(1,1,1)
X.FS={scale=math.clamp(tonumber(CFG.fontScale)or 1.1,1,1.4),reg=setmetatable({},{__mode="k"})}
X.FS.f=function(n)return math.floor(n * X.FS.scale + 0.5)end
X.FS.h=function(n)return math.floor(n *(1 +(X.FS.scale - 1)* 0.9)+ 0.5)end
X.setFont=function(v)
v=math.clamp(tonumber(v)or 1.1,1,1.4)
X.FS.scale=v
CFG.fontScale=v
saveCfg()
for o,base in pairs(X.FS.reg)do pcall(function()o.TextSize=X.FS.f(base)end)end
if JP.Toast then JP.Toast("ขนาดตัวอักษร " .. math.floor(v * 100 + 0.5).. "% (ความสูงแถวปรับเต็มที่ตอนเปิดสคริปต์ใหม่)",C.accent)end
end
local function new(class,props,parent)
local o=Instance.new(class)
if props then
for k,v in pairs(props)do o[k]=v end
local ts=props.TextSize
if type(ts)=="number" then
X.FS.reg[o]=ts
o.TextSize=X.FS.f(ts)
end
end
if parent then o.Parent=parent end
return o
end
local function corner(o,r)
return new("UICorner",{CornerRadius=UDim.new(0,r or 8)},o)
end
local function stroke(o,color,th)
return new("UIStroke",{
Color=color or C.stroke,Thickness=th or 1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
},o)
end
local function pad(o,l,t,r,b)
return new("UIPadding",{
PaddingLeft=UDim.new(0,l or 0),PaddingTop=UDim.new(0,t or 0),
PaddingRight=UDim.new(0,r or 0),PaddingBottom=UDim.new(0,b or 0),
},o)
end
local function lbl(parent,text,props)
local p={
BackgroundTransparency=1,Text=text,TextColor3=C.text,Font=FONT,TextSize=16,
TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,BorderSizePixel=0,
}
if props then for k,v in pairs(props)do p[k]=v end end
return new("TextLabel",p,parent)
end
local function tw(o,props,t,style,dir)
local ok,r=pcall(function()
local x=TweenService:Create(o,TweenInfo.new(t or 0.18,style or Enum.EasingStyle.Quad,dir or Enum.EasingDirection.Out),props)
x:Play()
return x
end)
return ok and r or nil
end
local function loopTw(o,props,t,rev,style)
local ok,r=pcall(function()
local x=TweenService:Create(o,TweenInfo.new(t,style or Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,rev and true or false),props)
x:Play()
return x
end)
return ok and r or nil
end
local function grad(o,rot)
local g=new("UIGradient",{Rotation=rot or 0},o)
themeReg(function()g.Color=ColorSequence.new(C.accent,C.accent2)end)
return g
end
local function pressFx(b)
local sc=new("UIScale",{Scale=1},b)
local function up()tw(sc,{Scale=1},0.16,Enum.EasingStyle.Back)end
b.MouseButton1Down:Connect(function()
tw(sc,{Scale=0.94},0.08)
task.delay(0.4,up)
end)
b.MouseButton1Up:Connect(up)
b.MouseLeave:Connect(up)
end
local function rippleFx(b)
b.ClipsDescendants=true
b.InputBegan:Connect(function(input)
if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
pcall(function()
local ap,as=b.AbsolutePosition,b.AbsoluteSize
local sz=math.max(as.X,as.Y)* 2
local r=new("Frame",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,input.Position.X - ap.X,0,input.Position.Y - ap.Y),Size=UDim2.new(0,0,0,0),BackgroundColor3=WHITE,BackgroundTransparency=0.72,BorderSizePixel=0},b)
corner(r,999)
tw(r,{Size=UDim2.new(0,sz,0,sz),BackgroundTransparency=1},0.5)
task.delay(0.55,function()pcall(function()r:Destroy()end)end)
end)
end
end)
end
local function btn(parent,text,props,r)
local p={
Text=text,Font=FONTB,TextSize=15,TextColor3=C.text,BackgroundColor3=C.card2,
AutoButtonColor=true,BorderSizePixel=0,TextWrapped=true,
}
if props then for k,v in pairs(props)do p[k]=v end end
local b=new("TextButton",p,parent)
corner(b,r or 8)
pressFx(b)
rippleFx(b)
return b
end
local function r2(x)return math.floor(x * 100 + 0.5)/ 100 end
local function viewport()
local cam=workspace.CurrentCamera
local v=cam and cam.ViewportSize or Vector2.new(800,600)
return v.X,v.Y
end
local function insetY()
local ok,v=pcall(function()return game:GetService("GuiService"):GetGuiInset().Y end)
return(ok and type(v)=="number")and v or 36
end
local MIN_W,MIN_H=320,240
local uiscale=1
local winW=((tonumber(CFG.uiW)or 0)>=MIN_W)and CFG.uiW or 420
local winH=((tonumber(CFG.uiH)or 0)>=MIN_H)and CFG.uiH or 500
local minimized=false
local function fitWindow()
local w,h=viewport()
h=h - insetY()
winW=math.clamp(winW,MIN_W,math.max(MIN_W,(w - 16)/ uiscale))
winH=math.clamp(winH,MIN_H,math.max(MIN_H,(h - 16)/ uiscale))
end
fitWindow()
local cycleTheme
local gui=new("ScreenGui",{
Name="JP_Auto_" .. tostring(math.random(1000,9999)),
ResetOnSpawn=false,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
DisplayOrder=999,
IgnoreGuiInset=false,
})
gui.Parent=LP:WaitForChild("PlayerGui")
JP.Gui=gui
local main=new("Frame",{
Name="Main",Size=UDim2.new(0,winW,0,winH),Position=UDim2.new(0,12,0,6),
BackgroundColor3=WHITE,BorderSizePixel=0,Active=true,ClipsDescendants=true,
},gui)
main.Visible=false
corner(main,14)
new("UIGradient",{Color=ColorSequence.new(Color3.fromRGB(21,24,36),Color3.fromRGB(11,13,19)),Rotation=90},main)
local mstroke=stroke(main,WHITE,1.5)
local mgrad=grad(mstroke,0)
loopTw(mgrad,{Rotation=360},6,false,Enum.EasingStyle.Linear)
local function applySize()
main.Size=UDim2.new(0,winW,0,minimized and 44 or winH)
end
local header=new("Frame",{
Name="Header",Size=UDim2.new(1,0,0,44),BackgroundColor3=WHITE,BorderSizePixel=0,
},main)
corner(header,14)
local HG=ColorSequence.new(Color3.fromRGB(36,40,60),Color3.fromRGB(23,26,38))
new("UIGradient",{Color=HG,Rotation=0},header)
local hfill=new("Frame",{Size=UDim2.new(1,0,0,14),Position=UDim2.new(0,0,1,-14),BackgroundColor3=WHITE,BorderSizePixel=0},header)
new("UIGradient",{Color=HG,Rotation=0},hfill)
new("Frame",{Size=UDim2.new(1,0,0,1),Position=UDim2.new(0,0,1,-1),BackgroundColor3=C.stroke,BorderSizePixel=0},header)
local shim=new("Frame",{Size=UDim2.new(1,0,0,2),Position=UDim2.new(0,0,1,-2),BackgroundColor3=WHITE,BorderSizePixel=0},header)
local sg=grad(shim,0)
sg.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.5,0),NumberSequenceKeypoint.new(1,1)})
sg.Offset=Vector2.new(-1,0)
loopTw(sg,{Offset=Vector2.new(1,0)},2.4,false,Enum.EasingStyle.Linear)
local badge=new("Frame",{Size=UDim2.new(0,30,0,30),Position=UDim2.new(0,9,0.5,-15),BackgroundColor3=C.bg,BorderSizePixel=0},header)
corner(badge,9)
local bgd=grad(stroke(badge,WHITE,2),0)
loopTw(bgd,{Rotation=360},3,false,Enum.EasingStyle.Linear)
local anc=lbl(badge,"⚓",{Size=UDim2.new(1,0,1,0),Font=FONTB,TextSize=17,TextXAlignment=Enum.TextXAlignment.Center,TextWrapped=false})
anc.Rotation=-10
loopTw(anc,{Rotation=10},1.6,true)
local htitle=lbl(header,"JOOD PIECE",{
Size=UDim2.new(1,-190,0,22),Position=UDim2.new(0,46,0,3),Font=FONTB,TextSize=19,
TextWrapped=false,TextTruncate=Enum.TextTruncate.AtEnd,
})
htitle.TextColor3=WHITE
grad(htitle,0)
local hsub=lbl(header,"ออโต้ฟาร์ม  •  ตกปลา  •  by DRAZ_RAGE",{
Size=UDim2.new(1,-190,0,16),Position=UDim2.new(0,46,0,24),TextSize=12,TextColor3=C.sub,
TextWrapped=false,TextTruncate=Enum.TextTruncate.AtEnd,
})
do
local t0=os.clock()
local function hms(x)
x=math.floor(x)
return string.format("%02d:%02d:%02d",math.floor(x / 3600),math.floor(x % 3600 / 60),x % 60)
end
task.spawn(function()
local i=0
while JP.Alive do
task.wait(3)
if JP.Ready and hsub.Parent then
i=i % 3 + 1
local m={
"ออโต้ฟาร์ม  •  ตกปลา  •  by DRAZ_RAGE",
string.format("เวลารัน %s  •  ฆ่าแล้ว %d  •  รอบที่ %d",hms(os.clock()- t0),S.kills or 0,S.lap or 0),
(S.farmTok and("ฟาร์ม: " .. tostring(S.farmStatus)))or(S.fishTok and("ตกปลา: " .. tostring(S.fishStatus)))or "ไม่ได้ทำงาน",
}
tw(hsub,{TextTransparency=1,Position=UDim2.new(0,46,0,29)},0.18)
task.wait(0.2)
hsub.Text=m[i]
hsub.Position=UDim2.new(0,46,0,19)
tw(hsub,{TextTransparency=0,Position=UDim2.new(0,46,0,24)},0.22)
end
end
end)
end
local function hbtn(text,x,color)
return btn(header,text,{
Size=UDim2.new(0,30,0,28),Position=UDim2.new(1,x,0.5,-14),TextSize=15,
BackgroundColor3=color or C.card2,TextWrapped=false,
},7)
end
local btnClose=hbtn("X",-38,C.bad)
local btnMin=hbtn("-",-72)
local btnTheme=hbtn("",-106,WHITE)
grad(btnTheme,45)
lbl(btnTheme,"🎨",{Size=UDim2.new(1,0,1,0),Font=FONTB,TextSize=13,TextXAlignment=Enum.TextXAlignment.Center,TextWrapped=false})
btnTheme.MouseButton1Click:Connect(function()
if cycleTheme then cycleTheme(true)end
end)
do
local dragging,dragStart,startPos=false,nil,nil
track(header.InputBegan:Connect(function(input)
if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
dragging,dragStart,startPos=true,input.Position,main.Position
input.Changed:Connect(function()
if input.UserInputState==Enum.UserInputState.End then dragging=false end
end)
end
end))
track(UserInputService.InputChanged:Connect(function(input)
if dragging and(input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch)then
local d=input.Position - dragStart
main.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset + d.X,startPos.Y.Scale,startPos.Y.Offset + d.Y)
local w,h=viewport()
local a=main.AbsolutePosition
local dx,dy=0,0
if a.X > w - 80 then dx=(w - 80)- a.X
elseif a.X + winW * uiscale < 80 then dx=80 -(a.X + winW * uiscale)end
if a.Y < 0 then dy=-a.Y elseif a.Y > h - 50 then dy=(h - 50)- a.Y end
if dx ~=0 or dy ~=0 then
main.Position=UDim2.new(main.Position.X.Scale,main.Position.X.Offset + dx,main.Position.Y.Scale,main.Position.Y.Offset + dy)
end
end
end))
end
local body=new("Frame",{Name="Body",Size=UDim2.new(1,0,1,-44),Position=UDim2.new(0,0,0,44),BackgroundTransparency=1},main)
local overlay,ovDim,ovScale=nil,nil,nil
local function closePicker()
if not overlay then return end
local o,d,s=overlay,ovDim,ovScale
overlay,ovDim,ovScale=nil,nil,nil
tw(d,{BackgroundTransparency=1},0.12)
tw(s,{Scale=0.9},0.12)
task.delay(0.14,function()pcall(function()o:Destroy()end)end)
end
local function openPicker(title,opts,current,onPick)
if overlay then
local o=overlay
overlay,ovDim,ovScale=nil,nil,nil
pcall(function()o:Destroy()end)
end
overlay=new("Frame",{Name="Picker",Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=60,Active=true},main)
local dim=new("TextButton",{
Size=UDim2.new(1,0,1,0),BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=1,
Text="",AutoButtonColor=false,BorderSizePixel=0,ZIndex=1,
},overlay)
ovDim=dim
tw(dim,{BackgroundTransparency=0.35},0.18)
dim.MouseButton1Click:Connect(closePicker)
local sheetH=math.min(54 + #opts * 44 + 6,math.max(120,winH - 24))
local sheet=new("Frame",{
Size=UDim2.new(0.88,0,0,sheetH),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,0),
BackgroundColor3=C.panel,BorderSizePixel=0,Active=true,ZIndex=2,
},overlay)
corner(sheet,14)
grad(stroke(sheet,WHITE,1.5),45)
local sc=new("UIScale",{Scale=0.88},sheet)
ovScale=sc
tw(sc,{Scale=1},0.26,Enum.EasingStyle.Back)
lbl(sheet,title,{
Size=UDim2.new(1,-80,0,40),Position=UDim2.new(0,14,0,4),Font=FONTB,TextSize=17,
TextWrapped=false,TextTruncate=Enum.TextTruncate.AtEnd,
})
local x=btn(sheet,"ปิด",{Size=UDim2.new(0,54,0,28),Position=UDim2.new(1,-64,0,8),TextSize=14},8)
x.MouseButton1Click:Connect(closePicker)
local list=new("ScrollingFrame",{
Size=UDim2.new(1,-16,1,-52),Position=UDim2.new(0,8,0,46),BackgroundTransparency=1,BorderSizePixel=0,
ScrollBarThickness=4,CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,
},sheet)
new("UIListLayout",{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder},list)
for i,o in ipairs(opts)do
local sel=(o.value==current)
local b=btn(list,tostring(o.label),{
Size=UDim2.new(1,-6,0,40),LayoutOrder=i,BackgroundColor3=sel and C.accent or C.card2,
Font=FONT,TextSize=15,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=false,
TextTruncate=Enum.TextTruncate.AtEnd,
},8)
pad(b,12,0,8,0)
b.MouseButton1Click:Connect(function()
onPick(o.value)
saveCfg()
closePicker()
JP.refreshUI()
end)
end
end
local tabBar=new("ScrollingFrame",{
Size=UDim2.new(1,-20,0,38),Position=UDim2.new(0,10,0,4),BackgroundTransparency=1,BorderSizePixel=0,
ScrollBarThickness=0,CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.X,
ScrollingDirection=Enum.ScrollingDirection.X,
},body)
new("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center},tabBar)
local pagesHolder=new("Frame",{Size=UDim2.new(1,-20,1,-92),Position=UDim2.new(0,10,0,46),BackgroundTransparency=1,ClipsDescendants=true},body)
local statusBar=new("Frame",{Size=UDim2.new(1,-20,0,30),Position=UDim2.new(0,10,1,-38),BackgroundColor3=C.panel,BorderSizePixel=0},body)
corner(statusBar,8)
stroke(statusBar,C.stroke,1).Transparency=0.5
local sdot=new("Frame",{Size=UDim2.new(0,10,0,10),Position=UDim2.new(0,10,0.5,-5),BackgroundColor3=C.sub,BorderSizePixel=0},statusBar)
corner(sdot,5)
local statusLabel=lbl(statusBar,"",{
Size=UDim2.new(1,-92,1,0),Position=UDim2.new(0,28,0,0),TextSize=14,TextColor3=C.sub,
TextWrapped=false,TextTruncate=Enum.TextTruncate.AtEnd,
})
do
local eq,eqOn={},false
for i=1,6 do
local b=new("Frame",{Size=UDim2.new(0,4,0,4),AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(1,-54 +(i - 1)* 8,0.5,0),BackgroundColor3=C.sub,BorderSizePixel=0},statusBar)
corner(b,2)
eq[i]=b
end
local function paint()
for _,b in ipairs(eq)do b.BackgroundColor3=eqOn and C.accent or C.sub end
end
themeReg(paint)
JP.eqSet=function(on)
if on==eqOn then return end
eqOn=on
paint()
if not on then
for _,b in ipairs(eq)do tw(b,{Size=UDim2.new(0,4,0,4)},0.25)end
end
end
task.spawn(function()
while JP.Alive do
if eqOn then
for _,b in ipairs(eq)do tw(b,{Size=UDim2.new(0,4,0,math.random(5,20))},0.16)end
end
task.wait(0.18)
end
end)
end
local function makePage()
local p=new("ScrollingFrame",{
Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=4,
ScrollBarImageColor3=C.stroke,CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,
Visible=false,
},pagesHolder)
new("UIListLayout",{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder},p)
pad(p,0,2,6,12)
return p
end
local pageFarm,pageFish,pageLog,pageMore,pageBoss,pageSet,pageStats,pageVon,pageTp=makePage(),makePage(),makePage(),makePage(),makePage(),makePage(),makePage(),makePage(),makePage()
X.pageCave=makePage()
local pages={farm=pageFarm,cave=X.pageCave,fish=pageFish,boss=pageBoss,stats=pageStats,von=pageVon,more=pageMore,tp=pageTp,set=pageSet,log=pageLog}
local tabButtons,tabLabels,tabGrad,tabHit={},{},{},{}
local curTab="farm"
local function showTab(which,noAnim,keep)
if not keep then closePicker()end
curTab=which
for name,p in pairs(pages)do
if name==which then
if not p.Visible and not noAnim then
p.Position=UDim2.new(0,18,0,0)
tw(p,{Position=UDim2.new(0,0,0,0)},0.26,Enum.EasingStyle.Quint)
end
p.Visible=true
else
p.Visible=false
end
end
for name,f in pairs(tabButtons)do
local on=(name==which)
tw(f,{BackgroundColor3=on and WHITE or C.card},0.18)
tw(tabLabels[name],{TextColor3=on and WHITE or C.sub},0.18)
tabGrad[name].Enabled=on
end
pcall(function()
local b=tabHit[which]
local x=b.AbsolutePosition.X - tabBar.AbsolutePosition.X + tabBar.CanvasPosition.X -(tabBar.AbsoluteSize.X - b.AbsoluteSize.X)/ 2
tw(tabBar,{CanvasPosition=Vector2.new(math.max(0,x),0)},0.22)
end)
end
local TABS={{"farm","⚔️ ฟาร์ม"},{"cave","⛏️ ถ้ำ"},{"fish","🎣 ตกปลา"},{"boss","👹 บอส"},{"von","🔮 เสกบอส"},{"stats","📊 สเตตัส"},{"more","🎒 คลัง"},{"tp","🌀 เทเลพอร์ต"},{"set","⚙️ ตั้งค่า"},{"log","📜 บันทึก"}}
local function textW(s,size)
local ok,v=pcall(function()return game:GetService("TextService"):GetTextSize(s,size,FONTB,Vector2.new(1000,100)).X end)
return(ok and type(v)=="number")and v or #s * 9
end
for i,t in ipairs(TABS)do
local b=new("TextButton",{
Size=UDim2.new(0,math.floor(textW(t[2],X.FS.f(14)))+30,0,32),LayoutOrder=i,Text="",AutoButtonColor=false,
BackgroundTransparency=1,BorderSizePixel=0,
},tabBar)
local f=new("Frame",{Size=UDim2.new(1,0,1,0),BackgroundColor3=C.card,BorderSizePixel=0},b)
corner(f,9)
local gg=grad(f,0)
gg.Enabled=false
local l=lbl(b,t[2],{
Size=UDim2.new(1,0,1,0),TextSize=14,Font=FONTB,TextColor3=C.sub,TextWrapped=false,
TextXAlignment=Enum.TextXAlignment.Center,
})
tabButtons[t[1]],tabLabels[t[1]],tabGrad[t[1]],tabHit[t[1]]=f,l,gg,b
local sc=new("UIScale",{Scale=1},b)
b.MouseButton1Down:Connect(function()tw(sc,{Scale=0.93},0.08)end)
local function up()tw(sc,{Scale=1},0.16,Enum.EasingStyle.Back)end
b.MouseButton1Up:Connect(up)
b.MouseLeave:Connect(up)
b.MouseButton1Click:Connect(function()showTab(t[1])end)
end
local function applyTheme(i,quiet)
themeIdx=i
C.accent,C.accent2=THEMES[i][2],THEMES[i][3]
CFG.theme=i
for _,f in ipairs(themed)do pcall(f)end
showTab(curTab,true)
if not quiet then
saveCfg()
if JP.Toast then JP.Toast("ธีม: " .. THEMES[i][1],C.accent)end
end
end
cycleTheme=function()
local opts={}
for i,t in ipairs(THEMES)do opts[i]={label=t[1],value=i}end
openPicker("🎨 เลือกธีมสี",opts,themeIdx,function(v)applyTheme(v)end)
end
task.spawn(function()
while JP.Alive do
task.wait(0.4)
if THEMES[themeIdx][4]then
local h=(os.clock()* 0.07)% 1
C.accent,C.accent2=Color3.fromHSV(h,0.68,1),Color3.fromHSV((h + 0.16)% 1,0.68,1)
for _,f in ipairs(themed)do pcall(f)end
pcall(showTab,curTab,true,true)
end
end
end)
local orderN=0
local refreshers={}
JP.refreshUI=function()
for _,f in ipairs(refreshers)do
local ok,e=pcall(f)
if not ok then X.err("refreshUI",e)end
end
end
X.trList={
{"ของซื้อเบ็ดครบแล้ว -> หยุดตกปลา กระโดดออก แล้ววาร์ปไปร้านเบ็ด","rod materials complete -> stopping fishing, jumping out and warping to the rod shop"},
{"ของครบแล้ว -> หยุดตกปลา กระโดดออก แล้ววาร์ปไปร้านเบ็ด","materials complete -> stopping fishing, jumping out and warping to the rod shop"},
{"หยุดตกปลาชั่วคราว (ไปซื้อเบ็ด)","fishing paused (buying rod)"},
{"ไม่พบ RodNPC -> ซื้อจากตำแหน่งปัจจุบัน","RodNPC not found -> buying from the current position"},
{"ซื้อเบ็ดเสร็จ -> กลับไปตกปลาต่อ","rod purchase done -> back to fishing"},
{"ไม่ได้ถือเบ็ด -> ถือเบ็ดให้อัตโนมัติ","not holding a rod -> equipping it automatically"},
{"ซื้อเบ็ดผิดพลาด","rod purchase error"},
{"(ตัวรันไม่รองรับ VirtualUser ใช้วิธีสำรอง)","(executor lacks VirtualUser, using fallback)"},
{"(ตัวเดี่ยว)","(single)"},
{"(ตีไม่เข้า/ใช้เวลานานเกินไป)","(can't damage / taking too long)"},
{"(บางฟังก์ชันจะใช้วิธีสำรอง)","(some functions will use a fallback)"},
{"(ยังไม่ตรวจ)","(not checked)"},
{"(ยังไม่มีบันทึก)","(no log yet)"},
{"(ยังไม่มีเพลง)","(no songs)"},
{"(ยังไม่มีเพลงที่เซฟ — เล่นเพลงสำเร็จแล้วจะเซฟให้เอง)","(no saved songs - a song is saved automatically once it plays)"},
{"(ยังไม่ยืนยัน)","(unconfirmed)"},
{"(รอเกิดใหม่ครบเวลาแล้ว)","(waited full respawn time)"},
{"(วิธีที่","(method"},
{"(สำรองไว้","(reserved"},
{"(อัตโนมัติ)","(auto)"},
{"(อัตโนมัติ: ที่ถืออยู่/ตัวแรกที่มีสกิล)","(auto: held weapon / first with skills)"},
{"(เครื่องเราคุมได้","(controlled by this client"},
{"(เปิดหน้าร้านเบ็ดจาก NPC 1 ครั้งเพื่อให้สคริปต์อ่านราคา)","(open the rod shop from the NPC once so the script can read prices)"},
{"(เลือกเพลง)","(select song)"},
{"(เหลือ","(left"},
{"(เหลือพอยต์","(points left"},
{"(แตะเพื่อปิด)","(tap to close)"},
{") -> กดใหม่ทันที",") -> press again now"},
{") -> กลับไปฟาร์ม Von Soul",") -> back to farming Von Soul"},
{") -> กลับไปเกาะที่ 1 แล้วฟาร์มต่อทีละเกาะ",") -> back to island 1, farming island by island"},
{") -> จะเข้าเกมใหม่อัตโนมัติ",") -> will rejoin automatically"},
{") -> ลองใหม่เรื่อยๆ",") -> retrying"},
{") กลับไปฟาร์ม",") back to farming"},
{") ครั้งที่",") attempt"},
{") ดูเหตุผลในหน้าบันทึก — เพลงที่เล่นไม่ได้ถูกทิ้งแล้ว ถ้ามีไอดีที่เล่นได้ให้วางในช่องไอดีเพลงแล้วกดเล่น (เซฟให้เอง)",") see the log page - unplayable songs were not dropped; paste a playable ID in the song ID box and press play (saved automatically)"},
{") ผ่านการตรวจ แต่รายการเซฟเต็ม เพิ่มไม่ได้",") passed the check but the saved list is full, can't add"},
{") อยู่ในรายการเซฟแล้ว",") already in the saved list"},
{") เพิ่มเพลงใหม่ไม่ได้ — กด 🗑 ลบเพลงเก่าก่อน แล้วกดตรวจใหม่",") can't add new songs - press 🗑 to delete old ones first, then check again"},
{") ไม่ถืออาวุธ",") no weapon held"},
{") — ถ้าเซิร์ฟเดิมปิดจะย้ายเซิร์ฟใหม่",") - if the old server is closed, will move to a new server"},
{") — เซฟไว้",") - saved"},
{", ข้ามเพลงที่เล่นไม่ได้",", skipping unplayable songs"},
{"-> วาร์ปไปตี","-> warping to hit"},
{"-> ไปเกาะถัดไป","-> next island"},
{"/ ต้องใช้","/ need"},
{"/ ยังมีชีวิต","/ alive"},
{": พบมอนสเตอร์ เริ่มฟาร์มทั้งกลุ่ม",": monsters found, farming the whole group"},
{": ฟาร์มเสร็จ (ฆ่า",": farm done (killed"},
{": ไม่พบมอนสเตอร์",": no monsters found"},
{"= โฟลเดอร์ชื่อตรงกัน","= folder name matches"},
{"Katha F16 (แดนซ์)","Katha F16 (dance)"},
{"Open x1 (50 เงินม่วง)","Open x1 (50 gems)"},
{"Open x5 (250 เงินม่วง)","Open x5 (250 gems)"},
{"Vannn2 (แดนซ์)","Vannn2 (dance)"},
{"Von Soul หมด -> กลับไปฟาร์ม","Von Soul used up -> back to farming"},
{"[ครบเวลาสูงสุดต่อเกาะ จึงข้าม]","[max time per island reached, skipping]"},
{"] ทั้งหมด","] total"},
{"prompt ปิดอยู่","prompt is off"},
{"queue_on_teleport ใช้ไม่ได้ -> ต้องรันสคริปต์เองหลังเข้าเกม","queue_on_teleport unavailable -> run the script yourself after joining"},
{"workspace.Mobs ว่าง (ยังไม่มีมอนโหลดอยู่ใกล้ตัว)","workspace.Mobs is empty (no monsters loaded near you)"},
{"กด 'คืนพอยต์ทั้งหมด' อีกครั้งภายใน 6 วิ เพื่อยืนยัน","press 'Refund all points' again within 6s to confirm"},
{"กดครบ","pressed fully"},
{"กดค้าง","holding"},
{"กดค้างที่ FishingSpot","holding at FishingSpot"},
{"กดค้างที่ FishingSpot (รอบ","holding at FishingSpot (round"},
{"กดค้างสำเร็จใน","hold succeeded in"},
{"กดเข้า FishingSpot อัตโนมัติ (ครั้งที่","auto-pressing FishingSpot (attempt"},
{"กดเข้า prompt:","pressing prompt:"},
{"กระตุก","lag spikes"},
{"กลับเกาะที่ 1 ใน","back to island 1 in"},
{"กลุ่ม (เหลือ","groups (left"},
{"กลุ่ม:","group:"},
{"กล่อง","chest"},
{"กล่อง:","chest:"},
{"กำลังดาวน์โหลดเพลง","downloading song"},
{"กำลังตรวจ","checking"},
{"กำลังตรวจเพลงอยู่ รอสักครู่ (","checking songs, please wait ("},
{"กำลังออโต้หาแรร์อยู่ (จะขายแรร์ตามเงื่อนไขให้เอง)","auto rare farming is running (rares are sold automatically by your settings)"},
{"กำลังเข้าเกมใหม่ (ครั้งที่","rejoining the game (attempt"},
{"กำลังเปิด","turning on"},
{"กำลังเล่น","playing"},
{"กำลังเล่น (คิว","playing (queue"},
{"กำลังเล่น (โหมดสุ่ม)","playing (shuffle mode)"},
{"กำลังเสกบอส","summoning boss"},
{"กำลังโหลด","loading"},
{"กำลังโหลดเพลง","loading song"},
{"กำลังใส่โค้ด","entering codes"},
{"กำลังไปจุดเสก","going to the summon spot"},
{"ก้อน","ore"},
{"ขนาดตัวอักษร","font size"},
{"ขายแรร์","sell rares"},
{"ขายแรร์ครบแล้ว","all rares sold"},
{"ขายแรร์แล้ว","rares sold"},
{"ขายแรร์ไม่ออก (ลอง 5 ครั้งแล้ว) -> หยุดขาย","can't sell rares (tried 5 times) -> stop selling"},
{"ขายแล้ว:","sold:"},
{"ขุดแร่แล้ว:","ores mined:"},
{"ข้อผิดพลาดที่พบ:","errors found:"},
{"ข้าม","skip"},
{"ครบ","done"},
{"ครบทุกเกาะ กลับเกาะที่ 1 ใน","all islands done, back to island 1 in"},
{"ครั้ง","times"},
{"ครั้ง (ล่าสุด","times (latest"},
{"คลิกเสก (ครั้งที่","clicking summon (attempt"},
{"คลิกเสกแล้วแต่ Von Soul ไม่ลด","clicked summon but Von Soul did not decrease"},
{"คลิกแล้วแต่ Von Soul ไม่ลด (อาจมีบอสอยู่แล้ว) รอสักครู่ก่อนลองใหม่","clicked but Von Soul did not decrease (a boss may already exist), wait a moment before retrying"},
{"คลิกแล้วไม่มี Progress -> สลับวิธีคลิกเป็น:","clicked but no progress -> switching click method to:"},
{"คัดลอก log ทั้งหมดไปคลิปบอร์ดแล้ว","full log copied to clipboard"},
{"คัดลอก log ไม่สำเร็จ","failed to copy log"},
{"คืนพอยต์ทั้งหมดแล้ว (ค่าสเตตัสกลับเป็น 0)","all points refunded (stats back to 0)"},
{"ฆ่าบอส:","boss kills:"},
{"ฆ่าบอสแล้ว กลับไปฟาร์ม Von Soul","boss killed, back to farming Von Soul"},
{"ฆ่าบอสแล้ว:","bosses killed:"},
{"ฆ่าแล้ว:","killed:"},
{"จบการตีบอส (","boss fight ended ("},
{"จบการตีบอส:","boss fight ended:"},
{"จบรอบ รอเริ่มรอบใหม่","round ended, waiting for a new round"},
{"จุดคงที่","fixed spot"},
{"จุดตกปลา (Workspace.Fishing) ที่ใกล้สุด","nearest fishing spot (Workspace.Fishing)"},
{"ชนิด)","kinds)"},
{"ชิ้น","pcs"},
{"ชิ้น (","pcs ("},
{"ชิ้น -> เริ่มเสกบอสต่อเนื่อง","pcs -> start continuous boss summoning"},
{"ชิ้น -> แรร์หมดแล้วหยุดขายเอง","pcs -> rares gone, selling stops by itself"},
{"ชิ้น)","pcs)"},
{"ซื้อ","buy"},
{"ซื้อเบ็ด:","buy rod:"},
{"ซื้อแล้ว:","bought:"},
{"ดาวน์โหลดเอง:","download yourself:"},
{"ดึง","pull"},
{"ดึงแรร์ออกจาก Storage แล้ว","rares pulled out of Storage:"},
{"ตก","fishing"},
{"ตกปลา:","fishing:"},
{"ตกปลาสำเร็จ #","fishing success #"},
{"ตรวจ","check"},
{"ตรวจผิดพลาด (ดูหน้าบันทึก)","check error (see the log page)"},
{"ตรวจไม่ชัด (เก็บไว้)","unclear (kept)"},
{"ตรวจไม่ทัน 8 วิ (เน็ตช้า?) ลองกดเล่นดู","check timed out after 8s (slow network?) try playing it"},
{"ตัว","mobs"},
{"ตัว ใช้เวลา","mobs, took"},
{"ตัว)","mobs)"},
{"ตัวรัน:","executor:"},
{"ตัวรันนี้ไม่รองรับ setfpscap (จำกัด FPS ไม่ได้)","this executor does not support setfpscap (can't cap FPS)"},
{"ตัวรันนี้ไม่รองรับการคัดลอก (ใช้ไฟล์","this executor can't copy (use the file"},
{"ตัวรันไม่รองรับ fireclickdetector","executor does not support fireclickdetector"},
{"ตัวรันไม่รองรับ queue_on_teleport หรือไม่มีซอร์ส -> ต้องรันสคริปต์เองหรือใช้ autoexec","executor does not support queue_on_teleport or has no source -> run the script yourself or use autoexec"},
{"ตัวรันไม่รองรับ request","executor does not support request"},
{"ตัวรันไม่รองรับ:","executor does not support:"},
{"ตัวรันไม่รองรับดาวน์โหลดไฟล์","executor does not support file downloads"},
{"ตัวละครห่างจุดเกิน 4 studs","character is more than 4 studs from the spot"},
{"ตั้งให้รันสคริปต์นี้ต่ออัตโนมัติหลังเข้าเกมใหม่แล้ว","set this script to re-run automatically after rejoining"},
{"ตำแหน่งที่ยืนตอนกดเปิด (ชั่วคราว)","standing position when pressed (temporary)"},
{"ตี","hit"},
{"ต่อให้","continue"},
{"ต้องมี >2 เพลง","need more than 2 songs"},
{"ต้องเซฟเพลงไว้มากกว่า 2 เพลงถึงจะสุ่มได้ (ตอนนี้","save more than 2 songs to use shuffle (currently"},
{"ต้องใช้","need"},
{"ถูกขัดตอนกดค้างที่","interrupted while holding at"},
{"ถ้าฉันรักแล้วเธออย่าเลว (แดนซ์)","ถ้าฉันรักแล้วเธออย่าเลว (dance)"},
{"ทิ้ง","discard"},
{"ธีม:","theme:"},
{"บอส","boss"},
{"บอส:","boss:"},
{"บอสตายแล้ว (ครั้งที่","boss died (attempt"},
{"บันทึกจุดตกปลาแล้ว (","fishing spot saved ("},
{"ปกติ","normal"},
{"ปกติ (100%)","normal (100%)"},
{"ปิง","ping"},
{"ปิด","off"},
{"ปิดอยู่","off"},
{"ปิดออโต้รวมมอน","auto gather turned off"},
{"ปิดโหมดลื่น (คืนค่ากราฟิกเดิมแล้ว)","smooth mode off (graphics restored)"},
{"ปิดโหมดสุ่มเพลง","shuffle mode off"},
{"ป้องกันแล้ว","protected"},
{"ผลรวม 4 ค่าสเตตัสตอนนี้:","total of the 4 stats now:"},
{"ผ่าน","passed"},
{"พบกลุ่มมอนสเตอร์","monster groups found"},
{"พบบอส","boss found"},
{"พรอมต์ตกปลาบนเกาะตกปลา","fishing prompt on the fishing island"},
{"พร้อมแล้ว!","ready!"},
{"พร้อมใช้งาน — กดปุ่ม JP หรือ RightCtrl เพื่อซ่อน/แสดงเมนู ลากมุมขวาล่างเพื่อปรับขนาด","ready - press the JP button or RightCtrl to hide/show the menu, drag the bottom-right corner to resize"},
{"พร้อมใช้งานแล้ว","ready to use"},
{"พอยต์","points"},
{"พอยต์คงเหลือ:","points left:"},
{"พอยต์ที่มี:","points owned:"},
{"พอยต์ไม่พอสำหรับ","not enough points for"},
{"พื้นที่สีเขียว (","green area ("},
{"ฟาร์ม:","farm:"},
{"ฟาร์มหา Von Soul","farming Von Soul"},
{"มวยปีใบใบ้ x ท่าห้ามฟ้าห้ามดิน (แดนซ์)","มวยปีใบใบ้ x ท่าห้ามฟ้าห้ามดิน (dance)"},
{"มินิเกม: กำลังคลิก (","minigame: clicking ("},
{"มินิเกมไม่ตอบสนองนาน -> รีเซ็ตแล้วเข้าโหมดใหม่","minigame unresponsive for too long -> reset and re-entering the mode"},
{"มีเบ็ดครบทุกชนิดแล้ว","already own every rod"},
{"ยังไม่มีตัวละคร","no character yet"},
{"ยังไม่ยืนยัน","unconfirmed"},
{"ยังไม่ได้ตรวจ","not checked yet"},
{"ยังไม่ได้เลือกเกาะ","no island selected"},
{"ยังไม่ได้ใส่","not entered yet"},
{"รวมแล้ว","total"},
{"รอของครบเพื่อซื้อ","waiting for enough to buy"},
{"รอบที่","lap"},
{"รอบที่สำเร็จ:","successful rounds:"},
{"รอปลากิน (คลิกเร่งเวลา)","waiting for a bite (clicking to speed up)"},
{"รอมอนเกิด","waiting for mobs to spawn"},
{"รอมอนเกิดใหม่","waiting for mobs to respawn"},
{"รอเกิดใหม่","waiting to respawn"},
{"รอเข้าโหมดตกปลา (","waiting to enter fishing mode ("},
{"รอแร่เกิดใหม่","waiting for ore to respawn"},
{"รอโหลดข้อมูลผู้เล่น","waiting for player data to load"},
{"รอโหลดข้อมูลผู้เล่น (Data)","waiting for player data to load (Data)"},
{"ระยะกด=","press range="},
{"รับ Pickaxe ไม่สำเร็จ (","failed to get Pickaxe ("},
{"รับ Pickaxe ไม่สำเร็จ 3 ครั้ง -> หยุดออโต้หาแรร์ (ลองกดรับที่ NPC เอง)","failed to get Pickaxe 3 times -> stopping auto rare farming (try taking it from the NPC yourself)"},
{"รายการเซฟเต็ม (","saved list full ("},
{"รายการเต็ม เพิ่มได้ไม่ครบ","list full, could not add everything"},
{"รีเซ็ตตำแหน่งปุ่ม JP แล้ว","JP button position reset"},
{"ลบเพลง","delete song"},
{"ลากมุมขวาล่างของหน้าต่างเพื่อปรับขนาด","drag the bottom-right corner of the window to resize"},
{"ล่าสุด","latest"},
{"ล่าสุด:","latest:"},
{"วาร์ปหาบอสที่","warping to find boss at"},
{"วาร์ปไป","warp to"},
{"วาร์ปไปจุดตกปลา แล้วกดเข้าทันที","warping to the fishing spot and entering right away"},
{"วาร์ปไปเกาะขุดแร่","warping to the mining island"},
{"วิ","s"},
{"วิ (รอบที่","s (lap"},
{"วิ (สาเหตุ:","s (cause:"},
{"วิ (สูงสุด","s (max"},
{"วิ / สำเร็จแล้วปล่อยทันที)","s / released immediately on success)"},
{"วิ แต่ยังไม่เข้าโหมดตกปลา -> กดใหม่ทันที","s but not in fishing mode yet -> pressing again now"},
{"วิ แล้วยังไม่สำเร็จ -> กดใหม่ทันที","s still not successful -> pressing again now"},
{"วิ)","s)"},
{"สถานะ:","status:"},
{"สร้างหน้าต่าง","creating window"},
{"สร้างโดย DRAZ_RAGE","made by DRAZ_RAGE"},
{"สัญญาณ:","signal:"},
{"สั่งซื้อ","ordered"},
{"สาธารณะ ดาวน์โหลดเล่นได้","public, downloadable"},
{"สาเหตุจากระบบ:","system reason:"},
{"สำเร็จ กำลังกดใส่","success, equipping now"},
{"สำเร็จ แต่ใส่ให้ไม่สำเร็จ (กดใส่เองที่ร้านเบ็ด)","success, but equipping failed (equip it yourself at the rod shop)"},
{"สำเร็จ และใส่ให้แล้ว","success and equipped"},
{"สุ่มเพลงต่อไม่ได้: เพลงที่เซฟไว้เล่นไม่ได้ทั้งหมด","can't continue shuffle: all saved songs are unplayable"},
{"สเตตัส:","stats:"},
{"ส่งคำขอไม่ได้","could not send the request"},
{"ส่งคำสั่งคืนพอยต์ไม่สำเร็จ","failed to send refund command"},
{"ส่งคำสั่งอัป","sent upgrade command"},
{"ส่งคำสั่งเปิดกล่องไม่สำเร็จ","failed to send open chest command"},
{"หมดเวลารอเซิร์ฟเวอร์","timed out waiting for the server"},
{"หยุด","stop"},
{"หยุดฟาร์ม/บอส/ตกปลาก่อน แล้วค่อยกดขายแรร์","stop farm/boss/fishing first, then press sell rares"},
{"หยุดอยู่","stopped"},
{"หยุดออโต้ซื้อเบ็ด","stopped auto buy rod"},
{"หยุดออโต้ตกปลา","stopped auto fishing"},
{"หยุดออโต้ตีบอส","stopped auto boss"},
{"หยุดออโต้ฟาร์ม","stopped auto farm"},
{"หยุดออโต้หาแรร์","stopped auto rare farming"},
{"หยุดออโต้เก็บของ","stopped auto store"},
{"หยุดออโต้เปิดกล่อง","stopped auto open chest"},
{"หยุดอัปสเตตัสอัตโนมัติ","stopped auto stat upgrade"},
{"หลุดจากเกม (","disconnected from the game ("},
{"หลุดแล้ว! เข้าใหม่ใน","disconnected! rejoining in"},
{"หาพื้นที่สีเขียวอัตโนมัติไม่เจอ -> ใช้ตำแหน่งปัจจุบันชั่วคราว (ยืนบนพื้นสีเขียวแล้วกด 'บันทึกจุดตกปลา' เพื่อจำถาวร)","could not find a green area automatically -> using the current position temporarily (stand on green ground and press 'Save fishing spot' to keep it)"},
{"ออกจาก Storage (เหลือ","out of Storage (left"},
{"ออกจาก Storage ไม่สำเร็จ","failed to take out of Storage"},
{"ออกจากรายการเซฟ:","removed from the saved list:"},
{"ออกจากรายการแล้ว (","removed from the list ("},
{"ออโต้ตกปลา","auto fishing"},
{"ออโต้ตกปลากดเข้า FishingSpot ให้เอง","auto fishing presses FishingSpot for you"},
{"ออโต้ฟาร์ม","auto farm"},
{"ออโต้ฟาร์ม  •  ตกปลา","Auto Farm  •  Fishing"},
{"ออโต้ฟาร์ม  •  ตกปลา  •  by DRAZ_RAGE","Auto Farm  •  Fishing  •  by DRAZ_RAGE"},
{"ออโต้ฟาร์ม  •  ตกปลา  •  บอส  •  เสกบอส","Auto Farm  •  Fishing  •  Boss  •  Summon Boss"},
{"อัป","upgrade"},
{"อัปครบทุกเป้าหมายแล้ว (เหลือพอยต์","all targets upgraded (points left"},
{"อัปรวมแล้ว:","total upgraded:"},
{"อัปแล้ว","upgraded"},
{"เกมนี้โหลดเพลงนี้ไม่ได้ (เพลงส่วนตัว/ไม่อนุญาตให้เกมนี้)","the game can't load this song (private / not allowed in this game)"},
{"เกมโหลดตรงได้","game can load it directly"},
{"เกาะ","island"},
{"เกาะ (รอบที่","island (lap"},
{"เกาะ:","island:"},
{"เกาะ: -","island: -"},
{"เกาะกุญแจ","Key Island"},
{"เกาะครรภ์สาป","CurseWomb Island"},
{"เกาะจักรวาล","Cosmic Island"},
{"เกาะซิกซ์เซเว่น","SixSeven Island"},
{"เกาะดีโอ","DIO Island"},
{"เกาะต้นไม้","Tree Island"},
{"เกาะถ้ำ","Cave Island"},
{"เกาะที่","island"},
{"เกาะนักล่าอสูร","Slayer Island"},
{"เกาะนินจา","Ninja Island"},
{"เกาะบอส","Boss Island"},
{"เกาะบากี้","Buggy Island"},
{"เกาะมนุษย์หมาป่า","Werewolf Island"},
{"เกาะมายคราฟ","Minecraft Island"},
{"เกาะมืด","Dark Island"},
{"เกาะรัช","Rush Island"},
{"เกาะสัตว์ร้าย","Beast Island"},
{"เกาะหิน","Rock Island"},
{"เกาะอดัม","Adam Island"},
{"เกาะออลนิว","AllNew Island"},
{"เกาะอีเวนต์","Event Island"},
{"เกาะอีเวนต์รีรัน","Event Rerun Island"},
{"เกาะอเมริกา","USA Island"},
{"เกาะฮาโลวีน","Halloween Island"},
{"เกาะเทสต์","Test Island"},
{"เกาะเมษา","April Island"},
{"เกาะเมือง","City Island"},
{"เกาะเริ่มต้น","Starter Island"},
{"เกาะโคลอสเซียม","Colosseum Island"},
{"เกาะโคลเวอร์","Clover Island"},
{"เกาะโมริโอ","Morioh Island"},
{"เกือบพร้อมแล้ว","almost ready"},
{"เก็บเข้า Storage แล้ว","stored in Storage:"},
{"เก็บแล้ว","stored"},
{"เก็บแล้วรวม:","stored in total:"},
{"เขียนไฟล์ไม่ได้","can't write file"},
{"เข้าเกมใหม่สำเร็จ -> เปิด","rejoined successfully -> turning on"},
{"เข้าเกมใหม่ไม่สำเร็จ (","failed to rejoin ("},
{"เข้าโหมดตกปลาสำเร็จด้วยวิธี:","entered fishing mode with method:"},
{"เข้าโหมดตกปลาไม่สำเร็จหลายครั้ง: ลองบันทึกจุดยืนใหม่ / เปลี่ยน 'ปุ่มเข้าโหมด' / หรือเปิดโหมดคลิกอย่างเดียว","failed to enter fishing mode several times: try re-saving the standing spot / change 'enter key' / or use click-only mode"},
{"เข้าใหม่","rejoin"},
{"เคยตรวจแล้วเล่นไม่ได้ ข้าม","checked before and unplayable, skipped"},
{"เคยใส่แล้ว","already entered"},
{"เงินม่วงไม่พอ: มี","not enough gems: have"},
{"เจอ prompt:","found prompt:"},
{"เจอบอส","boss found"},
{"เจอบอส:","boss found:"},
{"เชื่อมต่อระบบ","connecting systems"},
{"เชื่อมบริดจ์ SkillBridge สำเร็จ","connected SkillBridge successfully"},
{"เช็กจุดเสก","checking summon spot"},
{"เช็กผ่านเน็ตไม่ได้ (HTTP","can't check over the network (HTTP"},
{"เช็คแรร์ใน Storage","checking rares in Storage"},
{"เซฟเพลงแล้ว (","song saved ("},
{"เซฟเพลงได้สูงสุด","max songs saved:"},
{"เซฟไว้","saved"},
{"เตือน: มอนที่รวมไม่ได้อยู่ในการควบคุมของเครื่องเรา เซิร์ฟเวอร์อาจไม่เห็นว่ามอนมารวมกัน","warning: gathered mobs are not under this client's control, the server may not see them gathered"},
{"เทเลพอร์ตไป","teleport to"},
{"เน็ตช้า","slow network"},
{"เบ็ด","rod"},
{"เปิด","on"},
{"เปิด \"ออโต้รวมมอน\" ให้ฟาร์มเร็วขึ้น","turn on \"Auto Gather\" to farm faster"},
{"เปิดกล่อง x","open chest x"},
{"เปิดอยู่","on"},
{"เปิดอยู่ (ปิดเงา/เอฟเฟกต์/ลดคุณภาพภาพแล้ว)","on (shadows/effects off, quality lowered)"},
{"เปิดอยู่ — จะเริ่มรวมเมื่อกดเริ่มออโต้ฟาร์ม","on - will start gathering when auto farm starts"},
{"เปิดออโต้รวมมอน (รวมทุก","auto gather on (gathering every"},
{"เปิดแล้ว:","opened:"},
{"เปิดโหมดลื่น","smooth mode on"},
{"เปิดโหมดสุ่มเพลงจากที่เซฟไว้","shuffle mode on from saved songs"},
{"เปิดไฟล์ไม่ได้","can't open file"},
{"เฝ้ารอของใหม่ในกระเป๋า","waiting for new items in the backpack"},
{"เพลง","song"},
{"เพลง (ทดสอบทีละเพลง ไม่โหลดไฟล์เต็ม ไม่แล็ค)","songs (tested one by one, no full file load, no lag)"},
{"เพลง (มีอยู่แล้ว","songs (already existed"},
{"เพลง (เต็มแล้ว) -> ลบเพลงเก่าออกก่อนถึงจะเซฟเพลงใหม่ได้","songs (full) -> delete old songs before saving new ones"},
{"เพลง (เพิ่มใหม่","songs (newly added"},
{"เพลง แล้วทิ้งอันที่เล่นไม่ได้","songs and drop the unplayable ones"},
{"เพลง ❌","songs ❌"},
{"เพลง)","songs)"},
{"เพลง: ใช้ได้","songs: playable"},
{"เพลงนี้ถูกจำกัดสิทธิ์ เกมนี้เล่นไม่ได้","this song is restricted and can't play in this game"},
{"เพลงอาจเป็นส่วนตัว)","the song may be private)"},
{"เพลงในคิวเล่นไม่ได้ทั้งหมด","none of the songs in the queue can play"},
{"เพิ่มเข้ารายการเซฟ:","added to saved list:"},
{"เพิ่มเพลงแดนซ์ไทยเข้ารายการแล้ว","added Thai dance songs to the list"},
{"เริ่ม","start"},
{"เริ่มตรวจ","start checking"},
{"เริ่มตรวจเพลงที่เซฟไว้","start checking saved songs"},
{"เริ่มทำงาน","started"},
{"เริ่มออโต้ซื้อเบ็ด","started auto buy rod"},
{"เริ่มออโต้ตกปลา","started auto fishing"},
{"เริ่มออโต้ตีบอสทั้งแมพ","started auto boss hunting across the map"},
{"เริ่มออโต้ฟาร์ม","started auto farm"},
{"เริ่มออโต้หาแรร์","started auto rare farming"},
{"เริ่มออโต้เก็บของเข้า Storage","started auto store to Storage"},
{"เริ่มออโต้เปิดกล่อง","started auto open chest"},
{"เริ่มอัปสเตตัสอัตโนมัติ","started auto stat upgrade"},
{"เร็วสุด","fastest"},
{"เลือกเพลงจากรายการก่อน","select a song from the list first"},
{"เล่นครบทุกเพลงแล้ว","played all songs"},
{"เล่นเพลง","play song"},
{"เล่นเพลงต่อเนื่อง","continuous play"},
{"เล่นไม่ได้ (","can't play ("},
{"เล่นไม่ได้:","can't play:"},
{"เล่ม","pcs"},
{"เวลารัน","run time"},
{"เสก Von Joestar สำเร็จ","Von Joestar summoned"},
{"เสก Von Joestar สำเร็จ (ครั้งที่","Von Joestar summoned (attempt"},
{"เสกแล้ว รอบอสเกิด","summoned, waiting for the boss to spawn"},
{"เสกแล้ว:","summoned:"},
{"เสกไม่ได้: ตัวรันนี้ไม่มีฟังก์ชัน fireclickdetector","can't summon: this executor has no fireclickdetector"},
{"เสกไม่ได้: ไม่มี Von Soul ในตัวผู้เล่น","can't summon: you have no Von Soul"},
{"แตะปุ่ม JP เพื่อซ่อน/แสดงเมนู","tap the JP button to hide/show the menu"},
{"แตะปุ่มวงกลมสีที่หัวหน้าต่างเพื่อเปลี่ยนธีม","tap the colored circle at the window header to change theme"},
{"แทน)","instead)"},
{"แล้ว (เงินม่วงเหลือประมาณ","done (gems left about"},
{"แล้ว แต่ค่าไม่เปลี่ยน (ลองใหม่)","done but the value did not change (try again)"},
{"แล้วแต่ยังไม่ได้รับ (รอลองใหม่)","but not received yet (retrying)"},
{"แล้วแต่ใส่ไม่สำเร็จ","but equipping failed"},
{"โค้ดเกม:","game codes:"},
{"โหมดสุ่ม:","shuffle mode:"},
{"โหลดข้อมูลเกม","loading game data"},
{"โหลดตรงไม่ได้ (HTTP","can't load directly (HTTP"},
{"ใกล้ NPC คันเบ็ด (RodNPC)","near the rod NPC (RodNPC)"},
{"ใช้การจำลองกดคีย์แทนบริดจ์ (","using key-press simulation instead of the bridge ("},
{"ใช้ไม่ได้","unusable"},
{"ใส่","put on"},
{"ใส่ตัวเลขไอดีเพลงก่อน","enter a numeric song ID first"},
{"ใส่ใหม่","newly entered"},
{"ใส่ไอดีเพลง (ใส่หลายตัวได้)","enter song ID (multiple allowed)"},
{"ใหญ่ (110%)","large (110%)"},
{"ใหญ่มาก (125%)","very large (125%)"},
{"ใหญ่สุด (140%)","largest (140%)"},
{"ให้แล้ว","given"},
{"ได้ Pickaxe แล้ว","got Pickaxe"},
{"ได้ปลา:","caught fish:"},
{"ไปจุดขายแรร์ แล้วถือขายจนหมด","going to the rare sell point and selling until none left"},
{"ไฟล์ว่าง","empty file"},
{"ไม่ทราบชื่อ","unknown name"},
{"ไม่พบ BridgeNet2","BridgeNet2 not found"},
{"ไม่พบ ReplicatedStorage.FishingEvent -> ใช้การจำลองคลิกเมาส์แทน","ReplicatedStorage.FishingEvent not found -> using mouse click simulation"},
{"ไม่พบ workspace.Mobs (ยังไม่โหลด? ลองวาร์ปไปเกาะก่อน)","workspace.Mobs not found (not loaded yet? try warping to an island first)"},
{"ไม่พบ workspace.NPC.PickaxeNPC (รับ Pickaxe ไม่ได้)","workspace.NPC.PickaxeNPC not found (can't get Pickaxe)"},
{"ไม่พบจุดขายแรร์ (workspace.NPC[\"Sell Ore\"])","rare sell point not found (workspace.NPC[\"Sell Ore\"])"},
{"ไม่พบจุดเสก -> ไม่วาร์ป ฟาร์มต่อ","summon spot not found -> not warping, keep farming"},
{"ไม่พบตัวของ PickaxeNPC (ยังไม่โหลด?)","PickaxeNPC body not found (not loaded?)"},
{"ไม่พบบอส Von Joestar หลังเสก -> กลับไปฟาร์ม","Von Joestar boss not found after summoning -> back to farming"},
{"ไม่พบบอสทั้งแมพ รอ 10 วิแล้วค้นรอบใหม่","no boss found on the whole map, waiting 10s then searching again"},
{"ไม่พบบอสหลังเสก กลับไปฟาร์ม","no boss found after summoning, back to farming"},
{"ไม่พบบอสในระยะ (เปิด 'วาร์ปค้นหาบอส' เพื่อค้นทั้งแมพ)","no boss in range (turn on 'Warp to find boss' to search the whole map)"},
{"ไม่พบระบบ Inventory","Inventory system not found"},
{"ไม่พบระบบ Inventory -> ดึงแรร์จาก Storage ไม่ได้","Inventory system not found -> can't pull rares from Storage"},
{"ไม่พบระบบกล่อง (RandomItem)","chest system not found (RandomItem)"},
{"ไม่พบระบบคืนพอยต์ (System.ResetStats)","refund system not found (System.ResetStats)"},
{"ไม่พบระบบร้านเบ็ด (RodShop)","rod shop system not found (RodShop)"},
{"ไม่พบระบบอัปสเตตัส (System.UpgradeStats)","stat upgrade system not found (System.UpgradeStats)"},
{"ไม่พบระบบโค้ด","code system not found"},
{"ไม่พบราคา","price not found"},
{"ไม่พบอาวุธที่เลือก (ตรวจกระเป๋า)","selected weapon not found (check backpack)"},
{"ไม่พบไอดีนี้ (404)","this ID was not found (404)"},
{"ไม่มี JobId ของเซิร์ฟเวอร์นี้ -> เข้าใหม่ไม่ได้ (ห้ามย้ายเซิร์ฟ)","no JobId for this server -> can't rejoin (moving servers not allowed)"},
{"ไม่มี Pickaxe -> ไปหยิบจาก NPC","no Pickaxe -> going to take one from the NPC"},
{"ไม่มี Pickaxe -> ไปหยิบจาก PickaxeNPC","no Pickaxe -> going to take one from PickaxeNPC"},
{"ไม่มี Von Soul ในตัว เสกไม่ได้","no Von Soul on you, can't summon"},
{"ไม่มีของให้เก็บ","nothing to store"},
{"ไม่มีข้อมูล","no data"},
{"ไม่มีจุดเสก (ยังไม่ไป)","no summon spot (not gone yet)"},
{"ไม่มีพอยต์ให้อัป (Points 0)","no points to upgrade (Points 0)"},
{"ไม่มีเพลงผ่านการตรวจ (ตรวจ","no song passed the check (checked"},
{"ไม่มีเพลงผ่านการตรวจ ดูหน้าบันทึก","no song passed the check, see the log page"},
{"ไม่มีเพลงในรายการเซฟให้ตรวจ","no saved songs to check"},
{"ไม่มีแรร์ให้ขาย","no rares to sell"},
{"ไม่สำเร็จ","failed"},
{"ไม่เจอ ProximityPrompt เลยในรัศมี 60 studs (fireproximityprompt=","no ProximityPrompt at all within 60 studs (fireproximityprompt="},
{"ไม่เจอ ProximityPrompt/ไม่มี fireproximityprompt -> ใช้วิธีสำรอง","no ProximityPrompt / no fireproximityprompt -> using fallback"},
{"ไม่ได้:","can't:"},
{"ไม่ได้ทำงาน","not working"},
{"ไม่ได้อยู่ในโหมดตกปลา -> กลับไปพื้นที่สีเขียวแล้วเริ่มใหม่","not in fishing mode -> going back to the green area and restarting"},
{"ไม่ได้เปิดฟาร์ม/ตกปลาไว้ -> จะไม่รันสคริปต์ต่อหลังเข้าเกมใหม่","farm/fishing was not on -> script will not re-run after rejoining"},
{"ไอดีผิดหรือเพลงนี้ไม่อนุญาตให้เกมนี้เล่น","wrong ID or this song is not allowed in this game"},
{"— เหลือในรายการ","- left in list"},
{"— ไม่ใช้ —","- none -"},
{"•  ฆ่าแล้ว","•  killed"},
{"•  รอบที่","•  lap"},
{"↩️ กลับด้านฟีนิกซ์ (ถ้าบินถอยหลัง)","↩️ Flip phoenix (if flying backwards)"},
{"↩️ รีเซ็ตตำแหน่งปุ่ม JP","↩️ Reset JP button position"},
{"⌨️ ปุ่มเข้าโหมดตกปลา (สำรอง)","⌨️ Key to enter fishing mode (backup)"},
{"⏭ เพลงถัดไป (สุ่ม)","⏭ Next song (shuffle)"},
{"⏭️ ตีไม่เข้านานสุด (วิ) แล้วข้ามบอส","⏭️ Max no-damage time (s) before skipping boss"},
{"⏱️ รอก่อนเข้าใหม่ (วินาที)","⏱️ Delay before rejoining (seconds)"},
{"⏱️ หน่วงต่อครั้ง (วินาที)","⏱️ Delay per attempt (seconds)"},
{"⏱️ เว้นช่วงต่อครั้ง (วินาที)","⏱️ Interval per attempt (seconds)"},
{"⏳ รอมอนเกิดต่อเกาะ (วินาที)","⏳ Wait for mobs to spawn per island (seconds)"},
{"⏹ หยุด","⏹ Stop"},
{"▶ เล่นที่เลือก","▶ Play selected"},
{"▶ เล่นเพลง","▶ Play song"},
{"☑️ เลือก/ล้างทั้งหมด","☑️ Select / clear all"},
{"♻️ คืนพอยต์ทั้งหมด","♻️ Refund all points"},
{"⚔️ ปรับแต่งการฟาร์ม","⚔️ Farm settings"},
{"⚔️ ฟาร์ม","⚔️ Farm"},
{"⚔️ ฟาร์มมอนสเตอร์","⚔️ Farm monsters"},
{"⚔️ ออโต้ฟาร์มมอนสเตอร์","⚔️ Auto farm monsters"},
{"⚙️ การทำงาน","⚙️ Operation"},
{"⚙️ ตั้งค่า","⚙️ Settings"},
{"⚠️ ตรวจไม่ชัด เก็บไว้ก่อน:","⚠️ Unclear, kept for now:"},
{"⚠️ รายการเซฟเต็ม ลบเพลงเก่าก่อน","⚠️ Saved list full, delete old songs first"},
{"⚠️ รายการเต็ม เพิ่มได้ไม่ครบ","⚠️ List full, could not add everything"},
{"⚡ อัปทันที 1 ครั้ง","⚡ Upgrade once now"},
{"⚪ โมโนโครม","⚪ Monochrome"},
{"⛏️ ถ้ำ","⛏️ Cave"},
{"⛏️ ถ้ำ / ขุดแร่ (แยกจากฟาร์มเกาะ)","⛏️ Cave / Mining (separate from island farming)"},
{"⛏️ ออโต้หาแรร์","⛏️ Auto rare farming"},
{"✅ เพิ่มเข้ารายการ","✅ Add to list"},
{"✅ ใช้ได้:","✅ Playable:"},
{"✅ ไม่มีเพลงที่ต้องทิ้ง","✅ No songs to discard"},
{"✨ สกิล","✨ Skill"},
{"✨ เสกตอนนี้","✨ Summon now"},
{"❄️ น้ำแข็ง","❄️ Ice"},
{"➕ จำนวนพอยต์ต่อครั้ง","➕ Points per upgrade"},
{"➕ เพิ่มเพลงแดนซ์ไทยเข้ารายการ (ไม่ตรวจ)","➕ Add Thai dance songs to the list (no check)"},
{"⬆️ ความสูงเหนือมอน (สตั๊ด)","⬆️ Height above monster (studs)"},
{"🆔 ไอดีเพลง","🆔 Song ID"},
{"🌀 เทเลพอร์ต","🌀 Teleport"},
{"🌀 เทเลพอร์ตไปทุกเกาะ","🌀 Teleport to any island"},
{"🌅 ซันเซ็ต","🌅 Sunset"},
{"🌈 รุ้ง (วิ่งเปลี่ยนสี)","🌈 Rainbow (color cycling)"},
{"🌊 ทะเล","🌊 Ocean"},
{"🌌 ออโรร่า","🌌 Aurora"},
{"🌍 วาร์ปตามหาบอสทั่วแมพ","🌍 Warp to hunt bosses across the map"},
{"🌐 กันเน็ตหลุด","🌐 Anti-disconnect"},
{"🌐 เข้าเกมใหม่อัตโนมัติเมื่อหลุด","🌐 Auto rejoin when disconnected"},
{"🌙 มิดไนท์","🌙 Midnight"},
{"🌸 ชมพู","🌸 Pink"},
{"🍬 พาสเทล","🍬 Pastel"},
{"🍵 มัทฉะ","🍵 Matcha"},
{"🎁 ออโต้เปิดกล่อง","🎁 Auto open chest"},
{"🎁 เปิดกล่อง Random Chance","🎁 Open Random Chance chests"},
{"🎒 ขายเมื่อแรร์ในกระเป๋าถึง (ชิ้น)","🎒 Sell when rares in backpack reach (pcs)"},
{"🎒 คลัง","🎒 Inventory"},
{"🎞️ จำกัด FPS (0 = ปกติ)","🎞️ FPS cap (0 = normal)"},
{"🎟️ ออโต้ใส่โค้ดตอนเปิดสคริปต์","🎟️ Auto enter codes on script start"},
{"🎟️ ใส่โค้ดทั้งหมดตอนนี้","🎟️ Enter all codes now"},
{"🎣 ตกปลา","🎣 Fishing"},
{"🎣 ปรับแต่งการตกปลา","🎣 Fishing settings"},
{"🎣 ออโต้ตกปลา","🎣 Auto fishing"},
{"🎨 หน้าตา / ธีม","🎨 Look / Theme"},
{"🎨 เลือกธีม","🎨 Choose theme"},
{"🎨 เลือกธีมสี","🎨 Choose color theme"},
{"🎮 ตั้งค่าเกม (แนววันพีซ)","🎮 Game settings (One Piece style)"},
{"🎯 ล็อกเป้ามอนตัวที่ใกล้ที่สุด","🎯 Lock onto the nearest monster"},
{"👹 ฟาร์มบอสที่เกิดทุก 5 นาทีไปด้วย","👹 Also farm the boss that spawns every 5 minutes"},
{"⏱️ ค้นบอสทุก ๆ (วินาที)","⏱️ Search for the boss every (seconds)"},
{"🎯 เป้าหมายแต่ละค่า (0 = ไม่จำกัด)","🎯 Target for each stat (0 = unlimited)"},
{"🎵 เล่นเพลงจากไอดี","🎵 Play music from ID"},
{"🏆 ทอง","🏆 Gold"},
{"🏝️ อยู่เกาะเดิมนานสุด (วินาที)","🏝️ Max stay on the same island (seconds)"},
{"🏝️ เกาะที่จะฟาร์ม","🏝️ Islands to farm"},
{"🐞 ข้อผิดพลาดที่พบ:","🐞 Errors found:"},
{"👥 ซ่อนผู้เล่นคนอื่น (ลดแลค)","👥 Hide other players (reduce lag)"},
{"👹 บอส","👹 Boss"},
{"👹 ล่าบอสทั้งแมพ","👹 Hunt bosses across the map"},
{"👹 ออโต้ตีบอสทั้งแมพ","👹 Auto boss hunt across the map"},
{"💎 ของที่นับเป็นแรร์","💎 Items counted as rare"},
{"💎 เก็บเงินม่วงสำรองไว้ไม่ใช้","💎 Reserve gems, don't spend"},
{"💖 นีออนชมพู","💖 Neon Pink"},
{"💚 นีออนเขียว","💚 Neon Green"},
{"💡 แสงสว่างเต็ม (มองชัดตลอด)","💡 Full brightness (always clear view)"},
{"💰 ขายแรร์","💰 Sell rares"},
{"💰 ขายแรร์ตอนนี้ (ครั้งเดียว)","💰 Sell rares now (once)"},
{"💰 ออโต้ขายแรร์","💰 Auto sell rares"},
{"💾 เพลงที่เซฟไว้","💾 Saved songs"},
{"📈 อัปสเตตัสอัตโนมัติ","📈 Auto stat upgrade"},
{"📊 สเตตัส","📊 Stats"},
{"📊 สเตตัส (Stats)","📊 Stats (Stats)"},
{"📋 คัดลอก log","📋 Copy log"},
{"📏 ระยะยืนห่างจากมอน (สตั๊ด)","📏 Distance from monster (studs)"},
{"📜 บันทึก","📜 Log"},
{"📜 บันทึกการทำงาน","📜 Activity log"},
{"📥 เก็บของเดี๋ยวนี้","📥 Store items now"},
{"📦 ออโต้เก็บของเข้า Storage","📦 Auto store items in Storage"},
{"📦 เก็บของเข้า Storage (TO STORE)","📦 Store items in Storage (TO STORE)"},
{"📱 ปุ่มลอย JP","📱 Floating JP button"},
{"📹 ปิดหน้าจอสั่น","📹 Disable screen shake"},
{"🔀 ย้ายเซิร์ฟใหม่ถ้ากลับเดิมไม่ได้","🔀 Move to a new server if the old one is unavailable"},
{"🔀 สุ่มเพลง (เปิด/ปิด)","🔀 Shuffle songs (on/off)"},
{"🔁 เล่นวนซ้ำเพลงเดียว","🔁 Loop the same song"},
{"🔄 เช็กของทุก ๆ (วินาที)","🔄 Check items every (seconds)"},
{"🔇 ปิดเพลงพื้นหลัง","🔇 Mute background music"},
{"🔊 ระดับเสียง (0-5)","🔊 Volume (0-5)"},
{"🔍 กำลังตรวจเพลงแดนซ์ไทย","🔍 Checking Thai dance songs"},
{"🔍 ตรวจ/เติมเพลงแดนซ์ไทย","🔍 Check / add Thai dance songs"},
{"🔍 ตรวจเพลงแดนซ์ไทย","🔍 Check Thai dance songs"},
{"🔍 ผลตรวจเพลง:","🔍 Check result:"},
{"🔍 สรุป:","🔍 Summary:"},
{"🔍 สแกนกลุ่มมอน","🔍 Scan monster groups"},
{"🔘 ปุ่ม JP","🔘 JP button"},
{"🔠 ขนาดตัวอักษร","🔠 Font size"},
{"🔢 จำนวนที่เปิดต่อครั้ง","🔢 Amount to open at a time"},
{"🔢 ซ่อนตัวนับดาเมจ/คอมโบ","🔢 Hide damage/combo counter"},
{"🔢 สะสม Von Soul ให้ครบก่อนเสก (ชิ้น)","🔢 Collect Von Soul before summoning (pcs)"},
{"🔢 แสดง FPS บนปุ่ม JP","🔢 Show FPS on the JP button"},
{"🔥 ฟีนิกซ์ไฟสีฟ้า","🔥 Blue-flame Phoenix"},
{"🔥 ไฟ","🔥 Fire"},
{"🔥💙 ฟีนิกซ์ไฟสีฟ้า","🔥💙 Blue-flame Phoenix"},
{"🔥💜 ฟีนิกซ์ม่วงเวท","🔥💜 Violet Mystic Phoenix"},
{"🔥🧡 ฟีนิกซ์เพลิงทอง","🔥🧡 Golden Blaze Phoenix"},
{"🔮 Von Joestar (เกาะ April)","🔮 Von Joestar (April Island)"},
{"🔮 ฟาร์ม Von Soul + เสก Von Joestar","🔮 Farm Von Soul + summon Von Joestar"},
{"🔮 เสกบอส","🔮 Summon Boss"},
{"🔵 ฟ้า","🔵 Blue"},
{"🕶️ ไซเบอร์พังก์","🕶️ Cyberpunk"},
{"🖐️ ปุ่ม JP ลากเลื่อนได้","🖐️ JP button is draggable"},
{"🖱️ ความถี่คลิกตอนปลากิน (วินาที)","🖱️ Click rate while a fish bites (seconds)"},
{"🗑 ทิ้งเพลง","🗑 Discard song"},
{"🗑 ทิ้งเพลงที่เล่นไม่ได้","🗑 Discard unplayable songs"},
{"🗑 ลบที่เลือก","🗑 Delete selected"},
{"🗡️ อาวุธ","🗡️ Weapon"},
{"🗡️ อาวุธและสกิล","🗡️ Weapon and skills"},
{"🚀 ประสิทธิภาพ","🚀 Performance"},
{"🚀 โหมดลื่น","🚀 Smooth mode"},
{"🛒 ซื้อเบ็ดอัตโนมัติ","🛒 Auto buy rods"},
{"🛒 ออโต้ซื้อเบ็ด","🛒 Auto buy rod"},
{"🛡️ Anti-AFK (กันหลุดตอนไม่ขยับ)","🛡️ Anti-AFK (prevent idle kick)"},
{"🛡️ ไม่เก็บอาวุธ/คันเบ็ดที่ใช้อยู่","🛡️ Don't store the weapon/rod in use"},
{"🟠 ส้ม","🟠 Orange"},
{"🟢 เขียว","🟢 Green"},
{"🟣 ม่วง","🟣 Purple"},
{"🥋 ออโต้ Buso (ฮาคิ)","🥋 Auto Buso (Haki)"},
{"🦅 ฟีนิกซ์บินรอบหน้าต่าง","🦅 Phoenix flies around the window"},
{"🧲 รวมมอน","🧲 Gather monsters"},
{"🧲 ออโต้รวมมอน","🧲 Auto gather monsters"},
{"🧹 กำลังตรวจเพลงที่เซฟไว้","🧹 Checking saved songs"},
{"🧹 ตรวจเพลงที่เซฟไว้ทั้งหมด","🧹 Check all saved songs"},
{"🧹 ทิ้งเพลงที่เล่นไม่ได้ทั้งหมด","🧹 Discard all unplayable songs"},
{"🧹 ล้างบันทึก","🧹 Clear log"},
{"🧹 สรุป:","🧹 Summary:"},
{"🩸 แดงเลือด","🩸 Blood Red"},
}
table.sort(X.trList,function(a,b)return #a[1]>#b[1]end)
X.trCache={}
X.trRec=setmetatable({},{__mode="k"})
X.trThai=function(s)return string.find(s,"[\224][\184\185]")~=nil end
X.trIsThaiAt=function(s,i)
if i < 1 or i + 2 > #s then return false end
local b1,b2=string.byte(s,i),string.byte(s,i + 1)
return b1==224 and(b2==184 or b2==185)
end
X.trOne=function(txt)
local c=X.trCache[txt]
if c then return c end
local r=txt
for _,p in ipairs(X.trList)do
local th,en=p[1],p[2]
local pos=1
while true do
local a,b=string.find(r,th,pos,true)
if not a then break end
if X.trIsThaiAt(r,a - 3)or X.trIsThaiAt(r,b + 1)then
pos=a + 1
else
r=string.sub(r,1,a - 1)..en..string.sub(r,b + 1)
pos=a + #en
end
end
end
X.trN=(X.trN or 0)+ 1
if X.trN > 3000 then X.trCache={}X.trN=0 end
X.trCache[txt]=r
return r
end
X.trApply=function()
local gui=JP.Gui
if not gui then return end
local en=(CFG.lang=="en")
for _,d in ipairs(gui:GetDescendants())do
if d:IsA("TextLabel")or d:IsA("TextButton")then
local cur=d.Text
local rec=X.trRec[d]
if en then
if not(rec and cur==rec.en)and X.trThai(cur)then
local tr=X.trOne(cur)
if tr ~=cur then
X.trRec[d]={th=cur,en=tr}
d.Text=tr
end
end
elseif rec then
if cur==rec.en then d.Text=rec.th end
X.trRec[d]=nil
end
end
end
end
X.refreshBase=JP.refreshUI
JP.refreshUI=function()
X.refreshBase()
if CFG.lang=="en" then
local ok,e=pcall(X.trApply)
if not ok then X.err("translate",e)end
end
end
X.setLang=function(on)
CFG.lang=on and "en" or "th"
saveCfg()
X.trCache={}
X.trN=0
local ok,e=pcall(X.trApply)
if not ok then X.err("translate",e)end
JP.refreshUI()
end
local function row(page,h)
h=X.FS.h(h)
orderN=orderN + 1
local f=new("Frame",{Size=UDim2.new(1,0,0,h),BackgroundColor3=C.card,BorderSizePixel=0,LayoutOrder=orderN},page)
corner(f,10)
local s=stroke(f,C.stroke,1)
s.Transparency=0.55
new("UIGradient",{Rotation=90,Color=ColorSequence.new(Color3.new(1,1,1),Color3.fromRGB(196,196,208))},f)
return f,s
end
local function section(page,text)
orderN=orderN + 1
local f=new("Frame",{Size=UDim2.new(1,0,0,24),BackgroundTransparency=1,LayoutOrder=orderN},page)
local bar=new("Frame",{Size=UDim2.new(0,4,0,14),Position=UDim2.new(0,2,0.5,-7),BackgroundColor3=WHITE,BorderSizePixel=0},f)
corner(bar,2)
grad(bar,90)
local l=lbl(f,text,{Size=UDim2.new(1,-14,1,0),Position=UDim2.new(0,14,0,0),Font=FONTB,TextSize=14,TextColor3=C.accent,TextWrapped=false})
themeReg(function()l.TextColor3=C.accent end)
local hl=new("Frame",{Size=UDim2.new(1,-8,0,1),Position=UDim2.new(0,4,1,-1),BackgroundColor3=WHITE,BorderSizePixel=0},f)
local hg=grad(hl,0)
hg.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.3),NumberSequenceKeypoint.new(1,1)})
end
local function addInfo(page,textOrGetter,h,color)
local r=row(page,h)
local l=lbl(r,"",{
Size=UDim2.new(1,-24,1,-12),Position=UDim2.new(0,12,0,6),TextSize=14,TextColor3=color or C.sub,
TextYAlignment=Enum.TextYAlignment.Top,
})
if type(textOrGetter)=="function" then
refreshers[#refreshers + 1]=function()l.Text=textOrGetter()end
l.Text=textOrGetter()
else
l.Text=textOrGetter
end
end
local function addHero(page,title,getOn,setter,getText,h)
h=h or 100
local r,rs=row(page,h)
local bar=new("Frame",{Size=UDim2.new(0,4,1,-20),Position=UDim2.new(0,0,0,10),BackgroundColor3=C.sub,BorderSizePixel=0},r)
corner(bar,2)
local dot=new("Frame",{Size=UDim2.new(0,10,0,10),Position=UDim2.new(0,16,0,15),BackgroundColor3=C.sub,BorderSizePixel=0},r)
corner(dot,5)
lbl(r,title,{
Size=UDim2.new(1,-140,0,22),Position=UDim2.new(0,34,0,9),Font=FONTB,TextSize=17,
TextWrapped=false,TextTruncate=Enum.TextTruncate.AtEnd,
})
local st=lbl(r,"",{
Size=UDim2.new(1,-120,1,-40),Position=UDim2.new(0,14,0,36),TextSize=14,TextColor3=C.sub,
TextYAlignment=Enum.TextYAlignment.Top,
})
local b=btn(r,"",{Size=UDim2.new(0,84,0,40),Position=UDim2.new(1,-96,0,10),TextSize=17},10)
local pulseT,lastOn=nil,nil
local function refresh()
local on=getOn()and true or false
if on ~=lastOn then
lastOn=on
b.Text=on and "หยุด" or "เริ่ม"
tw(b,{BackgroundColor3=on and C.bad or C.good},0.2)
tw(dot,{BackgroundColor3=on and C.good or C.sub},0.2)
tw(bar,{BackgroundColor3=on and C.good or C.sub},0.2)
tw(rs,{Color=on and C.good or C.stroke,Transparency=on and 0.15 or 0.55},0.25)
if pulseT then
pcall(function()pulseT:Cancel()end)
pulseT=nil
dot.BackgroundTransparency=0
end
if on then pulseT=loopTw(dot,{BackgroundTransparency=0.7},0.7,true)end
end
st.Text=getText()
end
b.MouseButton1Click:Connect(function()
setter(not getOn())
JP.refreshUI()
end)
refreshers[#refreshers + 1]=refresh
refresh()
end
local function addSwitch(page,text,getter,setter,sub)
orderN=orderN + 1
local h=X.FS.h(sub and 58 or 46)
local r=new("TextButton",{
Size=UDim2.new(1,0,0,h),BackgroundColor3=C.card,BorderSizePixel=0,Text="",AutoButtonColor=false,
LayoutOrder=orderN,
},page)
corner(r,10)
stroke(r,C.stroke,1).Transparency=0.55
new("UIGradient",{Rotation=90,Color=ColorSequence.new(Color3.new(1,1,1),Color3.fromRGB(196,196,208))},r)
rippleFx(r)
lbl(r,text,{
Size=UDim2.new(1,-76,0,sub and 24 or h),Position=UDim2.new(0,12,0,sub and 7 or 0),
})
if sub then
lbl(r,sub,{Size=UDim2.new(1,-76,0,20),Position=UDim2.new(0,12,0,31),TextSize=13,TextColor3=C.sub})
end
local track_=new("Frame",{Size=UDim2.new(0,46,0,26),Position=UDim2.new(1,-58,0.5,-13),BackgroundColor3=C.card2,BorderSizePixel=0},r)
corner(track_,13)
local knob=new("Frame",{Size=UDim2.new(0,20,0,20),Position=UDim2.new(0,3,0.5,-10),BackgroundColor3=WHITE,BorderSizePixel=0},track_)
corner(knob,10)
local ksc=new("UIScale",{Scale=1},knob)
local last=nil
local function refresh()
local on=getter()and true or false
if on==last then return end
local first=(last==nil)
last=on
local pos=on and UDim2.new(1,-23,0.5,-10)or UDim2.new(0,3,0.5,-10)
local col=on and C.good or C.card2
if first then
track_.BackgroundColor3=col
knob.Position=pos
else
tw(track_,{BackgroundColor3=col},0.15)
tw(knob,{Position=pos},0.2,Enum.EasingStyle.Back)
ksc.Scale=1.25
tw(ksc,{Scale=1},0.2)
end
end
r.MouseButton1Click:Connect(function()
setter(not getter())
JP.refreshUI()
end)
refreshers[#refreshers + 1]=refresh
refresh()
end
local function addButtons(page,defs)
orderN=orderN + 1
local holder=new("Frame",{Size=UDim2.new(1,0,0,44),BackgroundTransparency=1,LayoutOrder=orderN},page)
new("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder},holder)
local n=#defs
for i,d in ipairs(defs)do
local b=btn(holder,d[1],{
Size=UDim2.new(1 / n,-((n - 1)* 6)/ n,1,0),LayoutOrder=i,TextSize=14,
BackgroundColor3=d[3] or C.card2,
},10)
b.MouseButton1Click:Connect(function()X.run("button",d[2])end)
end
end
local function addNumber(page,text,getter,setter,minV,maxV,step)
local r=row(page,46)
lbl(r,text,{Size=UDim2.new(1,-150,1,0),Position=UDim2.new(0,12,0,0)})
local minus=btn(r,"-",{Size=UDim2.new(0,32,0,32),Position=UDim2.new(1,-140,0.5,-16),TextSize=20,TextWrapped=false},8)
local tb=new("TextBox",{
Size=UDim2.new(0,60,0,32),Position=UDim2.new(1,-104,0.5,-16),Text=tostring(r2(getter())),
ClearTextOnFocus=false,Font=FONTB,TextSize=16,TextColor3=C.text,BackgroundColor3=C.bg,BorderSizePixel=0,
},r)
corner(tb,8)
stroke(tb,C.stroke,1).Transparency=0.4
local plus=btn(r,"+",{Size=UDim2.new(0,32,0,32),Position=UDim2.new(1,-40,0.5,-16),TextSize=20,TextWrapped=false},8)
local function apply(v)
v=math.clamp(r2(v),minV,maxV)
setter(v)
saveCfg()
tb.Text=tostring(r2(getter()))
end
minus.MouseButton1Click:Connect(function()apply(getter()- step)end)
plus.MouseButton1Click:Connect(function()apply(getter()+ step)end)
tb.FocusLost:Connect(function()
local v=tonumber(tb.Text)
if v then apply(v)else tb.Text=tostring(r2(getter()))end
end)
refreshers[#refreshers + 1]=function()
if not tb:IsFocused()then tb.Text=tostring(r2(getter()))end
end
end
local function addDropdown(page,text,getOptions,getLabel,onPick,getValue)
local r=row(page,46)
lbl(r,text,{Size=UDim2.new(0.38,-12,1,0),Position=UDim2.new(0,12,0,0)})
local b=btn(r,"",{
Size=UDim2.new(0.62,-10,0,34),Position=UDim2.new(0.38,0,0.5,-17),BackgroundColor3=C.card2,
},8)
local txt=lbl(b,"",{
Size=UDim2.new(1,-34,1,0),Position=UDim2.new(0,10,0,0),TextSize=15,TextWrapped=false,
TextTruncate=Enum.TextTruncate.AtEnd,
})
lbl(b,"▾",{
Size=UDim2.new(0,20,1,0),Position=UDim2.new(1,-24,0,0),TextColor3=C.sub,TextWrapped=false,
TextXAlignment=Enum.TextXAlignment.Center,Font=FONTB,
})
local function refresh()txt.Text=tostring(getLabel())end
b.MouseButton1Click:Connect(function()
local cur=getValue and getValue()or nil
openPicker(text,getOptions(),cur,onPick)
end)
refreshers[#refreshers + 1]=refresh
refresh()
end
section(pageFarm,"⚔️ ฟาร์มมอนสเตอร์")
addHero(pageFarm,"⚔️ ออโต้ฟาร์มมอนสเตอร์",function()return S.farmTok ~=nil and not X.vonMode end,setFarm,function()
local prog=(S.islandIdx > 0)and string.format("เกาะที่ %d/%d  %s  |  รอบที่ %d",S.islandIdx,S.islandTotal,S.island,S.lap)or "เกาะ: -"
return string.format("%s\n%s\nกลุ่ม: %s  |  ฆ่าแล้ว: %d",S.farmStatus,prog,S.group,S.kills)
end,110)
addSwitch(pageFarm,"🎯 ล็อกเป้ามอนตัวที่ใกล้ที่สุด",function()return CFG.lockNearest end,function(v)
CFG.lockNearest=v
saveCfg()
end)
addSwitch(pageFarm,"👹 ฟาร์มบอสที่เกิดทุก 5 นาทีไปด้วย",function()return CFG.timedBoss end,function(v)
CFG.timedBoss=v
saveCfg()
end)
addNumber(pageFarm,"⏱️ ค้นบอสทุก ๆ (วินาที)",function()return CFG.timedBossEvery end,function(v)CFG.timedBossEvery=v end,30,1800,30)
section(pageFarm,"🧲 รวมมอน")
addSwitch(pageFarm,"🧲 ออโต้รวมมอน",function()return S.gatherTok ~=nil end,X.setGather)
addInfo(pageFarm,function()
if not S.gatherTok then return "ปิดอยู่" end
if not S.farmTok then return "เปิดอยู่ — จะเริ่มรวมเมื่อกดเริ่มออโต้ฟาร์ม" end
return S.gatherStatus
end,34)
section(pageFarm,"🗡️ อาวุธและสกิล")
addDropdown(pageFarm,"🗡️ อาวุธ",function()
local opts={{label="(อัตโนมัติ: ที่ถืออยู่/ตัวแรกที่มีสกิล)",value=""}}
local seen={}
for _,t in ipairs(allTools())do
if not seen[t.Name] then
seen[t.Name]=true
local keys=skillKeysOf(t.Name)
local extra=(#keys > 0)and("  [" .. table.concat(keys," ").. "]")or ""
opts[#opts + 1]={label=t.Name .. extra,value=t.Name}
end
end
return opts
end,function()
return(CFG.weapon=="")and "(อัตโนมัติ)" or CFG.weapon
end,function(v)
CFG.weapon=v
end,function()return CFG.weapon end)
for i=1,4 do
addDropdown(pageFarm,"✨ สกิล " .. i,function()
local opts={{label="— ไม่ใช้ —",value=""}}
local t=wantedTool()
if t then
for _,k in ipairs(skillKeysOf(t.Name))do opts[#opts + 1]={label=k,value=k}end
end
return opts
end,function()
local k=CFG.skills[i]
return(k and k ~="")and k or "— ไม่ใช้ —"
end,function(v)
CFG.skills[i]=v
end,function()return CFG.skills[i] or "" end)
end
section(pageFarm,"🏝️ เกาะที่จะฟาร์ม")
local islandButtons={}
local function refreshIsland(isl)
local o=islandButtons[isl.name]
if not o then return end
local on=islandEnabled(isl)
o.btn.BackgroundColor3=on and C.card2 or C.card
o.btn.TextColor3=on and C.text or C.sub
o.box.BackgroundColor3=on and C.good or C.bg
end
addButtons(pageFarm,{
{"☑️ เลือก/ล้างทั้งหมด",function()
local all=true
for _,isl in ipairs(ISLANDS)do
if not isl.noFarm and not islandEnabled(isl)then all=false break end
end
for _,isl in ipairs(ISLANDS)do
if not isl.noFarm then
CFG.islands[isl.name]=not all
refreshIsland(isl)
end
end
saveCfg()
end},
{"🔍 สแกนกลุ่มมอน",scanGroups,C.accent},
})
do
orderN=orderN + 1
local grid=new("Frame",{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=orderN},pageFarm)
new("UIGridLayout",{
CellSize=UDim2.new(0.5,-4,0,38),CellPadding=UDim2.new(0,8,0,6),SortOrder=Enum.SortOrder.LayoutOrder,
},grid)
for i,isl in ipairs(ISLANDS)do
if not isl.noFarm then
local b=btn(grid,X.islLabel(isl),{
LayoutOrder=i,Font=FONT,TextSize=14,BackgroundColor3=C.card2,TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=false,TextTruncate=Enum.TextTruncate.AtEnd,
},8)
pad(b,34,0,6,0)
local box=new("Frame",{Size=UDim2.new(0,16,0,16),Position=UDim2.new(0,-24,0.5,-8),BackgroundColor3=C.bg,BorderSizePixel=0},b)
corner(box,4)
islandButtons[isl.name]={btn=b,box=box}
refreshIsland(isl)
b.MouseButton1Click:Connect(function()
CFG.islands[isl.name]=not islandEnabled(isl)
refreshIsland(isl)
saveCfg()
end)
end
end
end
section(pageFish,"🎣 ตกปลา")
do
local pg=X.pageCave
section(pg,"⛏️ ถ้ำ / ขุดแร่ (แยกจากฟาร์มเกาะ)")
addHero(pg,"⛏️ ออโต้หาแรร์",function()return S.oreTok ~=nil end,X.setOre,function()
return string.format("%s\nขุดแร่แล้ว: %d ก้อน  |  ขายแล้ว: %d ชิ้น",S.oreStatus,S.oreKills,S.oreSold)
end,110)
section(pg,"💰 ขายแรร์")
addSwitch(pg,"💰 ออโต้ขายแรร์",function()return CFG.oreSell end,function(v)
CFG.oreSell=v
saveCfg()
end)
addNumber(pg,"🎒 ขายเมื่อแรร์ในกระเป๋าถึง (ชิ้น)",function()return CFG.oreSellMin end,function(v)CFG.oreSellMin=v end,1,200,1)
section(pg,"💎 ของที่นับเป็นแรร์")
for _,n in ipairs(X.RARE_LIST)do
addSwitch(pg,n,function()return CFG.rareOres[n]==true end,function(v)
CFG.rareOres[n]=v
saveCfg()
end)
end
addButtons(pg,{
{"💰 ขายแรร์ตอนนี้ (ครั้งเดียว)",X.oreSellNow,C.accent},
})
end
addHero(pageFish,"🎣 ออโต้ตกปลา",function()return S.fishTok ~=nil end,setFish,function()
return string.format("%s\nรอบที่สำเร็จ: %d  |  ล่าสุด: %s (%s)",S.fishStatus,FS.rounds,FS.lastName,FS.lastRarity)
end,90)
section(pageFish,"🛒 ซื้อเบ็ดอัตโนมัติ")
addHero(pageFish,"🛒 ออโต้ซื้อเบ็ด",function()return S.rodTok ~=nil end,X.setRod,function()
return string.format("%s\nซื้อแล้ว: %d เล่ม",S.rodStatus,S.rodBought)
end,110)
section(pageBoss,"👹 ล่าบอสทั้งแมพ")
addHero(pageBoss,"👹 ออโต้ตีบอสทั้งแมพ",function()return S.bossTok ~=nil end,X.setBoss,function()
return string.format("%s\nเกาะ: %s  |  ฆ่าบอสแล้ว: %d",S.bossStatus,S.island,S.bossKills)
end,100)
addSwitch(pageBoss,"🌍 วาร์ปตามหาบอสทั่วแมพ",function()return CFG.bossTour end,function(v)
CFG.bossTour=v
saveCfg()
end)
addNumber(pageBoss,"⏭️ ตีไม่เข้านานสุด (วิ) แล้วข้ามบอส",function()return CFG.bossNoDamage end,function(v)CFG.bossNoDamage=v end,10,300,5)
section(pageMore,"📦 เก็บของเข้า Storage (TO STORE)")
addHero(pageMore,"📦 ออโต้เก็บของเข้า Storage",function()return S.storeTok ~=nil end,X.setStore,function()
return string.format("%s\nเก็บแล้วรวม: %d ชิ้น",S.storeStatus,S.stored)
end,90)
addSwitch(pageMore,"🛡️ ไม่เก็บอาวุธ/คันเบ็ดที่ใช้อยู่",function()return CFG.storeProtect end,function(v)
CFG.storeProtect=v
saveCfg()
end)
addNumber(pageMore,"🔄 เช็กของทุก ๆ (วินาที)",function()return CFG.storeInterval end,function(v)CFG.storeInterval=v end,2,60,1)
addButtons(pageMore,{
{"📥 เก็บของเดี๋ยวนี้",function()X.storeNow()end,C.accent},
})
section(pageMore,"🎁 เปิดกล่อง Random Chance")
addHero(pageMore,"🎁 ออโต้เปิดกล่อง",function()return S.chestTok ~=nil end,X.setChest,function()
return string.format("%s\nเปิดแล้ว: %d กล่อง",S.chestStatus,S.chestOpened)
end,100)
addDropdown(pageMore,"🔢 จำนวนที่เปิดต่อครั้ง",function()
return{{label="Open x1 (50 เงินม่วง)",value=1},{label="Open x5 (250 เงินม่วง)",value=5}}
end,function()return(CFG.chestBulk==5)and "Open x5" or "Open x1" end,function(v)CFG.chestBulk=v end,function()return CFG.chestBulk end)
addNumber(pageMore,"⏱️ เว้นช่วงต่อครั้ง (วินาที)",function()return CFG.chestInterval end,function(v)CFG.chestInterval=v end,1.5,30,0.5)
addNumber(pageMore,"💎 เก็บเงินม่วงสำรองไว้ไม่ใช้",function()return CFG.chestReserve end,function(v)CFG.chestReserve=v end,0,10000000,1000)
section(pageVon,"🔮 Von Joestar (เกาะ April)")
addHero(pageVon,"🔮 ฟาร์ม Von Soul + เสก Von Joestar",function()return S.farmTok ~=nil and X.vonMode==true end,X.setVon,function()
return string.format("%s\nVon Soul: %d / %d  |  เสกแล้ว: %d  |  ฆ่าบอส: %d",S.vonStatus,X.vonCount(),CFG.vonNeed,X.vonStats.summoned,X.vonStats.bossKilled or 0)
end,90)
addNumber(pageVon,"🔢 สะสม Von Soul ให้ครบก่อนเสก (ชิ้น)",function()return CFG.vonNeed end,function(v)
CFG.vonNeed=math.clamp(math.floor(tonumber(v)or 1),1,100)
saveCfg()
end,1,100,1)
addButtons(pageVon,{
{"✨ เสกตอนนี้",function()
X.run("vonNow",function()X.vonSummon(nil)end)
end},
})
section(pageStats,"📊 สเตตัส (Stats)")
addHero(pageStats,"📈 อัปสเตตัสอัตโนมัติ",function()return S.statTok ~=nil end,X.setStats,function()
local v=X.statValues()
local parts={}
for _,s in ipairs(v.stats)do
local tgt=X.statTargetOf(s.label)
parts[#parts + 1]=string.format("%s %s%s",s.label,X.fmt(s.total),tgt > 0 and(" / "..X.fmt(tgt))or "")
end
return string.format("%s\nพอยต์คงเหลือ: %s   |   อัปแล้ว %s ครั้ง\n%s\nล่าสุด: %s",S.statStatus,X.fmt(v.points),X.fmt(S.statUpgraded or 0),table.concat(parts,"   •   "),S.statLast)
end,132)
section(pageStats,"🎯 เป้าหมายแต่ละค่า (0 = ไม่จำกัด)")
addNumber(pageStats,"👊 Melee (Strength)",function()return CFG.statTarget.Melee end,function(v)CFG.statTarget.Melee=v end,0,1000000000,1000)
addNumber(pageStats,"❤️ Health (Defense)",function()return CFG.statTarget.Health end,function(v)CFG.statTarget.Health=v end,0,1000000000,1000)
addNumber(pageStats,"⚔️ Weapon (Sword)",function()return CFG.statTarget.Weapon end,function(v)CFG.statTarget.Weapon=v end,0,1000000000,1000)
addNumber(pageStats,"🔮 Special (DF)",function()return CFG.statTarget.Special end,function(v)CFG.statTarget.Special=v end,0,1000000000,1000)
section(pageStats,"⚙️ การทำงาน")
addNumber(pageStats,"➕ จำนวนพอยต์ต่อครั้ง",function()return CFG.statAmount end,function(v)CFG.statAmount=v end,1,100000,10)
addNumber(pageStats,"⏱️ หน่วงต่อครั้ง (วินาที)",function()return CFG.statInterval end,function(v)CFG.statInterval=v end,0.1,5,0.05)
addButtons(pageStats,{
{"⚡ อัปทันที 1 ครั้ง",function()
local msg=X.statOnce()
S.statStatus=msg
log(msg)
JP.refreshUI()
end,C.accent},
{"♻️ คืนพอยต์ทั้งหมด",function()
if X.statRefundAt and os.clock()- X.statRefundAt < 6 then
X.statRefundAt=nil
X.statRefund()
else
X.statRefundAt=os.clock()
S.statStatus="กด 'คืนพอยต์ทั้งหมด' อีกครั้งภายใน 6 วิ เพื่อยืนยัน"
log(S.statStatus)
end
JP.refreshUI()
end,C.bad},
})
addInfo(pageStats,function()
local v=X.statValues()
local sum=0
for _,s in ipairs(v.stats)do sum=sum + s.total end
return string.format("พอยต์ที่มี: %s   |   อัปรวมแล้ว: %s พอยต์\nผลรวม 4 ค่าสเตตัสตอนนี้: %s",X.fmt(v.points),X.fmt(S.statSpent or 0),X.fmt(sum))
end,58)
X.gs={hidT=setmetatable({},{__mode="k"})}
X.gsApply=function()
local function on(k)return CFG[k] and not X.gs.off end
local g=X.gs
local shake=LP:FindFirstChild("CamShakeEnabled")
if shake then
if on("noShake")then
if shake.Value ~=false then shake.Value=false end
g.shake=true
elseif g.shake then
shake.Value=true
g.shake=nil
end
end
local song=workspace:FindFirstChild("Song")
if song and song:IsA("Sound")then
if on("muteMusic")then
if g.song==nil then g.song=song.Playing end
if song.Playing then song.Playing=false end
elseif g.song ~=nil then
song.Playing=g.song
g.song=nil
end
end
local pg=LP:FindFirstChild("PlayerGui")
local hc=pg and pg:FindFirstChild("hitcounter")
local fr=hc and hc:FindFirstChild("Frame")
if fr then
local ls=fr:FindFirstChild("LocalScript")
if on("hideDmg")then
if ls and ls:IsA("LocalScript")and ls.Enabled then ls.Enabled=false end
if fr.Visible then fr.Visible=false end
g.hc=true
elseif g.hc then
if ls and ls:IsA("LocalScript")then ls.Enabled=true end
g.hc=nil
end
end
local L=game:GetService("Lighting")
if on("fullbright")then
if not g.lt then
g.lt={L.Brightness,L.ClockTime,L.GlobalShadows,L.FogEnd,L.Ambient,L.OutdoorAmbient}
end
L.Brightness=2
L.ClockTime=14
L.GlobalShadows=false
L.FogEnd=1000000
L.Ambient=Color3.fromRGB(178,178,178)
L.OutdoorAmbient=Color3.fromRGB(178,178,178)
elseif g.lt then
L.Brightness,L.ClockTime,L.GlobalShadows,L.FogEnd,L.Ambient,L.OutdoorAmbient=table.unpack(g.lt)
g.lt=nil
end
if on("hidePlayers")then
g.hp=true
for _,p in ipairs(game:GetService("Players"):GetPlayers())do
if p ~=LP and p.Character then
for _,d in ipairs(p.Character:GetDescendants())do
if d:IsA("BasePart")then
d.LocalTransparencyModifier=1
elseif d:IsA("Decal")or d:IsA("Texture")then
if g.hidT[d]==nil then g.hidT[d]=d.Transparency end
d.Transparency=1
end
end
end
end
elseif g.hp then
g.hp=nil
for _,p in ipairs(game:GetService("Players"):GetPlayers())do
if p ~=LP and p.Character then
for _,d in ipairs(p.Character:GetDescendants())do
if d:IsA("BasePart")then
d.LocalTransparencyModifier=0
elseif(d:IsA("Decal")or d:IsA("Texture"))and g.hidT[d]~=nil then
d.Transparency=g.hidT[d]
g.hidT[d]=nil
end
end
end
end
end
if on("autoBuso")and SkillBridge then
local ch=LP.Character
local hrp=ch and ch:FindFirstChild("HumanoidRootPart")
if hrp and not ch:GetAttribute("Buso")and not LP:GetAttribute("BusoCD")and os.clock()-(g.busoT or 0)> 3 then
g.busoT=os.clock()
pcall(function()SkillBridge:Fire({"Buso","J",hrp.CFrame})end)
end
end
end
X.applyFps=function(v)
v=tonumber(v)or 0
if setfpscap then
pcall(setfpscap,v)
else
X.note("ตัวรันนี้ไม่รองรับ setfpscap (จำกัด FPS ไม่ได้)")
end
end
X.run("gameSettings",function()
if CFG.fpsCap > 0 then X.applyFps(CFG.fpsCap)end
while JP.Alive do
local ok,e=pcall(X.gsApply)
if not ok then X.err("gameSettings",e)end
task.wait(1)
end
end)
section(pageSet,"🌐 ภาษา / Language")
addSwitch(pageSet,"🌐 English / ไทย",function()return CFG.lang=="en" end,function(v)X.setLang(v)end)
section(pageSet,"🎨 หน้าตา / ธีม")
addButtons(pageSet,{
{"🎨 เลือกธีม",function()cycleTheme()end,C.accent},
{"🔥 ฟีนิกซ์ไฟสีฟ้า",function()
for i,t in ipairs(THEMES)do if t[5]then applyTheme(i)return end end
end,C.accent2},
})
addSwitch(pageSet,"🦅 ฟีนิกซ์บินรอบหน้าต่าง",function()return CFG.phoenixOrbit~=false end,function(v)
CFG.phoenixOrbit=v and true or false
saveCfg()
if X.phoenix and X.phoenix.refresh then X.phoenix.refresh()end
end)
addSwitch(pageSet,"↩️ กลับด้านฟีนิกซ์ (ถ้าบินถอยหลัง)",function()return CFG.phoenixFlip==true end,function(v)
CFG.phoenixFlip=v and true or false
saveCfg()
end)
addDropdown(pageSet,"🔠 ขนาดตัวอักษร",function()
return{
{label="ปกติ (100%)",value=1},{label="ใหญ่ (110%)",value=1.1},
{label="ใหญ่มาก (125%)",value=1.25},{label="ใหญ่สุด (140%)",value=1.4},
}
end,function()return string.format("%d%%",math.floor(X.FS.scale * 100 + 0.5))end,function(v)X.setFont(v)end,function()return X.FS.scale end)
section(pageSet,"🎮 ตั้งค่าเกม (แนววันพีซ)")
addSwitch(pageSet,"📹 ปิดหน้าจอสั่น",function()return CFG.noShake end,function(v)
CFG.noShake=v
saveCfg()
end)
addSwitch(pageSet,"🔢 ซ่อนตัวนับดาเมจ/คอมโบ",function()return CFG.hideDmg end,function(v)
CFG.hideDmg=v
saveCfg()
end)
addSwitch(pageSet,"🔇 ปิดเพลงพื้นหลัง",function()return CFG.muteMusic end,function(v)
CFG.muteMusic=v
saveCfg()
end)
addSwitch(pageSet,"💡 แสงสว่างเต็ม (มองชัดตลอด)",function()return CFG.fullbright end,function(v)
CFG.fullbright=v
saveCfg()
end)
addSwitch(pageSet,"👥 ซ่อนผู้เล่นคนอื่น (ลดแลค)",function()return CFG.hidePlayers end,function(v)
CFG.hidePlayers=v
saveCfg()
end)
addSwitch(pageSet,"🥋 ออโต้ Buso (ฮาคิ)",function()return CFG.autoBuso end,function(v)
CFG.autoBuso=v
saveCfg()
end)
addSwitch(pageSet,"🎟️ ออโต้ใส่โค้ดตอนเปิดสคริปต์",function()return CFG.autoCodes==true end,function(v)
CFG.autoCodes=v and true or false
saveCfg()
end)
addInfo(pageSet,function()return X.codes.status end,34)
addButtons(pageSet,{
{"🎟️ ใส่โค้ดทั้งหมดตอนนี้",function()X.run("codes",X.codesRun)end,C.accent},
})
section(pageSet,"🚀 ประสิทธิภาพ")
addSwitch(pageSet,"🚀 โหมดลื่น",function()return X.perf.on end,X.perfSet)
addInfo(pageSet,function()return "สถานะ: " .. X.perfStatus end,34)
addNumber(pageSet,"🎞️ จำกัด FPS (0 = ปกติ)",function()return CFG.fpsCap end,function(v)
CFG.fpsCap=v
X.applyFps(v)
end,0,240,5)
section(pageSet,"🎵 เล่นเพลงจากไอดี")
X.music={sound=nil,status="หยุดอยู่",name="",shuffle=false,fails=0,sel="",token=0}
X.MUSIC_MAX=10
X.musicLabel=function(id)
local n=CFG.musicNames[id]
return(n and n ~="")and(n .. "  (" .. id .. ")")or id
end
X.musicAdd=function(id,name)
CFG.musicDead[id]=nil
if name and name ~="" then CFG.musicNames[id]=name end
for _,v in ipairs(CFG.musicList)do
if v==id then saveCfg()return true end
end
if #CFG.musicList >=X.MUSIC_MAX then
log("เซฟเพลงได้สูงสุด " .. X.MUSIC_MAX .. " เพลง (เต็มแล้ว) -> ลบเพลงเก่าออกก่อนถึงจะเซฟเพลงใหม่ได้")
return false
end
CFG.musicList[#CFG.musicList + 1]=id
saveCfg()
log("เซฟเพลงแล้ว (" .. #CFG.musicList .. "/" .. X.MUSIC_MAX .. ")")
return true
end
X.MUSIC_SEEDS={
{"101665290190164","ถ้าฉันรักแล้วเธออย่าเลว (แดนซ์)"},
{"109317279967858","Katha F16 (แดนซ์)"},
{"130108845095374","มวยปีใบใบ้ x ท่าห้ามฟ้าห้ามดิน (แดนซ์)"},
{"135909717667883","แดนซ์ของแทร่"},
{"108185895658329","แดนส์ เสียงไอโฟน"},
{"77149919429733","แดนซ์โยกจัด"},
{"70508023711178","Vannn2 (แดนซ์)"},
}
X.musicStop=function()
local m=X.music
m.token=(m.token or 0)+ 1
if m.sound then
pcall(function()m.sound:Stop()end)
pcall(function()m.sound:Destroy()end)
m.sound=nil
end
m.status="หยุดอยู่"
end
X.musicNext=function()
local m=X.music
local list=CFG.musicList
if #list < 1 then return end
local pick=list[math.random(1,#list)]
if #list > 1 then
local tries=0
while pick==CFG.musicId and tries < 10 do
pick=list[math.random(1,#list)]
tries=tries + 1
end
end
X.musicPlay(pick)
end
X.musicParseId=function(raw)
local best=""
for run in string.gmatch(tostring(raw or ""),"%d+")do
if #run > #best then best=run end
end
return best
end
X.musicParseIds=function(raw)
local out,seen={},{}
for run in string.gmatch(tostring(raw or ""),"%d+")do
if #run >=5 and not seen[run]then
seen[run]=true
out[#out + 1]=run
end
end
return out
end
X.musicQueueNext=function()
local m=X.music
local q=m.queue
if not q then return end
m.qi=(m.qi or 1)+ 1
if m.qi > #q then
if CFG.musicLoop then
m.qi=1
else
m.queue=nil
m.status="เล่นครบทุกเพลงแล้ว"
return
end
end
X.musicPlay(q[m.qi],true)
end
X.musicFetch=function(id)
local req=(syn and syn.request)or request or http_request or(http and http.request)
if not(req and writefile and getcustomasset)then return nil,"ตัวรันไม่รองรับดาวน์โหลดไฟล์" end
local file="JP_music_" .. id .. ".mp3"
if isfile and isfile(file)then
local okC,cached=pcall(getcustomasset,file)
if okC and cached then return cached end
end
local why
local function get(url)
local okR,res=pcall(req,{Url=url,Method="GET"})
if not okR or not res then why="ส่งคำขอไม่ได้" return nil end
if tonumber(res.StatusCode)~=200 then why="HTTP " .. tostring(res.StatusCode)return nil end
if type(res.Body)~="string" then why="ไม่มีข้อมูล" return nil end
return res.Body
end
local function loc(txt)
local okJ,j=pcall(function()return game:GetService("HttpService"):JSONDecode(txt or "")end)
return okJ and j and j.locations and j.locations[1] and j.locations[1].location or nil
end
local body=get("https://assetdelivery.roblox.com/v1/asset/?id=" .. id)
if body and string.sub(body,1,1)=="{" then
local u=loc(body)
body=u and get(u)or nil
end
if not body or #body < 1000 then
local u=loc(get("https://assetdelivery.roblox.com/v2/assetId/" .. id))
body=u and get(u)or nil
end
if not body or #body < 1000 then return nil,why or "ไฟล์ว่าง" end
if not pcall(writefile,file,body)then return nil,"เขียนไฟล์ไม่ได้" end
local okA,asset=pcall(getcustomasset,file)
if okA and asset then return asset end
return nil,"เปิดไฟล์ไม่ได้"
end
X.seed={status="ยังไม่ได้ตรวจ",busy=false,done=0,total=0}
X.musicHttp=function(opts,limit)
local req=(syn and syn.request)or request or http_request or(http and http.request)
if not req then return nil,"ตัวรันไม่รองรับ request" end
local res,finished
task.spawn(function()
local okR,r=pcall(req,opts)
if okR then res=r end
finished=true
end)
local t0=os.clock()
while not finished and os.clock()- t0 <(limit or 8)do task.wait(0.1)end
if not finished then return nil,"หมดเวลารอเซิร์ฟเวอร์" end
if type(res)~="table" then return nil,"ส่งคำขอไม่ได้" end
return res
end
X.musicVerify=function(id)
local canDl=(getcustomasset and writefile)and true or false
local note
local res,herr=X.musicHttp({Url="https://assetdelivery.roblox.com/v2/assetId/" .. id,Method="GET"},8)
if res then
local code=tonumber(res.StatusCode or res.Status or res.Code)
local body=type(res.Body)=="string" and res.Body or ""
if code==200 and string.find(body,"location",1,true)then
if canDl then return "ok","สาธารณะ ดาวน์โหลดเล่นได้" end
note="ตัวรันไม่รองรับดาวน์โหลดไฟล์"
elseif code==404 then
return "bad","ไม่พบไอดีนี้ (404)"
elseif code==403 or code==401 then
note="โหลดตรงไม่ได้ (HTTP " .. code .. " เพลงอาจเป็นส่วนตัว)"
else
note="เช็กผ่านเน็ตไม่ได้ (HTTP " .. tostring(code)..")"
end
else
note=herr
end
local snd=Instance.new("Sound")
snd.Name="JP_MusicCheck"
snd.Volume=0
snd.Looped=false
snd.Parent=game:GetService("SoundService")
snd.SoundId="rbxassetid://" .. id
local fetch
task.spawn(function()
pcall(function()
game:GetService("ContentProvider"):PreloadAsync({snd},function(_,st)fetch=st end)
end)
if fetch==nil then fetch=false end
end)
pcall(function()snd:Play()end)
local function isLoaded()
local okL,v=pcall(function()return snd.IsLoaded and snd.TimeLength > 0 end)
return okL and v==true
end
local function isFailed()
return fetch==Enum.AssetFetchStatus.Failure or fetch==Enum.AssetFetchStatus.TimedOut
end
local t0=os.clock()
while JP.Alive and not isLoaded()and not isFailed()and os.clock()- t0 < 8 do task.wait(0.1)end
local loaded,failed=isLoaded(),isFailed()
pcall(function()snd:Stop()end)
pcall(function()snd:Destroy()end)
if loaded then return "ok","เกมโหลดตรงได้" end
if failed then
return "bad","เกมนี้โหลดเพลงนี้ไม่ได้ (เพลงส่วนตัว/ไม่อนุญาตให้เกมนี้)" ..(note and(" | " .. note)or "")
end
return "maybe","ตรวจไม่ทัน 8 วิ (เน็ตช้า?) ลองกดเล่นดู" ..(note and(" | " .. note)or "")
end
X.musicSeedToast=function(text,color)
pcall(function()
if JP.Toast then JP.Toast(text,color)end
end)
end
X.musicDrop=function(id,why)
CFG.musicDead[id]=true
local removed=false
for i=#CFG.musicList,1,-1 do
if CFG.musicList[i]==id then
table.remove(CFG.musicList,i)
removed=true
end
end
CFG.musicNames[id]=nil
if X.music.sel==id then X.music.sel="" end
saveCfg()
if removed then
log("🗑 ทิ้งเพลง " .. id .. " ออกจากรายการเซฟ: " .. tostring(why))
JP.refreshUI()
end
return removed
end
X.musicPurge=function()
local sd=X.seed
if sd.busy then
log("กำลังตรวจเพลงอยู่ รอสักครู่ (" .. sd.done .. "/" .. sd.total .. ")")
return
end
local ids={}
for _,v in ipairs(CFG.musicList)do ids[#ids + 1]=v end
if #ids==0 then
sd.status="ไม่มีเพลงในรายการเซฟให้ตรวจ"
log("🧹 " .. sd.status)
JP.refreshUI()
return
end
sd.busy=true
sd.done,sd.total=0,#ids
sd.status="เริ่มตรวจเพลงที่เซฟไว้..."
task.spawn(function()
local okRun,runErr=pcall(function()
local r={ok=0,maybe=0,drop=0}
log("🧹 ตรวจเพลงที่เซฟไว้ทั้งหมด " .. #ids .. " เพลง แล้วทิ้งอันที่เล่นไม่ได้...")
X.musicSeedToast("🧹 กำลังตรวจเพลงที่เซฟไว้...",C.accent)
JP.refreshUI()
for i,id in ipairs(ids)do
if not JP.Alive then break end
local label=X.musicLabel(id)
sd.done=i
sd.status=string.format("กำลังตรวจ %d/%d: %s",i,sd.total,label)
JP.refreshUI()
local verdict,why=X.musicVerify(id)
if verdict=="bad" then
r.drop=r.drop + 1
X.musicDrop(id,tostring(why))
elseif verdict=="ok" then
r.ok=r.ok + 1
local n=CFG.musicNames[id]
if n then
n=string.gsub(n," %(ยังไม่ตรวจ%)","")
n=string.gsub(n," %(ยังไม่ยืนยัน%)","")
CFG.musicNames[id]=n
end
log("✅ ใช้ได้: " .. label)
else
r.maybe=r.maybe + 1
log("⚠️ ตรวจไม่ชัด เก็บไว้ก่อน: " .. label .. " — " .. tostring(why))
end
JP.refreshUI()
task.wait(0.3)
end
local summary=string.format("ตรวจ %d เพลง: ใช้ได้ %d | ทิ้ง %d | ตรวจไม่ชัด (เก็บไว้) %d — เหลือในรายการ %d/%d",sd.done,r.ok,r.drop,r.maybe,#CFG.musicList,X.MUSIC_MAX)
sd.status=summary
log("🧹 สรุป: " .. summary)
X.musicSeedToast((r.drop > 0 and "🗑 ทิ้งเพลงที่เล่นไม่ได้ " .. r.drop .. " เพลง")or "✅ ไม่มีเพลงที่ต้องทิ้ง",r.drop > 0 and C.accent or C.good)
saveCfg()
end)
if not okRun then
X.err("musicPurge",runErr)
sd.status="ตรวจผิดพลาด (ดูหน้าบันทึก)"
end
sd.busy=false
JP.refreshUI()
end)
end
X.musicSeedRun=function(manual)
local sd=X.seed
if sd.busy then
if manual then log("กำลังตรวจเพลงอยู่ รอสักครู่ (" .. sd.done .. "/" .. sd.total .. ")")end
return
end
sd.busy=true
sd.done,sd.total=0,#X.MUSIC_SEEDS
sd.status="เริ่มตรวจ..."
task.spawn(function()
local okRun,runErr=pcall(function()
local want=5
local have={}
for _,v in ipairs(CFG.musicList)do have[v]=true end
local r={added=0,have=0,maybe=0,bad=0,full=false}
log("🔍 ตรวจเพลงแดนซ์ไทย " .. sd.total .. " เพลง (ทดสอบทีละเพลง ไม่โหลดไฟล์เต็ม ไม่แล็ค)...")
X.musicSeedToast("🔍 กำลังตรวจเพลงแดนซ์ไทย...",C.accent)
JP.refreshUI()
for i,it in ipairs(X.MUSIC_SEEDS)do
if r.added + r.have >=want or r.full or not JP.Alive then break end
local id,name=it[1],it[2]
sd.done=i
sd.status=string.format("กำลังตรวจ %d/%d: %s",i,sd.total,name)
JP.refreshUI()
local verdict,why
if CFG.musicDead[id]then
verdict,why="dead","เคยตรวจแล้วเล่นไม่ได้ ข้าม"
else
verdict,why=X.musicVerify(id)
end
if verdict=="dead" then
r.bad=r.bad + 1
log("⏭ " .. name .. " (" .. id .. ") — " .. why)
elseif verdict=="bad" then
r.bad=r.bad + 1
X.musicDrop(id,tostring(why))
log("❌ " .. name .. " (" .. id .. ") — " .. tostring(why))
elseif have[id]then
r.have=r.have + 1
log("✅ " .. name .. " (" .. id .. ") อยู่ในรายการเซฟแล้ว")
else
local okAdd=X.musicAdd(id,name ..(verdict=="maybe" and " (ยังไม่ยืนยัน)" or ""))
if okAdd then
have[id]=true
r.added=r.added + 1
if verdict=="maybe" then r.maybe=r.maybe + 1 end
log((verdict=="ok" and "✅" or "⚠️").. " เพิ่มเข้ารายการเซฟ: " .. name .. " (" .. id .. ") — " .. tostring(why))
else
CFG.musicNames[id]=nil
r.full=true
log("⚠️ " .. name .. " (" .. id .. ") ผ่านการตรวจ แต่รายการเซฟเต็ม เพิ่มไม่ได้")
end
end
JP.refreshUI()
task.wait(0.3)
end
local saved=#CFG.musicList
local summary
if r.full then
summary=string.format("รายการเซฟเต็ม (%d/%d) เพิ่มเพลงใหม่ไม่ได้ — กด 🗑 ลบเพลงเก่าก่อน แล้วกดตรวจใหม่",saved,X.MUSIC_MAX)
X.musicSeedToast("⚠️ รายการเซฟเต็ม ลบเพลงเก่าก่อน",C.bad)
elseif r.added + r.have==0 then
summary=string.format("ไม่มีเพลงผ่านการตรวจ (ตรวจ %d เพลง ❌ %d) ดูเหตุผลในหน้าบันทึก — เพลงที่เล่นไม่ได้ถูกทิ้งแล้ว ถ้ามีไอดีที่เล่นได้ให้วางในช่องไอดีเพลงแล้วกดเล่น (เซฟให้เอง)",sd.done,r.bad)
X.musicSeedToast("ไม่มีเพลงผ่านการตรวจ ดูหน้าบันทึก",C.bad)
else
summary=string.format("ผ่าน %d เพลง (เพิ่มใหม่ %d%s) — เซฟไว้ %d/%d",r.added + r.have,r.added,r.maybe > 0 and(" ยังไม่ยืนยัน " .. r.maybe)or "",saved,X.MUSIC_MAX)
X.musicSeedToast("✅ " .. summary,C.good)
end
sd.status=summary
log("🔍 สรุป: " .. summary)
CFG.musicSeedVer=3
saveCfg()
end)
if not okRun then
X.err("musicSeed",runErr)
sd.status="ตรวจผิดพลาด (ดูหน้าบันทึก)"
end
sd.busy=false
JP.refreshUI()
end)
end
X.musicSeedForce=function()
local added,had,dead=0,0,0
local full=false
for _,it in ipairs(X.MUSIC_SEEDS)do
local id,name=it[1],it[2]
local exists=false
for _,v in ipairs(CFG.musicList)do
if v==id then exists=true end
end
if CFG.musicDead[id]then
dead=dead + 1
elseif exists then
had=had + 1
elseif X.musicAdd(id,name .. " (ยังไม่ตรวจ)")then
added=added + 1
else
CFG.musicNames[id]=nil
full=true
break
end
end
local msg=string.format("เพิ่มเพลงแดนซ์ไทยเข้ารายการแล้ว %d เพลง (มีอยู่แล้ว %d, ข้ามเพลงที่เล่นไม่ได้ %d) — เซฟไว้ %d/%d%s",added,had,dead,#CFG.musicList,X.MUSIC_MAX,full and " | รายการเต็ม เพิ่มได้ไม่ครบ" or "")
X.seed.status=msg
log(msg)
X.musicSeedToast(full and "⚠️ รายการเต็ม เพิ่มได้ไม่ครบ" or("✅ เพิ่มเข้ารายการ " .. added .. " เพลง"),full and C.bad or C.good)
JP.refreshUI()
end
if(tonumber(CFG.musicSeedVer)or 0)< 3 then
local drop={["107584199399611"]=true,["113377635288296"]=true,["123534069879185"]=true,["4933585844"]=true,["6957449775"]=true}
for i=#CFG.musicList,1,-1 do
local v=CFG.musicList[i]
if drop[v]then
table.remove(CFG.musicList,i)
CFG.musicNames[v]=nil
end
end
if drop[CFG.musicId]then CFG.musicId=""end
saveCfg()
task.delay(4,function()
if JP.Alive then X.musicSeedRun(false)end
end)
end
X.musicPlay=function(raw,fromQueue)
local m=X.music
local id=X.musicParseId(raw)
if not fromQueue then m.queue=nil end
if id=="" then
log("ใส่ตัวเลขไอดีเพลงก่อน")
return
end
CFG.musicId=id
if X.musicBox and not fromQueue then X.musicBox.Text=id end
saveCfg()
X.musicStop()
local my=m.token
local snd=Instance.new("Sound")
snd.Name="JP_Music"
snd.Volume=math.clamp(tonumber(CFG.musicVol)or 0.6,0,10)
snd.Looped=(CFG.musicLoop and not m.shuffle and not m.queue)and true or false
snd.Parent=game:GetService("SoundService")
m.sound=snd
m.name=""
m.status="กำลังโหลดเพลง " .. id .. "..."
task.spawn(function()
pcall(function()
local info=game:GetService("MarketplaceService"):GetProductInfo(tonumber(id))
if info and info.Name and m.token==my then m.name=info.Name end
end)
end)
task.spawn(function()
local loaded=false
local reasons={}
local conn
pcall(function()
conn=game:GetService("LogService").MessageOut:Connect(function(msg)
if #reasons < 3 and string.find(msg,id,1,true)and(string.find(msg,"ail",1,true)or string.find(msg,"trust",1,true)or string.find(msg,"orbid",1,true)or string.find(msg,"403",1,true))then
reasons[#reasons + 1]=string.sub(msg,1,160)
end
end)
end)
local extra
local sources={
function()return "rbxassetid://" .. id end,
function()return "https://www.roblox.com/asset/?id=" .. id end,
function()
m.status="กำลังดาวน์โหลดเพลง " .. id .. "..."
local a,why=X.musicFetch(id)
extra=why
return a
end,
}
for idx,getSrc in ipairs(sources)do
if m.token ~=my or not JP.Alive then break end
local okS,src=pcall(getSrc)
if okS and src then
pcall(function()snd:Stop()end)
snd.SoundId=src
m.status="กำลังโหลดเพลง " .. id .. " (วิธีที่ " .. idx .. ")..."
local fetch
task.spawn(function()
pcall(function()
game:GetService("ContentProvider"):PreloadAsync({snd},function(_,st)fetch=st end)
end)
if fetch==nil then fetch=false end
end)
pcall(function()snd:Play()end)
local t0=os.clock()
local lim=(idx==3)and 12 or 8
while m.token==my and JP.Alive and not snd.IsLoaded and os.clock()- t0 < lim do
if fetch==Enum.AssetFetchStatus.Failure or fetch==Enum.AssetFetchStatus.TimedOut then break end
task.wait(0.1)
end
if m.token ~=my then break end
if snd.IsLoaded and snd.TimeLength > 0 then
loaded=true
break
end
end
end
if conn then pcall(function()conn:Disconnect()end)end
if m.token ~=my then return end
if loaded then
m.status=m.shuffle and "กำลังเล่น (โหมดสุ่ม)" or(m.queue and string.format("กำลังเล่น (คิว %d/%d)",m.qi or 1,#m.queue)or "กำลังเล่น")
m.fails=0
m.qfails=0
log("เล่นเพลง " .. id ..(m.name ~="" and(" (" .. m.name .. ")")or ""))
X.musicAdd(id,m.name)
snd.Ended:Connect(function()
if m.token ~=my or not JP.Alive then return end
if m.shuffle then
X.musicNext()
elseif m.queue then
X.musicQueueNext()
end
end)
else
local why="ไอดีผิดหรือเพลงนี้ไม่อนุญาตให้เกมนี้เล่น"
local first=reasons[1]
if first and(string.find(first,"trust",1,true)or string.find(first,"orbid",1,true)or string.find(first,"403",1,true))then
why="เพลงนี้ถูกจำกัดสิทธิ์ เกมนี้เล่นไม่ได้"
end
m.status="เล่นไม่ได้: " .. why
log("เล่นเพลง " .. id .. " ไม่ได้: " .. why)
if first then log("สาเหตุจากระบบ: " .. first)end
if extra then log("ดาวน์โหลดเอง: " .. tostring(extra))end
do
local blob=string.lower(tostring(first or "").. " " .. tostring(extra or ""))
if string.find(blob,"403",1,true)or string.find(blob,"401",1,true)or string.find(blob,"404",1,true)or string.find(blob,"trust",1,true)or string.find(blob,"orbid",1,true)then
if X.musicDrop(id,"เล่นไม่ได้ (" .. string.sub(why,1,60).. ")")then
m.fails=math.max(0,(m.fails or 0)- 1)
end
end
end
if m.queue and not m.shuffle then
m.qfails=(m.qfails or 0)+ 1
if m.qfails >=#m.queue then
m.queue=nil
log("เพลงในคิวเล่นไม่ได้ทั้งหมด")
else
task.delay(1,function()
if m.token==my and m.queue then X.musicQueueNext()end
end)
end
end
if m.shuffle then
m.fails=m.fails + 1
if m.fails < #CFG.musicList then
task.delay(1,function()
if m.token==my and m.shuffle then X.musicNext()end
end)
else
m.shuffle=false
log("สุ่มเพลงต่อไม่ได้: เพลงที่เซฟไว้เล่นไม่ได้ทั้งหมด")
end
end
end
end)
end
do
local r=row(pageSet,46)
lbl(r,"🆔 ไอดีเพลง",{Size=UDim2.new(0,110,1,0),Position=UDim2.new(0,12,0,0)})
local tb=new("TextBox",{
Size=UDim2.new(1,-134,0,32),Position=UDim2.new(0,122,0.5,-16),Text=CFG.musicId,PlaceholderText="ใส่ไอดีเพลง (ใส่หลายตัวได้)",
ClearTextOnFocus=false,Font=FONTB,TextSize=15,TextColor3=C.text,BackgroundColor3=C.bg,BorderSizePixel=0,
},r)
corner(tb,8)
stroke(tb,C.stroke,1).Transparency=0.4
tb.FocusLost:Connect(function()
local ids=X.musicParseIds(tb.Text)
local d=(#ids > 1)and table.concat(ids,", ")or X.musicParseId(tb.Text)
tb.Text=d
CFG.musicId=d
saveCfg()
end)
X.musicBox=tb
end
addButtons(pageSet,{
{"▶ เล่นเพลง",function()
local tb=X.musicBox
local txt=tb and tb.Text or CFG.musicId
local ids=X.musicParseIds(txt)
X.music.shuffle=false
if #ids > 1 then
X.music.queue=ids
X.music.qi=1
X.music.qfails=0
log("เล่นเพลงต่อเนื่อง " .. #ids .. " เพลง")
X.musicPlay(ids[1],true)
else
X.musicPlay(txt)
end
end,C.good},
{"⏹ หยุด",function()
X.music.shuffle=false
X.music.queue=nil
X.musicStop()
end},
})
addDropdown(pageSet,"💾 เพลงที่เซฟไว้",function()
local opts={}
for _,id in ipairs(CFG.musicList)do opts[#opts + 1]={label=X.musicLabel(id),value=id}end
if #opts==0 then opts[1]={label="(ยังไม่มีเพลงที่เซฟ — เล่นเพลงสำเร็จแล้วจะเซฟให้เอง)",value=""}end
return opts
end,function()
local v=X.music.sel
if v=="" then return(#CFG.musicList==0)and "(ยังไม่มีเพลง)" or "(เลือกเพลง)" end
return X.musicLabel(v)
end,function(v)
X.music.sel=v
if v ~="" then
CFG.musicId=v
if X.musicBox then X.musicBox.Text=v end
saveCfg()
end
end,function()return X.music.sel end)
addButtons(pageSet,{
{"▶ เล่นที่เลือก",function()
local v=X.music.sel
if v=="" then log("เลือกเพลงจากรายการก่อน")return end
X.music.shuffle=false
X.musicPlay(v)
end},
{"🗑 ลบที่เลือก",function()
local v=X.music.sel
if v=="" then log("เลือกเพลงจากรายการก่อน")return end
for i,id in ipairs(CFG.musicList)do
if id==v then table.remove(CFG.musicList,i)break end
end
CFG.musicNames[v]=nil
X.music.sel=""
saveCfg()
log("ลบเพลง " .. v .. " ออกจากรายการแล้ว (" .. #CFG.musicList .. "/" .. X.MUSIC_MAX .. ")")
JP.refreshUI()
end,C.bad},
})
addButtons(pageSet,{
{"🔀 สุ่มเพลง (เปิด/ปิด)",function()
local m=X.music
if m.shuffle then
m.shuffle=false
if m.sound then m.sound.Looped=CFG.musicLoop and true or false end
m.status=m.sound and "กำลังเล่น" or "หยุดอยู่"
log("ปิดโหมดสุ่มเพลง")
return
end
if #CFG.musicList <=2 then
log("ต้องเซฟเพลงไว้มากกว่า 2 เพลงถึงจะสุ่มได้ (ตอนนี้ " .. #CFG.musicList .. " เพลง)")
return
end
m.shuffle=true
m.fails=0
log("เปิดโหมดสุ่มเพลงจากที่เซฟไว้ " .. #CFG.musicList .. " เพลง")
X.musicNext()
end,C.accent},
{"⏭ เพลงถัดไป (สุ่ม)",function()
if #CFG.musicList <=2 then
log("ต้องเซฟเพลงไว้มากกว่า 2 เพลงถึงจะสุ่มได้ (ตอนนี้ " .. #CFG.musicList .. " เพลง)")
return
end
X.musicNext()
end},
})
addButtons(pageSet,{
{"🔍 ตรวจ/เติมเพลงแดนซ์ไทย",function()X.musicSeedRun(true)end,C.accent},
})
addButtons(pageSet,{
{"🧹 ทิ้งเพลงที่เล่นไม่ได้ทั้งหมด",function()X.musicPurge()end,C.bad},
})
addButtons(pageSet,{
{"➕ เพิ่มเพลงแดนซ์ไทยเข้ารายการ (ไม่ตรวจ)",function()X.musicSeedForce()end},
})
addInfo(pageSet,function()return "🔍 ผลตรวจเพลง: " .. tostring(X.seed.status)end,46)
addNumber(pageSet,"🔊 ระดับเสียง (0-5)",function()return CFG.musicVol end,function(v)
CFG.musicVol=v
if X.music.sound then X.music.sound.Volume=v end
end,0,5,0.1)
addSwitch(pageSet,"🔁 เล่นวนซ้ำเพลงเดียว",function()return CFG.musicLoop end,function(v)
CFG.musicLoop=v
saveCfg()
if X.music.sound and not X.music.shuffle then X.music.sound.Looped=v end
end)
addInfo(pageSet,function()
local m=X.music
local pos=""
if m.sound and m.sound.IsPlaying then
pos=string.format("  (%d/%d วิ)",math.floor(m.sound.TimePosition),math.floor(m.sound.TimeLength))
end
return "สถานะ: " .. m.status .. pos ..(m.name ~="" and("\n🎶 " .. m.name)or "")
.. "\nเซฟไว้ " .. #CFG.musicList .. "/" .. X.MUSIC_MAX .. " เพลง  |  โหมดสุ่ม: " ..(m.shuffle and "เปิด" or(#CFG.musicList > 2 and "ปิด" or "ต้องมี >2 เพลง"))
end,64)

section(pageSet,"🛡️ Anti-AFK")
addSwitch(pageSet,"🛡️ Anti-AFK (กันหลุดตอนไม่ขยับ)",function()return CFG.antiAfk end,function(v)
CFG.antiAfk=v
saveCfg()
end)
addInfo(pageSet,function()
return string.format("สถานะ: %s  |  ป้องกันแล้ว %d ครั้ง  |  ล่าสุด %s%s",CFG.antiAfk and "เปิดอยู่" or "ปิดอยู่",X.afk.count,X.afk.last,VirtualUser and "" or "\n(ตัวรันไม่รองรับ VirtualUser ใช้วิธีสำรอง)")
end,50)

section(pageSet,"🌐 กันเน็ตหลุด")
X.net={lag=0,lastLag="-",rejoins=0,status="ปกติ",ping=0}
do
local GuiService=game:GetService("GuiService")
local TeleportService=game:GetService("TeleportService")
local Stats=game:GetService("Stats")
X.rejoin=function(reason)
if X.rejoining or not CFG.autoRejoin or not JP.Alive then return end
X.rejoining=true
X.net.rejoins=X.net.rejoins + 1
log("หลุดจากเกม (" .. tostring(reason).. ") -> จะเข้าเกมใหม่อัตโนมัติ")
CFG.resumeAt=os.time()
CFG.resumeMode=S.farmTok and "farm" or(S.fishTok and "fish" or "")
saveCfg()
if CFG.resumeMode ~="" then
local code=((getgenv and getgenv())or _G).__JoodSrc
if code and queue_on_teleport then
local okq=pcall(queue_on_teleport,code)
log(okq and "ตั้งให้รันสคริปต์นี้ต่ออัตโนมัติหลังเข้าเกมใหม่แล้ว" or "queue_on_teleport ใช้ไม่ได้ -> ต้องรันสคริปต์เองหลังเข้าเกม")
else
log("ตัวรันไม่รองรับ queue_on_teleport หรือไม่มีซอร์ส -> ต้องรันสคริปต์เองหรือใช้ autoexec")
end
else
log("ไม่ได้เปิดฟาร์ม/ตกปลาไว้ -> จะไม่รันสคริปต์ต่อหลังเข้าเกมใหม่")
end
task.spawn(function()
local d=math.max(tonumber(CFG.rejoinDelay)or 4,1)
for i=d,1,-1 do
if not JP.Alive then return end
X.net.status=string.format("หลุดแล้ว! เข้าใหม่ใน %d วิ",i)
task.wait(1)
end
local jobId=game.JobId
if jobId=="" and CFG.rejoinMove==false then
log("ไม่มี JobId ของเซิร์ฟเวอร์นี้ -> เข้าใหม่ไม่ได้ (ห้ามย้ายเซิร์ฟ)")
X.rejoining=false
return
end
local i=0
while JP.Alive do
i=i + 1
X.net.status=string.format("กำลังเข้าเกมใหม่ (ครั้งที่ %d) — ถ้าเซิร์ฟเดิมปิดจะย้ายเซิร์ฟใหม่",i)
pcall(function()
if jobId=="" or(CFG.rejoinMove~=false and i > 1)then
TeleportService:Teleport(game.PlaceId,LP)
else
TeleportService:TeleportToPlaceInstance(game.PlaceId,jobId,LP)
end
end)
task.wait(8)
end
X.rejoining=false
end)
end
track(TeleportService.TeleportInitFailed:Connect(function(_,res,msg)
if X.rejoining then log("เข้าเกมใหม่ไม่สำเร็จ (" .. tostring(res).. ") -> ลองใหม่เรื่อยๆ")end
end))
track(GuiService.ErrorMessageChanged:Connect(function()
local ok,m=pcall(function()return GuiService:GetErrorMessage()end)
if ok and m and m ~="" then X.rejoin(m)end
end))
task.spawn(function()
local ok,ov=pcall(function()
return game:GetService("CoreGui"):WaitForChild("RobloxPromptGui",15):WaitForChild("promptOverlay",15)
end)
if not ok or not ov then return end
track(ov.ChildAdded:Connect(function(c)
if c.Name=="ErrorPrompt" then X.rejoin("ErrorPrompt")end
end))
for _,c in ipairs(ov:GetChildren())do
if c.Name=="ErrorPrompt" then X.rejoin("ErrorPrompt")end
end
end)
track(RunService.Heartbeat:Connect(function(dt)
if dt > 1.5 and dt < 30 then
X.net.lag=X.net.lag + 1
X.net.lastLag=string.format("%s (%.1f วิ)",os.date("%H:%M:%S"),dt)
end
end))
task.spawn(function()
while JP.Alive do
pcall(function()
X.net.ping=math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
end)
if not X.rejoining then
X.net.status=(X.net.ping > 800)and "เน็ตช้า" or "ปกติ"
end
task.wait(2)
end
end)
end
addSwitch(pageSet,"🌐 เข้าเกมใหม่อัตโนมัติเมื่อหลุด",function()return CFG.autoRejoin end,function(v)
CFG.autoRejoin=v
saveCfg()
end)
addSwitch(pageSet,"🔀 ย้ายเซิร์ฟใหม่ถ้ากลับเดิมไม่ได้",function()return CFG.rejoinMove~=false end,function(v)
CFG.rejoinMove=v and true or false
saveCfg()
end)
addNumber(pageSet,"⏱️ รอก่อนเข้าใหม่ (วินาที)",function()return CFG.rejoinDelay end,function(v)CFG.rejoinDelay=v saveCfg()end,1,30,1)
addInfo(pageSet,function()
return string.format("สถานะ: %s  |  ปิง %d ms\nกระตุก %d ครั้ง (ล่าสุด %s)  |  เข้าใหม่ %d ครั้ง",X.net.status,X.net.ping,X.net.lag,X.net.lastLag,X.net.rejoins)
end,50)
task.spawn(function()
while JP.Alive and not JP.Ready do task.wait(0.5)end
if not JP.Alive then return end
local at=tonumber(CFG.resumeAt)or 0
if at > 0 then
local mode=CFG.resumeMode
CFG.resumeAt=0
CFG.resumeMode=""
saveCfg()
if CFG.autoRejoin and os.time()- at < 900 and(mode=="farm" or mode=="fish")then
task.wait(4)
if JP.Alive then
log("เข้าเกมใหม่สำเร็จ -> เปิด" ..(mode=="farm" and "ออโต้ฟาร์ม" or "ออโต้ตกปลา").. "ต่อให้")
if mode=="farm" then setFarm(true)else setFish(true)end
end
end
end
end)

section(pageSet,"📱 ปุ่มลอย JP")
addSwitch(pageSet,"🖐️ ปุ่ม JP ลากเลื่อนได้",function()return CFG.jpMovable end,function(v)
CFG.jpMovable=v
saveCfg()
end)
addSwitch(pageSet,"🔢 แสดง FPS บนปุ่ม JP",function()return CFG.jpShowFps end,function(v)
CFG.jpShowFps=v
saveCfg()
end)
addButtons(pageSet,{
{"↩️ รีเซ็ตตำแหน่งปุ่ม JP",function()
if JP.ResetBtn then JP.ResetBtn()end
end},
})
section(pageSet,"⚔️ ปรับแต่งการฟาร์ม")
addNumber(pageSet,"📏 ระยะยืนห่างจากมอน (สตั๊ด)",function()return CFG.distance end,function(v)CFG.distance=v end,1,30,1)
addNumber(pageSet,"⬆️ ความสูงเหนือมอน (สตั๊ด)",function()return CFG.height end,function(v)CFG.height=v end,-10,30,1)
addNumber(pageSet,"⏳ รอมอนเกิดต่อเกาะ (วินาที)",function()return CFG.spawnWait end,function(v)CFG.spawnWait=v end,1,60,1)
addNumber(pageSet,"🏝️ อยู่เกาะเดิมนานสุด (วินาที)",function()return CFG.islandStay end,function(v)CFG.islandStay=v end,2,300,1)
section(pageSet,"🎣 ปรับแต่งการตกปลา")
addDropdown(pageSet,"⌨️ ปุ่มเข้าโหมดตกปลา (สำรอง)",function()
local opts={}
for _,k in ipairs({"E","F","G","Q","R","T","Y","Return"})do opts[#opts + 1]={label=k,value=k}end
return opts
end,function()return CFG.enterKey end,function(v)CFG.enterKey=v end,function()return CFG.enterKey end)
addNumber(pageSet,"🖱️ ความถี่คลิกตอนปลากิน (วินาที)",function()return CFG.biteInterval end,function(v)CFG.biteInterval=v end,0.03,1,0.01)
X.tpTo=function(isl)
stopFarm()
stopFish()
X.stopBoss()
log("เทเลพอร์ตไป " .. (X.THAI[isl.name]or isl.name).. " (" .. isl.name .. ")")
warpToIsland(isl)
end
section(pageTp,"🌀 เทเลพอร์ตไปทุกเกาะ")
do
local defs={}
for i,isl in ipairs(ISLANDS)do
defs[#defs + 1]={X.islLabel(isl),function()X.tpTo(isl)end}
if #defs==2 or i==#ISLANDS then
addButtons(pageTp,defs)
defs={}
end
end
end
section(pageLog,"📜 บันทึกการทำงาน")
addInfo(pageLog,function()
return string.format("🐞 ข้อผิดพลาดที่พบ: %d",X.errCount)
end,58)
addButtons(pageLog,{
{"📋 คัดลอก log",function()
local fn=setclipboard or toclipboard
if fn then
local ok=pcall(fn,table.concat(X.lines,"\n"))
log(ok and "คัดลอก log ทั้งหมดไปคลิปบอร์ดแล้ว" or "คัดลอก log ไม่สำเร็จ")
else
log("ตัวรันนี้ไม่รองรับการคัดลอก (ใช้ไฟล์ " .. X.LOGFILE .. " แทน)")
end
end,C.accent},
{"🧹 ล้างบันทึก",function()
for i=#LOG,1,-1 do LOG[i]=nil end
for i=#X.lines,2,-1 do X.lines[i]=nil end
X.errCount=0
X.flush()
if JP.OnLog then JP.OnLog()end
end},
})
orderN=orderN + 1
local logLabel=lbl(pageLog,"",{
Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=orderN,TextSize=14,
TextColor3=C.sub,TextYAlignment=Enum.TextYAlignment.Top,
})
JP.OnLog=function()
logLabel.Text=(#LOG > 0)and table.concat(LOG,"\n")or "(ยังไม่มีบันทึก)"
task.defer(function()
pcall(function()pageLog.CanvasPosition=Vector2.new(0,math.max(0,pageLog.AbsoluteCanvasSize.Y))end)
end)
end
JP.OnLog()
local stPulse,stOn=nil,nil
refreshers[#refreshers + 1]=function()
local txt,col
if S.farmTok then txt,col="ฟาร์ม: " .. tostring(S.farmStatus),C.good
elseif S.fishTok then txt,col="ตกปลา: " .. tostring(S.fishStatus),C.good
elseif S.bossTok then txt,col="บอส: " .. tostring(S.bossStatus),C.good
elseif S.chestTok then txt,col="กล่อง: " .. tostring(S.chestStatus),C.good
elseif S.rodTok then txt,col="ซื้อเบ็ด: " .. tostring(S.rodStatus),C.good
elseif S.statTok then txt,col="สเตตัส: " .. tostring(S.statStatus),C.good
else txt,col="ไม่ได้ทำงาน",C.sub end
local last=LOG[#LOG]
if last then txt=txt .. "   •   " .. last end
statusLabel.Text=txt
local on=(col==C.good)
if on ~=stOn then
stOn=on
if JP.eqSet then JP.eqSet(on)end
tw(sdot,{BackgroundColor3=col},0.2)
if stPulse then
pcall(function()stPulse:Cancel()end)
stPulse=nil
sdot.BackgroundTransparency=0
end
if on then stPulse=loopTw(sdot,{BackgroundTransparency=0.75},0.6,true)end
end
end
showTab("farm")
local grip=new("TextButton",{
Name="Grip",Size=UDim2.new(0,30,0,30),Position=UDim2.new(1,-30,1,-30),BackgroundTransparency=1,
Text="",AutoButtonColor=false,ZIndex=20,
},main)
for a=0,2 do
for b=0,2 - a do
new("Frame",{
Size=UDim2.new(0,3,0,3),Position=UDim2.new(0,23 - 6 * a,0,23 - 6 * b),
BackgroundColor3=C.sub,BorderSizePixel=0,ZIndex=21,
},grip)
end
end
do
local resizing,rsStart,rsW,rsH=false,nil,0,0
track(grip.InputBegan:Connect(function(input)
if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
resizing,rsStart,rsW,rsH=true,input.Position,winW,winH
closePicker()
input.Changed:Connect(function()
if input.UserInputState==Enum.UserInputState.End then
resizing=false
CFG.uiW,CFG.uiH=math.floor(winW),math.floor(winH)
saveCfg()
end
end)
end
end))
track(UserInputService.InputChanged:Connect(function(input)
if resizing and(input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch)then
local d=(input.Position - rsStart)/ uiscale
local w,h=viewport()
local a=main.AbsolutePosition
local maxW=math.max(MIN_W,(w - a.X - 4)/ uiscale)
local maxH=math.max(MIN_H,(h - a.Y - 4)/ uiscale)
winW=math.clamp(rsW + d.X,MIN_W,maxW)
winH=math.clamp(rsH + d.Y,MIN_H,maxH)
applySize()
end
end))
end
local function centerAnchor()
local p=main.Position
local h=minimized and 44 or winH
main.AnchorPoint=Vector2.new(0.5,0.5)
main.Position=UDim2.new(p.X.Scale,p.X.Offset + winW / 2,p.Y.Scale,p.Y.Offset + h / 2)
end
btnMin.MouseButton1Click:Connect(function()
minimized=not minimized
closePicker()
if minimized then
body.Visible=false
grip.Visible=false
tw(main,{Size=UDim2.new(0,winW,0,44)},0.22)
else
tw(main,{Size=UDim2.new(0,winW,0,winH)},0.3,Enum.EasingStyle.Back)
task.delay(0.06,function()
body.Visible=true
grip.Visible=true
end)
end
end)
btnClose.MouseButton1Click:Connect(function()
closePicker()
centerAnchor()
local sc=new("UIScale",{Scale=1},main)
tw(sc,{Scale=0.8},0.2,Enum.EasingStyle.Back,Enum.EasingDirection.In)
tw(mstroke,{Transparency=1},0.2)
task.delay(0.22,function()
if JP.Destroy then JP.Destroy()end
end)
end)
track(UserInputService.InputBegan:Connect(function(input,processed)
if not processed and input.KeyCode==Enum.KeyCode.RightControl and JP.Ready then
if JP.ToggleMain then JP.ToggleMain()end
end
end))
do
local FB_DEF=UDim2.new(1,-60,0.42,0)
local fb=new("TextButton",{
Name="JP_Toggle",Size=UDim2.new(0,46,0,46),Position=FB_DEF,Text="JP",
Font=FONTB,TextSize=17,TextColor3=WHITE,BackgroundColor3=C.accent,AutoButtonColor=false,ZIndex=100,
},gui)
corner(fb,23)
local fbStroke=stroke(fb,WHITE,3)
fb.Text=""
fb.BackgroundColor3=C.panel
local fgs=new("UIGradient",{Rotation=0},fbStroke)
themeReg(function()fgs.Color=ColorSequence.new(C.accent,C.accent2)end)
loopTw(fgs,{Rotation=360},3,false,Enum.EasingStyle.Linear)
local fbDot=new("Frame",{Size=UDim2.new(0,13,0,13),Position=UDim2.new(1,-11,0,-2),BackgroundColor3=C.good,BorderSizePixel=0,ZIndex=102,Visible=false},fb)
corner(fbDot,7)
stroke(fbDot,C.panel,2)
X.fbLbl=lbl(fb,"JP",{Size=UDim2.new(1,0,1,0),Font=FONTB,TextSize=17,TextXAlignment=Enum.TextXAlignment.Center,TextWrapped=false,ZIndex=101})
X.fps=0
X.frames=0
track(RunService.RenderStepped:Connect(function()X.frames=X.frames + 1 end))
X.run("fpsMeter",function()
while JP.Alive do
local t0,f0=os.clock(),X.frames
task.wait(0.5)
local dt=os.clock()- t0
if dt > 0 then X.fps=math.floor((X.frames - f0)/ dt + 0.5)end
local l=X.fbLbl
if l and l.Parent then
if CFG.jpShowFps then
l.RichText=true
l.Text=string.format('%d\n<font size="9">FPS</font>',X.fps)
l.TextColor3=(X.fps >=50 and C.good)or(X.fps >=30 and Color3.fromRGB(255,204,64))or Color3.fromRGB(255,90,90)
else
l.RichText=false
l.Text="JP"
l.TextColor3=C.text
end
end
end
end)
do
local ring=new("Frame",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,BorderSizePixel=0},fb)
corner(ring,23)
local rst=stroke(ring,C.accent,2)
themeReg(function()rst.Color=C.accent end)
local rsc=new("UIScale",{Scale=1},ring)
loopTw(rsc,{Scale=1.6},1.7,false,Enum.EasingStyle.Quad)
loopTw(rst,{Transparency=1},1.7,false,Enum.EasingStyle.Quad)
end
do
local wave=new("Frame",{Name="JP_Wave",Size=UDim2.new(0,44,0,22),AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,1,8),BackgroundColor3=C.panel,BorderSizePixel=0,Visible=false,ZIndex=101},fb)
corner(wave,11)
local wst=stroke(wave,C.accent,1.5)
local wsc=new("UIScale",{Scale=0},wave)
local bars={}
for i=1,5 do
local bf=new("Frame",{Size=UDim2.new(0,4,0,4),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,8 +(i - 1)* 7,0.5,0),BackgroundColor3=C.accent,BorderSizePixel=0,ZIndex=102},wave)
corner(bf,2)
bars[i]={f=bf,h=4}
end
themeReg(function()
wst.Color=C.accent
for i,b in ipairs(bars)do
b.f.BackgroundColor3=(i % 2==1)and C.accent or C.accent2
end
end)
X.run("musicWave",function()
local peak=120
local t=0
local shown=false
while JP.Alive do
local m=X.music
local snd=m and m.sound
local playing=false
if snd and snd.Parent then
local okP,pl=pcall(function()return snd.IsPlaying and snd.IsLoaded end)
playing=(okP and pl)and true or false
end
if playing ~=shown then
shown=playing
if playing then
wave.Visible=true
tw(wsc,{Scale=1},0.25,Enum.EasingStyle.Back)
else
tw(wsc,{Scale=0},0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.In)
task.delay(0.2,function()
if not shown then wave.Visible=false end
end)
end
end
if shown then
local okL,loud=pcall(function()return snd.PlaybackLoudness end)
loud=okL and tonumber(loud)or 0
peak=math.max(peak * 0.992,loud,80)
local lv=math.clamp(loud / peak,0,1)
t=t + 0.05
for i,b in ipairs(bars)do
local wob=0.55 + 0.45 * math.abs(math.sin(t *(2.6 + i * 1.1)+ i * 1.7))
local target=3 + 15 * math.clamp(lv * wob + 0.06,0,1)
b.h=b.h +(target - b.h)* 0.5
b.f.Size=UDim2.new(0,4,0,math.floor(b.h + 0.5))
end
end
task.wait(0.05)
end
end)
end
JP.Toast=function(text,color)
pcall(function()
local t=new("TextLabel",{
Size=UDim2.new(0,0,0,32),AutomaticSize=Enum.AutomaticSize.X,AnchorPoint=Vector2.new(0.5,0),
Position=UDim2.new(0.5,0,0,-40),BackgroundColor3=C.panel,Text=text,TextColor3=C.text,
Font=FONTB,TextSize=15,BorderSizePixel=0,ZIndex=120,
},gui)
pad(t,16,0,16,0)
corner(t,16)
stroke(t,color or C.accent,1.5)
tw(t,{Position=UDim2.new(0.5,0,0,46)},0.32,Enum.EasingStyle.Back)
task.delay(2.2,function()
tw(t,{Position=UDim2.new(0.5,0,0,-40)},0.25,Enum.EasingStyle.Quad,Enum.EasingDirection.In)
task.delay(0.3,function()pcall(function()t:Destroy()end)end)
end)
end)
end
fb.Visible=false
JP.FbObj=fb
JP.ShowFb=function()fb.Visible=true end
X.phoenixInit=function()
local PH={on=false,t=0,trail={},hist={},acc=0,heading=0}
X.phoenix=PH
local SZ=140
local vf=new("ViewportFrame",{
Name="JP_Phoenix",Size=UDim2.new(0,SZ,0,SZ),AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,BorderSizePixel=0,ZIndex=60,Visible=false,Active=false,
Ambient=Color3.new(1,1,1),LightColor=Color3.new(1,1,1),
},gui)
local cam=new("Camera",{FieldOfView=50},vf)
cam.CFrame=CFrame.lookAt(Vector3.new(0,14,0),Vector3.new(0,0,0),Vector3.new(0,0,-1))
vf.CurrentCamera=cam
local model=new("Model",{},vf)
local function bp(size,color,mat)
return new("Part",{
Size=size,Color=color,Material=mat or Enum.Material.Neon,Anchored=true,CanCollide=false,
CanQuery=false,CanTouch=false,CastShadow=false,
},model)
end
local colCore,colGlow,colTip=Color3.fromRGB(70,170,255),Color3.fromRGB(0,235,255),Color3.fromRGB(235,250,255)
local body=bp(Vector3.new(2.6,0.9,0.9),colCore)
local chest=bp(Vector3.new(1.2,1,1),colGlow)
local head=bp(Vector3.new(0.85,0.7,0.7),colTip)
local beak=bp(Vector3.new(0.6,0.25,0.25),colGlow)
local crest={}
for i=1,3 do crest[i]=bp(Vector3.new(0.9,0.12,0.14),colGlow)end
local wings={}
local WL={1.9,1.7,1.3}
local WC={1.5,1.15,0.8}
for side=-1,1,2 do
local w={side=side,seg={}}
for k=1,3 do w.seg[k]=bp(Vector3.new(WC[k],0.1,WL[k]),k==3 and colTip or(k==2 and colGlow or colCore))end
wings[#wings + 1]=w
end
local tails={}
for i=1,5 do tails[i]={{bp(Vector3.new(1.8,0.1,0.32),i%2==0 and colGlow or colCore),bp(Vector3.new(1.5,0.1,0.26),colTip)},(i - 3)* 0.22}end
local function recolor(core,glow,tip)
colCore,colGlow,colTip=core,glow,tip
body.Color=core
chest.Color=glow
head.Color=tip
beak.Color=glow
for _,c in ipairs(crest)do c.Color=glow end
for _,w in ipairs(wings)do
for k,p in ipairs(w.seg)do p.Color=(k==3)and tip or((k==2)and glow or core)end
end
for i,t in ipairs(tails)do
t[1][1].Color=(i % 2==0)and glow or core
t[1][2].Color=tip
end
for _,d in ipairs(PH.trail)do d.BackgroundColor3=glow end
end
local function pose(t)
local flap=math.sin(t * 9)* 0.85
local base=CFrame.new(0,0,0)
body.CFrame=base
chest.CFrame=base * CFrame.new(0.9,0.05,0)
head.CFrame=base * CFrame.new(1.7,0.05,0)
beak.CFrame=base * CFrame.new(2.25,0,0)
for i,c in ipairs(crest)do
c.CFrame=base * CFrame.new(1.55 - i * 0.28,0.25,0)* CFrame.Angles(0,0,0.5 + i * 0.12)
end
for _,w in ipairs(wings)do
local s=w.side
local cf=base * CFrame.new(0.5,0.1,s * 0.4)* CFrame.Angles(0,s * -0.5,0)* CFrame.Angles(s * -flap,0,0)
for k=1,3 do
w.seg[k].CFrame=cf * CFrame.new(-WC[k]* 0.25,0,s * WL[k]/ 2)
cf=cf * CFrame.new(0,0,s * WL[k])* CFrame.Angles(s * -flap * 0.55,s * -0.18,0)
end
end
local sway=math.sin(t * 4.5)* 0.12
for _,tl in ipairs(tails)do
local ang=tl[2]+ sway
local cf=base * CFrame.new(-1.2,0,0)* CFrame.Angles(0,ang,0)
tl[1][1].CFrame=cf * CFrame.new(-0.9,0,0)
cf=cf * CFrame.new(-1.8,0,0)* CFrame.Angles(0,ang * 0.8,0)
tl[1][2].CFrame=cf * CFrame.new(-0.75,0,0)
end
end
pose(0)
local NT=16
for i=1,NT do
local d=new("Frame",{
Size=UDim2.new(0,10,0,10),AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3=colGlow,
BorderSizePixel=0,ZIndex=59,Visible=false,Active=false,
},gui)
corner(d,8)
PH.trail[i]=d
end
PH.recolor=recolor
local function pathPoint(s,w,h,R)
local hw,hh=w / 2,h / 2
local ls=math.max(0,w - 2 * R)
local lv=math.max(0,h - 2 * R)
local la=math.pi * R / 2
local P=2 * ls + 2 * lv + 4 * la
s=s % P
if s < ls then return -hw + R + s,-hh,0 end
s=s - ls
if s < la then local a=-math.pi / 2 + s / R return hw - R + R * math.cos(a),-hh + R + R * math.sin(a),math.deg(a)+ 90 end
s=s - la
if s < lv then return hw,-hh + R + s,90 end
s=s - lv
if s < la then local a=s / R return hw - R + R * math.cos(a),hh - R + R * math.sin(a),math.deg(a)+ 90 end
s=s - la
if s < ls then return hw - R - s,hh,180 end
s=s - ls
if s < la then local a=math.pi / 2 + s / R return -hw + R + R * math.cos(a),hh - R + R * math.sin(a),math.deg(a)+ 90 end
s=s - la
if s < lv then return -hw,hh - R - s,270 end
s=s - lv
local a=math.pi + s / R
return -hw + R + R * math.cos(a),-hh + R + R * math.sin(a),math.deg(a)+ 90
end
local function angLerp(a,b,k)
local d=((b - a + 180)% 360)- 180
return a + d * k
end
local pathS=0
local function hideAll()
vf.Visible=false
for _,d in ipairs(PH.trail)do d.Visible=false end
end
PH.hide=hideAll
local function target()
local ok,res=pcall(function()
if main.Visible and JP.MainOpen then return main end
if fb.Visible then return fb end
return nil
end)
return ok and res or nil
end
PH.step=function(dt)
if not PH.on then if vf.Visible then hideAll()end return end
local tg=target()
if not tg then if vf.Visible then hideAll()end return end
dt=math.min(dt,0.1)
PH.t=PH.t + dt
local ap,as=tg.AbsolutePosition,tg.AbsoluteSize
local gx,gy=0,0
pcall(function()local go=gui.AbsolutePosition;gx,gy=go.X,go.Y end)
local cx,cy=ap.X - gx + as.X / 2,ap.Y - gy + as.Y / 2
local big=(tg==main)
local m=(big and 26 or 34)+ math.sin(PH.t * 1.3)* 6
local w,h=as.X + m * 2,as.Y + m * 2
local R=math.min(70,math.min(w,h)/ 2 - 2)
local P=2 * math.max(0,w - 2 * R)+ 2 * math.max(0,h - 2 * R)+ 2 * math.pi * R
pathS=(pathS + dt *(big and 300 or P / 7)/ P)% 1
local wantSz=big and SZ or 96
if vf.Size.X.Offset~=wantSz then vf.Size=UDim2.new(0,wantSz,0,wantSz)end
local px,py,hd=pathPoint(pathS * P,w,h,R)
PH.heading=angLerp(PH.heading,hd +(CFG.phoenixFlip==true and 180 or 0),math.min(1,dt * 14))
local x,y=cx - w / 2 + w / 2 + px,cy + py
vf.Position=UDim2.new(0,x,0,y)
vf.Rotation=PH.heading
if not vf.Visible then vf.Visible=true end
pose(PH.t)
PH.acc=PH.acc + dt
local hist=PH.hist
if PH.acc >= 0.028 then
PH.acc=0
table.insert(hist,1,{x,y})
if #hist > #PH.trail + 1 then table.remove(hist)end
end
local n=#PH.trail
for i=1,n do
local d,p=PH.trail[i],hist[i + 1]
if p then
local f=i / n
local s=math.floor(16 *(1 - f)+ 4)
d.Size=UDim2.new(0,s,0,s)
d.Position=UDim2.new(0,p[1],0,p[2])
d.BackgroundTransparency=0.25 + 0.7 * f
d.Visible=true
else
d.Visible=false
end
end
end
PH.refresh=function()
local th=THEMES[themeIdx]
local want=(CFG.phoenixOrbit~=false)and th and th[5]~=nil
PH.on=want and true or false
if want then
local p=th[5]
recolor(p[1],p[2],p[3])
else
hideAll()
end
end
themeReg(PH.refresh)
track(RunService.RenderStepped:Connect(function(dt)
local ok,e=pcall(PH.step,dt)
if not ok then PH.on=false;pcall(hideAll);X.err("phoenix",e)end
end))
JP.PhoenixGui=vf
end
X.phoenixInit()
local function fbClamp()
local w,h=viewport()
local a=fb.AbsolutePosition
local dx,dy=0,0
if a.X < 0 then dx=-a.X elseif a.X > w - 46 then dx=(w - 46)- a.X end
if a.Y < 0 then dy=-a.Y elseif a.Y > h - 46 then dy=(h - 46)- a.Y end
if dx ~=0 or dy ~=0 then
fb.Position=UDim2.new(fb.Position.X.Scale,fb.Position.X.Offset + dx,fb.Position.Y.Scale,fb.Position.Y.Offset + dy)
end
end
do
local jp=CFG.jpPos
if type(jp)=="table" and tonumber(jp.xs)and tonumber(jp.xo)and tonumber(jp.ys)and tonumber(jp.yo)then
fb.Position=UDim2.new(jp.xs,jp.xo,jp.ys,jp.yo)
task.delay(0.3,function()pcall(fbClamp)end)
end
end
local cnt=new("TextLabel",{
Name="JP_Count",Size=UDim2.new(0,200,0,30),AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,8),
BackgroundColor3=C.panel,BackgroundTransparency=0.15,Text="",TextColor3=C.text,Font=FONTB,TextSize=15,
Visible=false,ZIndex=90,BorderSizePixel=0,
},gui)
corner(cnt,8)
stroke(cnt,C.accent,1)
JP.ShowCount=function(t)
if t then
cnt.Text=t
cnt.Visible=true
else
cnt.Visible=false
end
end
JP.ResetBtn=function()
fb.Position=FB_DEF
CFG.jpPos=nil
saveCfg()
log("รีเซ็ตตำแหน่งปุ่ม JP แล้ว")
end
refreshers[#refreshers + 1]=function()
fbDot.Visible=(S.farmTok or S.fishTok or S.bossTok or S.storeTok or S.chestTok or S.statTok or S.rodTok)~=nil
end
local dragging,moved,startIn,startPos=false,false,nil,nil
track(fb.InputBegan:Connect(function(input)
if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
dragging,moved,startIn,startPos=true,false,input.Position,fb.Position
input.Changed:Connect(function()
if input.UserInputState==Enum.UserInputState.End then
dragging=false
if moved then
local p=fb.Position
CFG.jpPos={xs=p.X.Scale,xo=p.X.Offset,ys=p.Y.Scale,yo=p.Y.Offset}
saveCfg()
elseif JP.Ready then
if JP.ToggleMain then JP.ToggleMain()end
end
end
end)
end
end))
track(UserInputService.InputChanged:Connect(function(input)
if dragging and CFG.jpMovable and(input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch)then
local d=input.Position - startIn
if d.Magnitude > 8 then moved=true end
if moved then
fb.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset + d.X,startPos.Y.Scale,startPos.Y.Offset + d.Y)
fbClamp()
end
end
end))
end
X.anim={}
X.animEnsure=function()
local A=X.anim
if A.curtain and A.curtain.Parent then return A end
A.curtain=new("Frame",{Name="JP_Curtain",Size=UDim2.new(1,0,1,0),BackgroundColor3=Color3.fromRGB(14,16,26),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=1000,Active=false,Visible=false,ClipsDescendants=true},main)
corner(A.curtain,14)
A.sweep=new("Frame",{Name="JP_Sweep",Size=UDim2.new(0.35,0,1.4,0),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(-0.4,0,0.5,0),Rotation=18,BackgroundColor3=WHITE,BackgroundTransparency=0.7,BorderSizePixel=0,ZIndex=1002,Active=false,Visible=false},A.curtain)
new("UIGradient",{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.5,0),NumberSequenceKeypoint.new(1,1)})},A.sweep)
return A
end
X.animBurst=function(implode)
local fbo=JP.FbObj
if not fbo then return end
for i=1,2 do
local cx=fbo.Position.X.Offset + fbo.Size.X.Offset / 2
local cy=fbo.Position.Y.Offset + fbo.Size.Y.Offset / 2
local r=new("Frame",{Size=UDim2.new(0,implode and 260 or 40,0,implode and 260 or 40),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(fbo.Position.X.Scale,cx,fbo.Position.Y.Scale,cy),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=99},gui)
corner(r,200)
local st=new("UIStroke",{Thickness=3,Color=(i==1)and Color3.fromRGB(92,140,255)or Color3.fromRGB(170,110,255),Transparency=implode and 1 or 0},r)
local t=0.4 + i * 0.12
if implode then
tw(r,{Size=UDim2.new(0,40,0,40)},t,Enum.EasingStyle.Quad,Enum.EasingDirection.In)
tw(st,{Transparency=0},t * 0.6)
task.delay(t * 0.6,function()tw(st,{Transparency=1},t * 0.4)end)
else
tw(r,{Size=UDim2.new(0,300 + i * 80,0,300 + i * 80)},t,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
tw(st,{Transparency=1},t)
end
task.delay(t + 0.1,function()pcall(function()r:Destroy()end)end)
end
end
JP.ToggleMain=function()
if not JP.Ready or not JP.MainScale then return end
local sc=JP.MainScale
local A=X.animEnsure()
JP.MainOpen=not JP.MainOpen
JP.AnimTok=(JP.AnimTok or 0)+ 1
local my=JP.AnimTok
local function alive()return JP.AnimTok==my and JP.Alive end
A.sweep.Position=UDim2.new(-0.4,0,0.5,0)
if JP.MainOpen then
main.Visible=true
A.curtain.Visible=true
A.sweep.Visible=true
A.curtain.BackgroundTransparency=0
sc.Scale=0.3
body.Position=UDim2.new(0,0,0,80)
X.animBurst(false)
tw(sc,{Scale=1},0.55,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
tw(mstroke,{Thickness=4},0.2)
task.delay(0.2,function()if alive()then tw(mstroke,{Thickness=1.5},0.45)end end)
task.delay(0.08,function()
if not alive()then return end
tw(A.sweep,{Position=UDim2.new(1.4,0,0.5,0)},0.55,Enum.EasingStyle.Quad,Enum.EasingDirection.InOut)
tw(A.curtain,{BackgroundTransparency=1},0.55)
end)
task.delay(0.15,function()
if alive()then tw(body,{Position=UDim2.new(0,0,0,44)},0.5,Enum.EasingStyle.Quint)end
end)
task.delay(0.85,function()
if alive()then
A.curtain.Visible=false
A.sweep.Visible=false
main.Rotation=0
sc.Scale=1
end
end)
else
A.curtain.Visible=true
A.sweep.Visible=true
A.curtain.BackgroundTransparency=1
tw(A.curtain,{BackgroundTransparency=0},0.15)
tw(A.sweep,{Position=UDim2.new(1.4,0,0.5,0)},0.25,Enum.EasingStyle.Quad,Enum.EasingDirection.InOut)
tw(mstroke,{Thickness=4},0.12)
task.delay(0.1,function()
if not alive()then return end
tw(sc,{Scale=0.3},0.28,Enum.EasingStyle.Quad,Enum.EasingDirection.In)
X.animBurst(true)
end)
task.delay(0.4,function()
if alive()and not JP.MainOpen then
main.Visible=false
main.Rotation=0
sc.Scale=1
A.curtain.Visible=false
A.sweep.Visible=false
mstroke.Thickness=1.5
end
end)
end
end
JP.FinishLoad=function()
if JP.Ready then return end
JP.Ready=true
local p=main.Position
main.AnchorPoint=Vector2.new(0.5,0.5)
main.Position=UDim2.new(p.X.Scale,p.X.Offset + winW / 2,p.Y.Scale,p.Y.Offset + winH / 2)
local sc=new("UIScale",{Scale=0.5},main)
JP.MainScale=sc
JP.MainOpen=true
main.Visible=true
if JP.ShowFb then JP.ShowFb()end
tw(sc,{Scale=1},0.6,Enum.EasingStyle.Back)
body.Position=UDim2.new(0,0,0,72)
tw(body,{Position=UDim2.new(0,0,0,44)},0.5,Enum.EasingStyle.Quint)
local card=JP.LoadCard
if card then
tw(card,{GroupTransparency=1},0.45)
task.delay(0.5,function()
if JP.LoadGui then pcall(function()JP.LoadGui:Destroy()end)end
end)
end
task.delay(0.7,function()
pcall(function()
sc:Destroy()
main.AnchorPoint=Vector2.new(0,0)
main.Position=p
end)
end)
task.delay(0.8,function()
if JP.Toast then JP.Toast("พร้อมใช้งานแล้ว",C.good)end
end)
end
task.spawn(function()
local left=LOAD_SECS -(os.clock()- T_START)
if left > 0 then task.wait(left)end
if JP.Alive then JP.FinishLoad()end
end)
task.spawn(function()
while JP.Alive do
JP.refreshUI()
task.wait(0.4)
end
end)
JP.Destroy=function()
JP.Alive=false
S.farmTok,S.fishTok,S.target=nil,nil,nil
S.bossTok,S.storeTok,S.rodTok,S.chestTok,S.statTok=nil,nil,nil,nil,nil
S.oreTok,S.oreSellOneTok,X.forceTool=nil,nil,nil
for _,c in ipairs(JP.Conns)do pcall(function()c:Disconnect()end)end
S.gatherTok=nil
pcall(X.gatherRelease)
if JP.LoadGui then pcall(function()JP.LoadGui:Destroy()end)end
pcall(X.perfSet,false,true)
pcall(function()if X.musicStop then X.musicStop()end end)
if X.gsApply then
X.gs.off=true
pcall(X.gsApply)
end
if JP.Gui then pcall(function()JP.Gui:Destroy()end)end
end
if CFG.autoStore then X.setStore(true)end
if CFG.autoRod then X.setRod(true)end
if CFG.autoChest then X.setChest(true)end
if CFG.autoGather then X.setGather(true)end
if CFG.autoStats then X.setStats(true)end
if CFG.autoCodes then task.delay(3,function()X.run("codes",X.codesRun)end)end
if CFG.smooth then X.perfSet(true,true)end
JP.Scan=scanGroups
JP.Cfg=CFG
JP.refreshUI()
do
local okE,nm,ver=pcall(function()return identifyexecutor()end)
log("สร้างโดย DRAZ_RAGE")
log("ตัวรัน: " ..(okE and(tostring(nm).. " " .. tostring(ver or ""))or "ไม่ทราบชื่อ"))
local miss={}
for _,c in ipairs({{"writefile",writefile},{"fireproximityprompt",fireproximityprompt},{"setclipboard",setclipboard},{"VirtualInputManager",VIM}})do
if not c[2] then miss[#miss + 1]=c[1] end
end
if #miss > 0 then log("ตัวรันไม่รองรับ: " .. table.concat(miss,", ").. " (บางฟังก์ชันจะใช้วิธีสำรอง)")end
end
log("พร้อมใช้งาน — กดปุ่ม JP หรือ RightCtrl เพื่อซ่อน/แสดงเมนู ลากมุมขวาล่างเพื่อปรับขนาด")
end)
if not __ok then __jpErr("Jood script ERROR:\n" .. tostring(__err))end
