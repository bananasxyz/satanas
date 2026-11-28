local a={cache={}::any}do do local function b()













local c=game:GetService('UserInputService');
local d=game:GetService('TextService');
local e=game:GetService('CoreGui');
local f=game:GetService('Teams');
local g=game:GetService('Players');
local h=game:GetService('RunService')
local i=game:GetService('TweenService');
local j=game:GetService('Lighting');
local k=h.RenderStepped;
local l=g.LocalPlayer;
local m=l:GetMouse();

local n=protectgui or(syn and syn.protect_gui)or(function()end);

writefile(
"LoRes12OT-Regular.ttf",
game:HttpGet("https://github.com/sudoaptinstallopsec123/new/raw/refs/heads/main/LoRes12OT-Regular.ttf")
)

writefile(
"LoRes12OT-Regular.font",
cloneref(game:GetService("HttpService")):JSONEncode({
name="LoRes12OT-Regular",
faces={
{
name="Regular",
weight=400,
style="normal",
assetId=getcustomasset("LoRes12OT-Regular.ttf"),
},
{
name="Bold",
weight=700,
style="normal",
assetId=getcustomasset("LoRes12OT-Regular.ttf"),
},
},
})
)

writefile(
"Tahoma.ttf",
game:HttpGet("https://github.com/bananasxyz/satanas/raw/refs/heads/main/TahomaXP.ttf")
)

writefile(
"Tahoma.font",
cloneref(game:GetService("HttpService")):JSONEncode({
name="Tahoma",
faces={
{
name="Regular",
weight=400,
style="normal",
assetId=getcustomasset("Tahoma.ttf"),
},
},
})
)

local o=Font.new(getcustomasset("Tahoma.font"),Enum.FontWeight.Regular)
local p=o




local q=Instance.new('ScreenGui');
n(q);
q.ZIndexBehavior=Enum.ZIndexBehavior.Global;
q.Parent=e;

local r={};
local s={};

getgenv().Toggles=r;
getgenv().Options=s;

local t={
Registry={};
RegistryMap={};

HudRegistry={};

FontColor=Color3.fromRGB(255,255,255);
MainColor=Color3.fromRGB(28,28,28);
BackgroundColor=Color3.fromRGB(20,20,20);
AccentColor=Color3.fromRGB(0,85,255);
OutlineColor=Color3.fromRGB(50,50,50);
RiskColor=Color3.fromRGB(255,50,50),

Black=Color3.new(0,0,0);

Font=p,
FontFace=p,
FontSize=12,

OpenedFrames={};
DependencyBoxes={};

Signals={};
ScreenGui=q;

Toggled=false;
WireframeDrag=false;
UseBlur=false;
BlurSize=15;

KeybindMode='All';

NotifyConfig={
Alignment='Left';
BarSide='Left';
PositionX=0;
PositionY=40;
};
};

t.KeyPickerList={};

t.BlurEffect=Instance.new("BlurEffect")
t.BlurEffect.Name="LinoriaBlur"
t.BlurEffect.Size=0
t.BlurEffect.Enabled=false
pcall(function()t.BlurEffect.Parent=j end)

function t:UpdateBlur()
if t.UseBlur then
if t.Toggled then
t.BlurEffect.Enabled=true
i:Create(t.BlurEffect,TweenInfo.new(0.2,Enum.EasingStyle.Linear),{Size=t.BlurSize}):Play()
end
else
local u=i:Create(t.BlurEffect,TweenInfo.new(0.2,Enum.EasingStyle.Linear),{Size=0})
u:Play()

task.delay(0.2,function()
if not t.UseBlur then
t.BlurEffect.Enabled=false
end
end)
end
end

function t:SetFontSize(u)
t.FontSize=u
for v,w in pairs(q:GetDescendants())do
if w:IsA("TextLabel")or w:IsA("TextBox")or w:IsA("TextButton")then
local x=w:GetAttribute("FontSizeOffset")
if x then
w.TextSize=u+x
end
end
end
local v=e:FindFirstChild("LinoriaMobileUI")
if v then
for w,x in pairs(v:GetDescendants())do
if x:IsA("TextLabel")or x:IsA("TextBox")or x:IsA("TextButton")then
local y=x:GetAttribute("FontSizeOffset")
if y then
x.TextSize=u+y
end
end
end
end
end

local u=0
local v=0

table.insert(t.Signals,k:Connect(function(w)
u=u+w

if u>=(1/60)then
u=0

v=v+(1/400);
if v>1 then
v=0;
end;

t.CurrentRainbowHue=v;
t.CurrentRainbowColor=Color3.fromHSV(v,0.8,1);
end
end))

local function w()
local x=g:GetPlayers();
for y=1,#x do
x[y]=x[y].Name;
end;
table.sort(x,function(y,z)return y<z end);

return x
end;

local function x()
local y=f:GetTeams();
for z=1,#y do
y[z]=y[z].Name;
end;
table.sort(y,function(z,A)return z<A end);

return y
end;

function t:SafeCallback(y,...)
if(not y)then
return
end;
if not t.NotifyOnError then
return y(...)
end;

local z,A=pcall(y,...);
if not z then
local B,C=A:find(":%d+: ");
if not C then
return t:Notify(A)
end;
return t:Notify(A:sub(C+1),3)
end;
end;

function t:AttemptSave()
if t.SaveManager then
t.SaveManager:Save();
end;
end;

function t:Create(y,z)
local A=y;
if type(y)=='string'then
A=Instance.new(y);
end;
for B,C in next,z do
if B=='Font'and typeof(C)=='Font'then
A.FontFace=C;
else
A[B]=C;
end;
end;

if A:IsA("TextLabel")or A:IsA("TextBox")or A:IsA("TextButton")then
if z.TextSize then
A:SetAttribute("FontSizeOffset",z.TextSize-t.FontSize)
else
A:SetAttribute("FontSizeOffset",0)
end
end

return A
end;
function t:ApplyTextStroke(y)
y.TextStrokeTransparency=1;

t:Create('UIStroke',{
Color=Color3.new(0,0,0);
Thickness=1;
LineJoinMode=Enum.LineJoinMode.Miter;
Parent=y;
});
end;

function t:ApplyGlow(y)

end;

function t:CreateLabel(y,z)
local A=t:Create('TextLabel',{
BackgroundTransparency=1;
FontFace=t.FontFace;
TextColor3=t.FontColor;
TextSize=t.FontSize+2;
TextStrokeTransparency=0;
});
t:ApplyTextStroke(A);

t:AddToRegistry(A,{
TextColor3='FontColor';
},z);
return t:Create(A,y)
end;

function t:MakeDraggable(y,z,A)
y.Active=true;
y.InputBegan:Connect(function(B)
if B.UserInputType==Enum.UserInputType.MouseButton1 or B.UserInputType==Enum.UserInputType.Touch then
local C=y.Position
local D=B.Position

if(D.Y-y.AbsolutePosition.Y)>(z or 40)then
return
end

local E=true
local F=false
local G=nil
local H,I

H=c.InputChanged:Connect(function(J)
if J.UserInputType==Enum.UserInputType.MouseMovement or J==B then
local K=J.Position-D

if A and t.WireframeDrag then
if not F and K.Magnitude>2 then
F=true

G=t:Create("Frame",{
Size=y.Size,
Position=y.Position,
AnchorPoint=y.AnchorPoint,
BackgroundTransparency=1,
Active=false,
ZIndex=100000,
Parent=q
})

t:Create("UIStroke",{
Color=t.AccentColor,
Thickness=1,
ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
Parent=G
})
end

if F and G then
G.Position=UDim2.new(
C.X.Scale,C.X.Offset+K.X,
C.Y.Scale,C.Y.Offset+K.Y
)
end
else
y.Position=UDim2.new(
C.X.Scale,C.X.Offset+K.X,
C.Y.Scale,C.Y.Offset+K.Y
)
end
end
end)

I=c.InputEnded:Connect(function(J)
if J==B or J.UserInputType==Enum.UserInputType.Touch then
E=false
H:Disconnect()
I:Disconnect()

if A and t.WireframeDrag and F and G then
y.Position=G.Position

G:Destroy()
G=nil
end
end
end)
end
end)
end;

function t:MakeResizable(y,z,A)
z=z or Vector2.new(400,300)
A=A or Vector2.new(1400,1000)

local B=t:Create('TextButton',{
Name='ResizeGrip',
Text='',
AutoButtonColor=false,
BackgroundTransparency=1,
Size=UDim2.fromOffset(16,16),
Position=UDim2.new(1,-4,1,-4),
AnchorPoint=Vector2.new(1,1),
ZIndex=25,
Parent=y,
})

local C=t:CreateLabel({
BackgroundTransparency=1,
Size=UDim2.fromOffset(16,16),
Position=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(1,1),
Text='◢',
TextColor3=t.OutlineColor,
TextSize=t.FontSize+2,
ZIndex=26,
Parent=B,
})
t:AddToRegistry(C,{
TextColor3='OutlineColor',
})

B.InputBegan:Connect(function(D)
if D.UserInputType~=Enum.UserInputType.MouseButton1
and D.UserInputType~=Enum.UserInputType.Touch then
return
end

local E=y.Size
local F=D.Position
local G=false
local H=nil
local I,J

I=c.InputChanged:Connect(function(K)
if K.UserInputType~=Enum.UserInputType.MouseMovement and K~=D then
return
end

local L=K.Position-F
if L.Magnitude<=2 then return end
G=true

local M=math.clamp(E.X.Offset+L.X,z.X,A.X)
local N=math.clamp(E.Y.Offset+L.Y,z.Y,A.Y)
local O=UDim2.fromOffset(M,N)

if t.WireframeDrag then
if not H then
H=t:Create('Frame',{
Size=y.Size,
Position=y.Position,
AnchorPoint=y.AnchorPoint,
BackgroundTransparency=1,
Active=false,
ZIndex=100000,
Parent=q,
})
t:Create('UIStroke',{
Color=t.AccentColor,
Thickness=1,
ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
Parent=H,
})
end
H.Size=O
H.Position=y.Position
else
y.Size=O
end
end)

J=c.InputEnded:Connect(function(K)
if K~=D and K.UserInputType~=Enum.UserInputType.Touch then
return
end

I:Disconnect()
J:Disconnect()

if t.WireframeDrag and G and H then
y.Size=H.Size
H:Destroy()
end
end)
end)
end;

function t:AddToolTip(y,z)
local A,B=t:GetTextBounds(y,t.Font,t.FontSize);
local C=t:Create('Frame',{
BackgroundColor3=t.MainColor,
BorderSizePixel=1,
BorderColor3=t.AccentColor,

Size=UDim2.fromOffset(A+5,B+4),
ZIndex=100,
Parent=t.ScreenGui,

Visible=false,
})


local D=t:CreateLabel({
Position=UDim2.fromOffset(3,1),
Size=UDim2.fromOffset(A,B);
TextSize=t.FontSize;
Text=y,
TextColor3=t.FontColor,
TextXAlignment=Enum.TextXAlignment.Left;
ZIndex=C.ZIndex+1,

Parent=C;
});
t:AddToRegistry(C,{
BackgroundColor3='MainColor';
BorderColor3='AccentColor';
});
t:AddToRegistry(D,{
TextColor3='FontColor',
});
local E=false

z.MouseEnter:Connect(function()
if t:MouseIsOverOpenedFrame()then
return
end

E=true

C.Position=UDim2.fromOffset(m.X+15,m.Y+12)
C.Visible=true

while E do
h.Heartbeat:Wait()
C.Position=UDim2.fromOffset(m.X+15,m.Y+12)
end
end)

z.MouseLeave:Connect(function()
E=false
C.Visible=false
end)
end

local y=TweenInfo.new(0.15,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)

local function z(A,B)
local C=i:Create(A,y,B)
C:Play()
return C
end

function t:OnHighlight(A,B,C,D)
local E,F

A.MouseEnter:Connect(function()
if F then F:Cancel()end

local G=t.RegistryMap[B]
local H={}

for I,J in next,C do
local K=t[J]or J
H[I]=K

if G and G.Properties[I]then
G.Properties[I]=J
end
end

E=z(B,H)
end)

A.MouseLeave:Connect(function()
if E then E:Cancel()end

local G=t.RegistryMap[B]
local H={}

for I,J in next,D do
local K=t[J]or J
H[I]=K

if G and G.Properties[I]then
G.Properties[I]=J
end
end

F=z(B,H)
end)
end

function t:MouseIsOverOpenedFrame()
for A,B in next,t.OpenedFrames do
local C,D=A.AbsolutePosition,A.AbsoluteSize;
if m.X>=C.X and m.X<=C.X+D.X
and m.Y>=C.Y and m.Y<=C.Y+D.Y then

return true
end;
end;
end;

function t:IsMouseOverFrame(A)
local B,C=A.AbsolutePosition,A.AbsoluteSize;
if m.X>=B.X and m.X<=B.X+C.X
and m.Y>=B.Y and m.Y<=B.Y+C.Y then

return true
end;
end;

function t:UpdateDependencyBoxes()
for A,B in next,t.DependencyBoxes do
B:Update();
end;
end;

function t:MapValue(A,B,C,D,E)
return(1-((A-B)/(C-B)))*D+((A-B)/(C-B))*E
end;

function t:GetTextBounds(A,B,C,D)
local E=Instance.new("GetTextBoundsParams")
E.Text=A
E.Font=typeof(B)=='Font'and B or Font.new("rbxasset://fonts/families/LegacyArial.json")
E.Size=C
E.Width=math.huge

local F,G=pcall(function()
return d:GetTextBoundsAsync(E)
end)

if F and G then
return G.X,G.Y
end


local H=d:GetTextSize(A,C,Enum.Font.Code,Vector2.new(math.huge,math.huge))
return H.X,H.Y
end

function t:GetDarkerColor(A)
local B,C,D=Color3.toHSV(A);
return Color3.fromHSV(B,C,D/1.5)
end;

t.AccentColorDark=t:GetDarkerColor(t.AccentColor);

function t:AddToRegistry(A,B,C)
local D=#t.Registry+1;
local E={
Instance=A;
Properties=B;
Idx=D;
};

table.insert(t.Registry,E);
t.RegistryMap[A]=E;

if C then
table.insert(t.HudRegistry,E);
end;
end;

function t:RemoveFromRegistry(A)
local B=t.RegistryMap[A];

if B then
for C=#t.Registry,1,-1 do
if t.Registry[C]==B then
table.remove(t.Registry,C);
end;
end;

for C=#t.HudRegistry,1,-1 do
if t.HudRegistry[C]==B then
table.remove(t.HudRegistry,C);
end;
end;

t.RegistryMap[A]=nil;
end;
end;

function t:UpdateColorsUsingRegistry()
for A,B in next,t.Registry do
for C,D in next,B.Properties do
if type(D)=='string'then
B.Instance[C]=t[D];
elseif type(D)=='function'then
B.Instance[C]=D()
end
end;
end;
end;

function t:GiveSignal(A)
table.insert(t.Signals,A)
end

function t:Unload()
for A=#t.Signals,1,-1 do
local B=table.remove(t.Signals,A)
B:Disconnect()
end

if t.OnUnload then
t.OnUnload()
end

if t.BlurEffect then
t.BlurEffect:Destroy()
end

q:Destroy()
end

function t:OnUnload(A)
t.OnUnload=A
end

t:GiveSignal(q.DescendantRemoving:Connect(function(A)
if t.RegistryMap[A]then
t:RemoveFromRegistry(A);
end;
end))

local A={};
do
local B={};

function B:AddColorPicker(C,D)
local E=self.TextLabel;
assert(D.Default,'AddColorPicker: Missing default value.');

local F={
Value=D.Default;
Transparency=D.Transparency or 0;
Type='ColorPicker';
Title=type(D.Title)=='string'and D.Title or'Color picker',
Callback=D.Callback or function(F)end;
};

function F:SetHSVFromRGB(G)
local H,I,J=Color3.toHSV(G);
F.Hue=H;
F.Sat=I;
F.Vib=J;
end;

F:SetHSVFromRGB(F.Value);
local G=t:Create('Frame',{
BackgroundColor3=F.Value;
BorderColor3=t:GetDarkerColor(F.Value);
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(0,28,0,14);
ZIndex=6;
Parent=E;
});






local H=t:Create('ImageLabel',{
BorderSizePixel=0;
Size=UDim2.new(0,27,0,13);
ZIndex=5;
Image='http://www.roblox.com/asset/?id=12977615774';
Visible=not not D.Transparency;
Parent=G;
});

local I=t:Create('Frame',{
Name='Color';
BackgroundColor3=Color3.new(1,1,1);
BorderSizePixel=1;
BorderColor3=Color3.new(0,0,0);
Position=UDim2.fromOffset(G.AbsolutePosition.X,G.AbsolutePosition.Y+18),
Size=UDim2.fromOffset(230,D.Transparency and 271 or 253);
Visible=false;
ZIndex=15;
Parent=q,
});
G:GetPropertyChangedSignal('AbsolutePosition'):Connect(function()
I.Position=UDim2.fromOffset(G.AbsolutePosition.X,G.AbsolutePosition.Y+18);
end)

local J=t:Create('Frame',{
BackgroundColor3=t.BackgroundColor;
BorderColor3=t.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=16;
Parent=I;
});
local K=t:Create('Frame',{
BackgroundColor3=t.AccentColor;
BorderSizePixel=0;
Size=UDim2.new(1,0,0,2);
ZIndex=17;
Parent=J;
});
local L=t:Create('Frame',{
BorderColor3=Color3.new(0,0,0);
Position=UDim2.new(0,4,0,25);
Size=UDim2.new(0,200,0,200);
ZIndex=17;
Parent=J;
});
local M=t:Create('Frame',{
BackgroundColor3=t.BackgroundColor;
BorderColor3=t.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=18;
Parent=L;
});
local N=t:Create('ImageLabel',{
BorderSizePixel=0;
Size=UDim2.new(1,0,1,0);
ZIndex=18;
Image='rbxassetid://4155801252';
Parent=M;
});
local O=t:Create('ImageLabel',{
AnchorPoint=Vector2.new(0.5,0.5);
Size=UDim2.new(0,6,0,6);
BackgroundTransparency=1;
Image='http://www.roblox.com/asset/?id=9619665977';
ImageColor3=Color3.new(0,0,0);
ZIndex=19;
Parent=N;
});
local P=t:Create('ImageLabel',{
Size=UDim2.new(0,O.Size.X.Offset-2,0,O.Size.Y.Offset-2);
Position=UDim2.new(0,1,0,1);
BackgroundTransparency=1;
Image='http://www.roblox.com/asset/?id=9619665977';
ZIndex=20;
Parent=O;
})

local Q=t:Create('Frame',{
BorderColor3=Color3.new(0,0,0);
Position=UDim2.new(0,208,0,25);
Size=UDim2.new(0,15,0,200);
ZIndex=17;
Parent=J;
});

local R=t:Create('Frame',{
BackgroundColor3=Color3.new(1,1,1);
BorderSizePixel=0;
Size=UDim2.new(1,0,1,0);
ZIndex=18;
Parent=Q;
});
local S=t:Create('Frame',{
BackgroundColor3=Color3.new(1,1,1);
AnchorPoint=Vector2.new(0,0.5);
BorderColor3=Color3.new(0,0,0);
Size=UDim2.new(1,0,0,1);
ZIndex=18;
Parent=R;
});

local T=t:Create('Frame',{
BorderColor3=Color3.new(0,0,0);
Position=UDim2.fromOffset(4,228),
Size=UDim2.new(0.5,-6,0,20),
ZIndex=18,
Parent=J;
});
local U=t:Create('Frame',{
BackgroundColor3=t.MainColor;
BorderColor3=t.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=18,
Parent=T;
});
t:Create('UIGradient',{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(212,212,212))
});
Rotation=90;
Parent=U;
});

local V=t:Create('TextBox',{
BackgroundTransparency=1;
Position=UDim2.new(0,5,0,0);
Size=UDim2.new(1,-5,1,0);
Font=t.Font;
PlaceholderColor3=Color3.fromRGB(190,190,190);
PlaceholderText='Hex color',
Text='#FFFFFF',
TextColor3=t.FontColor;
TextSize=t.FontSize;
TextStrokeTransparency=0;
TextXAlignment=Enum.TextXAlignment.Left;
ZIndex=20,
Parent=U;
});

t:ApplyTextStroke(V);

local W=t:Create(T:Clone(),{
Position=UDim2.new(0.5,2,0,228),
Size=UDim2.new(0.5,-6,0,20),
Parent=J
});
local X=t:Create(W.Frame:FindFirstChild('TextBox'),{
Text='255, 255, 255',
PlaceholderText='RGB color',
TextColor3=t.FontColor
});
local Y,Z,_;

if D.Transparency then
Y=t:Create('Frame',{
BorderColor3=Color3.new(0,0,0);
Position=UDim2.fromOffset(4,251);
Size=UDim2.new(1,-8,0,15);
ZIndex=19;
Parent=J;
});
Z=t:Create('Frame',{
BackgroundColor3=F.Value;
BorderColor3=t.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=19;
Parent=Y;
});
t:AddToRegistry(Z,{BorderColor3='OutlineColor'});

t:Create('ImageLabel',{
BackgroundTransparency=1;
Size=UDim2.new(1,0,1,0);
Image='http://www.roblox.com/asset/?id=12978095818';
ZIndex=20;
Parent=Z;
});
_=t:Create('Frame',{
BackgroundColor3=Color3.new(1,1,1);
AnchorPoint=Vector2.new(0.5,0);
BorderColor3=Color3.new(0,0,0);
Size=UDim2.new(0,1,1,0);
ZIndex=21;
Parent=Z;
});
end;

local aa=t:CreateLabel({
Size=UDim2.new(1,0,0,14);
Position=UDim2.fromOffset(5,5);
TextXAlignment=Enum.TextXAlignment.Left;
TextSize=t.FontSize;
Text=F.Title,
TextWrapped=false;
ZIndex=16;
Parent=J;
});
local ab={}
do
ab.Options={}
ab.Container=t:Create('Frame',{
BorderColor3=Color3.new(),
ZIndex=14,
Visible=false,
Parent=q
})

ab.Inner=t:Create('Frame',{
BackgroundColor3=t.BackgroundColor;
BorderColor3=t.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.fromScale(1,1);
ZIndex=15;
Parent=ab.Container;
});
t:Create('UIListLayout',{
Name='Layout',
FillDirection=Enum.FillDirection.Vertical;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=ab.Inner;
});
t:Create('UIPadding',{
Name='Padding',
PaddingLeft=UDim.new(0,4),
Parent=ab.Inner,
});
local function ac()
ab.Container.Position=UDim2.fromOffset(
(G.AbsolutePosition.X+G.AbsoluteSize.X)+4,
G.AbsolutePosition.Y+1
)
end

local function ad()
local ae=60
for af,ag in next,ab.Inner:GetChildren()do
if ag:IsA('TextLabel')then
ae=math.max(ae,ag.TextBounds.X)
end
end

ab.Container.Size=UDim2.fromOffset(
ae+8,
ab.Inner.Layout.AbsoluteContentSize.Y+4
)
end

G:GetPropertyChangedSignal('AbsolutePosition'):Connect(ac)
ab.Inner.Layout:GetPropertyChangedSignal('AbsoluteContentSize'):Connect(ad)

task.spawn(ac)
task.spawn(ad)

t:AddToRegistry(ab.Inner,{
BackgroundColor3='BackgroundColor';
BorderColor3='OutlineColor';
});

function ab:Show()
self.Container.Visible=true
end

function ab:Hide()
self.Container.Visible=false
end

function ab:AddOption(ae,af)
if type(af)~='function'then
af=function()end
end

local ag=t:CreateLabel({
Active=false;
Size=UDim2.new(1,0,0,15);
TextSize=t.FontSize-1;
Text=ae;
ZIndex=16;
Parent=self.Inner;
TextXAlignment=Enum.TextXAlignment.Left,
});
t:OnHighlight(ag,ag,
{TextColor3='AccentColor'},
{TextColor3='FontColor'}
);
ag.InputBegan:Connect(function(ah)
if ah.UserInputType~=Enum.UserInputType.MouseButton1 and ah.UserInputType~=Enum.UserInputType.Touch then
return
end

af()
end)
end

ab:AddOption('Copy color',function()
t.ColorClipboard=F.Value
t:Notify('Copied color!',2)
end)

ab:AddOption('Paste color',function()
if not t.ColorClipboard then
return t:Notify('You have not copied a color!',2)
end
F:SetValueRGB(t.ColorClipboard)
end)


ab:AddOption('Copy HEX',function()
pcall(setclipboard,F.Value:ToHex())
t:Notify('Copied hex code to clipboard!',2)
end)

ab:AddOption('Copy RGB',function()
pcall(setclipboard,table.concat({math.floor(F.Value.R*255),math.floor(F.Value.G*255),math.floor(F.Value.B*255)},', '))
t:Notify('Copied RGB values to clipboard!',2)
end)

end

t:AddToRegistry(J,{BackgroundColor3='BackgroundColor';BorderColor3='OutlineColor';});
t:AddToRegistry(K,{BackgroundColor3='AccentColor';});
t:AddToRegistry(M,{BackgroundColor3='BackgroundColor';BorderColor3='OutlineColor';});
t:AddToRegistry(U,{BackgroundColor3='MainColor';BorderColor3='OutlineColor';});
t:AddToRegistry(W.Frame,{BackgroundColor3='MainColor';BorderColor3='OutlineColor';});
t:AddToRegistry(X,{TextColor3='FontColor',});
t:AddToRegistry(V,{TextColor3='FontColor',});

local ac={};
for ad=0,1,0.1 do
table.insert(ac,ColorSequenceKeypoint.new(ad,Color3.fromHSV(ad,1,1)));
end;

local ad=t:Create('UIGradient',{
Color=ColorSequence.new(ac);
Rotation=90;
Parent=R;
});
V.FocusLost:Connect(function(ae)
if ae then
local af,ag=pcall(Color3.fromHex,V.Text)
if af and typeof(ag)=='Color3'then
F.Hue,F.Sat,F.Vib=Color3.toHSV(ag)
end
end

F:Display()
end)

X.FocusLost:Connect(function(ae)
if ae then
local af,ag,ah=X.Text:match('(%d+),%s*(%d+),%s*(%d+)')
if af and ag and ah then
F.Hue,F.Sat,F.Vib=Color3.toHSV(Color3.fromRGB(af,ag,ah))
end
end

F:Display()
end)

function F:Display()
F.Value=Color3.fromHSV(F.Hue,F.Sat,F.Vib);
N.BackgroundColor3=Color3.fromHSV(F.Hue,1,1);

t:Create(G,{
BackgroundColor3=F.Value;
BackgroundTransparency=F.Transparency;
BorderColor3=t:GetDarkerColor(F.Value);
});
if Z then
Z.BackgroundColor3=F.Value;
_.Position=UDim2.new(1-F.Transparency,0,0,0);
end;

O.Position=UDim2.new(F.Sat,0,1-F.Vib,0);
S.Position=UDim2.new(0,0,F.Hue,0);

V.Text='#'..F.Value:ToHex()
X.Text=table.concat({math.floor(F.Value.R*255),math.floor(F.Value.G*255),math.floor(F.Value.B*255)},', ')

t:SafeCallback(F.Callback,F.Value);
t:SafeCallback(F.Changed,F.Value);
end;

function F:OnChanged(ae)
F.Changed=ae;
ae(F.Value)
end;

function F:Show()
for ae,af in next,t.OpenedFrames do
if ae.Name=='Color'then
ae.Visible=false;
t.OpenedFrames[ae]=nil;
end;
end;

I.Visible=true;
t.OpenedFrames[I]=true;
end;
function F:Hide()
I.Visible=false;
t.OpenedFrames[I]=nil;
end;
function F:SetValue(ae,af)
local ag=Color3.fromHSV(ae[1],ae[2],ae[3]);
F.Transparency=af or 0;
F:SetHSVFromRGB(ag);
F:Display();
end;

function F:SetValueRGB(ae,af)
F.Transparency=af or 0;
F:SetHSVFromRGB(ae);
F:Display();
end;

N.InputBegan:Connect(function(ae)
if ae.UserInputType==Enum.UserInputType.MouseButton1 or ae.UserInputType==Enum.UserInputType.Touch then
local function af(ag,ah)
local ai=N.AbsolutePosition.X;
local aj=ai+N.AbsoluteSize.X;
local ak=math.clamp(ag,ai,aj);

local al=N.AbsolutePosition.Y;
local am=al+N.AbsoluteSize.Y;
local an=math.clamp(ah,al,am);

F.Sat=(ak-ai)/(aj-ai);
F.Vib=1-((an-al)/(am-al));
F:Display();
end

af(ae.Position.X,ae.Position.Y)

local ag=c.InputChanged:Connect(function(ag)
if ag.UserInputType==Enum.UserInputType.MouseMovement or ag==ae then
af(ag.Position.X,ag.Position.Y)
end
end)

local ah
ah=c.InputEnded:Connect(function(ai)
if ai==ae or ai.UserInputType==Enum.UserInputType.Touch then
ag:Disconnect()
ah:Disconnect()
t:AttemptSave()
end
end)
end
end);
R.InputBegan:Connect(function(ae)
if ae.UserInputType==Enum.UserInputType.MouseButton1 or ae.UserInputType==Enum.UserInputType.Touch then
local function af(ag)
local ah=R.AbsolutePosition.Y;
local ai=ah+R.AbsoluteSize.Y;
local aj=math.clamp(ag,ah,ai);

F.Hue=((aj-ah)/(ai-ah));
F:Display();
end

af(ae.Position.Y)

local ag=c.InputChanged:Connect(function(ag)
if ag.UserInputType==Enum.UserInputType.MouseMovement or ag==ae then
af(ag.Position.Y)
end
end)

local ah
ah=c.InputEnded:Connect(function(ai)
if ai==ae or ai.UserInputType==Enum.UserInputType.Touch then
ag:Disconnect()
ah:Disconnect()
t:AttemptSave()
end
end)
end
end);
G.InputBegan:Connect(function(ae)
if(ae.UserInputType==Enum.UserInputType.MouseButton1 or ae.UserInputType==Enum.UserInputType.Touch)and not t:MouseIsOverOpenedFrame()then
if I.Visible then
F:Hide()
else
ab:Hide()
F:Show()
end;
elseif ae.UserInputType==Enum.UserInputType.MouseButton2 and not t:MouseIsOverOpenedFrame()then
ab:Show()
F:Hide()
end
end);

if Z then
Z.InputBegan:Connect(function(ae)
if ae.UserInputType==Enum.UserInputType.MouseButton1 or ae.UserInputType==Enum.UserInputType.Touch then
local function af(ag)
local ah=Z.AbsolutePosition.X;
local ai=ah+Z.AbsoluteSize.X;
local aj=math.clamp(ag,ah,ai);

F.Transparency=1-((aj-ah)/(ai-ah));
F:Display();
end

af(ae.Position.X)

local ag=c.InputChanged:Connect(function(ag)
if ag.UserInputType==Enum.UserInputType.MouseMovement or ag==ae then
af(ag.Position.X)
end
end)

local ah
ah=c.InputEnded:Connect(function(ai)
if ai==ae or ai.UserInputType==Enum.UserInputType.Touch then
ag:Disconnect()
ah:Disconnect()
t:AttemptSave()
end
end)
end
end);
end;

t:GiveSignal(c.InputBegan:Connect(function(ae)
if(ae.UserInputType==Enum.UserInputType.MouseButton1 or ae.UserInputType==Enum.UserInputType.Touch)then
local af,ag=I.AbsolutePosition,I.AbsoluteSize;
local ah=G.AbsolutePosition;
local ai=G.AbsoluteSize;

if m.X<af.X or m.X>af.X+ag.X
or m.Y<ah.Y or m.Y>af.Y+ag.Y then

if not(m.X>=ah.X and m.X<=ah.X+ai.X
and m.Y>=ah.Y and m.Y<=ah.Y+ai.Y)then
F:Hide();
end
end;

if not t:IsMouseOverFrame(ab.Container)then
ab:Hide()
end
end;

if ae.UserInputType==Enum.UserInputType.MouseButton2 and ab.Container.Visible then
if not t:IsMouseOverFrame(ab.Container)and not t:IsMouseOverFrame(G)then
ab:Hide()
end
end
end))

function F:GetTransparency()
return F.Transparency
end;

function F:OnTransparencyChanged(ae)
F.TransparencyChanged=ae;
ae(F.Transparency);
end;

local ae=F.Display;
F.Display=function(af)
ae(af);
t:SafeCallback(F.TransparencyChanged,F.Transparency);
end;

F:Display();
F.DisplayFrame=G

s[C]=F;

return self
end;

function B:AddColorPickerAlpha(aa,ab)
ab=ab or{};
if ab.Transparency==nil then
ab.Transparency=0;
end;
return B.AddColorPicker(self,aa,ab)
end;

function B:AddKeyPicker(aa,ab)
local ac=self;
local ad=self.TextLabel;
local ae=self.Container;

assert(ab.Default,'AddKeyPicker: Missing default value.');

local af={
Value=ab.Default;
Toggled=false;
Mode=ab.Mode or'Toggle';
Type='KeyPicker';
Callback=ab.Callback or function(af)end;
ChangedCallback=ab.ChangedCallback or function(af)end;

SyncToggleState=ab.SyncToggleState or false;
};
if af.SyncToggleState then
ab.Modes={'Toggle'}
ab.Mode='Toggle'
end

local ag=t:Create('Frame',{
BackgroundColor3=Color3.new(0,0,0);
BorderColor3=Color3.new(0,0,0);
Size=UDim2.new(0,28,0,15);
ZIndex=6;
Parent=ad;
});
local ah=t:Create('Frame',{
BackgroundColor3=t.BackgroundColor;
BorderColor3=t.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=7;
Parent=ag;
});
t:AddToRegistry(ah,{
BackgroundColor3='BackgroundColor';
BorderColor3='OutlineColor';
});
local ai=t:CreateLabel({
Size=UDim2.new(1,0,1,0);
TextSize=t.FontSize-1;
Text=ab.Default;
TextWrapped=true;
ZIndex=8;
Parent=ah;
});
local aj=t:Create('Frame',{
BorderColor3=Color3.new(0,0,0);
Position=UDim2.fromOffset(ad.AbsolutePosition.X+ad.AbsoluteSize.X+4,ad.AbsolutePosition.Y+1);
Size=UDim2.new(0,60,0,45+2);
Visible=false;
ZIndex=14;
Parent=q;
});
ad:GetPropertyChangedSignal('AbsolutePosition'):Connect(function()
aj.Position=UDim2.fromOffset(ad.AbsolutePosition.X+ad.AbsoluteSize.X+4,ad.AbsolutePosition.Y+1);
end);
local ak=t:Create('Frame',{
BackgroundColor3=t.BackgroundColor;
BorderColor3=t.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=15;
Parent=aj;
});
t:AddToRegistry(ak,{
BackgroundColor3='BackgroundColor';
BorderColor3='OutlineColor';
});
t:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Vertical;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=ak;
});
local al=t:Create('Frame',{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,18),
Visible=false,
ZIndex=110,
Parent=t.KeybindContainer,
})

local am=t:CreateLabel({
Position=UDim2.new(0,2,0,0),
Size=UDim2.new(1,-4,1,0),
TextSize=t.FontSize-1,
TextXAlignment=Enum.TextXAlignment.Left,
ZIndex=111,
Parent=al,
},true)

local an=ab.Modes or{'Always','Toggle','Hold'};
local C={};

for D,E in next,an do
local F={};
local G=t:CreateLabel({
Active=false;
Size=UDim2.new(1,0,0,15);
TextSize=t.FontSize-1;
Text=E;
ZIndex=16;
Parent=ak;
});
function F:Select()
for H,I in next,C do
I:Deselect();
end;

af.Mode=E;

G.TextColor3=t.AccentColor;
t.RegistryMap[G].Properties.TextColor3='AccentColor';

aj.Visible=false;
end;
function F:Deselect()
af.Mode=nil;
G.TextColor3=t.FontColor;
t.RegistryMap[G].Properties.TextColor3='FontColor';
end;

G.InputBegan:Connect(function(H)
if(H.UserInputType==Enum.UserInputType.MouseButton1 or H.UserInputType==Enum.UserInputType.Touch)then
F:Select();
t:AttemptSave();
end;
end);
if E==af.Mode then
F:Select();
end;

C[E]=F;
end;

function af:Update()
if ab.NoUI then
return
end;

local D=af:GetState();

local E=(af.Value=='None')and'...'or af.Value
am.Text=string.format('[%s] %s (%s)',E,ab.Text,af.Mode);
local F=t.KeybindMode or'All'
if F=='Active'then
al.Visible=D==true
elseif F=='Toggled'then
local G=false
if ac and ac.Type=='Toggle'then
G=ac.Value==true
elseif af.SyncToggleState and ac then
G=ac.Value==true
else
G=true
end
al.Visible=G
else
al.Visible=true
end

am.TextColor3=D and t.AccentColor or t.FontColor;
t.RegistryMap[am].Properties.TextColor3=D and'AccentColor'or'FontColor';

local G=0
local H=0

for I,J in next,t.KeybindContainer:GetChildren()do
if J:IsA('Frame')and J.Visible then
G=G+18;
local K=J:FindFirstChildOfClass('TextLabel')
if K and(K.TextBounds.X+20>H)then
H=K.TextBounds.X+20
end
end;
end;

t.KeybindFrame.Size=UDim2.new(0,math.max(H+10+15,210),0,G+23)
end;
function af:GetState()
if af.Mode=='Always'then
return true
elseif af.Mode=='Hold'then
if af.Value=='None'then
return false
end

local D=af.Value;
if D=='MB1'or D=='MB2'or D=='Touch'then
return D=='MB1'and c:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
or D=='MB2'and c:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
or D=='Touch'and true
else
return c:IsKeyDown(Enum.KeyCode[af.Value])
end;
else
return af.Toggled
end;
end;

function af:SetValue(D)
local E,F=D[1],D[2];
ai.Text=E;
af.Value=E;
C[F]:Select();
af:Update();
end;

function af:OnClick(D)
af.Clicked=D
end

function af:OnChanged(D)
af.Changed=D
D(af.Value)
end

if ac.Addons then
table.insert(ac.Addons,af)
table.insert(t.KeyPickerList,af)
end

function af:DoClick()
if ac.Type=='Toggle'and af.SyncToggleState then
ac:SetValue(not ac.Value)
end

t:SafeCallback(af.Callback,af.Toggled)
t:SafeCallback(af.Clicked,af.Toggled)
end

local D=false;
ag.InputBegan:Connect(function(E)
if(E.UserInputType==Enum.UserInputType.MouseButton1 or E.UserInputType==Enum.UserInputType.Touch)and not t:MouseIsOverOpenedFrame()then
D=true;

ai.Text='';

local F;
local G='';

task.spawn(function()
while(not F)do
if G=='...'then
G='';
end;

G=G..'.';
ai.Text=G;

wait(0.4);
end;
end);

wait(0.2);

local H;
H=c.InputBegan:Connect(function(I)
local J;

if I.UserInputType==Enum.UserInputType.Keyboard then
J=I.KeyCode.Name;
elseif I.UserInputType==Enum.UserInputType.MouseButton1 then
J='MB1';
elseif I.UserInputType==Enum.UserInputType.MouseButton2 then
J='MB2';
elseif I.UserInputType==Enum.UserInputType.Touch then
J='Touch';
end;

F=true;
D=false;

ai.Text=J;
af.Value=J;
t:SafeCallback(af.ChangedCallback,I.KeyCode or I.UserInputType)
t:SafeCallback(af.Changed,I.KeyCode or I.UserInputType)

t:AttemptSave();
H:Disconnect();
end);
elseif E.UserInputType==Enum.UserInputType.MouseButton2 and not t:MouseIsOverOpenedFrame()then
aj.Visible=true;
end;
end);

t:GiveSignal(c.InputBegan:Connect(function(E)
if(not D)then
if af.Mode=='Toggle'then
local F=af.Value;

if F=='MB1'or F=='MB2'or F=='Touch'then
if F=='MB1'and E.UserInputType==Enum.UserInputType.MouseButton1
or F=='MB2'and E.UserInputType==Enum.UserInputType.MouseButton2
or F=='Touch'and E.UserInputType==Enum.UserInputType.Touch then
af.Toggled=not af.Toggled
af:DoClick()
end;
elseif E.UserInputType==Enum.UserInputType.Keyboard then
if E.KeyCode.Name==F then
af.Toggled=not af.Toggled;
af:DoClick()
end;
end;
end;

af:Update();
end;
if(E.UserInputType==Enum.UserInputType.MouseButton1 or E.UserInputType==Enum.UserInputType.Touch)then
local F,G=aj.AbsolutePosition,aj.AbsoluteSize;
if m.X<F.X or m.X>F.X+G.X
or m.Y<(F.Y-20-1)or m.Y>F.Y+G.Y then

aj.Visible=false;
end;
end;
end))

t:GiveSignal(c.InputEnded:Connect(function(E)
if(not D)then
af:Update();
end;
end))

af:Update();
s[aa]=af;

return self
end;

A.__index=B;
A.__namecall=function(aa,ab,...)
return B[ab](...)
end;
end;

local aa={};

do
local ab={};
function ab:AddBlank(ac)
local ad=self;
local ae=ad.Container;
t:Create('Frame',{
BackgroundTransparency=1;
Size=UDim2.new(1,0,0,ac);
ZIndex=1;
Parent=ae;
});
end;

function ab:AddRow(ac)
local ad=self
local ae=ad.Container

local af=type(ac)=='number'and math.max(1,ac)or 2

local ag=t:Create('Frame',{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
ZIndex=1,
Parent=ae
})

t:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal,
SortOrder=Enum.SortOrder.LayoutOrder,
Padding=UDim.new(0,8),
Parent=ag
})

local ah={}

for ai=1,af do
local aj={Type='Groupbox'}

local ak=t:Create('Frame',{
BackgroundTransparency=1,
Size=UDim2.new(1/af,-((af-1)*8)/af,1,0),
ZIndex=1,
Parent=ag
})

local al=t:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Vertical,
SortOrder=Enum.SortOrder.LayoutOrder,
Padding=UDim.new(0,4),
Parent=ak
})

aj.Container=ak
setmetatable(aj,aa)

function aj:Resize()
local am=0
for an,B in next,ag:GetChildren()do
if B:IsA('Frame')then
local C=B:FindFirstChildOfClass('UIListLayout')
if C and C.AbsoluteContentSize.Y>am then
am=C.AbsoluteContentSize.Y
end
end
end
ag.Size=UDim2.new(1,0,0,am)
if ad.Resize then
ad:Resize()
end
end

al:GetPropertyChangedSignal('AbsoluteContentSize'):Connect(function()
aj:Resize()
end)

table.insert(ah,aj)
end

ad:AddBlank(1)
if ad.Resize then ad:Resize()end

return unpack(ah)
end;
function ab:AddLabel(ac,ad)
local ae={};

local af=self;
local ag=af.Container;

local ah=t:CreateLabel({
Size=UDim2.new(1,-4,0,15);
TextSize=t.FontSize;
Text=ac;
TextWrapped=ad or false,
TextXAlignment=Enum.TextXAlignment.Left;
ZIndex=5;
Parent=ag;
});
if ad then
local ai=select(2,t:GetTextBounds(ac,t.Font,t.FontSize,Vector2.new(ah.AbsoluteSize.X,math.huge)))
ah.Size=UDim2.new(1,-4,0,ai)
else
t:Create('UIListLayout',{
Padding=UDim.new(0,4);
FillDirection=Enum.FillDirection.Horizontal;
HorizontalAlignment=Enum.HorizontalAlignment.Right;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=ah;
});
end

ae.TextLabel=ah;
ae.Container=ag;
function ae:SetText(ai)
ah.Text=ai

if ad then
local aj=select(2,t:GetTextBounds(ai,t.Font,t.FontSize,Vector2.new(ah.AbsoluteSize.X,math.huge)))
ah.Size=UDim2.new(1,-4,0,aj)
end

af:Resize();
end

if(not ad)then
setmetatable(ae,A);
end

af:AddBlank(5);
af:Resize();

return ae
end;
function ab:AddButton(...)
local ac={};
local function ad(ae,af,...)
local ag=select(1,...)
if type(ag)=='table'then
af.Text=ag.Text
af.Func=ag.Func
af.DoubleClick=ag.DoubleClick
af.Tooltip=ag.Tooltip
else
af.Text=select(1,...)
af.Func=select(2,...)
end

assert(type(af.Func)=='function','AddButton: `Func` callback is missing.');
end

ad('Button',ac,...)

local ae=self;
local af=ae.Container;

local function ag(ah)
local ai=t:Create('Frame',{
BackgroundColor3=Color3.new(0,0,0);
BorderColor3=Color3.new(0,0,0);
Size=UDim2.new(1,-4,0,20);
ZIndex=5;
});
local aj=t:Create('Frame',{
BackgroundColor3=t.MainColor;
BorderColor3=t.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=6;
Parent=ai;
});
local ak=t:CreateLabel({
Size=UDim2.new(1,0,1,0);
TextSize=t.FontSize;
Text=ah.Text;
ZIndex=6;
Parent=aj;
});

t:Create('UIGradient',{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(212,212,212))
});
Rotation=90;
Parent=aj;
});
t:AddToRegistry(ai,{
BorderColor3='Black';
});
t:AddToRegistry(aj,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
});
local al=TweenInfo.new(0.15,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
ai.MouseEnter:Connect(function()
i:Create(ai,al,{BorderColor3=t.AccentColor}):Play()
i:Create(aj,al,{BackgroundColor3=t.AccentColor}):Play()
end)

ai.MouseLeave:Connect(function()
i:Create(ai,al,{BorderColor3=Color3.new(0,0,0)}):Play()
i:Create(aj,al,{BackgroundColor3=t.MainColor}):Play()
end)
return ai,aj,ak
end

local function ah(ai)
local function aj(ak,al,am)
local an=Instance.new('BindableEvent')
local B=ak:Once(function(...)

if type(am)=='function'and am(...)then
an:Fire(true)
else
an:Fire(false)
end
end)
task.delay(al,function()
B:disconnect()
an:Fire(false)
end)
return an.Event:Wait()
end

local function ak(al)
if t:MouseIsOverOpenedFrame()then
return false
end

if al.UserInputType~=Enum.UserInputType.MouseButton1 and al.UserInputType~=Enum.UserInputType.Touch then
return false
end

return true
end

ai.Outer.InputBegan:Connect(function(al)
if not ak(al)then return end

if ai.Locked then return end

if ai.DoubleClick then
t:RemoveFromRegistry(ai.Label)
t:AddToRegistry(ai.Label,{TextColor3='AccentColor'})

ai.Label.TextColor3=t.AccentColor
ai.Label.Text='Are you sure?'
ai.Locked=true

local am=aj(ai.Outer.InputBegan,0.5,ak)

t:RemoveFromRegistry(ai.Label)
t:AddToRegistry(ai.Label,{TextColor3='FontColor'})

ai.Label.TextColor3=t.FontColor
ai.Label.Text=ai.Text
task.defer(rawset,ai,'Locked',false)

if am then
t:SafeCallback(ai.Func)
end

return
end

t:SafeCallback(ai.Func);
end)
end

ac.Outer,ac.Inner,ac.Label=ag(ac)
ac.Outer.Parent=af

ah(ac)

function ac:AddTooltip(ai)
if type(ai)=='string'then
t:AddToolTip(ai,self.Outer)
end
return self
end

function ac:AddButton(...)
local ai={}

ad('SubButton',ai,...)

self.Outer.Size=UDim2.new(0.5,-2,0,20)

ai.Outer,ai.Inner,ai.Label=ag(ai)

ai.Outer.Position=UDim2.new(1,3,0,0)
ai.Outer.Size=UDim2.fromOffset(self.Outer.AbsoluteSize.X-2,self.Outer.AbsoluteSize.Y)
ai.Outer.Parent=self.Outer

function ai:AddTooltip(aj)
if type(aj)=='string'then
t:AddToolTip(aj,self.Outer)
end
return ai
end

if type(ai.Tooltip)=='string'then
ai:AddTooltip(ai.Tooltip)
end

ah(ai)
return ai
end

if type(ac.Tooltip)=='string'then
ac:AddTooltip(ac.Tooltip)
end

ae:AddBlank(5);
ae:Resize();

return ac
end;

function ab:AddDivider()
local ac=self;
local ad=self.Container

local ae={
Type='Divider',
}

ac:AddBlank(2);
local af=t:Create('Frame',{
BackgroundColor3=Color3.new(0,0,0);
BorderColor3=Color3.new(0,0,0);
Size=UDim2.new(1,-4,0,5);
ZIndex=5;
Parent=ad;
});
local ag=t:Create('Frame',{
BackgroundColor3=t.MainColor;
BorderColor3=t.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=6;
Parent=af;
});
t:AddToRegistry(af,{
BorderColor3='Black';
});
t:AddToRegistry(ag,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
});
ac:AddBlank(9);
ac:Resize();
end

function ab:AddInput(ac,ad)
assert(ad.Text,'AddInput: Missing `Text` string.')

local ae={
Value=ad.Default or'';
Numeric=ad.Numeric or false;
Finished=ad.Finished or false;
Type='Input';
Callback=ad.Callback or function(ae)end;
};
local af=self;
local ag=af.Container;

local ah=t:CreateLabel({
Size=UDim2.new(1,0,0,15);
TextSize=t.FontSize;
Text=ad.Text;
TextXAlignment=Enum.TextXAlignment.Left;
ZIndex=5;
Parent=ag;
});

af:AddBlank(1);

local ai=t:Create('Frame',{
BackgroundColor3=Color3.new(0,0,0);
BorderColor3=Color3.new(0,0,0);
Size=UDim2.new(1,-4,0,20);
ZIndex=5;
Parent=ag;
});
local aj=t:Create('Frame',{
BackgroundColor3=t.MainColor;
BorderColor3=t.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=6;
Parent=ai;
});
t:AddToRegistry(aj,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
});
t:OnHighlight(ai,ai,
{BorderColor3='AccentColor'},
{BorderColor3='Black'}
);
if type(ad.Tooltip)=='string'then
t:AddToolTip(ad.Tooltip,ai)
end

t:Create('UIGradient',{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(212,212,212))
});
Rotation=90;
Parent=aj;
});
local ak=t:Create('Frame',{
BackgroundTransparency=1;
ClipsDescendants=true;

Position=UDim2.new(0,5,0,0);
Size=UDim2.new(1,-5,1,0);

ZIndex=7;
Parent=aj;
})

local al=t:Create('TextBox',{
BackgroundTransparency=1;

Position=UDim2.fromOffset(0,0),
Size=UDim2.fromScale(5,1),

Font=t.Font;
PlaceholderColor3=Color3.fromRGB(190,190,190);
PlaceholderText=ad.Placeholder or'';

Text=ad.Default or'';
TextColor3=t.FontColor;
TextSize=t.FontSize;
TextStrokeTransparency=0;
TextXAlignment=Enum.TextXAlignment.Left;

ZIndex=7;
Parent=ak;
});

t:ApplyTextStroke(al);
function ae:SetValue(am)
if ad.MaxLength and#am>ad.MaxLength then
am=am:sub(1,ad.MaxLength);
end;

if ae.Numeric then
if(not tonumber(am))and am:len()>0 then
am=ae.Value
end
end

ae.Value=am;
al.Text=am;

t:SafeCallback(ae.Callback,ae.Value);
t:SafeCallback(ae.Changed,ae.Value);
end;

if ae.Finished then
al.FocusLost:Connect(function(am)
if not am then return end

ae:SetValue(al.Text);
t:AttemptSave();
end)
else
al:GetPropertyChangedSignal('Text'):Connect(function()
ae:SetValue(al.Text);
t:AttemptSave();
end);
end

local function am()
local an=2
local B=ak.AbsoluteSize.X

if not al:IsFocused()or al.TextBounds.X<=B-2*an then
al.Position=UDim2.new(0,an,0,0)
else
local C=al.CursorPosition
if C~=-1 then
local D=string.sub(al.Text,1,C-1)
local E=d:GetTextSize(D,al.TextSize,al.Font,Vector2.new(math.huge,math.huge)).X

local F=al.Position.X.Offset+E

if F<an then
al.Position=UDim2.fromOffset(an-E,0)
elseif F>B-an-1 then
al.Position=UDim2.fromOffset(B-E-an-1,0)
end
end
end
end

task.spawn(am)

al:GetPropertyChangedSignal('Text'):Connect(am)
al:GetPropertyChangedSignal('CursorPosition'):Connect(am)
al.FocusLost:Connect(am)
al.Focused:Connect(am)

t:AddToRegistry(al,{
TextColor3='FontColor';
});

function ae:OnChanged(an)
ae.Changed=an;
an(ae.Value);
end;

af:AddBlank(5);
af:Resize();

s[ac]=ae;

return ae
end;

function ab:AddToggle(ac,ad)
assert(ad.Text,'AddInput: Missing `Text` string.')

local ae={
Value=ad.Default or false;
Type='Toggle';

Callback=ad.Callback or function(ae)end;
Addons={},
Risky=ad.Risky,
};
local af=self;
local ah=af.Container;

local ai=t:Create('Frame',{
BackgroundColor3=Color3.new(0,0,0);
BorderColor3=Color3.new(0,0,0);
Size=UDim2.new(0,13,0,13);
ZIndex=5;
Parent=ah;
});
t:AddToRegistry(ai,{
BorderColor3='Black';
});
local aj=t:Create('Frame',{
BackgroundColor3=t.MainColor;
BorderColor3=t.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=6;
Parent=ai;
});
t:AddToRegistry(aj,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
});
local ak=t:Create("UIGradient",{
Rotation=90,
Parent=aj,
Color=ColorSequence.new({
ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(100,100,100)),
}),
});
local al=t:CreateLabel({
Size=UDim2.new(0,216,1,0);
Position=UDim2.new(1,6,0,0);
TextSize=t.FontSize;
Text=ad.Text;
TextXAlignment=Enum.TextXAlignment.Left;
ZIndex=6;
Parent=aj;
});
t:Create('UIListLayout',{
Padding=UDim.new(0,4);
FillDirection=Enum.FillDirection.Horizontal;
HorizontalAlignment=Enum.HorizontalAlignment.Right;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=al;
});
local am=t:Create('Frame',{
BackgroundTransparency=1;
Size=UDim2.new(0,170,1,0);
ZIndex=8;
Parent=ai;
});
t:OnHighlight(am,ai,
{BorderColor3='AccentColor'},
{BorderColor3='Black'}
);
function ae:UpdateColors()
ae:Display();
end;
if type(ad.Tooltip)=='string'then
t:AddToolTip(ad.Tooltip,am)
end

function ae:Display()
aj.BackgroundColor3=ae.Value and t.AccentColor or t.MainColor;
aj.BorderColor3=ae.Value and t.AccentColorDark or t.OutlineColor;

t.RegistryMap[aj].Properties.BackgroundColor3=ae.Value and'AccentColor'or'MainColor';
t.RegistryMap[aj].Properties.BorderColor3=ae.Value and'AccentColorDark'or'OutlineColor';
end;

function ae:OnChanged(an)
ae.Changed=an;
an(ae.Value);
end;

function ae:SetValue(an)
an=(not not an);
ae.Value=an;
ae:Display();

for B,C in next,ae.Addons do
if C.Type=='KeyPicker'and C.SyncToggleState then
C.Toggled=an
C:Update()
end
end

t:SafeCallback(ae.Callback,ae.Value);
t:SafeCallback(ae.Changed,ae.Value);
t:UpdateDependencyBoxes();
end;
am.InputBegan:Connect(function(an)
if(an.UserInputType==Enum.UserInputType.MouseButton1 or an.UserInputType==Enum.UserInputType.Touch)and not t:MouseIsOverOpenedFrame()then
ae:SetValue(not ae.Value)
t:AttemptSave();
end;
end);
if ae.Risky then
t:RemoveFromRegistry(al)
al.TextColor3=t.RiskColor
t:AddToRegistry(al,{TextColor3='RiskColor'})
end

ae:Display();
af:AddBlank(ad.BlankSize or 5+2);
af:Resize();

ae.TextLabel=al;
ae.Container=ah;
setmetatable(ae,A);

r[ac]=ae;

t:UpdateDependencyBoxes();

return ae
end;

function ab:AddSlider(ac,ad)
assert(ad.Default,'AddSlider: Missing default value.');
assert(ad.Text,'AddSlider: Missing slider text.');
assert(ad.Min,'AddSlider: Missing minimum value.');
assert(ad.Max,'AddSlider: Missing maximum value.');
assert(ad.Rounding,'AddSlider: Missing rounding value.');
local ae={
Value=ad.Default;
Min=ad.Min;
Max=ad.Max;
Rounding=ad.Rounding;
MaxSize=230;
Type='Slider';
Callback=ad.Callback or function(ae)end;
};

local af=self;
local ah=af.Container;
if not ad.Compact then
t:CreateLabel({
Size=UDim2.new(1,0,0,10);
TextSize=t.FontSize;
Text=ad.Text;
TextXAlignment=Enum.TextXAlignment.Left;
TextYAlignment=Enum.TextYAlignment.Bottom;
ZIndex=5;
Parent=ah;
});
af:AddBlank(3);
end

local ai=t:Create('Frame',{
BackgroundColor3=Color3.new(0,0,0);
BorderColor3=Color3.new(0,0,0);
Size=UDim2.new(1,-4,0,13);
ZIndex=5;
Parent=ah;
});
t:AddToRegistry(ai,{
BorderColor3='Black';
});
local aj=t:Create('Frame',{
BackgroundColor3=t.MainColor;
BorderColor3=t.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=6;
Parent=ai;
});
t:AddToRegistry(aj,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
});
local ak=t:Create('Frame',{
BackgroundColor3=t.AccentColor;
BorderColor3=t.AccentColorDark;
Size=UDim2.new(0,0,1,0);
ZIndex=7;
Parent=aj;
});
t:AddToRegistry(ak,{
BackgroundColor3='AccentColor';
BorderColor3='AccentColorDark';
});
local al=t:Create("UIGradient",{
Rotation=90,
Parent=ak,
Color=ColorSequence.new({
ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(100,100,100)),
}),
});








local am=t:Create('Frame',{
BackgroundColor3=t.AccentColor;
BorderSizePixel=0;
BackgroundTransparency=1;
Position=UDim2.new(1,0,0,0);
Size=UDim2.new(0,1,1,0);
ZIndex=8;
Parent=ak;
});

t:AddToRegistry(am,{
BackgroundColor3='AccentColor';
});
local an=t:CreateLabel({
Size=UDim2.new(1,0,1,0);
TextSize=t.FontSize;
Text='Infinite';
ZIndex=9;
Parent=aj;
});
t:OnHighlight(ai,ai,
{BorderColor3='AccentColor'},
{BorderColor3='Black'}
);
if type(ad.Tooltip)=='string'then
t:AddToolTip(ad.Tooltip,ai)
end

function ae:UpdateColors()
ak.BackgroundColor3=t.AccentColor;
ak.BorderColor3=t.AccentColorDark;
end;

local B=TweenInfo.new(0.1,Enum.EasingStyle.Quad,Enum.EasingDirection.Out);

function ae:Display()
local C=ad.Suffix or'';
if ad.Compact then
an.Text=ad.Text..': '..ae.Value..C
elseif ad.HideMax then
an.Text=string.format('%s',ae.Value..C)
else
an.Text=string.format('%s/%s',ae.Value..C,ae.Max..C);
end

ae.MaxSize=aj.AbsoluteSize.X;
local D=math.ceil(t:MapValue(ae.Value,ae.Min,ae.Max,0,ae.MaxSize));


i:Create(ak,B,{
Size=UDim2.new(0,D,1,0);
}):Play();

am.Visible=not(D==ae.MaxSize or D==0);
end;


function ae:OnChanged(C)
ae.Changed=C;
C(ae.Value);
end;
local function C(D)
if ae.Rounding==0 then
return math.floor(D)
end;


return tonumber(string.format('%.'..ae.Rounding..'f',D))
end;
function ae:GetMaxSize()
return aj.AbsoluteSize.X
end
function ae:GetValueFromXOffset(D)
return C(t:MapValue(D,0,ae:GetMaxSize(),ae.Min,ae.Max))
end
function ae:SetValue(D)
local E=tonumber(D);
if(not E)then
return
end;

E=math.clamp(E,ae.Min,ae.Max);

ae.Value=E;
ae:Display();

t:SafeCallback(ae.Callback,ae.Value);
t:SafeCallback(ae.Changed,ae.Value);
end;
aj.InputBegan:Connect(function(D)
if(D.UserInputType==Enum.UserInputType.MouseButton1 or D.UserInputType==Enum.UserInputType.Touch)and not t:MouseIsOverOpenedFrame()then

local function E(F)
local G=aj.AbsolutePosition.X
local H=ae:GetMaxSize()

local I=F-G
local J=math.clamp(I,0,H)

local K=ae:GetValueFromXOffset(J)
local L=ae.Value

ae.Value=K
ae:Display()

if K~=L then
t:SafeCallback(ae.Callback,ae.Value)
t:SafeCallback(ae.Changed,ae.Value)
end
end

E(D.Position.X)

local F=c.InputChanged:Connect(function(F)
if F.UserInputType==Enum.UserInputType.MouseMovement or F==D then
E(F.Position.X)
end
end)

local G
G=c.InputEnded:Connect(function(H)
if H==D or H.UserInputType==Enum.UserInputType.Touch then
F:Disconnect()
G:Disconnect()
t:AttemptSave()
end
end)
end;
end);

ae:Display();
af:AddBlank(ad.BlankSize or 6);
af:Resize();

s[ac]=ae;

return ae
end;
function ab:AddDropdown(ac,ad)
if ad.SpecialType=='Player'then
ad.Values=w();
ad.AllowNull=true;
elseif ad.SpecialType=='Team'then
ad.Values=x();
ad.AllowNull=true;
end;

assert(ad.Values,'AddDropdown: Missing dropdown value list.');
assert(ad.AllowNull or ad.Default,'AddDropdown: Missing default value. Pass `AllowNull` as true if this was intentional.')

if(not ad.Text)then
ad.Compact=true;
end;

local ae={
Values=ad.Values;
Value=ad.Multi and{};
Multi=ad.Multi;
Type='Dropdown';
SpecialType=ad.SpecialType;
Callback=ad.Callback or function(ae)end;
};

local af=self;
local ah=af.Container;

local ai=0;
if not ad.Compact then
local aj=t:CreateLabel({
Size=UDim2.new(1,0,0,10);
TextSize=t.FontSize;
Text=ad.Text;
TextXAlignment=Enum.TextXAlignment.Left;
TextYAlignment=Enum.TextYAlignment.Bottom;
ZIndex=5;
Parent=ah;
});
af:AddBlank(3);
end

for aj,ak in next,ah:GetChildren()do
if not ak:IsA('UIListLayout')then
ai=ai+ak.Size.Y.Offset;
end;
end;

local aj=t:Create('Frame',{
BackgroundColor3=Color3.new(0,0,0);
BorderColor3=Color3.new(0,0,0);
Size=UDim2.new(1,-4,0,20);
ZIndex=5;
Parent=ah;
});
t:AddToRegistry(aj,{
BorderColor3='Black';
});
local ak=t:Create('Frame',{
BackgroundColor3=t.MainColor;
BorderColor3=t.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=6;
Parent=aj;
});
t:AddToRegistry(ak,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
});
t:Create('UIGradient',{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(212,212,212))
});
Rotation=90;
Parent=ak;
});
local al=t:Create('ImageLabel',{
AnchorPoint=Vector2.new(0,0.5);
BackgroundTransparency=1;
ImageColor3=t.AccentColor;
Position=UDim2.new(1,-16,0.5,0);
Size=UDim2.new(0,12,0,12);
Image='http://www.roblox.com/asset/?id=6282522798';
ZIndex=8;
Parent=ak;
});
t:AddToRegistry(al,{
ImageColor3='AccentColor';
});
local am=t:CreateLabel({
Position=UDim2.new(0,5,0,0);
Size=UDim2.new(1,-5,1,0);
TextSize=t.FontSize;
Text='--';
TextXAlignment=Enum.TextXAlignment.Left;
TextWrapped=true;
ZIndex=7;
Parent=ak;
});
t:OnHighlight(aj,aj,
{BorderColor3='AccentColor'},
{BorderColor3='Black'}
);
if type(ad.Tooltip)=='string'then
t:AddToolTip(ad.Tooltip,aj)
end

local an=8;
local B=t:Create('Frame',{
BackgroundColor3=Color3.new(0,0,0);
BorderColor3=Color3.new(0,0,0);
ZIndex=20;
Visible=false;
Parent=q;
});
local function C()
B.Position=UDim2.fromOffset(aj.AbsolutePosition.X,aj.AbsolutePosition.Y+aj.Size.Y.Offset+1);
end;

local function D(E)
B.Size=UDim2.fromOffset(aj.AbsoluteSize.X,E or(an*20+2))
end;
C();
D();

aj:GetPropertyChangedSignal('AbsolutePosition'):Connect(C);

local E=t:Create('Frame',{
BackgroundColor3=t.MainColor;
BorderColor3=t.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
BorderSizePixel=0;
Size=UDim2.new(1,0,1,0);
ZIndex=21;
Parent=B;
});
t:AddToRegistry(E,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
});
local F=t:Create('ScrollingFrame',{
BackgroundTransparency=1;
BorderSizePixel=0;
CanvasSize=UDim2.new(0,0,0,0);
Size=UDim2.new(1,0,1,0);
ZIndex=21;
Parent=E;

TopImage='rbxasset://textures/ui/Scroll/scroll-middle.png',
BottomImage='rbxasset://textures/ui/Scroll/scroll-middle.png',

ScrollBarThickness=3,
ScrollBarImageColor3=t.AccentColor,
});
t:AddToRegistry(F,{
ScrollBarImageColor3='AccentColor'
})

t:Create('UIListLayout',{
Padding=UDim.new(0,0);
FillDirection=Enum.FillDirection.Vertical;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=F;
});
function ae:Display()
local G=ae.Values;
local H='';

if ad.Multi then
for I,J in next,G do
if ae.Value[J]then
H=H..J..', ';
end;
end;

H=H:sub(1,#H-2);
else
H=ae.Value or'';
end;

am.Text=(H==''and'--'or H);
end;
function ae:GetActiveValues()
if ad.Multi then
local G={};
for H,I in next,ae.Value do
table.insert(G,H);
end;

return G
else
return ae.Value and 1 or 0
end;
end;

function ae:BuildDropdownList()
local G=ae.Values;
local H={};

for I,J in next,F:GetChildren()do
if not J:IsA('UIListLayout')then
J:Destroy();
end;
end;

local I=0;

for J,K in next,G do
local L={};
I=I+1;

local M=t:Create('Frame',{
BackgroundColor3=t.MainColor;
BorderColor3=t.OutlineColor;
BorderMode=Enum.BorderMode.Middle;
Size=UDim2.new(1,-1,0,20);
ZIndex=23;
Active=true,
Parent=F;
});
t:AddToRegistry(M,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
});
local N=t:CreateLabel({
Active=false;
Size=UDim2.new(1,-6,1,0);
Position=UDim2.new(0,6,0,0);
TextSize=t.FontSize;
Text=K;
TextXAlignment=Enum.TextXAlignment.Left;
ZIndex=25;
Parent=M;
});

t:OnHighlight(M,M,
{BorderColor3='AccentColor',ZIndex=24},
{BorderColor3='OutlineColor',ZIndex=23}
);
local O;

if ad.Multi then
O=ae.Value[K];
else
O=ae.Value==K;
end;

function L:UpdateButton()
if ad.Multi then
O=ae.Value[K];
else
O=ae.Value==K;
end;

N.TextColor3=O and t.AccentColor or t.FontColor;
t.RegistryMap[N].Properties.TextColor3=O and'AccentColor'or'FontColor';
end;
N.InputBegan:Connect(function(P)
if(P.UserInputType==Enum.UserInputType.MouseButton1 or P.UserInputType==Enum.UserInputType.Touch)then
local Q=not O;

if ae:GetActiveValues()==1 and(not Q)and(not ad.AllowNull)then
else
if ad.Multi then
O=Q;

if O then
ae.Value[K]=true;
else
ae.Value[K]=nil;
end;
else
O=Q;

if O then
ae.Value=K;
else
ae.Value=nil;
end;

for R,S in next,H do
S:UpdateButton();
end;
end;

L:UpdateButton();
ae:Display();

t:SafeCallback(ae.Callback,ae.Value);
t:SafeCallback(ae.Changed,ae.Value);

t:AttemptSave();
end;
end;
end);

L:UpdateButton();
ae:Display();

H[M]=L;
end;
F.CanvasSize=UDim2.fromOffset(0,(I*20)+1);

local J=math.clamp(I*20,0,an*20)+1;
D(J);
end;

function ae:SetValues(G)
if G then
ae.Values=G;
end;

ae:BuildDropdownList();
end;

function ae:OpenDropdown()
B.Visible=true;
t.OpenedFrames[B]=true;
al.Rotation=180;
end;

function ae:CloseDropdown()
B.Visible=false;
t.OpenedFrames[B]=nil;
al.Rotation=0;
end;

function ae:OnChanged(G)
ae.Changed=G;
G(ae.Value);
end;

function ae:SetValue(G)
if ae.Multi then
local H={};
for I,J in next,G do
if table.find(ae.Values,I)then
H[I]=true
end;
end;

ae.Value=H;
else
if(not G)then
ae.Value=nil;
elseif table.find(ae.Values,G)then
ae.Value=G;
end;
end;

ae:BuildDropdownList();

t:SafeCallback(ae.Callback,ae.Value);
t:SafeCallback(ae.Changed,ae.Value);
end;

aj.InputBegan:Connect(function(G)
if(G.UserInputType==Enum.UserInputType.MouseButton1 or G.UserInputType==Enum.UserInputType.Touch)and not t:MouseIsOverOpenedFrame()then
if B.Visible then
ae:CloseDropdown();
else
ae:OpenDropdown();
end;
end;
end);
c.InputBegan:Connect(function(G)
if(G.UserInputType==Enum.UserInputType.MouseButton1 or G.UserInputType==Enum.UserInputType.Touch)then
local H,I=B.AbsolutePosition,B.AbsoluteSize;

if m.X<H.X or m.X>H.X+I.X
or m.Y<(H.Y-20-1)or m.Y>H.Y+I.Y then

ae:CloseDropdown();
end;
end;
end);
ae:BuildDropdownList();
ae:Display();

local G={}

if type(ad.Default)=='string'then
local H=table.find(ae.Values,ad.Default)
if H then
table.insert(G,H)
end
elseif type(ad.Default)=='table'then
for H,I in next,ad.Default do
local J=table.find(ae.Values,I)
if J then
table.insert(G,J)
end
end
elseif type(ad.Default)=='number'and ae.Values[ad.Default]~=nil then
table.insert(G,ad.Default)
end

if next(G)then
for H=1,#G do
local I=G[H]
if ad.Multi then
ae.Value[ae.Values[I] ]=true
else
ae.Value=ae.Values[I];
end

if(not ad.Multi)then break end
end

ae:BuildDropdownList();
ae:Display();
end

af:AddBlank(ad.BlankSize or 5);
af:Resize();

s[ac]=ae;

return ae
end;
function ab:AddDependencyBox()
local ac={
Dependencies={};
};

local ad=self;
local ae=ad.Container;

local af=t:Create('Frame',{
BackgroundTransparency=1;
Size=UDim2.new(1,0,0,0);
Visible=false;
Parent=ae;
});
local ah=t:Create('Frame',{
BackgroundTransparency=1;
Size=UDim2.new(1,0,1,0);
Visible=true;
Parent=af;
});
local ai=t:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Vertical;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=ah;
});
function ac:Resize()
af.Size=UDim2.new(1,0,0,ai.AbsoluteContentSize.Y);
ad:Resize();
end;

ai:GetPropertyChangedSignal('AbsoluteContentSize'):Connect(function()
ac:Resize();
end);
af:GetPropertyChangedSignal('Visible'):Connect(function()
ac:Resize();
end);
function ac:Update()
for aj,ak in next,ac.Dependencies do
local al=ak[1];
local am=ak[2];

if al.Type=='Toggle'and al.Value~=am then
af.Visible=false;
ac:Resize();
return
end;
end;

af.Visible=true;
ac:Resize();
end;

function ac:SetupDependencies(aj)
for ak,al in next,aj do
assert(type(al)=='table','SetupDependencies: Dependency is not of type `table`.');
assert(al[1],'SetupDependencies: Dependency is missing element argument.');
assert(al[2]~=nil,'SetupDependencies: Dependency is missing value argument.');
end;

ac.Dependencies=aj;
ac:Update();
end;

ac.Container=ah;

setmetatable(ac,aa);

table.insert(t.DependencyBoxes,ac);

return ac
end;

aa.__index=ab;
aa.__namecall=function(ac,ad,...)
return ab[ad](...)
end;
end;
do
t.NotificationArea=t:Create('Frame',{
BackgroundTransparency=1;
Position=UDim2.new(0,t.NotifyConfig.PositionX,0,t.NotifyConfig.PositionY);
Size=UDim2.new(0,300,1,-t.NotifyConfig.PositionY);
ZIndex=100;
Parent=q;
});
t.NotifLayout=t:Create('UIListLayout',{
Padding=UDim.new(0,4);
FillDirection=Enum.FillDirection.Vertical;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=t.NotificationArea;
});
local function ab()
local ac=t.NotifyConfig
local ad=t.NotificationArea
local ae=t.NotifLayout

ad.Position=UDim2.new(0,ac.PositionX,0,ac.PositionY)
ad.Size=UDim2.new(0,300,1,-ac.PositionY)

local af=ac.Alignment or'Left'
if af=='Left'then
ae.HorizontalAlignment=Enum.HorizontalAlignment.Left
ad.AnchorPoint=Vector2.new(0,0)
elseif af=='Right'then
ae.HorizontalAlignment=Enum.HorizontalAlignment.Right
ad.AnchorPoint=Vector2.new(0,0)
elseif af=='Center'then
ae.HorizontalAlignment=Enum.HorizontalAlignment.Center
ad.AnchorPoint=Vector2.new(0,0)
end
end
t.UpdateNotifAlignment=ab
ab()

local ac=t:Create('Frame',{

BorderSizePixel=1;
BorderColor3=Color3.new(0,0,0);
Position=UDim2.new(0.5,0,0,8);
Size=UDim2.new(0,0,0,20);
AutomaticSize=Enum.AutomaticSize.X;
ZIndex=200;
Visible=false;
Parent=q;
});

local ad=t:Create('Frame',{
BackgroundColor3=t.MainColor;
BorderColor3=t.AccentColor;
BorderSizePixel=0;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=201;
Parent=ac;
});
t:AddToRegistry(ad,{
BorderColor3='AccentColor';
});




























local ae=t:Create('Frame',{
BackgroundColor3=Color3.new(1,1,1);
BorderSizePixel=0;
Position=UDim2.new(0,1,0,1);
Size=UDim2.new(1,-2,1,-2);
ZIndex=202;
Parent=ad;
});
local af=t:Create('UIGradient',{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(0,t:GetDarkerColor(t.MainColor)),
ColorSequenceKeypoint.new(1,t.MainColor),
});
Rotation=-90;
Parent=ae;
});
t:AddToRegistry(af,{
Color=function()
return ColorSequence.new({
ColorSequenceKeypoint.new(0,t:GetDarkerColor(t.MainColor)),
ColorSequenceKeypoint.new(1,t.MainColor),
})
end
});
local ah=t:CreateLabel({
Position=UDim2.new(0,18,0,-1);
Size=UDim2.new(0,0,1,0);
AutomaticSize=Enum.AutomaticSize.X;
TextSize=t.FontSize-1;
TextXAlignment=Enum.TextXAlignment.Left;
RichText=true;
ZIndex=203;
Parent=ae;
});

local ai=t:Create('ImageLabel',{
AnchorPoint=Vector2.new(0,0.5);
BackgroundTransparency=1;
ImageColor3=t.AccentColor;
Position=UDim2.new(0,-28,0,7);
Size=UDim2.new(0,75,0,71);
Image='http://www.roblox.com/asset/?id=95545170565414';
ZIndex=204;
Parent=ae;
});
t:AddToRegistry(ai,{
ImageColor3='AccentColor';
});
t:Create('UIPadding',{
PaddingRight=UDim.new(0,8);
Parent=ah;
});
t.Watermark=ac;
t.WatermarkText=ah;
t:MakeDraggable(t.Watermark);

local aj=t:Create('Frame',{
AnchorPoint=Vector2.new(0,0.5);
BorderColor3=Color3.new(0,0,0);
Position=UDim2.new(0,10,0.5,0);
Size=UDim2.new(0,210,0,20);
Visible=false;
ZIndex=100;
Parent=q;
});
t:ApplyGlow(aj);

local ak=t:Create('Frame',{
BackgroundColor3=t.MainColor;
BorderColor3=t.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=101;
Parent=aj;
});
t:AddToRegistry(ak,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
},true);
local al=t:Create('Frame',{
BackgroundColor3=t.AccentColor;
BorderSizePixel=0;
Position=UDim2.fromOffset(0,15);
Size=UDim2.new(1,0,0,2);
ZIndex=102;
Parent=ak;
});
t:Create('UIGradient',{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(0,Color3.new(1,1,1));
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1));
ColorSequenceKeypoint.new(1,Color3.new(1,1,1));
});
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(0,1);
NumberSequenceKeypoint.new(0.2,0.6);
NumberSequenceKeypoint.new(0.5,0);
NumberSequenceKeypoint.new(0.8,0.6);
NumberSequenceKeypoint.new(1,1);
});
Rotation=0;
Parent=al;
});
t:AddToRegistry(al,{
BackgroundColor3='AccentColor';
},true);
local am=t:CreateLabel({
Size=UDim2.new(1,0,0,20);
Position=UDim2.fromOffset(0,-5),
TextXAlignment=Enum.TextXAlignment.Center,
TextSize=t.FontSize+1;
Text='Keybinds';
ZIndex=104;
Parent=ak;
});
local an=t:Create('Frame',{
BackgroundTransparency=1;
Size=UDim2.new(1,0,1,-20);
Position=UDim2.new(0,0,0,17);
ZIndex=1;
Parent=ak;
});
t:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Vertical;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=an;
});
t:Create('UIPadding',{
PaddingLeft=UDim.new(0,5),
Parent=an,
})

t.KeybindFrame=aj;
t.KeybindContainer=an;
t:MakeDraggable(aj);
end;

function t:SetKeybindMode(ab)
assert(ab=='All'or ab=='Active'or ab=='Toggled',
"SetKeybindMode: Mode must be 'All', 'Active', or 'Toggled'")
t.KeybindMode=ab
t:RefreshKeybinds()
end

function t:RefreshKeybinds()
for ab,ac in ipairs(t.KeyPickerList)do
if not ac.NoUI then
pcall(function()ac:Update()end)
end
end
end

function t:SetWatermarkVisibility(ab)
t.Watermark.Visible=ab;
end;

function t:SetWatermark(ab)
local ac=t.Watermark.Position.Y
t.WatermarkText.Text=ab
t.Watermark.AnchorPoint=Vector2.new(0.5,0)
t.Watermark.Position=UDim2.new(0.5,0,ac.Scale,ac.Offset)
t:SetWatermarkVisibility(true)
end
function t:Notify(ab,ac)
local ad=t.NotifyConfig
local ae=ad.BarSide or'Left'
local af=ad.Alignment or'Left'

local ah,ai=t:GetTextBounds(ab,t.Font,t.FontSize)
ai=ai+7

local aj=3
local ak=3

local al=(ae=='Left')and 1 or 1
local am=(ae=='Top')and ak or 1
local an=(ae=='Left'or ae=='Right')and-2 or-2
local B=(ae=='Top'or ae=='Bottom')and-(ak+1)or-2

local C=(ae=='Left')and aj+2 or 4
local D=(ae=='Left'or ae=='Right')and-(aj+4)or-4

local E=Vector2.new(0,0)
local F=0
if af=='Center'then
E=Vector2.new(0.5,0)
F=0
elseif af=='Right'then
E=Vector2.new(1,0)
F=0
end

local G=t:Create('Frame',{
BackgroundTransparency=1;
AnchorPoint=E;
BorderColor3=Color3.new(0,0,0);
Position=(af=='Center')
and UDim2.new(0.5,0,0,0)
or(af=='Right'and UDim2.new(1,0,0,0)or UDim2.new(0,0,0,0));
Size=UDim2.new(0,0,0,ai);
ClipsDescendants=true;
ZIndex=100;
Parent=t.NotificationArea;
});
local H=t:Create('Frame',{
BackgroundColor3=t.MainColor;
BorderColor3=t.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=101;
Parent=G;
});
t:AddToRegistry(H,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
},true);
local I=t:Create('Frame',{
BackgroundColor3=Color3.new(1,1,1);
BorderSizePixel=0;
Position=UDim2.new(0,al,0,am);
Size=UDim2.new(1,an,1,B);
ZIndex=102;
Parent=H;
});
local J=t:Create('UIGradient',{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(0,t:GetDarkerColor(t.MainColor)),
ColorSequenceKeypoint.new(1,t.MainColor),
});
Rotation=-90;
Parent=I;
});
t:AddToRegistry(J,{
Color=function()
return ColorSequence.new({
ColorSequenceKeypoint.new(0,t:GetDarkerColor(t.MainColor)),
ColorSequenceKeypoint.new(1,t.MainColor),
})
end
});
local K=t:CreateLabel({
Position=UDim2.new(0,C,0,0);
Size=UDim2.new(1,D,1,0);
Text=ab;
TextXAlignment=(af=='Center')
and Enum.TextXAlignment.Center
or Enum.TextXAlignment.Left;
TextSize=t.FontSize;
ZIndex=103;
Parent=I;
});
local L=t:Create('Frame',{
BackgroundColor3=t.AccentColor;
BorderSizePixel=0;
ZIndex=104;
Parent=G;
});
if ae=='Left'then
L.Position=UDim2.new(0,-1,0,-1)
L.Size=UDim2.new(0,aj,1,2)
elseif ae=='Right'then
L.Position=UDim2.new(1,-aj+1,0,-1)
L.Size=UDim2.new(0,aj,1,2)
elseif ae=='Top'then
L.Position=UDim2.new(0,-1,0,-1)
L.Size=UDim2.new(1,2,0,ak)
elseif ae=='Bottom'then
L.Position=UDim2.new(0,-1,1,-ak+1)
L.Size=UDim2.new(1,2,0,ak)
end

t:AddToRegistry(L,{
BackgroundColor3='AccentColor';
},true);
local M=ah+8+4
if ae=='Left'or ae=='Right'then
M=M+aj
end
pcall(G.TweenSize,G,
UDim2.new(0,M,0,ai),'Out','Quad',0.4,true);
task.spawn(function()
wait(ac or 5);
pcall(G.TweenSize,G,
UDim2.new(0,0,0,ai),'Out','Quad',0.4,true);
wait(0.4);
G:Destroy();
end);
end;

function t:CreateWindow(...)
local ab={...}
local ac={AnchorPoint=Vector2.zero}

if type(...)=='table'then
ac=...;
else
ac.Title=ab[1]
ac.AutoShow=ab[2]or false;
end

if type(ac.Title)~='string'then ac.Title='No title'end
if type(ac.TabPadding)~='number'then ac.TabPadding=0 end
if type(ac.MenuFadeTime)~='number'then ac.MenuFadeTime=0.2 end

if typeof(ac.Size)~='UDim2'then ac.Size=UDim2.fromOffset(550,600)end
if typeof(ac.Position)~='UDim2'then ac.Position=UDim2.fromOffset(175,50)end

if c.TouchEnabled then
local ad=workspace.CurrentCamera.ViewportSize
local ae=math.min(ac.Size.X.Offset,ad.X-20)

local af=math.min(ac.Size.Y.Offset,ad.Y-60)
ac.Size=UDim2.fromOffset(ae,af)
end

if ac.Center then
ac.AnchorPoint=Vector2.new(0.5,0.5)
ac.Position=UDim2.fromScale(0.5,0.5)
end

if ac.WireframeDrag~=nil then
t.WireframeDrag=ac.WireframeDrag
end

local ad={
Tabs={};
};

local ae=t:Create('Frame',{
AnchorPoint=ac.AnchorPoint,
BackgroundTransparency=1,
BorderSizePixel=0;
Position=ac.Position,
Size=ac.Size,
Visible=false;
ZIndex=1;
Parent=q;
});
t:MakeDraggable(ae,25,true);
local af=t:Create('ImageLabel',{

BackgroundTransparency=1;

Position=UDim2.new(0,1600,0,702);
Size=UDim2.new(0,250,0,250);
Image='http://www.roblox.com/asset/?id=136834301311474';
ZIndex=999;
Parent=q;
});

if ac.Resizable then
t:MakeResizable(ae,ac.MinSize,ac.MaxSize)
end

local ah=t:Create('Frame',{
Name="Inner",
BackgroundColor3=t.MainColor;
BorderColor3=t.Black;
BorderMode=Enum.BorderMode.Outline;
Position=UDim2.new(0,1,0,1);
Size=UDim2.new(1,-2,1,-2);
ZIndex=1;
Parent=ae;
});
t:AddToRegistry(ah,{
BackgroundColor3='MainColor';
BorderColor3='Black';
});
local ai=t:Create('ImageLabel',{

BackgroundTransparency=1;

Position=UDim2.new(0,472,0,-101);
Size=UDim2.new(0,100,0,100);
Image='http://www.roblox.com/asset/?id=87053748967610';
ZIndex=999;
Parent=ah;
});

local aj=t:CreateLabel({
Position=UDim2.new(0,9,0,4);
Size=UDim2.new(1,0,0,25);
TextSize=t.FontSize;
Text=ac.Title or'';
RichText=true;
TextXAlignment=Enum.TextXAlignment.Center;
ZIndex=1;
Parent=ah;
});

local ak=t:Create('Frame',{
BackgroundColor3=t.AccentColor;
BorderSizePixel=0;
Position=UDim2.new(0,7,0,0);
Size=UDim2.new(1,-14,0,1);
Visible=true;
ZIndex=50;
Parent=ah;
});
t:AddToRegistry(ak,{
BackgroundColor3='AccentColor';
});
t:Create('UIGradient',{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(0,Color3.new(1,1,1));
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1));
ColorSequenceKeypoint.new(1,Color3.new(1,1,1));
});
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(0,1);
NumberSequenceKeypoint.new(0.2,0.6);
NumberSequenceKeypoint.new(0.5,0);
NumberSequenceKeypoint.new(0.8,0.6);
NumberSequenceKeypoint.new(1,1);
});
Rotation=0;
Parent=ak;
});

local al=t:Create('Frame',{
BackgroundColor3=t.BackgroundColor;
BorderColor3=t.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Position=UDim2.new(0,7,0,27);
Size=UDim2.new(1,-14,0,27);
ZIndex=6;
Parent=ah;
});
t:AddToRegistry(al,{
BackgroundColor3='BackgroundColor';
BorderColor3='OutlineColor';
});

local am=t:Create('Frame',{
BackgroundColor3=t.BackgroundColor;
Position=UDim2.new(0,0,0,0);
BorderColor3=Color3.new(0,0,0);
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,4);
ZIndex=7;
Parent=al;
});
t:AddToRegistry(am,{
BackgroundColor3='BackgroundColor';
});

local an=t:Create("UIGradient",{
Rotation=90,
Parent=am,
Color=ColorSequence.new({
ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(100,100,100)),
}),
});

local B=t:Create('Frame',{
BackgroundTransparency=1;
Position=UDim2.new(0,4,0,4);
Size=UDim2.new(1,-8,1,-8);
ZIndex=8;
Parent=am;
});

local C=t:Create('UIListLayout',{
Padding=UDim.new(0,ac.TabPadding);
FillDirection=Enum.FillDirection.Horizontal;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=B;
});



local D=t:Create('Frame',{
BackgroundColor3=t.BackgroundColor;
BorderColor3=t.OutlineColor;
Position=UDim2.new(0,8,0,54);
Size=UDim2.new(1,-16,1,-62);
ZIndex=2;
Parent=ah;
});
t:AddToRegistry(D,{
BackgroundColor3='BackgroundColor';
BorderColor3='OutlineColor';
});

local E=t:Create('Frame',{
BackgroundColor3=t.BackgroundColor;
BorderColor3=Color3.new(0,0,0);
BorderMode=Enum.BorderMode.Inset;
Position=UDim2.new(0,0,0,0);
Size=UDim2.new(1,0,1,0);
ZIndex=3;
Parent=D;
});
t:AddToRegistry(E,{
BackgroundColor3='BackgroundColor';
});

local F=t:Create('Frame',{
BackgroundColor3=t.MainColor;
BorderColor3=t.OutlineColor;
Position=UDim2.new(0,8,0,8);
Size=UDim2.new(1,-16,1,-16);
ZIndex=4;
Parent=E;
});
t:AddToRegistry(F,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
});
function ad:SetWindowTitle(G)
aj.Text=G;
end;
function ad:AddTab(G)
local H={
Groupboxes={};
Tabboxes={};
};

local I=t:GetTextBounds(G,t.Font,t.FontSize+2)

local J=t:Create('Frame',{
BackgroundColor3=t.BackgroundColor;
BackgroundTransparency=1;
BorderSizePixel=0;
Size=UDim2.new(0,I+12,1,0);
ZIndex=9;
Parent=B;
})
t:AddToRegistry(J,{
BackgroundColor3='MainColor';
})

local K=t:Create("UIStroke",{
Color=t.AccentColor,
Thickness=1,
LineJoinMode=Enum.LineJoinMode.Miter,
Parent=J,
ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
Enabled=false,
BorderStrokePosition=Enum.BorderStrokePosition.Inner,
})

t:AddToRegistry(K,{
Color='AccentColor';
})

t:OnHighlight(J,K,{
Color="AccentColor",
Enabled=true,
},{
Color="BackgroundColor",
Enabled=false,
})

local L=t:CreateLabel({
Position=UDim2.new(0,0,0,0);
Size=UDim2.new(1,0,1,0);
TextSize=t.FontSize;
TextColor3=t.FontColor;
Text=G;
ZIndex=10;
Parent=J;
})

t:AddToRegistry(L,{
TextColor3='FontColor';
})






































local M=t:Create('Frame',{
Name='TabFrame';
BackgroundTransparency=1;
Position=UDim2.new(0,0,0,0);
Size=UDim2.new(1,0,1,0);
Visible=false;
ZIndex=5;
Parent=F;
})

local N=t:Create('ScrollingFrame',{
BackgroundTransparency=1;
BorderSizePixel=0;
Position=UDim2.new(0,8-1,0,8-1);
Size=UDim2.new(0.5,-12+2,1,-16);
CanvasSize=UDim2.new(0,0,0,0);
BottomImage='';
TopImage='';
ScrollBarThickness=0;
ZIndex=6;
Parent=M;
})

local O=t:Create('ScrollingFrame',{
BackgroundTransparency=1;
BorderSizePixel=0;
Position=UDim2.new(0.5,4+1,0,8-1);
Size=UDim2.new(0.5,-12+2,1,-16);
CanvasSize=UDim2.new(0,0,0,0);
BottomImage='';
TopImage='';
ScrollBarThickness=0;
ZIndex=6;
Parent=M;
})

t:Create('UIListLayout',{
Padding=UDim.new(0,8);
FillDirection=Enum.FillDirection.Vertical;
SortOrder=Enum.SortOrder.LayoutOrder;
HorizontalAlignment=Enum.HorizontalAlignment.Center;
Parent=N;
})
t:Create('UIListLayout',{
Padding=UDim.new(0,8);
FillDirection=Enum.FillDirection.Vertical;
SortOrder=Enum.SortOrder.LayoutOrder;
HorizontalAlignment=Enum.HorizontalAlignment.Center;
Parent=O;
})

for P,Q in next,{N,O}do
Q:WaitForChild('UIListLayout'):GetPropertyChangedSignal('AbsoluteContentSize'):Connect(function()
Q.CanvasSize=UDim2.fromOffset(0,Q.UIListLayout.AbsoluteContentSize.Y)
end)
end


function H:ShowTab()
for P,Q in next,ad.Tabs do
Q:HideTab()
end

J.BackgroundTransparency=0
J.BackgroundColor3=t.MainColor
t.RegistryMap[J].Properties.BackgroundColor3='MainColor'

M.Visible=true




J.BackgroundTransparency=1
L.TextColor3=t.AccentColor
t.RegistryMap[L].Properties.TextColor3='AccentColor'

end

function H:HideTab()
J.BackgroundTransparency=1
J.BackgroundColor3=t.BackgroundColor
t.RegistryMap[J].Properties.BackgroundColor3='BackgroundColor'

M.Visible=false




J.BackgroundTransparency=1
L.TextColor3=t.FontColor
t.RegistryMap[L].Properties.TextColor3='FontColor'
end
function H:SetLayoutOrder(P)
J.LayoutOrder=P;
C:ApplyLayout();
end;
function H:AddGroupbox(P)
local Q={};
local R=t:Create('Frame',{
BackgroundColor3=t.BackgroundColor;
BorderColor3=t.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,0,507+2);
ZIndex=2;
Parent=P.Side==1 and N or O;
});
t:AddToRegistry(R,{
BackgroundColor3='BackgroundColor';
BorderColor3='OutlineColor';
});
local S=t:Create('Frame',{
BackgroundColor3=t.BackgroundColor;
BorderColor3=Color3.new(0,0,0);
Size=UDim2.new(1,-2,1,-2);
Position=UDim2.new(0,1,0,1);
ZIndex=4;
Parent=R;
});
t:AddToRegistry(S,{
BackgroundColor3='BackgroundColor';
});
t:Create('UIGradient',{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(212,212,212))
});
Rotation=90;
Parent=S;
});
local T=t:Create('Frame',{
BackgroundColor3=t.OutlineColor;
BorderSizePixel=0;
Position=UDim2.new(0,0,0,0);
Size=UDim2.new(1,0,0,18);
ZIndex=5;
Parent=S;
});
t:AddToRegistry(T,{
BackgroundColor3='OutlineColor';
});
local U=t:Create("UIGradient",{
Rotation=90,
Parent=T,
Color=ColorSequence.new({
ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(100,100,100)),
}),
});
local V=t:Create('Frame',{
BackgroundColor3=Color3.fromRGB(0,0,0);
BorderSizePixel=0;
Position=UDim2.new(0,0,0,18);
Size=UDim2.new(1,0,0,1);
ZIndex=6;
Parent=T;
});





























local W=t:CreateLabel({
Size=UDim2.new(1,0,0,18);

Position=UDim2.new(0,2,0,0);
TextSize=t.FontSize;
Text=P.Name;
TextXAlignment=Enum.TextXAlignment.Left;
ZIndex=5;
Parent=S;
});
local X=t:Create('Frame',{
BackgroundTransparency=1;
Position=UDim2.new(0,4,0,20);
Size=UDim2.new(1,-4,1,-20);
ZIndex=1;
Parent=S;
});
t:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Vertical;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=X;
});
function Q:Resize()
local Y=0;
for Z,_ in next,Q.Container:GetChildren()do
if(not _:IsA('UIListLayout'))and _.Visible then
Y=Y+_.Size.Y.Offset;
end;
end;

R.Size=UDim2.new(1,0,0,20+Y+2+2);
end;

Q.Container=X;
setmetatable(Q,aa);
Q:AddBlank(3);
Q:Resize();

H.Groupboxes[P.Name]=Q;

return Q
end;

function H:AddLeftGroupbox(P)
return H:AddGroupbox({Side=1;Name=P;})
end;

function H:AddRightGroupbox(P)
return H:AddGroupbox({Side=2;Name=P;})
end;

function H:AddTabbox(P)
local Q={
Tabs={};
};

local R=t:Create('Frame',{
BackgroundColor3=t.BackgroundColor;
BorderColor3=t.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,0,0);
ZIndex=2;
Parent=P.Side==1 and N or O;
});
t:AddToRegistry(R,{
BackgroundColor3='BackgroundColor';
BorderColor3='OutlineColor';
});
local S=t:Create('Frame',{
BackgroundColor3=t.BackgroundColor;
BorderColor3=Color3.new(0,0,0);
Size=UDim2.new(1,-2,1,-2);
Position=UDim2.new(0,1,0,1);
ZIndex=4;
Parent=R;
});
t:AddToRegistry(S,{
BackgroundColor3='BackgroundColor';
});
t:Create('UIGradient',{
Color=ColorSequence.new({
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(212,212,212))
});
Rotation=90;
Parent=S;
});
local T=t:Create('Frame',{
BackgroundColor3=Color3.fromRGB(0,0,0);
BorderSizePixel=0;
Position=UDim2.new(0,0,0,19);
Size=UDim2.new(1,0,0,1);
ZIndex=6;
Parent=R;
});
local U=t:Create('Frame',{
BackgroundColor3=t.AccentColor;
BorderSizePixel=0;
Position=UDim2.new(0,0,0,0);
Size=UDim2.new(1,0,0,1);
Visible=true;
ZIndex=10;
Parent=S;
});
t:AddToRegistry(U,{
BackgroundColor3='AccentColor';
});
local V=t:Create('Frame',{
BackgroundTransparency=1;
Position=UDim2.new(0,0,0,1);
Size=UDim2.new(1,0,0,18);
ZIndex=5;
Parent=S;
});
t:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal;
HorizontalAlignment=Enum.HorizontalAlignment.Left;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=V;
});
function Q:AddTab(W)
local X={};
local Y=t:Create('Frame',{
BackgroundColor3=t:GetDarkerColor(t.OutlineColor);
Position=UDim2.new(0,0,0,-2);
Size=UDim2.new(0.5,0,1,2);
BorderSizePixel=0;
BorderColor3=Color3.fromRGB(0,0,0);
BorderMode=Enum.BorderMode.Inset;
ZIndex=6;
Parent=V;
});
t:AddToRegistry(Y,{
BackgroundColor3=function()return t:GetDarkerColor(t.OutlineColor)end;
});
local Z=t:Create("UIGradient",{
Rotation=90,
Parent=Y,
Color=ColorSequence.new({
ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(100,100,100)),
}),
});


















local _=t:CreateLabel({
Size=UDim2.new(1,0,1,0);
TextSize=t.FontSize;
Text=W;
TextXAlignment=Enum.TextXAlignment.Center;
ZIndex=7;
Parent=Y;
});
local ao=t:Create('Frame',{
BackgroundColor3=t.BackgroundColor;
BorderSizePixel=0;
Position=UDim2.new(0,0,1,0);
Size=UDim2.new(1,0,0,1);
Visible=false;
ZIndex=9;
Parent=Y;
});
t:AddToRegistry(ao,{
BackgroundColor3='BackgroundColor';
});
local ap=t:Create('Frame',{
BackgroundTransparency=1;
Position=UDim2.new(0,4,0,20);
Size=UDim2.new(1,-4,1,-20);
ZIndex=1;
Visible=false;
Parent=S;
});
t:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Vertical;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=ap;
});
function X:Show()
for aq,ar in next,Q.Tabs do
if ar~=X then
ar:Hide();
end;
end;

ap.Visible=true;
ao.Visible=true;

Y.BackgroundColor3=t.BackgroundColor;
t.RegistryMap[Y].Properties.BackgroundColor3='BackgroundColor';
_.TextColor3=t.AccentColor;
t.RegistryMap[_].Properties.TextColor3='AccentColor';
X:Resize();
end;

function X:Hide()
ap.Visible=false;
ao.Visible=false;

Y.BackgroundColor3=t:GetDarkerColor(t.OutlineColor);
t.RegistryMap[Y].Properties.BackgroundColor3=function()return t:GetDarkerColor(t.OutlineColor)end;
_.TextColor3=t.FontColor;
t.RegistryMap[_].Properties.TextColor3='FontColor';
end;
function X:Resize()
local aq=0;
for ar,as in next,Q.Tabs do
aq=aq+1;
end;

for ar,as in next,V:GetChildren()do
if not as:IsA('UIListLayout')then
as.Size=UDim2.new(1/aq,0,1,0);
end;
end;

if(not ap.Visible)then
return
end;

local ar=0;

for as,at in next,X.Container:GetChildren()do
if(not at:IsA('UIListLayout'))and at.Visible then
ar=ar+at.Size.Y.Offset;
end;
end;

R.Size=UDim2.new(1,0,0,20+ar+2+2);
end;
Y.InputBegan:Connect(function(aq)
if(aq.UserInputType==Enum.UserInputType.MouseButton1 or aq.UserInputType==Enum.UserInputType.Touch)and not t:MouseIsOverOpenedFrame()then
X:Show();
X:Resize();
end;
end);

X.Container=ap;
Q.Tabs[W]=X;

setmetatable(X,aa);

X:AddBlank(3);
X:Resize();

if#V:GetChildren()==2 then
X:Show();
end;

return X
end;

H.Tabboxes[P.Name or'']=Q;

return Q
end;
function H:AddLeftTabbox(ao)
return H:AddTabbox({Name=ao,Side=1;})
end;

function H:AddRightTabbox(ao)
return H:AddTabbox({Name=ao,Side=2;})
end;

J.InputBegan:Connect(function(ao)
if(ao.UserInputType==Enum.UserInputType.MouseButton1 or ao.UserInputType==Enum.UserInputType.Touch)then
H:ShowTab();
end;
end);
if#F:GetChildren()==1 then
H:ShowTab();
end;
ad.Tabs[G]=H;
return H
end;

local ao=t:Create('TextButton',{
BackgroundTransparency=1;
Size=UDim2.new(0,0,0,0);
Visible=true;
Text='';
Modal=false;
Parent=q;
});
function t:Toggle()
t.Toggled=not t.Toggled;
ao.Modal=t.Toggled;
ae.Visible=t.Toggled;
if t.Toggled then
task.spawn(function()
local ap=c.MouseIconEnabled;

local aq=Drawing.new('Triangle');
aq.Thickness=1;
aq.Filled=true;
aq.Visible=true;

local ar=Drawing.new('Triangle');
ar.Thickness=1;
ar.Filled=false;
ar.Color=Color3.new(0,0,0);
ar.Visible=true;

while t.Toggled and q.Parent do
c.MouseIconEnabled=false;

local as=c:GetMouseLocation();

aq.Color=t.AccentColor;

aq.PointA=Vector2.new(as.X,as.Y);
aq.PointB=Vector2.new(as.X+16,as.Y+6);
aq.PointC=Vector2.new(as.X+6,as.Y+16);
ar.PointA=aq.PointA;
ar.PointB=aq.PointB;
ar.PointC=aq.PointC;

k:Wait();
end;

c.MouseIconEnabled=ap;

aq:Remove();
ar:Remove();
end);
end;
if t.UseBlur then
if t.Toggled then
t.BlurEffect.Enabled=true
t.BlurEffect.Size=t.BlurSize
else
t.BlurEffect.Size=0
t.BlurEffect.Enabled=false
end
else
t.BlurEffect.Size=0
t.BlurEffect.Enabled=false
end
end

t:GiveSignal(c.InputBegan:Connect(function(ap,aq)
if type(t.ToggleKeybind)=='table'and t.ToggleKeybind.Type=='KeyPicker'then
if ap.UserInputType==Enum.UserInputType.Keyboard and ap.KeyCode.Name==t.ToggleKeybind.Value then
task.spawn(t.Toggle)
end
elseif type(t.ToggleKeybind)=='string'then
if ap.UserInputType==Enum.UserInputType.Keyboard and ap.KeyCode.Name==t.ToggleKeybind then
task.spawn(t.Toggle)
end
elseif ap.KeyCode==Enum.KeyCode.RightControl or(ap.KeyCode==Enum.KeyCode.RightShift and(not aq))then
task.spawn(t.Toggle)
end
end))

if ac.AutoShow then task.spawn(t.Toggle)end

ad.Holder=ae;
return ad
end;

local function ab()
local ac=w();
for ad,ae in next,s do
if ae.Type=='Dropdown'and ae.SpecialType=='Player'then
ae:SetValues(ac);
end;
end;
end;

g.PlayerAdded:Connect(ab);
g.PlayerRemoving:Connect(ab);

if c.TouchEnabled then
local ac=Instance.new("ScreenGui")
ac.Name="LinoriaMobileUI"
ac.ZIndexBehavior=Enum.ZIndexBehavior.Global
n(ac)
ac.Parent=e

local ad,ae=88,30
local af=40

local function ah(ai,aj,ak)
local al=t:Create('Frame',{
Name=ai.."Outer",
BackgroundColor3=t.OutlineColor,
BorderSizePixel=0,
Position=ak,
Size=UDim2.new(0,ad,0,ae),
ZIndex=300,
Parent=ac,
Active=true,
})
t:AddToRegistry(al,{BackgroundColor3='OutlineColor'})

local am=t:Create('Frame',{
Name=ai.."Accent",
BackgroundColor3=t.AccentColor,
BorderSizePixel=0,
Position=UDim2.new(0,1,0,1),
Size=UDim2.new(1,-2,1,-2),
ZIndex=301,
Parent=al,
})
t:AddToRegistry(am,{BackgroundColor3='AccentColor'})

local an=t:Create('Frame',{
Name=ai.."Inner",
BackgroundColor3=Color3.fromRGB(8,8,12),
BorderSizePixel=0,
Position=UDim2.new(0,1,0,1),
Size=UDim2.new(1,-2,1,-2),
ZIndex=302,
Parent=am,
})

local ao=t:Create('Frame',{
Name=ai.."Gradient",
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
Size=UDim2.new(1,0,1,0),
ZIndex=303,
Parent=an,
})
t:Create('UIGradient',{
Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(0,0.90),
NumberSequenceKeypoint.new(1,1.0)
}),
Rotation=90,
Parent=ao,
})

local ap=t:Create('TextButton',{
Name=ai.."Btn",
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Font=Enum.Font.Code,
Text=aj,
TextColor3=Color3.fromRGB(255,255,255),
TextSize=t.FontSize-1,
ZIndex=304,
Parent=an,
Active=true,
})

return al,ap
end

local ai,aj=ah("Toggle","Toggle UI",UDim2.new(0,10,0,10))
local ak,al=ah("Lock","Unlock UI",UDim2.new(0,10,0,10+ae+(af-ae)))

local am=false

local function an(ao,ap,aq)
local ar=false
local as=nil
local at=nil
local B=nil
local C=false

ao.InputBegan:Connect(function(D)
if D.UserInputType==Enum.UserInputType.MouseButton1
or D.UserInputType==Enum.UserInputType.Touch then
ar=true
C=false
at=D.Position
B=ap.Position
as=D

local E
E=D.Changed:Connect(function()
if D.UserInputState==Enum.UserInputState.End then
ar=false
E:Disconnect()
if not C then
aq()
end
end
end)
end
end)

c.InputChanged:Connect(function(D)
if D==as and ar then
local E=D.Position-at
if E.Magnitude>3 then
C=true
end
if am and C then
ap.Position=UDim2.new(
B.X.Scale,B.X.Offset+E.X,
B.Y.Scale,B.Y.Offset+E.Y
)
end
end
end)
end

an(aj,ai,function()
t:Toggle()
end)

an(al,ak,function()
am=not am
al.Text=am and"Lock UI"or"Unlock UI"
al.TextColor3=am
and t.AccentColor
or Color3.fromRGB(255,255,255)
end)

local ao=t.UpdateColorsUsingRegistry
t.UpdateColorsUsingRegistry=function(ap)
ao(ap)
end
end

getgenv().Library=t
return t end function a.a():typeof(b())local aa=a.cache.a if not aa then aa={c=b()}a.cache.a=aa end return aa.c end end do local function aa()

local ab=game:GetService('HttpService')
local ac={}do
ac.Folder='LinoriaLibSettings'


ac.Library=nil
ac.BuiltInThemes={
['Default']={1,ab:JSONDecode('{"MainColor":"141414","AccentColor":"C6423D","OutlineColor":"2d2d2d","BackgroundColor":"111111","FontColor":"ffffff"}')},
['Fantasy']={2,ab:JSONDecode('{"MainColor":"141414","AccentColor":"b9b8e7","OutlineColor":"2d2d2d","BackgroundColor":"111111","FontColor":"ffffff"}')},
['Dracula']={3,ab:JSONDecode('{"FontColor":"f8f8f2","MainColor":"282a36","AccentColor":"bd93f9","BackgroundColor":"1e1f29","OutlineColor":"44475a"}')},
['NewBlue']={4,ab:JSONDecode('{"MainColor":"202427","AccentColor":"7b88a8","OutlineColor":"202427","BackgroundColor":"131617","FontColor":"ffffff"}')},
['Blue']={5,ab:JSONDecode('{"FontColor":"ffffff","MainColor":"181818","AccentColor":"4777b6","BackgroundColor":"141414","OutlineColor":"1f1f1f"}')},
['Primordial']={6,ab:JSONDecode('{"FontColor":"ffffff","MainColor":"181818","AccentColor":"d7a6b0","BackgroundColor":"1f1f1f","OutlineColor":"2a2a2a"}')},
['BBot']={7,ab:JSONDecode('{"FontColor":"ffffff","MainColor":"1e1e1e","AccentColor":"7e48a3","BackgroundColor":"232323","OutlineColor":"141414"}')},
['Fatality']={8,ab:JSONDecode('{"FontColor":"ffffff","MainColor":"1e1842","AccentColor":"c50754","BackgroundColor":"191335","OutlineColor":"3c355d"}')},
['Jester']={9,ab:JSONDecode('{"FontColor":"ffffff","MainColor":"242424","AccentColor":"db4467","BackgroundColor":"1c1c1c","OutlineColor":"373737"}')},
['Mint']={10,ab:JSONDecode('{"FontColor":"ffffff","MainColor":"242424","AccentColor":"3db488","BackgroundColor":"1c1c1c","OutlineColor":"373737"}')},
['Tokyo Night']={11,ab:JSONDecode('{"FontColor":"ffffff","MainColor":"191925","AccentColor":"6759b3","BackgroundColor":"16161f","OutlineColor":"323232"}')},
['Ubuntu']={12,ab:JSONDecode('{"FontColor":"ffffff","MainColor":"3e3e3e","AccentColor":"e2581e","BackgroundColor":"323232","OutlineColor":"191919"}')},
['Quartz']={13,ab:JSONDecode('{"FontColor":"ffffff","MainColor":"232330","AccentColor":"426e87","BackgroundColor":"1d1b26","OutlineColor":"27232f"}')},
}

function ac:ApplyTheme(ad)
local ae=self:GetCustomTheme(ad)
local af=ae or self.BuiltInThemes[ad]

if not af then return end



local ah=af[2]
for ai,aj in next,ae or ah do
self.Library[ai]=Color3.fromHex(aj)

if Options[ai]then
Options[ai]:SetValueRGB(Color3.fromHex(aj))
end
end

self:ThemeUpdate()
end

function ac:ThemeUpdate()

local ad={"FontColor","MainColor","AccentColor","BackgroundColor","OutlineColor"}
for ae,af in next,ad do
if Options and Options[af]then
self.Library[af]=Options[af].Value
end
end

self.Library.AccentColorDark=self.Library:GetDarkerColor(self.Library.AccentColor);
self.Library:UpdateColorsUsingRegistry()
end

function ac:LoadDefault()
local ad='Default'
local ae=isfile(self.Folder..'/themes/default.txt')and readfile(self.Folder..'/themes/default.txt')

local af=true
if ae then
if self.BuiltInThemes[ae]then
ad=ae
elseif self:GetCustomTheme(ae)then
ad=ae
af=false;
end
elseif self.BuiltInThemes[self.DefaultTheme]then
ad=self.DefaultTheme
end

if af then
Options.ThemeManager_ThemeList:SetValue(ad)
else
self:ApplyTheme(ad)
end
end

function ac:SaveDefault(ad)
writefile(self.Folder..'/themes/default.txt',ad)
end

function ac:CreateThemeManager(ad)
ad:AddLabel('Background color'):AddColorPicker('BackgroundColor',{Default=self.Library.BackgroundColor});
ad:AddLabel('Main color'):AddColorPicker('MainColor',{Default=self.Library.MainColor});
ad:AddLabel('Accent color'):AddColorPicker('AccentColor',{Default=self.Library.AccentColor});
ad:AddLabel('Outline color'):AddColorPicker('OutlineColor',{Default=self.Library.OutlineColor});
ad:AddLabel('Font color'):AddColorPicker('FontColor',{Default=self.Library.FontColor});

local ae={}
for af,ah in next,self.BuiltInThemes do
table.insert(ae,af)
end

table.sort(ae,function(af,ah)return self.BuiltInThemes[af][1]<self.BuiltInThemes[ah][1]end)

ad:AddDivider()
ad:AddDropdown('ThemeManager_ThemeList',{Text='Theme list',Values=ae,Default=1})

ad:AddButton('Set as default',function()
self:SaveDefault(Options.ThemeManager_ThemeList.Value)
self.Library:Notify(string.format('Set default theme to %q',Options.ThemeManager_ThemeList.Value))
end)

Options.ThemeManager_ThemeList:OnChanged(function()
self:ApplyTheme(Options.ThemeManager_ThemeList.Value)
end)

ad:AddDivider()
ad:AddInput('ThemeManager_CustomThemeName',{Text='Custom theme name'})
ad:AddDropdown('ThemeManager_CustomThemeList',{Text='Custom themes',Values=self:ReloadCustomThemes(),AllowNull=true,Default=1})
ad:AddDivider()

ad:AddButton('Save theme',function()
self:SaveCustomTheme(Options.ThemeManager_CustomThemeName.Value)

Options.ThemeManager_CustomThemeList:SetValues(self:ReloadCustomThemes())
Options.ThemeManager_CustomThemeList:SetValue(nil)
end):AddButton('Load theme',function()
self:ApplyTheme(Options.ThemeManager_CustomThemeList.Value)
end)

ad:AddButton('Refresh list',function()
Options.ThemeManager_CustomThemeList:SetValues(self:ReloadCustomThemes())
Options.ThemeManager_CustomThemeList:SetValue(nil)
end)

ad:AddButton('Set as default',function()
if Options.ThemeManager_CustomThemeList.Value~=nil and Options.ThemeManager_CustomThemeList.Value~=''then
self:SaveDefault(Options.ThemeManager_CustomThemeList.Value)
self.Library:Notify(string.format('Set default theme to %q',Options.ThemeManager_CustomThemeList.Value))
end
end)

ac:LoadDefault()

local function af()
self:ThemeUpdate()
end

Options.BackgroundColor:OnChanged(af)
Options.MainColor:OnChanged(af)
Options.AccentColor:OnChanged(af)
Options.OutlineColor:OnChanged(af)
Options.FontColor:OnChanged(af)
end

function ac:GetCustomTheme(ad)
local ae=self.Folder..'/themes/'..ad
if not isfile(ae)then
return nil
end

local af=readfile(ae)
local ah,ai=pcall(ab.JSONDecode,ab,af)

if not ah then
return nil
end

return ai
end

function ac:SaveCustomTheme(ad)
if ad:gsub(' ','')==''then
return self.Library:Notify('Invalid file name for theme (empty)',3)
end

local ae={}
local af={"FontColor","MainColor","AccentColor","BackgroundColor","OutlineColor"}

for ah,ai in next,af do
ae[ai]=Options[ai].Value:ToHex()
end

writefile(self.Folder..'/themes/'..ad..'.json',ab:JSONEncode(ae))
end

function ac:ReloadCustomThemes()
local ad=listfiles(self.Folder..'/themes')

local ae={}
for af=1,#ad do
local ah=ad[af]
if ah:sub(-5)=='.json'then


local ai=ah:find('.json',1,true)
local aj=ah:sub(ai,ai)

while aj~='/'and aj~='\\'and aj~=''do
ai=ai-1
aj=ah:sub(ai,ai)
end

if aj=='/'or aj=='\\'then
table.insert(ae,ah:sub(ai+1))
end
end
end

return ae
end

function ac:SetLibrary(ad)
self.Library=ad
end

function ac:BuildFolderTree()
local ad={}




local ae=self.Folder:split('/')
for af=1,#ae do
ad[#ad+1]=table.concat(ae,'/',1,af)
end

table.insert(ad,self.Folder..'/themes')
table.insert(ad,self.Folder..'/settings')

for af=1,#ad do
local ah=ad[af]
if not isfolder(ah)then
makefolder(ah)
end
end
end

function ac:SetFolder(ad)
self.Folder=ad
self:BuildFolderTree()
end

function ac:CreateGroupBox(ad)
assert(self.Library,'Must set ThemeManager.Library first!')
return ad:AddLeftGroupbox('Themes')
end

function ac:ApplyToTab(ad)
assert(self.Library,'Must set ThemeManager.Library first!')
local ae=self:CreateGroupBox(ad)
self:CreateThemeManager(ae)
end

function ac:ApplyToGroupbox(ad)
assert(self.Library,'Must set ThemeManager.Library first!')
self:CreateThemeManager(ad)
end

ac:BuildFolderTree()
end

return ac end function a.b():typeof(aa())local ab=a.cache.b if not ab then ab={c=aa()}a.cache.b=ab end return ab.c end end do local function aa()

local ab=game:GetService('HttpService')

local ac={}do
ac.Folder='LinoriaLibSettings'
ac.Ignore={}
ac.Parser={
Toggle={
Save=function(ad,ae)
return{type='Toggle',idx=ad,value=ae.Value}
end,
Load=function(ad,ae)
if Toggles[ad]then
Toggles[ad]:SetValue(ae.value)
end
end,
},
Slider={
Save=function(ad,ae)
return{type='Slider',idx=ad,value=tostring(ae.Value)}
end,
Load=function(ad,ae)
if Options[ad]then
Options[ad]:SetValue(ae.value)
end
end,
},
Dropdown={
Save=function(ad,ae)
return{type='Dropdown',idx=ad,value=ae.Value,mutli=ae.Multi}
end,
Load=function(ad,ae)
if Options[ad]then
Options[ad]:SetValue(ae.value)
end
end,
},
ColorPicker={
Save=function(ad,ae)
return{type='ColorPicker',idx=ad,value=ae.Value:ToHex(),transparency=ae.Transparency}
end,
Load=function(ad,ae)
if Options[ad]then
Options[ad]:SetValueRGB(Color3.fromHex(ae.value),Options[ad].HasTransparency and ae.transparency or 0)
end
end,
},
KeyPicker={
Save=function(ad,ae)
return{type='KeyPicker',idx=ad,mode=ae.Mode,key=ae.Value}
end,
Load=function(ad,ae)
if Options[ad]then
Options[ad]:SetValue({ae.key,ae.mode})
end
end,
},

Input={
Save=function(ad,ae)
return{type='Input',idx=ad,text=ae.Value}
end,
Load=function(ad,ae)
if Options[ad]and type(ae.text)=='string'then
Options[ad]:SetValue(ae.text)
end
end,
},
}

function ac:SetIgnoreIndexes(ad)
for ae,af in next,ad do
self.Ignore[af]=true
end
end

function ac:SetFolder(ad)
self.Folder=ad;
self:BuildFolderTree()
end

function ac:Save(ad)
if(not ad)then
return false,'no config file is selected'
end

local ae=self.Folder..'/settings/'..ad..'.json'

local af={
objects={}
}

for ah,ai in next,Toggles do
if self.Ignore[ah]then continue end

table.insert(af.objects,self.Parser[ai.Type].Save(ah,ai))
end

for ah,ai in next,Options do
if not self.Parser[ai.Type]then continue end
if self.Ignore[ah]then continue end

table.insert(af.objects,self.Parser[ai.Type].Save(ah,ai))
end

local ah,ai=pcall(ab.JSONEncode,ab,af)
if not ah then
return false,'failed to encode data'
end

writefile(ae,ai)
return true
end

function ac:Load(ad)
if(not ad)then
return false,'no config file is selected'
end

local ae=self.Folder..'/settings/'..ad..'.json'
if not isfile(ae)then return false,'invalid file'end

local af,ah=pcall(ab.JSONDecode,ab,readfile(ae))
if not af then return false,'decode error'end

for ai,aj in next,ah.objects do
if self.Parser[aj.type]then
task.spawn(function()self.Parser[aj.type].Load(aj.idx,aj)end)
end
end

return true
end

function ac:IgnoreThemeSettings()
self:SetIgnoreIndexes({
"BackgroundColor","MainColor","AccentColor","OutlineColor","FontColor",
"ThemeManager_ThemeList",'ThemeManager_CustomThemeList','ThemeManager_CustomThemeName',
})
end

function ac:BuildFolderTree()
local ad={
self.Folder,
self.Folder..'/themes',
self.Folder..'/settings'
}

for ae=1,#ad do
local af=ad[ae]
if not isfolder(af)then
makefolder(af)
end
end
end

function ac:RefreshConfigList()
local ad=listfiles(self.Folder..'/settings')

local ae={}
for af=1,#ad do
local ah=ad[af]
if ah:sub(-5)=='.json'then


local ai=ah:find('.json',1,true)
local aj=ai

local ak=ah:sub(ai,ai)
while ak~='/'and ak~='\\'and ak~=''do
ai=ai-1
ak=ah:sub(ai,ai)
end

if ak=='/'or ak=='\\'then
table.insert(ae,ah:sub(ai+1,aj-1))
end
end
end

return ae
end

function ac:SetLibrary(ad)
self.Library=ad
end

function ac:LoadAutoloadConfig()
if isfile(self.Folder..'/settings/autoload.txt')then
local ad=readfile(self.Folder..'/settings/autoload.txt')

local ae,af=self:Load(ad)
if not ae and not SILENT then
return self.Library:Notify('Failed to load autoload config: '..af)
end
if not SILENT then
self.Library:Notify(string.format('Auto loaded config %q',ad))
end
end
end


function ac:BuildConfigSection(ad)
assert(self.Library,'Must set SaveManager.Library')

local ae=ad:AddRightGroupbox('Configuration')

ae:AddInput('SaveManager_ConfigName',{Text='Config name'})
ae:AddDropdown('SaveManager_ConfigList',{Text='Config list',Values=self:RefreshConfigList(),AllowNull=true})

ae:AddDivider()

ae:AddButton('Create config',function()
local af=Options.SaveManager_ConfigName.Value

if af:gsub(' ','')==''then
return self.Library:Notify('Invalid config name (empty)',2)
end

local ah,ai=self:Save(af)
if not ah then
return self.Library:Notify('Failed to save config: '..ai)
end

self.Library:Notify(string.format('Created config %q',af))

Options.SaveManager_ConfigList:SetValues(self:RefreshConfigList())
Options.SaveManager_ConfigList:SetValue(nil)
end):AddButton('Load config',function()
local af=Options.SaveManager_ConfigList.Value

local ah,ai=self:Load(af)
if not ah then
return self.Library:Notify('Failed to load config: '..ai)
end

self.Library:Notify(string.format('Loaded config %q',af))
end)

ae:AddButton('Overwrite config',function()
local af=Options.SaveManager_ConfigList.Value

local ah,ai=self:Save(af)
if not ah then
return self.Library:Notify('Failed to overwrite config: '..ai)
end

self.Library:Notify(string.format('Overwrote config %q',af))
end)

ae:AddButton('Refresh list',function()
Options.SaveManager_ConfigList:SetValues(self:RefreshConfigList())
Options.SaveManager_ConfigList:SetValue(nil)
end)

ae:AddButton('Set autoload',function()
local af=Options.SaveManager_ConfigList.Value
if(not af)then
return
end;
writefile(self.Folder..'/settings/autoload.txt',af)
ac.AutoloadLabel:SetText('Current autoload config: '..af)
self.Library:Notify(string.format('Set %q to auto load',af))
end):AddButton('Remove autoload',function()
local af=Options.SaveManager_ConfigList.Value
if(isfile(self.Folder..'/settings/autoload.txt'))then
delfile(self.Folder..'/settings/autoload.txt');
end;
ac.AutoloadLabel:SetText('Current autoload config: none')
self.Library:Notify("removed autoload");
end)

ac.AutoloadLabel=ae:AddLabel('Current autoload config: none',true)

if isfile(self.Folder..'/settings/autoload.txt')then
local af=readfile(self.Folder..'/settings/autoload.txt')
ac.AutoloadLabel:SetText('Current autoload config: '..af)
end

ac:SetIgnoreIndexes({'SaveManager_ConfigList','SaveManager_ConfigName'})
end

ac:BuildFolderTree()
end
getgenv().SaveManager=ac;
return ac end function a.c():typeof(aa())local ab=a.cache.c if not ab then ab={c=aa()}a.cache.c=ab end return ab.c end end do local function aa()
































































local ab=game:GetService("Players")
local ac=game:GetService("RunService")
local ad=game:GetService("ReplicatedStorage")

local ae=ab.LocalPlayer

local af=require(ad:WaitForChild("References"))
local ah=require(af.PlayerScripts:WaitForChild("Secondary"):WaitForChild("TravelHandler"))




local ai=50
local aj=3
local ak=45
local al=120
local am=0.5
local an=0.25

local ao=40
local ap=2
local aq=20
local ar=2
local as=3

local at=false
local b=false
local c=false







local d={
["Blizzard Island"]={
{cf=CFrame.new(-122.393,15.406,-3258.634,-0.023,-0.000,-1.000,-0.000,1.000,-0.000,1.000,0.000,-0.023),wait=1},
{cf=CFrame.new(-115.337,15.511,-3281.885,-0.132,0.000,-0.991,-0.000,1.000,0.000,0.991,0.000,-0.132),wait=1},
{cf=CFrame.new(47.830,15.406,-3260.054,-0.133,-0.000,-0.991,0.000,1.000,-0.000,0.991,-0.000,-0.133),wait=1},
{cf=CFrame.new(63.777,17.658,-3453.425,0.998,-0.000,-0.070,0.000,1.000,0.000,0.070,-0.000,0.998),wait=1},
{cf=CFrame.new(105.043,15.406,-3518.603,0.845,-0.000,-0.535,0.000,1.000,-0.000,0.535,0.000,0.845),wait=3},
{cf=CFrame.new(126.840,15.354,-3657.303,0.986,-0.000,-0.170,-0.000,1.000,-0.000,0.170,0.000,0.986),wait=3},
{cf=CFrame.new(162.984,30.037,-3864.126,0.985,0.000,-0.173,0.000,1.000,0.000,0.173,-0.000,0.985),wait=3},
{cf=CFrame.new(442.486,33.007,-3825.514,-0.194,-0.000,-0.981,-0.000,1.000,-0.000,0.981,-0.000,-0.194),wait=3},
{cf=CFrame.new(704.918,37.132,-3574.716,-0.562,0.000,0.827,-0.000,1.000,-0.000,-0.827,-0.000,-0.562),wait=3},
{cf=CFrame.new(732.179,37.209,-3593.913,0.696,-0.000,-0.718,-0.000,1.000,-0.000,0.718,0.000,0.696),wait=3},
{cf=CFrame.new(939.213,15.262,-3449.672,-0.410,0.000,-0.912,0.000,1.000,0.000,0.912,0.000,-0.410),wait=3},
{cf=CFrame.new(1187.685,20.067,-3436.361,-0.040,-0.000,-0.999,0.000,1.000,-0.000,0.999,-0.000,-0.040),wait=3},
{cf=CFrame.new(1206.640,19.148,-3588.317,0.995,0.000,-0.095,-0.000,1.000,-0.000,0.095,0.000,0.995),wait=3},
{cf=CFrame.new(1154.620,19.188,-3326.730,-0.988,0.000,0.156,0.000,1.000,-0.000,-0.156,-0.000,-0.988),wait=3},
{cf=CFrame.new(950.325,15.406,-3339.436,0.049,0.000,0.999,0.000,1.000,-0.000,-0.999,0.000,0.049),wait=3},
{cf=CFrame.new(730.456,15.406,-3358.433,0.083,0.000,0.997,0.000,1.000,-0.000,-0.997,0.000,0.083),wait=3},
{cf=CFrame.new(672.165,15.406,-3294.206,-0.740,-0.000,0.673,-0.000,1.000,0.000,-0.673,0.000,-0.740),wait=3},
{cf=CFrame.new(649.522,15.406,-3269.130,-0.742,-0.000,0.670,-0.000,1.000,0.000,-0.670,0.000,-0.742),wait=3},
{cf=CFrame.new(27.244,15.499,-3412.575,0.224,0.000,0.975,0.000,1.000,-0.000,-0.975,0.000,0.224),wait=3},
{cf=CFrame.new(-89.992,65.624,-3479.182,0.485,0.000,0.874,-0.000,1.000,0.000,-0.874,-0.000,0.485),wait=3},
{cf=CFrame.new(-194.618,92.999,-3508.425,0.373,-0.000,0.928,0.000,1.000,0.000,-0.928,-0.000,0.373),wait=3},
{cf=CFrame.new(-191.049,83.428,-3552.132,-0.861,-0.000,0.509,-0.000,1.000,0.000,-0.509,0.000,-0.861),wait=3},
{cf=CFrame.new(-284.268,93.724,-3515.879,-0.157,-0.000,0.988,0.000,1.000,0.000,-0.988,0.000,-0.157),wait=3},
{cf=CFrame.new(-349.128,93.003,-3514.202,-0.086,-0.000,0.996,0.000,1.000,0.000,-0.996,0.000,-0.086),wait=3},
{cf=CFrame.new(-420.660,93.151,-3507.401,-0.103,0.000,0.995,-0.000,1.000,-0.000,-0.995,-0.000,-0.103),wait=3},
{cf=CFrame.new(-627.160,45.398,-3494.014,0.023,-0.000,1.000,-0.000,1.000,0.000,-1.000,-0.000,0.023),wait=3},
{cf=CFrame.new(-804.082,61.000,-3503.865,0.019,-0.000,1.000,0.000,1.000,0.000,-1.000,0.000,0.019),wait=3},
{cf=CFrame.new(-1052.607,109.402,-3533.899,0.248,-0.000,0.969,0.000,1.000,0.000,-0.969,0.000,0.248),wait=3},
{cf=CFrame.new(-1108.499,79.476,-3682.664,0.943,0.000,0.334,-0.000,1.000,-0.000,-0.334,0.000,0.943),wait=3},
{cf=CFrame.new(-1122.066,48.430,-3795.443,1.000,-0.000,0.002,0.000,1.000,-0.000,-0.002,0.000,1.000),wait=3},
{cf=CFrame.new(-1097.534,14.406,-3922.115,0.846,0.000,-0.533,-0.000,1.000,-0.000,0.533,0.000,0.846),wait=3},
{cf=CFrame.new(-811.549,14.406,-3898.452,0.503,-0.000,0.865,0.000,1.000,0.000,-0.865,-0.000,0.503),wait=3},
{cf=CFrame.new(-731.186,14.406,-3842.468,-0.907,0.000,0.421,0.000,1.000,0.000,-0.421,0.000,-0.907),wait=3},
{cf=CFrame.new(-745.230,44.705,-4059.568,0.985,0.000,-0.174,-0.000,1.000,0.000,0.174,-0.000,0.985),wait=3},
{cf=CFrame.new(-743.598,61.000,-4104.440,0.989,-0.000,-0.149,0.000,1.000,-0.000,0.149,0.000,0.989),wait=3},
{cf=CFrame.new(-639.216,61.000,-4095.069,-0.089,-0.000,-0.996,-0.000,1.000,-0.000,0.996,-0.000,-0.089),wait=3},
{cf=CFrame.new(-547.679,61.721,-4106.535,0.120,0.000,-0.993,-0.000,1.000,0.000,0.993,0.000,0.120),wait=3},
{cf=CFrame.new(-504.908,47.010,-4055.070,-0.871,0.000,0.491,-0.000,1.000,-0.000,-0.491,-0.000,-0.871),wait=3},
{cf=CFrame.new(-431.978,43.903,-4084.200,0.331,0.000,-0.944,0.000,1.000,0.000,0.944,-0.000,0.331),wait=3},
{cf=CFrame.new(-356.317,19.890,-4110.605,0.329,0.000,-0.944,0.000,1.000,0.000,0.944,-0.000,0.329),wait=3},
{cf=CFrame.new(-229.676,15.194,-4111.694,-0.185,0.000,-0.983,0.000,1.000,0.000,0.983,0.000,-0.185),wait=3},
{cf=CFrame.new(-43.327,15.406,-4042.713,-0.423,-0.000,-0.906,0.000,1.000,-0.000,0.906,-0.000,-0.423),wait=3},
{cf=CFrame.new(-29.110,15.406,-4001.263,-0.942,0.000,-0.336,-0.000,1.000,0.000,0.336,0.000,-0.942),wait=3},
{cf=CFrame.new(144.689,17.883,-3494.550,-0.946,0.000,-0.324,0.000,1.000,0.000,0.324,0.000,-0.946),wait=3},
{cf=CFrame.new(36.165,15.103,-3335.895,-0.765,-0.000,0.644,-0.000,1.000,0.000,-0.644,0.000,-0.765),wait=3},
{cf=CFrame.new(-7.011,15.415,-3290.338,-0.601,0.000,0.799,-0.000,1.000,-0.000,-0.799,-0.000,-0.601),wait=3},
{cf=CFrame.new(-80.135,15.406,-3280.300,-0.137,-0.000,0.991,0.000,1.000,0.000,-0.991,0.000,-0.137),wait=3},
{cf=CFrame.new(-309.609,15.406,-3283.778,0.022,-0.000,1.000,0.000,1.000,0.000,-1.000,-0.000,0.022),wait=3},
},
["Forest Island"]={
{cf=CFrame.new(-7161.933,18.953,4573.525,0.124,0.000,0.992,-0.000,1.000,-0.000,-0.992,-0.000,0.124),wait=1},
{cf=CFrame.new(-7275.285,19.337,4564.136,0.082,-0.000,0.997,-0.000,1.000,0.000,-0.997,-0.000,0.082),wait=1},
{cf=CFrame.new(-7410.048,28.766,4497.371,0.444,-0.000,0.896,-0.000,1.000,0.000,-0.896,-0.000,0.444),wait=1},
{cf=CFrame.new(-7468.686,28.766,4499.082,-0.028,-0.000,1.000,-0.000,1.000,0.000,-1.000,0.000,-0.028),wait=1},
{cf=CFrame.new(-7467.310,28.766,4357.366,1.000,0.000,-0.008,-0.000,1.000,0.000,0.008,-0.000,1.000),wait=3},
{cf=CFrame.new(-7445.001,28.766,4318.132,0.869,0.000,-0.495,0.000,1.000,0.000,0.495,-0.000,0.869),wait=3},
{cf=CFrame.new(-7470.352,28.766,4271.511,0.879,-0.000,0.477,0.000,1.000,0.000,-0.477,-0.000,0.879),wait=3},
{cf=CFrame.new(-7602.797,37.406,4214.019,0.399,0.000,0.917,-0.000,1.000,-0.000,-0.917,0.000,0.399),wait=3},
{cf=CFrame.new(-7614.020,37.000,4164.061,0.976,-0.000,0.219,-0.000,1.000,0.000,-0.219,-0.000,0.976),wait=3},
{cf=CFrame.new(-7604.378,40.075,4099.514,0.988,0.000,-0.155,0.000,1.000,0.000,0.155,-0.000,0.988),wait=3},
{cf=CFrame.new(-7543.989,37.403,4105.784,-0.104,-0.000,-0.995,0.000,1.000,-0.000,0.995,-0.000,-0.104),wait=3},
{cf=CFrame.new(-7526.982,33.795,4113.094,0.395,0.000,0.919,0.000,1.000,-0.000,-0.919,0.000,0.395),wait=3},
{cf=CFrame.new(-7484.113,28.766,4134.396,-0.498,-0.000,-0.867,-0.000,1.000,-0.000,0.867,-0.000,-0.498),wait=3},
{cf=CFrame.new(-7508.760,28.766,4127.321,0.209,-0.000,0.978,0.000,1.000,0.000,-0.978,-0.000,0.209),wait=3},
{cf=CFrame.new(-7527.164,32.195,4117.340,0.477,-0.000,0.879,-0.000,1.000,0.000,-0.879,-0.000,0.477),wait=3},
{cf=CFrame.new(-7564.589,38.299,4097.039,0.477,0.000,0.879,0.000,1.000,-0.000,-0.879,0.000,0.477),wait=3},
{cf=CFrame.new(-7592.002,44.716,4065.217,0.758,0.000,0.653,-0.000,1.000,-0.000,-0.653,0.000,0.758),wait=3},
{cf=CFrame.new(-7607.587,44.935,4014.130,0.957,-0.000,0.291,-0.000,1.000,0.000,-0.291,-0.000,0.957),wait=3},
{cf=CFrame.new(-7678.571,40.214,3971.148,0.518,-0.000,0.855,0.000,1.000,0.000,-0.855,-0.000,0.518),wait=3},
{cf=CFrame.new(-7784.123,37.006,3957.596,0.127,-0.000,0.992,-0.000,1.000,0.000,-0.992,-0.000,0.127),wait=3},
{cf=CFrame.new(-7934.979,48.364,4074.859,-0.672,-0.000,0.741,0.000,1.000,0.000,-0.741,0.000,-0.672),wait=3},
{cf=CFrame.new(-7913.608,45.672,4153.342,-0.964,0.000,-0.265,-0.000,1.000,0.000,0.265,0.000,-0.964),wait=3},
{cf=CFrame.new(-8013.870,47.808,4109.004,0.409,-0.000,0.913,-0.000,1.000,0.000,-0.913,-0.000,0.409),wait=3},
{cf=CFrame.new(-8090.021,37.000,3926.251,0.985,-0.000,0.173,-0.000,1.000,0.000,-0.173,-0.000,0.985),wait=3},
{cf=CFrame.new(-8091.179,28.653,3842.593,0.999,0.000,-0.051,-0.000,1.000,0.000,0.051,-0.000,0.999),wait=3},
{cf=CFrame.new(-8064.498,21.000,3763.143,0.985,0.000,-0.170,0.000,1.000,0.000,0.170,-0.000,0.985),wait=3},
{cf=CFrame.new(-8028.216,21.000,3681.362,0.914,0.000,-0.405,0.000,1.000,0.000,0.405,-0.000,0.914),wait=3},
{cf=CFrame.new(-7985.894,20.941,3675.713,0.139,0.000,-0.990,0.000,1.000,0.000,0.990,-0.000,0.139),wait=3},
{cf=CFrame.new(-7931.494,20.286,3617.080,0.708,0.000,-0.706,0.000,1.000,0.000,0.706,-0.000,0.708),wait=3},
{cf=CFrame.new(-7848.732,19.480,3558.365,0.809,-0.000,-0.588,0.000,1.000,-0.000,0.588,0.000,0.809),wait=3},
{cf=CFrame.new(-7822.124,31.828,3510.332,0.875,-0.000,-0.485,-0.000,1.000,-0.000,0.485,0.000,0.875),wait=3},
{cf=CFrame.new(-7788.881,35.894,3488.911,0.542,0.000,-0.841,-0.000,1.000,0.000,0.841,-0.000,0.542),wait=3},
{cf=CFrame.new(-7781.866,36.734,3484.389,0.542,-0.000,-0.841,0.000,1.000,-0.000,0.841,0.000,0.542),wait=3},
{cf=CFrame.new(-7785.246,36.734,3480.517,0.820,0.000,0.573,0.000,1.000,-0.000,-0.573,0.000,0.820),wait=3},
{cf=CFrame.new(-7750.839,40.531,3450.545,0.657,-0.000,-0.754,0.000,1.000,-0.000,0.754,0.000,0.657),wait=3},
{cf=CFrame.new(-7739.104,40.531,3439.678,0.680,-0.000,-0.733,0.000,1.000,-0.000,0.733,-0.000,0.680),wait=3},
{cf=CFrame.new(-7701.225,35.527,3404.375,0.680,-0.000,-0.733,0.000,1.000,-0.000,0.733,0.000,0.680),wait=3},
{cf=CFrame.new(-7701.835,35.656,3396.820,0.987,0.000,0.158,-0.000,1.000,0.000,-0.158,-0.000,0.987),wait=3},
{cf=CFrame.new(-7676.714,33.643,3376.480,0.380,-0.000,-0.925,-0.000,1.000,-0.000,0.925,0.000,0.380),wait=3},
{cf=CFrame.new(-7641.872,29.561,3362.792,0.366,0.000,-0.931,0.000,1.000,0.000,0.931,-0.000,0.366),wait=3},
{cf=CFrame.new(-7562.809,17.001,3331.730,0.366,0.000,-0.931,0.000,1.000,0.000,0.931,-0.000,0.366),wait=3},
{cf=CFrame.new(-7571.190,18.165,3278.358,0.986,0.000,0.166,0.000,1.000,-0.000,-0.166,0.000,0.986),wait=3},
{cf=CFrame.new(-7686.082,17.564,3188.358,0.525,0.000,0.851,0.000,1.000,-0.000,-0.851,0.000,0.525),wait=3},
{cf=CFrame.new(-7764.031,21.000,3224.726,-0.440,-0.000,0.898,-0.000,1.000,0.000,-0.898,0.000,-0.440),wait=3},
{cf=CFrame.new(-7878.739,29.000,3274.178,-0.388,0.000,0.922,-0.000,1.000,-0.000,-0.922,-0.000,-0.388),wait=3},
{cf=CFrame.new(-8039.863,22.879,3318.163,-0.257,-0.000,0.966,-0.000,1.000,0.000,-0.966,-0.000,-0.257),wait=3},
{cf=CFrame.new(-8056.905,20.982,3292.657,0.834,0.000,0.552,-0.000,1.000,-0.000,-0.552,0.000,0.834),wait=3},
{cf=CFrame.new(-8040.998,31.965,3178.032,-0.990,0.000,0.141,0.000,1.000,-0.000,-0.141,-0.000,-0.990),wait=3},
{cf=CFrame.new(-8037.527,30.098,3153.550,0.990,-0.000,-0.141,-0.000,1.000,-0.000,0.141,0.000,0.990),wait=3},
{cf=CFrame.new(-8030.944,20.608,3107.406,0.990,0.000,-0.141,0.000,1.000,0.000,0.141,-0.000,0.990),wait=3},
{cf=CFrame.new(-8015.867,25.000,3011.973,0.988,0.000,-0.156,-0.000,1.000,-0.000,0.156,0.000,0.988),wait=3},
{cf=CFrame.new(-8059.958,25.000,2916.456,0.902,0.000,0.431,0.000,1.000,-0.000,-0.431,0.000,0.902),wait=3},
{cf=CFrame.new(-8106.123,17.000,2697.444,0.980,0.000,0.199,0.000,1.000,-0.000,-0.199,0.000,0.980),wait=3},
{cf=CFrame.new(-7917.370,17.000,2650.840,0.198,-0.000,-0.980,-0.000,1.000,-0.000,0.980,0.000,0.198),wait=3},
{cf=CFrame.new(-7894.509,17.428,2729.757,-0.961,-0.000,-0.277,-0.000,1.000,-0.000,0.277,-0.000,-0.961),wait=3},
{cf=CFrame.new(-7768.893,18.663,2705.988,0.187,0.000,-0.982,0.000,1.000,0.000,0.982,-0.000,0.187),wait=3},
{cf=CFrame.new(-7752.204,18.685,2669.843,0.908,-0.000,-0.419,0.000,1.000,-0.000,0.419,0.000,0.908),wait=3},
{cf=CFrame.new(-7731.222,17.000,2608.297,0.950,0.000,-0.314,-0.000,1.000,0.000,0.314,-0.000,0.950),wait=3},
{cf=CFrame.new(-7530.070,17.000,2591.471,0.082,0.000,-0.997,-0.000,1.000,0.000,0.997,-0.000,0.082),wait=3},
{cf=CFrame.new(-7510.285,21.819,2625.322,-0.863,-0.000,-0.506,0.000,1.000,-0.000,0.506,-0.000,-0.863),wait=3},
{cf=CFrame.new(-7485.146,26.679,2713.954,-0.966,-0.000,-0.259,-0.000,1.000,-0.000,0.259,-0.000,-0.966),wait=3},
{cf=CFrame.new(-7540.261,25.826,2775.948,-0.747,0.000,0.665,0.000,1.000,-0.000,-0.665,-0.000,-0.747),wait=3},
{cf=CFrame.new(-7599.082,24.921,2842.031,-0.747,0.000,0.665,0.000,1.000,-0.000,-0.665,-0.000,-0.747),wait=3},
{cf=CFrame.new(-7637.085,24.998,2873.484,-0.553,-0.000,0.833,-0.000,1.000,0.000,-0.833,0.000,-0.553),wait=3},
{cf=CFrame.new(-7672.800,24.513,2899.970,-0.624,-0.000,0.781,-0.000,1.000,0.000,-0.781,0.000,-0.624),wait=3},
{cf=CFrame.new(-7743.327,21.145,2967.293,-0.767,0.000,0.641,0.000,1.000,-0.000,-0.641,-0.000,-0.767),wait=3},
{cf=CFrame.new(-7765.283,22.078,3012.217,-0.948,-0.000,0.317,-0.000,1.000,0.000,-0.317,0.000,-0.948),wait=3},
{cf=CFrame.new(-7785.818,21.000,3073.501,-0.948,0.000,0.317,0.000,1.000,-0.000,-0.317,-0.000,-0.948),wait=3},
{cf=CFrame.new(-7837.608,21.000,3038.731,0.559,-0.000,0.829,-0.000,1.000,0.000,-0.829,-0.000,0.559),wait=3},
{cf=CFrame.new(-7862.288,20.969,3028.042,0.251,0.000,0.968,0.000,1.000,-0.000,-0.968,0.000,0.251),wait=3},
{cf=CFrame.new(-7888.994,20.981,3024.204,0.072,0.000,0.997,-0.000,1.000,-0.000,-0.997,0.000,0.072),wait=3},
{cf=CFrame.new(-8019.414,24.968,3024.449,-0.047,0.000,0.999,-0.000,1.000,-0.000,-0.999,-0.000,-0.047),wait=3},
{cf=CFrame.new(-8084.025,22.482,3056.525,-0.515,-0.000,0.857,0.000,1.000,0.000,-0.857,0.000,-0.515),wait=3},
{cf=CFrame.new(-8140.234,21.000,3106.915,-0.704,-0.000,0.710,0.000,1.000,0.000,-0.710,0.000,-0.704),wait=3},
{cf=CFrame.new(-8156.734,21.115,3102.722,0.826,0.000,0.564,-0.000,1.000,-0.000,-0.564,0.000,0.826),wait=3},
{cf=CFrame.new(-8211.828,22.075,3038.189,0.715,-0.000,0.699,-0.000,1.000,0.000,-0.699,-0.000,0.715),wait=3},
{cf=CFrame.new(-8285.026,20.168,3058.395,-0.316,0.000,0.949,-0.000,1.000,-0.000,-0.949,-0.000,-0.316),wait=3},
{cf=CFrame.new(-8303.618,18.943,3108.053,-0.951,0.000,0.310,0.000,1.000,-0.000,-0.310,-0.000,-0.951),wait=3},
{cf=CFrame.new(-8305.959,25.363,3134.823,1.000,0.000,-0.031,-0.000,1.000,0.000,0.031,-0.000,1.000),wait=3},
{cf=CFrame.new(-8304.608,33.395,3179.712,-1.000,0.000,-0.030,-0.000,1.000,0.000,0.030,0.000,-1.000),wait=3},
{cf=CFrame.new(-8299.488,33.859,3251.410,-0.984,0.000,-0.179,0.000,1.000,0.000,0.179,0.000,-0.984),wait=3},
{cf=CFrame.new(-8286.392,38.393,3293.795,-0.927,0.000,-0.374,-0.000,1.000,0.000,0.374,0.000,-0.927),wait=3},
{cf=CFrame.new(-8274.097,40.965,3336.145,-0.961,-0.000,-0.277,-0.000,1.000,-0.000,0.277,-0.000,-0.961),wait=3},
{cf=CFrame.new(-8248.841,41.000,3404.718,-0.920,-0.000,-0.392,0.000,1.000,-0.000,0.392,-0.000,-0.920),wait=3},
{cf=CFrame.new(-8217.521,31.706,3457.307,-0.825,-0.000,-0.565,-0.000,1.000,-0.000,0.565,-0.000,-0.825),wait=3},
{cf=CFrame.new(-8178.514,18.969,3513.863,-0.823,-0.000,-0.568,-0.000,1.000,-0.000,0.568,-0.000,-0.823),wait=3},
{cf=CFrame.new(-8170.592,20.490,3564.729,-1.000,0.000,-0.029,0.000,1.000,0.000,0.029,0.000,-1.000),wait=3},
{cf=CFrame.new(-8156.266,20.993,3627.747,-0.963,0.000,-0.269,0.000,1.000,0.000,0.269,0.000,-0.963),wait=3},
{cf=CFrame.new(-8135.007,18.829,3694.182,-0.941,-0.000,-0.338,-0.000,1.000,-0.000,0.338,-0.000,-0.941),wait=3},
{cf=CFrame.new(-8177.314,18.953,3718.120,-0.484,0.000,0.875,-0.000,1.000,-0.000,-0.875,-0.000,-0.484),wait=3},
{cf=CFrame.new(-8206.673,18.953,3764.878,-0.897,0.000,0.441,-0.000,1.000,-0.000,-0.441,-0.000,-0.897),wait=3},
{cf=CFrame.new(-8243.521,18.947,3875.514,-0.967,0.000,0.256,-0.000,1.000,-0.000,-0.256,-0.000,-0.967),wait=3},
{cf=CFrame.new(-8255.753,18.953,3949.113,-0.989,-0.000,0.151,-0.000,1.000,0.000,-0.151,0.000,-0.989),wait=3},
{cf=CFrame.new(-8306.527,18.953,4113.237,-0.955,-0.000,0.298,-0.000,1.000,0.000,-0.298,0.000,-0.955),wait=3},
{cf=CFrame.new(-8294.842,18.953,4266.686,-0.984,-0.000,-0.176,0.000,1.000,-0.000,0.176,-0.000,-0.984),wait=3},
{cf=CFrame.new(-8277.896,18.953,4361.768,-0.984,-0.000,-0.176,0.000,1.000,-0.000,0.176,-0.000,-0.984),wait=3},
{cf=CFrame.new(-8234.827,18.953,4431.293,-0.782,-0.000,-0.623,0.000,1.000,-0.000,0.623,-0.000,-0.782),wait=3},
{cf=CFrame.new(-8203.129,18.953,4469.070,-0.758,0.000,-0.653,-0.000,1.000,0.000,0.653,0.000,-0.758),wait=3},
{cf=CFrame.new(-8221.331,18.953,4463.059,0.740,-0.000,0.673,-0.000,1.000,0.000,-0.673,-0.000,0.740),wait=3},
{cf=CFrame.new(-8247.527,18.953,4426.818,0.812,0.000,0.584,-0.000,1.000,-0.000,-0.584,0.000,0.812),wait=3},
{cf=CFrame.new(-8280.457,18.953,4381.265,0.812,-0.000,0.584,0.000,1.000,0.000,-0.584,-0.000,0.812),wait=3},
{cf=CFrame.new(-8291.475,18.953,4343.670,0.978,-0.000,0.207,0.000,1.000,0.000,-0.207,-0.000,0.978),wait=3},
{cf=CFrame.new(-8331.419,18.953,3985.827,0.995,-0.000,0.104,-0.000,1.000,0.000,-0.104,-0.000,0.995),wait=3},
{cf=CFrame.new(-8286.614,18.953,3883.971,0.881,0.000,-0.472,-0.000,1.000,0.000,0.472,-0.000,0.881),wait=3},
{cf=CFrame.new(-8170.482,19.381,3684.889,0.850,0.000,-0.526,0.000,1.000,0.000,0.526,-0.000,0.850),wait=3},
{cf=CFrame.new(-8149.942,18.953,3695.161,-0.420,0.000,-0.907,0.000,1.000,0.000,0.907,0.000,-0.420),wait=3},
{cf=CFrame.new(-7893.892,18.949,3688.431,0.038,0.000,-0.999,0.000,1.000,0.000,0.999,-0.000,0.038),wait=3},
{cf=CFrame.new(-7844.983,18.953,3661.729,0.487,-0.000,-0.873,0.000,1.000,-0.000,0.873,0.000,0.487),wait=3},
{cf=CFrame.new(-7828.644,22.692,3652.630,-0.159,-0.000,0.987,-0.000,1.000,0.000,-0.987,0.000,-0.159),wait=3},
{cf=CFrame.new(-7819.728,25.000,3647.666,0.538,0.000,-0.843,0.000,1.000,0.000,0.843,-0.000,0.538),wait=3},
{cf=CFrame.new(-7783.302,32.953,3627.375,0.487,0.000,-0.873,-0.000,1.000,0.000,0.873,-0.000,0.487),wait=3},
{cf=CFrame.new(-7769.977,32.901,3627.700,-0.020,0.000,-1.000,-0.000,1.000,0.000,1.000,0.000,-0.020),wait=3},
{cf=CFrame.new(-7722.511,40.715,3610.105,0.413,-0.000,-0.911,-0.000,1.000,-0.000,0.911,0.000,0.413),wait=3},
{cf=CFrame.new(-7689.850,51.593,3600.461,0.259,0.000,-0.966,-0.000,1.000,0.000,0.966,-0.000,0.259),wait=3},
{cf=CFrame.new(-7651.759,47.174,3592.043,-0.046,-0.000,-0.999,-0.000,1.000,-0.000,0.999,0.000,-0.046),wait=3},
{cf=CFrame.new(-7624.561,33.665,3596.835,-0.210,0.000,-0.978,0.000,1.000,0.000,0.978,0.000,-0.210),wait=3},
{cf=CFrame.new(-7580.448,20.987,3612.384,-0.382,-0.000,-0.924,0.000,1.000,-0.000,0.924,-0.000,-0.382),wait=3},
{cf=CFrame.new(-7528.734,22.385,3655.314,-0.968,-0.000,-0.252,0.000,1.000,-0.000,0.252,-0.000,-0.968),wait=3},
{cf=CFrame.new(-7515.738,35.834,3689.847,-0.943,-0.000,-0.331,-0.000,1.000,-0.000,0.331,-0.000,-0.943),wait=3},
{cf=CFrame.new(-7506.189,52.234,3731.721,-0.969,0.000,-0.246,0.000,1.000,0.000,0.246,0.000,-0.969),wait=3},
{cf=CFrame.new(-7502.441,61.876,3758.103,-0.997,0.000,-0.073,0.000,1.000,0.000,0.073,0.000,-0.997),wait=3},
{cf=CFrame.new(-7515.876,62.262,3768.033,-0.087,-0.000,0.996,-0.000,1.000,0.000,-0.996,0.000,-0.087),wait=3},
{cf=CFrame.new(-7544.486,72.089,3764.555,-0.978,-0.000,0.208,-0.000,1.000,-0.000,-0.208,-0.000,-0.978),wait=3},
{cf=CFrame.new(-7548.871,79.330,3733.616,0.986,-0.000,0.169,0.000,1.000,0.000,-0.169,-0.000,0.986),wait=3},
{cf=CFrame.new(-7555.453,92.150,3698.839,0.975,-0.000,0.224,-0.000,1.000,0.000,-0.224,-0.000,0.975),wait=3},
{cf=CFrame.new(-7561.944,91.983,3670.692,0.975,0.000,0.224,0.000,1.000,-0.000,-0.224,0.000,0.975),wait=3},
{cf=CFrame.new(-7599.558,95.534,3673.959,-0.224,0.000,0.975,0.000,1.000,-0.000,-0.975,-0.000,-0.224),wait=3},
{cf=CFrame.new(-7635.454,104.413,3682.206,-0.224,0.000,0.975,0.000,1.000,-0.000,-0.975,-0.000,-0.224),wait=3},
{cf=CFrame.new(-7633.813,111.562,3705.494,-0.975,-0.000,-0.224,-0.000,1.000,-0.000,0.224,-0.000,-0.975),wait=3},
{cf=CFrame.new(-7625.083,111.847,3733.876,-0.952,-0.000,-0.306,-0.000,1.000,-0.000,0.306,-0.000,-0.952),wait=3},
{cf=CFrame.new(-7612.710,111.931,3777.108,-0.979,-0.000,-0.205,0.000,1.000,-0.000,0.205,-0.000,-0.979),wait=3},
{cf=CFrame.new(-7616.748,112.113,3826.794,-0.983,0.000,0.184,-0.000,1.000,-0.000,-0.184,-0.000,-0.983),wait=3},
{cf=CFrame.new(-7614.161,108.435,3848.672,0.986,-0.000,-0.170,-0.000,1.000,-0.000,0.170,0.000,0.986),wait=3},
{cf=CFrame.new(-7615.802,98.369,3866.489,-0.980,0.000,-0.197,0.000,1.000,0.000,0.197,-0.000,-0.980),wait=3},
{cf=CFrame.new(-7629.727,90.669,3875.634,-0.550,-0.000,0.835,-0.000,1.000,0.000,-0.835,0.000,-0.550),wait=3},
{cf=CFrame.new(-7639.770,83.840,3881.202,-0.485,-0.000,0.874,-0.000,1.000,0.000,-0.874,0.000,-0.485),wait=3},
{cf=CFrame.new(-7651.220,72.970,3894.701,-0.796,0.000,0.605,0.000,1.000,-0.000,-0.605,-0.000,-0.796),wait=3},
{cf=CFrame.new(-7656.580,68.663,3903.668,-0.757,-0.000,0.654,-0.000,1.000,0.000,-0.654,0.000,-0.757),wait=3},
{cf=CFrame.new(-7664.419,63.592,3910.920,-0.767,-0.000,0.642,-0.000,1.000,0.000,-0.642,0.000,-0.767),wait=3},
{cf=CFrame.new(-7667.648,37.436,3915.487,-0.813,-0.000,0.583,0.000,1.000,0.000,-0.583,0.000,-0.813),wait=3},
{cf=CFrame.new(-7645.009,37.419,3927.289,0.529,-0.000,0.849,-0.000,1.000,0.000,-0.849,-0.000,0.529),wait=3},
{cf=CFrame.new(-7701.634,40.998,3951.648,-0.253,0.000,0.967,-0.000,1.000,-0.000,-0.967,-0.000,-0.253),wait=3},
{cf=CFrame.new(-7827.863,45.000,4003.552,-0.589,-0.000,0.808,0.000,1.000,0.000,-0.808,0.000,-0.589),wait=3},
{cf=CFrame.new(-7880.038,45.000,4036.510,-0.524,0.000,0.852,-0.000,1.000,-0.000,-0.852,-0.000,-0.524),wait=3},
{cf=CFrame.new(-7918.308,46.722,4079.025,-0.811,-0.000,0.585,-0.000,1.000,0.000,-0.585,0.000,-0.811),wait=3},
{cf=CFrame.new(-7964.959,45.600,4171.108,-0.910,0.000,0.414,0.000,1.000,-0.000,-0.414,-0.000,-0.910),wait=3},
{cf=CFrame.new(-8009.990,49.109,4269.837,-0.910,0.000,0.414,0.000,1.000,-0.000,-0.414,-0.000,-0.910),wait=3},
{cf=CFrame.new(-7991.140,49.000,4297.548,-0.453,0.000,-0.892,0.000,1.000,0.000,0.892,0.000,-0.453),wait=3},
{cf=CFrame.new(-7942.369,43.090,4333.469,-0.733,-0.000,-0.680,-0.000,1.000,-0.000,0.680,-0.000,-0.733),wait=3},
{cf=CFrame.new(-7903.926,39.379,4355.784,-0.290,0.000,-0.957,0.000,1.000,0.000,0.957,-0.000,-0.290),wait=3},
{cf=CFrame.new(-7849.966,38.243,4361.862,-0.052,0.000,-0.999,-0.000,1.000,0.000,0.999,0.000,-0.052),wait=3},
{cf=CFrame.new(-7794.414,38.366,4362.209,0.152,0.000,-0.988,-0.000,1.000,0.000,0.988,-0.000,0.152),wait=3},
{cf=CFrame.new(-7759.464,37.812,4335.832,0.703,-0.000,-0.711,-0.000,1.000,-0.000,0.711,0.000,0.703),wait=3},
{cf=CFrame.new(-7725.955,37.000,4293.186,0.872,0.000,-0.490,0.000,1.000,0.000,0.490,-0.000,0.872),wait=3},
{cf=CFrame.new(-7701.541,37.406,4249.729,0.872,0.000,-0.490,0.000,1.000,0.000,0.490,-0.000,0.872),wait=3},
{cf=CFrame.new(-7677.336,37.406,4217.919,0.698,0.000,-0.716,-0.000,1.000,0.000,0.716,-0.000,0.698),wait=3},
{cf=CFrame.new(-7644.002,37.406,4214.322,-0.395,0.000,-0.919,-0.000,1.000,0.000,0.919,0.000,-0.395),wait=3},
{cf=CFrame.new(-7546.947,32.804,4246.761,-0.272,0.000,-0.962,-0.000,1.000,0.000,0.962,0.000,-0.272),wait=3},
{cf=CFrame.new(-7504.702,28.772,4271.918,-0.572,0.000,-0.820,-0.000,1.000,0.000,0.820,0.000,-0.572),wait=3},
{cf=CFrame.new(-7467.320,28.766,4317.812,-0.828,0.000,-0.560,-0.000,1.000,0.000,0.560,0.000,-0.828),wait=3},
{cf=CFrame.new(-7464.381,28.766,4371.808,-0.998,0.000,0.057,0.000,1.000,-0.000,-0.057,-0.000,-0.998),wait=3},
{cf=CFrame.new(-7487.012,28.766,4475.522,-0.973,-0.000,0.232,-0.000,1.000,0.000,-0.232,0.000,-0.973),wait=3},
{cf=CFrame.new(-7470.083,28.766,4493.761,-0.250,0.000,-0.968,-0.000,1.000,0.000,0.968,0.000,-0.250),wait=3},
{cf=CFrame.new(-7370.728,27.691,4516.185,-0.396,0.000,-0.918,0.000,1.000,0.000,0.918,0.000,-0.396),wait=3},
{cf=CFrame.new(-7280.524,19.706,4565.361,-0.493,0.000,-0.870,-0.000,1.000,0.000,0.870,0.000,-0.493),wait=3},
{cf=CFrame.new(-7151.106,18.953,4562.371,0.052,0.000,-0.999,0.000,1.000,0.000,0.999,-0.000,0.052),wait=3},
},
["Royal Island"]={
{cf=CFrame.new(893.339,14.514,-4852.975,1.000,-0.000,-0.002,0.000,1.000,-0.000,0.002,0.000,1.000),wait=3},
{cf=CFrame.new(899.092,14.693,-4885.359,0.985,0.000,-0.175,-0.000,1.000,0.000,0.175,-0.000,0.985),wait=3},
{cf=CFrame.new(886.222,14.741,-4899.471,0.740,-0.000,0.672,0.000,1.000,0.000,-0.672,-0.000,0.740),wait=3},
{cf=CFrame.new(870.017,15.959,-4917.257,0.740,-0.000,0.673,0.000,1.000,0.000,-0.673,-0.000,0.740),wait=3},
{cf=CFrame.new(849.890,16.506,-4921.000,0.183,-0.000,0.983,-0.000,1.000,0.000,-0.983,-0.000,0.183),wait=3},
{cf=CFrame.new(831.196,20.884,-4931.684,0.593,-0.000,0.805,-0.000,1.000,0.000,-0.805,-0.000,0.593),wait=3},
{cf=CFrame.new(703.097,20.800,-5026.488,0.594,0.000,0.805,0.000,1.000,-0.000,-0.805,0.000,0.594),wait=3},
{cf=CFrame.new(667.416,21.312,-5026.488,0.001,-0.000,1.000,-0.000,1.000,0.000,-1.000,-0.000,0.001),wait=3},
{cf=CFrame.new(603.445,20.800,-5026.488,0.001,-0.000,1.000,-0.000,1.000,0.000,-1.000,-0.000,0.001),wait=3},
{cf=CFrame.new(588.306,20.800,-5018.342,-0.473,-0.000,0.881,0.000,1.000,0.000,-0.881,0.000,-0.473),wait=3},
{cf=CFrame.new(552.147,20.800,-5064.409,0.787,0.000,0.618,-0.000,1.000,-0.000,-0.618,0.000,0.787),wait=3},
{cf=CFrame.new(420.191,19.319,-5069.575,0.041,0.000,0.999,0.000,1.000,-0.000,-0.999,0.000,0.041),wait=3},
{cf=CFrame.new(392.010,26.813,-5070.716,0.041,0.000,0.999,0.000,1.000,-0.000,-0.999,0.000,0.041),wait=3},
{cf=CFrame.new(353.319,37.053,-5072.277,0.041,0.000,0.999,0.000,1.000,-0.000,-0.999,0.000,0.041),wait=3},
{cf=CFrame.new(306.507,42.271,-5074.127,0.041,-0.000,0.999,-0.000,1.000,0.000,-0.999,-0.000,0.041),wait=3},
{cf=CFrame.new(278.906,43.495,-5080.910,0.289,-0.000,0.957,0.000,1.000,0.000,-0.957,-0.000,0.289),wait=3},
{cf=CFrame.new(232.814,42.928,-5103.837,0.455,-0.000,0.890,0.000,1.000,0.000,-0.890,-0.000,0.455),wait=3},
{cf=CFrame.new(199.598,36.610,-5120.836,0.455,-0.000,0.890,0.000,1.000,0.000,-0.890,-0.000,0.455),wait=3},
{cf=CFrame.new(181.254,35.141,-5122.257,0.077,-0.000,0.997,0.000,1.000,0.000,-0.997,0.000,0.077),wait=3},
{cf=CFrame.new(144.186,34.718,-5125.133,0.076,0.000,0.997,-0.000,1.000,-0.000,-0.997,0.000,0.076),wait=3},
{cf=CFrame.new(125.694,41.493,-5126.553,0.076,0.000,0.997,-0.000,1.000,-0.000,-0.997,0.000,0.076),wait=3},
{cf=CFrame.new(110.340,47.251,-5127.727,0.076,0.000,0.997,-0.000,1.000,-0.000,-0.997,0.000,0.076),wait=3},
{cf=CFrame.new(105.272,50.858,-5135.653,0.829,0.000,0.559,-0.000,1.000,-0.000,-0.559,0.000,0.829),wait=3},
{cf=CFrame.new(67.056,57.081,-5155.083,0.452,-0.000,0.892,-0.000,1.000,0.000,-0.892,-0.000,0.452),wait=3},
{cf=CFrame.new(3.112,57.151,-5160.712,0.074,-0.000,0.997,0.000,1.000,0.000,-0.997,-0.000,0.074),wait=3},
{cf=CFrame.new(-83.621,57.563,-5162.283,0.018,-0.000,1.000,-0.000,1.000,0.000,-1.000,-0.000,0.018),wait=3},
{cf=CFrame.new(-145.557,69.317,-5161.575,-0.047,-0.000,0.999,-0.000,1.000,0.000,-0.999,-0.000,-0.047),wait=3},
{cf=CFrame.new(-202.286,73.696,-5158.812,-0.047,0.000,0.999,0.000,1.000,-0.000,-0.999,0.000,-0.047),wait=3},
{cf=CFrame.new(-240.029,82.529,-5157.025,-0.047,0.000,0.999,0.000,1.000,-0.000,-0.999,0.000,-0.047),wait=3},
{cf=CFrame.new(-279.962,91.877,-5179.290,0.565,-0.000,0.825,-0.000,1.000,0.000,-0.825,-0.000,0.565),wait=3},
{cf=CFrame.new(-311.006,89.737,-5246.791,0.667,-0.000,-0.745,0.000,1.000,-0.000,0.745,0.000,0.667),wait=3},
{cf=CFrame.new(-296.709,37.687,-5259.635,0.667,-0.000,-0.745,0.000,1.000,-0.000,0.745,0.000,0.667),wait=3},
{cf=CFrame.new(-284.049,22.144,-5270.980,0.667,0.000,-0.745,-0.000,1.000,0.000,0.745,-0.000,0.667),wait=3},
{cf=CFrame.new(-267.046,19.195,-5274.451,0.201,0.000,-0.980,-0.000,1.000,0.000,0.980,-0.000,0.201),wait=3},
{cf=CFrame.new(-251.491,23.895,-5284.672,0.757,0.000,-0.653,0.000,1.000,0.000,0.653,-0.000,0.757),wait=3},
{cf=CFrame.new(-241.767,33.288,-5300.633,0.870,-0.000,-0.494,-0.000,1.000,-0.000,0.494,0.000,0.870),wait=3},
{cf=CFrame.new(-226.958,41.178,-5326.750,0.870,-0.000,-0.493,-0.000,1.000,-0.000,0.493,0.000,0.870),wait=3},
{cf=CFrame.new(-213.237,43.244,-5350.948,0.870,-0.000,-0.493,-0.000,1.000,-0.000,0.493,0.000,0.870),wait=3},
{cf=CFrame.new(-190.286,39.256,-5374.080,0.709,0.000,-0.706,-0.000,1.000,0.000,0.706,-0.000,0.709),wait=3},
{cf=CFrame.new(-168.483,26.964,-5395.989,0.709,0.000,-0.706,-0.000,1.000,0.000,0.706,-0.000,0.709),wait=3},
{cf=CFrame.new(-146.883,14.876,-5417.690,0.709,-0.000,-0.706,0.000,1.000,-0.000,0.706,0.000,0.709),wait=3},
{cf=CFrame.new(-118.145,14.687,-5451.458,0.795,-0.000,-0.606,0.000,1.000,-0.000,0.606,0.000,0.795),wait=3},
{cf=CFrame.new(-92.689,14.687,-5484.886,0.795,-0.000,-0.606,0.000,1.000,-0.000,0.606,0.000,0.795),wait=3},
{cf=CFrame.new(-66.991,14.687,-5518.632,0.795,0.000,-0.606,-0.000,1.000,0.000,0.606,-0.000,0.795),wait=3},
{cf=CFrame.new(-50.265,14.692,-5540.599,0.795,0.000,-0.606,-0.000,1.000,0.000,0.606,-0.000,0.795),wait=3},
{cf=CFrame.new(-40.849,23.170,-5552.954,0.795,0.000,-0.606,-0.000,1.000,0.000,0.606,-0.000,0.795),wait=3},
{cf=CFrame.new(-26.579,37.597,-5571.667,0.795,-0.000,-0.606,0.000,1.000,-0.000,0.606,0.000,0.795),wait=3},
{cf=CFrame.new(-8.870,41.263,-5589.531,0.652,-0.000,-0.758,0.000,1.000,-0.000,0.758,0.000,0.652),wait=3},
{cf=CFrame.new(27.725,41.000,-5595.264,0.037,-0.000,-0.999,0.000,1.000,-0.000,0.999,-0.000,0.037),wait=3},
{cf=CFrame.new(64.572,41.101,-5586.736,-0.261,-0.000,-0.965,-0.000,1.000,-0.000,0.965,-0.000,-0.261),wait=3},
{cf=CFrame.new(70.122,41.148,-5542.948,-0.998,0.000,-0.057,0.000,1.000,0.000,0.057,0.000,-0.998),wait=3},
{cf=CFrame.new(35.657,41.287,-5534.622,0.112,-0.000,0.994,-0.000,1.000,0.000,-0.994,-0.000,0.112),wait=3},
{cf=CFrame.new(0.276,37.328,-5537.088,0.022,-0.000,1.000,0.000,1.000,0.000,-1.000,-0.000,0.022),wait=3},
{cf=CFrame.new(-22.954,25.031,-5537.597,0.022,-0.000,1.000,0.000,1.000,0.000,-1.000,-0.000,0.022),wait=3},
{cf=CFrame.new(-71.938,14.687,-5538.708,0.022,-0.000,1.000,0.000,1.000,0.000,-1.000,-0.000,0.022),wait=3},
{cf=CFrame.new(-159.877,15.188,-5540.817,0.022,-0.000,1.000,0.000,1.000,0.000,-1.000,-0.000,0.022),wait=3},
{cf=CFrame.new(-214.463,14.712,-5631.479,0.849,0.000,0.528,-0.000,1.000,-0.000,-0.528,0.000,0.849),wait=3},
{cf=CFrame.new(-237.556,17.718,-5646.303,0.549,-0.000,0.836,-0.000,1.000,0.000,-0.836,-0.000,0.549),wait=3},
{cf=CFrame.new(-277.954,34.837,-5679.315,0.650,-0.000,0.760,0.000,1.000,0.000,-0.760,0.000,0.650),wait=3},
{cf=CFrame.new(-312.157,46.639,-5708.581,0.650,0.000,0.760,-0.000,1.000,-0.000,-0.760,-0.000,0.650),wait=3},
{cf=CFrame.new(-359.422,59.003,-5762.509,0.791,0.000,0.611,-0.000,1.000,-0.000,-0.611,0.000,0.791),wait=3},
{cf=CFrame.new(-388.169,66.654,-5811.168,0.865,0.000,0.501,-0.000,1.000,-0.000,-0.501,0.000,0.865),wait=3},
{cf=CFrame.new(-417.786,76.989,-5919.071,0.967,0.000,0.256,0.000,1.000,-0.000,-0.256,0.000,0.967),wait=3},
{cf=CFrame.new(-382.632,97.084,-5999.354,0.918,-0.000,-0.396,-0.000,1.000,-0.000,0.396,0.000,0.918),wait=3},
{cf=CFrame.new(-379.515,110.038,-6041.652,1.000,0.000,0.011,-0.000,1.000,-0.000,-0.011,0.000,1.000),wait=3},
{cf=CFrame.new(-444.688,119.994,-6050.565,-0.045,0.000,0.999,-0.000,1.000,-0.000,-0.999,-0.000,-0.045),wait=3},
{cf=CFrame.new(-480.342,136.871,-6072.362,0.605,0.000,0.796,-0.000,1.000,-0.000,-0.796,0.000,0.605),wait=3},
{cf=CFrame.new(-511.100,148.371,-6095.771,0.605,0.000,0.796,-0.000,1.000,-0.000,-0.796,0.000,0.605),wait=3},
{cf=CFrame.new(-524.237,160.038,-6135.926,0.964,0.000,0.266,-0.000,1.000,-0.000,-0.266,0.000,0.964),wait=3},
{cf=CFrame.new(-529.138,172.233,-6173.051,0.994,-0.000,0.114,0.000,1.000,0.000,-0.114,-0.000,0.994),wait=3},
{cf=CFrame.new(-539.577,187.429,-6209.607,0.944,-0.000,0.330,0.000,1.000,0.000,-0.330,-0.000,0.944),wait=3},
{cf=CFrame.new(-572.184,199.332,-6248.352,0.764,-0.000,0.646,0.000,1.000,0.000,-0.646,-0.000,0.764),wait=3},
{cf=CFrame.new(-619.054,215.089,-6323.299,0.856,0.000,0.516,0.000,1.000,-0.000,-0.516,0.000,0.856),wait=3},
{cf=CFrame.new(-637.009,233.558,-6368.536,0.935,-0.000,0.355,-0.000,1.000,0.000,-0.355,-0.000,0.935),wait=3},
{cf=CFrame.new(-632.040,242.682,-6428.421,0.983,0.000,-0.183,0.000,1.000,0.000,0.183,-0.000,0.983),wait=3},
{cf=CFrame.new(-618.179,265.789,-6502.868,0.983,0.000,-0.183,-0.000,1.000,0.000,0.183,-0.000,0.983),wait=3},
{cf=CFrame.new(-628.482,274.963,-6528.830,-0.834,-0.000,-0.551,-0.000,1.000,-0.000,0.551,-0.000,-0.834),wait=3},
{cf=CFrame.new(-641.889,280.867,-6549.123,0.835,-0.000,0.551,-0.000,1.000,0.000,-0.551,-0.000,0.835),wait=3},
{cf=CFrame.new(-664.599,283.966,-6583.529,0.834,-0.000,0.551,-0.000,1.000,0.000,-0.551,-0.000,0.834),wait=3},
{cf=CFrame.new(-690.825,283.618,-6579.734,-0.145,0.000,0.989,0.000,1.000,-0.000,-0.989,-0.000,-0.145),wait=3},
{cf=CFrame.new(-751.466,284.814,-6484.595,-0.853,0.000,0.522,-0.000,1.000,-0.000,-0.522,-0.000,-0.853),wait=3},
{cf=CFrame.new(-767.081,284.240,-6467.659,-0.724,0.000,0.689,0.000,1.000,-0.000,-0.689,-0.000,-0.724),wait=3},
{cf=CFrame.new(-782.250,288.978,-6451.736,-0.724,-0.000,0.690,-0.000,1.000,0.000,-0.690,0.000,-0.724),wait=3},
{cf=CFrame.new(-799.521,299.165,-6433.601,-0.724,0.000,0.690,0.000,1.000,-0.000,-0.690,-0.000,-0.724),wait=3},
{cf=CFrame.new(-815.712,286.993,-6416.588,-0.724,0.000,0.690,0.000,1.000,-0.000,-0.690,-0.000,-0.724),wait=3},
{cf=CFrame.new(-828.147,285.900,-6403.541,-0.724,-0.000,0.690,-0.000,1.000,0.000,-0.690,0.000,-0.724),wait=3},
{cf=CFrame.new(-813.531,286.275,-6405.972,-0.273,-0.000,-0.962,0.000,1.000,-0.000,0.962,-0.000,-0.273),wait=3},
{cf=CFrame.new(-795.290,285.500,-6391.904,-0.618,0.000,-0.786,0.000,1.000,0.000,0.786,0.000,-0.618),wait=3},
{cf=CFrame.new(-774.500,289.665,-6408.107,0.614,-0.000,-0.789,-0.000,1.000,-0.000,0.789,0.000,0.614),wait=3},
{cf=CFrame.new(-750.722,285.000,-6426.647,0.615,0.000,-0.789,0.000,1.000,0.000,0.789,-0.000,0.615),wait=3},
{cf=CFrame.new(-743.663,285.348,-6455.295,0.971,0.000,-0.240,0.000,1.000,0.000,0.240,-0.000,0.971),wait=3},
{cf=CFrame.new(-735.267,284.652,-6489.359,0.971,0.000,-0.240,0.000,1.000,0.000,0.240,-0.000,0.971),wait=3},
{cf=CFrame.new(-723.017,283.951,-6510.726,0.947,-0.000,-0.321,-0.000,1.000,-0.000,0.321,0.000,0.947),wait=3},
{cf=CFrame.new(-599.030,285.544,-6569.920,0.431,0.000,-0.902,-0.000,1.000,0.000,0.902,-0.000,0.431),wait=3},
{cf=CFrame.new(-556.253,283.111,-6583.424,0.301,0.000,-0.954,-0.000,1.000,0.000,0.954,-0.000,0.301),wait=3},
{cf=CFrame.new(-542.124,271.312,-6588.919,-0.370,-0.000,0.929,-0.000,1.000,0.000,-0.929,0.000,-0.370),wait=3},
{cf=CFrame.new(-532.198,270.795,-6593.172,-0.772,-0.000,-0.636,-0.000,1.000,-0.000,0.636,-0.000,-0.772),wait=3},
{cf=CFrame.new(-531.011,256.547,-6593.642,-0.199,-0.000,-0.980,0.000,1.000,-0.000,0.980,-0.000,-0.199),wait=3},
{cf=CFrame.new(-512.399,248.270,-6600.978,0.367,-0.000,-0.930,0.000,1.000,-0.000,0.930,0.000,0.367),wait=3},
{cf=CFrame.new(-493.436,181.173,-6608.448,0.367,-0.000,-0.930,0.000,1.000,-0.000,0.930,0.000,0.367),wait=3},
{cf=CFrame.new(-473.078,36.770,-6616.468,0.367,-0.000,-0.930,0.000,1.000,-0.000,0.930,0.000,0.367),wait=3},
{cf=CFrame.new(-439.204,26.713,-6588.254,-0.124,-0.000,-0.992,0.000,1.000,-0.000,0.992,-0.000,-0.124),wait=3},
{cf=CFrame.new(-413.661,15.512,-6585.131,-0.039,0.000,-0.999,0.000,1.000,0.000,0.999,-0.000,-0.039),wait=3},
{cf=CFrame.new(-396.791,14.614,-6583.050,-0.124,0.000,-0.992,0.000,1.000,0.000,0.992,0.000,-0.124),wait=3},
{cf=CFrame.new(-379.050,13.946,-6580.866,-0.124,0.000,-0.992,0.000,1.000,0.000,0.992,0.000,-0.124),wait=3},
{cf=CFrame.new(-364.403,14.519,-6579.063,-0.124,0.000,-0.992,0.000,1.000,0.000,0.992,0.000,-0.124),wait=3},
{cf=CFrame.new(-347.189,14.240,-6576.943,-0.124,0.000,-0.992,-0.000,1.000,0.000,0.992,0.000,-0.124),wait=3},
{cf=CFrame.new(-328.655,14.124,-6574.660,-0.124,0.000,-0.992,0.000,1.000,0.000,0.992,0.000,-0.124),wait=3},
{cf=CFrame.new(-312.004,14.175,-6572.609,-0.124,0.000,-0.992,-0.000,1.000,0.000,0.992,0.000,-0.124),wait=3},
{cf=CFrame.new(-296.346,13.993,-6570.681,-0.124,0.000,-0.992,-0.000,1.000,0.000,0.992,0.000,-0.124),wait=3},
{cf=CFrame.new(-280.687,13.372,-6568.752,-0.124,-0.000,-0.992,0.000,1.000,-0.000,0.992,-0.000,-0.124),wait=3},
{cf=CFrame.new(-263.045,13.746,-6566.579,-0.124,-0.000,-0.992,-0.000,1.000,-0.000,0.992,0.000,-0.124),wait=3},
{cf=CFrame.new(-244.806,14.102,-6564.333,-0.124,0.000,-0.992,-0.000,1.000,0.000,0.992,0.000,-0.124),wait=3},
{cf=CFrame.new(-59.663,14.074,-6541.535,-0.124,0.000,-0.992,-0.000,1.000,0.000,0.992,0.000,-0.124),wait=3},
{cf=CFrame.new(-39.138,14.315,-6539.005,-0.124,0.000,-0.992,0.000,1.000,0.000,0.992,0.000,-0.124),wait=3},
{cf=CFrame.new(-18.645,14.687,-6533.704,-0.336,-0.000,-0.942,-0.000,1.000,-0.000,0.942,-0.000,-0.336),wait=3},
{cf=CFrame.new(2.605,19.422,-6525.979,-0.340,-0.000,-0.940,-0.000,1.000,-0.000,0.940,-0.000,-0.340),wait=3},
{cf=CFrame.new(8.024,22.549,-6524.017,-0.340,0.000,-0.940,0.000,1.000,0.000,0.940,0.000,-0.340),wait=3},
{cf=CFrame.new(28.432,34.956,-6516.644,-0.340,-0.000,-0.940,-0.000,1.000,-0.000,0.940,-0.000,-0.340),wait=3},
{cf=CFrame.new(41.709,45.092,-6511.842,-0.340,0.000,-0.940,0.000,1.000,0.000,0.940,0.000,-0.340),wait=3},
{cf=CFrame.new(57.923,51.838,-6505.975,-0.340,0.000,-0.940,0.000,1.000,0.000,0.940,0.000,-0.340),wait=3},
{cf=CFrame.new(82.675,57.345,-6507.694,-0.146,0.000,-0.989,-0.000,1.000,0.000,0.989,0.000,-0.146),wait=3},
{cf=CFrame.new(117.595,52.992,-6471.611,-0.734,0.000,-0.679,-0.000,1.000,0.000,0.679,0.000,-0.734),wait=3},
{cf=CFrame.new(145.930,54.965,-6483.753,0.344,-0.000,-0.939,-0.000,1.000,-0.000,0.939,0.000,0.344),wait=3},
{cf=CFrame.new(160.741,31.453,-6489.204,0.344,-0.000,-0.939,0.000,1.000,-0.000,0.939,0.000,0.344),wait=3},
{cf=CFrame.new(181.256,25.597,-6436.199,-0.957,-0.000,-0.290,0.000,1.000,-0.000,0.290,-0.000,-0.957),wait=3},
{cf=CFrame.new(294.561,25.000,-6535.187,0.429,0.000,-0.903,-0.000,1.000,0.000,0.903,-0.000,0.429),wait=3},
{cf=CFrame.new(304.813,25.000,-6500.669,-0.966,-0.000,-0.259,-0.000,1.000,-0.000,0.259,-0.000,-0.966),wait=3},
{cf=CFrame.new(208.133,25.022,-6373.839,-0.794,0.000,0.608,-0.000,1.000,-0.000,-0.608,-0.000,-0.794),wait=3},
{cf=CFrame.new(241.364,28.362,-6290.705,-0.930,0.000,-0.367,0.000,1.000,0.000,0.367,0.000,-0.930),wait=3},
{cf=CFrame.new(258.122,33.149,-6248.277,-0.930,-0.000,-0.367,-0.000,1.000,-0.000,0.367,-0.000,-0.930),wait=3},
{cf=CFrame.new(436.033,33.210,-5851.559,-0.890,0.000,-0.457,-0.000,1.000,0.000,0.457,0.000,-0.890),wait=3},
{cf=CFrame.new(445.528,38.370,-5833.074,-0.890,-0.000,-0.457,0.000,1.000,-0.000,0.457,-0.000,-0.890),wait=3},
{cf=CFrame.new(469.091,33.181,-5798.193,-0.801,0.000,-0.599,-0.000,1.000,0.000,0.599,0.000,-0.801),wait=3},
{cf=CFrame.new(526.293,26.955,-5749.129,-0.625,-0.000,-0.780,0.000,1.000,-0.000,0.780,-0.000,-0.625),wait=3},
{cf=CFrame.new(549.448,22.117,-5730.503,-0.625,0.000,-0.780,0.000,1.000,0.000,0.780,-0.000,-0.625),wait=3},
{cf=CFrame.new(563.278,29.622,-5721.091,-0.452,0.000,-0.892,0.000,1.000,0.000,0.892,0.000,-0.452),wait=3},
{cf=CFrame.new(579.283,33.172,-5713.261,-0.439,0.000,-0.898,0.000,1.000,0.000,0.898,0.000,-0.439),wait=3},
{cf=CFrame.new(591.727,37.157,-5707.172,-0.439,0.000,-0.898,0.000,1.000,0.000,0.898,0.000,-0.439),wait=3},
{cf=CFrame.new(607.499,43.503,-5699.463,-0.439,0.000,-0.898,0.000,1.000,0.000,0.898,0.000,-0.439),wait=3},
{cf=CFrame.new(627.044,48.606,-5692.395,-0.232,0.000,-0.973,0.000,1.000,0.000,0.973,-0.000,-0.232),wait=3},
{cf=CFrame.new(650.461,56.495,-5686.932,-0.227,0.000,-0.974,0.000,1.000,0.000,0.974,0.000,-0.227),wait=3},
{cf=CFrame.new(687.316,57.278,-5685.223,0.035,-0.000,-0.999,0.000,1.000,-0.000,0.999,0.000,0.035),wait=3},
{cf=CFrame.new(715.497,59.223,-5689.638,0.326,-0.000,-0.945,-0.000,1.000,-0.000,0.945,0.000,0.326),wait=3},
{cf=CFrame.new(747.261,58.654,-5700.763,0.330,0.000,-0.944,0.000,1.000,0.000,0.944,-0.000,0.330),wait=3},
{cf=CFrame.new(780.509,57.055,-5719.865,0.545,0.000,-0.838,0.000,1.000,0.000,0.838,-0.000,0.545),wait=3},
{cf=CFrame.new(812.520,55.664,-5740.701,0.545,-0.000,-0.838,-0.000,1.000,-0.000,0.838,0.000,0.545),wait=3},
{cf=CFrame.new(826.072,59.010,-5749.536,0.545,-0.000,-0.838,-0.000,1.000,-0.000,0.838,0.000,0.545),wait=3},
{cf=CFrame.new(841.366,39.818,-5754.709,0.476,0.000,-0.880,-0.000,1.000,0.000,0.880,-0.000,0.476),wait=3},
{cf=CFrame.new(869.077,29.156,-5772.748,0.545,0.000,-0.838,-0.000,1.000,0.000,0.838,-0.000,0.545),wait=3},
{cf=CFrame.new(887.880,28.430,-5792.168,0.811,-0.000,-0.585,0.000,1.000,-0.000,0.585,0.000,0.811),wait=3},
{cf=CFrame.new(905.646,27.099,-5816.857,0.812,0.000,-0.584,-0.000,1.000,0.000,0.584,-0.000,0.812),wait=3},
{cf=CFrame.new(938.059,23.031,-5861.907,0.812,0.000,-0.584,-0.000,1.000,0.000,0.584,-0.000,0.812),wait=3},
{cf=CFrame.new(979.841,19.859,-5919.974,0.812,-0.000,-0.584,0.000,1.000,-0.000,0.584,0.000,0.812),wait=3},
{cf=CFrame.new(1017.368,22.129,-5972.148,0.812,-0.000,-0.584,0.000,1.000,-0.000,0.584,0.000,0.812),wait=3},
{cf=CFrame.new(1053.682,21.453,-6009.763,-0.956,0.000,0.293,-0.000,1.000,-0.000,-0.293,-0.000,-0.956),wait=3},
{cf=CFrame.new(1048.215,30.421,-5992.353,-0.954,-0.000,0.300,0.000,1.000,0.000,-0.300,0.000,-0.954),wait=3},
{cf=CFrame.new(1043.608,37.234,-5983.542,-0.965,-0.000,0.263,-0.000,1.000,0.000,-0.263,0.000,-0.965),wait=3},
{cf=CFrame.new(1041.788,48.549,-5977.794,-0.650,-0.000,0.760,0.000,1.000,0.000,-0.760,0.000,-0.650),wait=3},
{cf=CFrame.new(1048.690,46.380,-5971.835,-0.691,-0.000,-0.722,0.000,1.000,-0.000,0.722,-0.000,-0.691),wait=3},
{cf=CFrame.new(1059.361,53.066,-5961.462,-0.788,0.000,-0.615,0.000,1.000,0.000,0.615,0.000,-0.788),wait=3},
{cf=CFrame.new(1039.200,53.000,-5892.846,-0.936,0.000,0.353,-0.000,1.000,-0.000,-0.353,-0.000,-0.936),wait=3},
{cf=CFrame.new(967.970,52.409,-5814.090,-0.738,-0.000,0.675,0.000,1.000,0.000,-0.675,0.000,-0.738),wait=3},
{cf=CFrame.new(933.057,52.998,-5497.214,-0.994,-0.000,0.109,0.000,1.000,0.000,-0.109,0.000,-0.994),wait=3},
{cf=CFrame.new(900.501,53.146,-5483.158,-0.395,0.000,0.919,-0.000,1.000,-0.000,-0.919,-0.000,-0.395),wait=3},
{cf=CFrame.new(900.922,53.000,-5453.403,-1.000,0.000,-0.023,0.000,1.000,0.000,0.023,0.000,-1.000),wait=3},
{cf=CFrame.new(886.167,51.688,-5337.817,-0.989,0.000,0.148,0.000,1.000,-0.000,-0.148,-0.000,-0.989),wait=3},
{cf=CFrame.new(883.892,56.191,-5322.601,-0.989,0.000,0.148,0.000,1.000,-0.000,-0.148,-0.000,-0.989),wait=3},
{cf=CFrame.new(881.679,40.059,-5307.819,-0.989,0.000,0.148,0.000,1.000,-0.000,-0.148,-0.000,-0.989),wait=3},
{cf=CFrame.new(889.780,20.024,-5211.950,-0.995,0.000,-0.101,0.000,1.000,0.000,0.101,0.000,-0.995),wait=3},
{cf=CFrame.new(893.521,23.309,-5198.369,-0.964,0.000,-0.265,0.000,1.000,0.000,0.265,0.000,-0.964),wait=3},
{cf=CFrame.new(899.280,19.612,-5177.468,-0.964,0.000,-0.266,0.000,1.000,0.000,0.266,0.000,-0.964),wait=3},
{cf=CFrame.new(896.197,25.264,-5144.482,-0.996,-0.000,0.093,0.000,1.000,0.000,-0.093,0.000,-0.996),wait=3},
{cf=CFrame.new(896.360,23.100,-5109.618,-1.000,-0.000,-0.009,-0.000,1.000,-0.000,0.009,-0.000,-1.000),wait=3},
{cf=CFrame.new(896.626,21.461,-5081.102,-1.000,0.000,-0.009,0.000,1.000,0.000,0.009,0.000,-1.000),wait=3},
{cf=CFrame.new(896.854,20.852,-5056.399,-1.000,0.000,-0.009,0.000,1.000,0.000,0.009,0.000,-1.000),wait=3},
{cf=CFrame.new(905.240,22.074,-5020.847,-0.973,-0.000,-0.230,0.000,1.000,-0.000,0.230,-0.000,-0.973),wait=3},
{cf=CFrame.new(914.268,26.680,-4982.579,-0.973,0.000,-0.230,-0.000,1.000,0.000,0.230,0.000,-0.973),wait=3},
{cf=CFrame.new(907.777,29.433,-4961.138,-0.952,-0.000,0.305,-0.000,1.000,0.000,-0.305,0.000,-0.952),wait=3},
{cf=CFrame.new(896.697,16.753,-4926.566,-0.952,0.000,0.305,0.000,1.000,-0.000,-0.305,-0.000,-0.952),wait=3},
{cf=CFrame.new(888.293,14.784,-4900.341,-0.952,-0.000,0.305,-0.000,1.000,0.000,-0.305,0.000,-0.952),wait=3},
{cf=CFrame.new(899.788,14.687,-4880.155,-0.867,-0.000,-0.497,-0.000,1.000,-0.000,0.497,-0.000,-0.867),wait=3},
{cf=CFrame.new(888.585,14.415,-4850.486,-0.934,0.000,0.357,-0.000,1.000,-0.000,-0.357,-0.000,-0.934),wait=3},
},
["Desert Island"]={
{cf=CFrame.new(746.403,14.585,3360.522,0.911,0.000,-0.412,-0.000,1.000,-0.000,0.412,0.000,0.911),wait=3},
{cf=CFrame.new(752.602,15.897,3370.880,-0.847,0.000,-0.532,0.000,1.000,0.000,0.532,0.000,-0.847),wait=3},
{cf=CFrame.new(764.369,16.974,3390.529,-0.858,0.000,-0.514,0.000,1.000,-0.000,0.514,-0.000,-0.858),wait=3},
{cf=CFrame.new(771.930,15.404,3465.039,-0.996,-0.000,-0.092,-0.000,1.000,-0.000,0.092,-0.000,-0.996),wait=3},
{cf=CFrame.new(824.741,16.287,3487.748,-0.395,0.000,-0.919,-0.000,1.000,0.000,0.919,0.000,-0.395),wait=3},
{cf=CFrame.new(824.741,20.670,3487.748,-0.395,0.000,-0.919,-0.000,1.000,0.000,0.919,0.000,-0.395),wait=3},
{cf=CFrame.new(838.678,22.283,3493.735,-0.395,0.000,-0.919,-0.000,1.000,0.000,0.919,0.000,-0.395),wait=3},
{cf=CFrame.new(875.370,37.556,3509.492,-0.395,-0.000,-0.919,0.000,1.000,-0.000,0.919,-0.000,-0.395),wait=3},
{cf=CFrame.new(911.224,41.938,3504.705,0.132,-0.000,-0.991,-0.000,1.000,-0.000,0.991,0.000,0.132),wait=3},
{cf=CFrame.new(932.774,52.376,3501.828,0.132,0.000,-0.991,0.000,1.000,0.000,0.991,-0.000,0.132),wait=3},
{cf=CFrame.new(972.971,64.553,3496.454,0.132,0.000,-0.991,0.000,1.000,0.000,0.991,-0.000,0.132),wait=3},
{cf=CFrame.new(1045.370,64.998,3491.860,0.051,0.000,-0.999,0.000,1.000,0.000,0.999,-0.000,0.051),wait=3},
{cf=CFrame.new(1065.019,63.929,3564.198,-0.965,-0.000,-0.263,0.000,1.000,-0.000,0.263,-0.000,-0.965),wait=3},
{cf=CFrame.new(1062.377,67.922,3580.245,-0.987,-0.000,0.162,0.000,1.000,0.000,-0.162,0.000,-0.987),wait=3},
{cf=CFrame.new(1060.624,50.794,3590.898,-0.987,0.000,0.163,-0.000,1.000,-0.000,-0.163,-0.000,-0.987),wait=3},
{cf=CFrame.new(1058.300,51.270,3605.009,-0.987,-0.000,0.163,0.000,1.000,0.000,-0.163,0.000,-0.987),wait=3},
{cf=CFrame.new(1056.451,34.507,3616.240,-0.987,-0.000,0.163,0.000,1.000,0.000,-0.163,0.000,-0.987),wait=3},
{cf=CFrame.new(1052.792,26.653,3638.460,-0.987,0.000,0.163,-0.000,1.000,-0.000,-0.163,-0.000,-0.987),wait=3},
{cf=CFrame.new(1049.842,15.396,3656.371,-0.987,0.000,0.163,-0.000,1.000,-0.000,-0.163,-0.000,-0.987),wait=3},
{cf=CFrame.new(1075.953,15.399,3683.068,-0.715,-0.000,-0.699,0.000,1.000,-0.000,0.699,-0.000,-0.715),wait=3},
{cf=CFrame.new(1230.010,15.404,3695.899,-0.082,-0.000,-0.997,-0.000,1.000,-0.000,0.997,-0.000,-0.082),wait=3},
{cf=CFrame.new(1304.307,15.404,3676.794,0.238,0.000,-0.971,-0.000,1.000,0.000,0.971,-0.000,0.238),wait=3},
{cf=CFrame.new(1392.109,15.577,3819.489,-0.774,-0.000,-0.634,-0.000,1.000,-0.000,0.634,-0.000,-0.774),wait=3},
{cf=CFrame.new(1403.522,15.553,3822.454,0.986,0.000,-0.164,0.000,1.000,0.000,0.164,-0.000,0.986),wait=3},
{cf=CFrame.new(1497.496,15.404,3884.678,-0.553,-0.000,-0.833,-0.000,1.000,-0.000,0.833,0.000,-0.553),wait=3},
{cf=CFrame.new(1517.210,15.419,3995.007,-0.984,0.000,-0.176,-0.000,1.000,0.000,0.176,0.000,-0.984),wait=3},
{cf=CFrame.new(1483.273,29.883,4011.024,-0.449,0.000,0.894,-0.000,1.000,-0.000,-0.894,-0.000,-0.449),wait=3},
{cf=CFrame.new(1464.006,45.326,4026.603,-0.629,0.000,0.778,-0.000,1.000,-0.000,-0.778,-0.000,-0.629),wait=3},
{cf=CFrame.new(1431.767,73.432,4043.376,-0.446,0.000,0.895,-0.000,1.000,-0.000,-0.895,-0.000,-0.446),wait=3},
{cf=CFrame.new(1409.937,94.361,4054.247,-0.446,-0.000,0.895,0.000,1.000,0.000,-0.895,0.000,-0.446),wait=3},
{cf=CFrame.new(1380.070,108.990,4057.734,-0.108,0.000,0.994,0.000,1.000,-0.000,-0.994,-0.000,-0.108),wait=3},
{cf=CFrame.new(1358.855,117.687,4053.101,0.425,-0.000,0.905,0.000,1.000,0.000,-0.905,-0.000,0.425),wait=3},
{cf=CFrame.new(1312.750,117.530,4031.439,-0.430,0.000,-0.903,-0.000,1.000,0.000,0.903,0.000,-0.430),wait=3},
{cf=CFrame.new(1290.841,115.515,4021.138,0.425,0.000,0.905,0.000,1.000,-0.000,-0.905,0.000,0.425),wait=3},
{cf=CFrame.new(1288.162,120.193,4003.951,0.988,-0.000,0.153,-0.000,1.000,0.000,-0.153,-0.000,0.988),wait=3},
{cf=CFrame.new(1285.338,125.298,3985.518,0.988,0.000,0.152,0.000,1.000,-0.000,-0.152,0.000,0.988),wait=3},
{cf=CFrame.new(1233.177,125.205,3923.366,0.742,0.000,0.670,0.000,1.000,-0.000,-0.670,0.000,0.742),wait=3},
{cf=CFrame.new(1133.230,124.998,3903.291,0.185,-0.000,0.983,-0.000,1.000,0.000,-0.983,-0.000,0.185),wait=3},
{cf=CFrame.new(993.333,124.998,3960.071,-0.376,-0.000,0.927,-0.000,1.000,0.000,-0.927,0.000,-0.376),wait=3},
{cf=CFrame.new(911.334,125.208,3937.428,0.266,-0.000,0.964,0.000,1.000,0.000,-0.964,-0.000,0.266),wait=3},
{cf=CFrame.new(782.510,125.030,3978.433,-0.385,-0.000,0.923,-0.000,1.000,0.000,-0.923,0.000,-0.385),wait=3},
{cf=CFrame.new(647.086,124.755,4028.483,-0.190,0.000,0.982,0.000,1.000,-0.000,-0.982,-0.000,-0.190),wait=3},
{cf=CFrame.new(624.682,131.874,4032.829,-0.190,0.000,0.982,0.000,1.000,-0.000,-0.982,-0.000,-0.190),wait=3},
{cf=CFrame.new(584.418,124.190,4040.613,-0.190,0.000,0.982,0.000,1.000,-0.000,-0.982,-0.000,-0.190),wait=3},
{cf=CFrame.new(510.586,125.018,4096.945,-0.666,0.000,0.746,0.000,1.000,-0.000,-0.746,-0.000,-0.666),wait=3},
{cf=CFrame.new(546.961,124.659,4155.217,-0.885,-0.000,-0.465,-0.000,1.000,-0.000,0.465,-0.000,-0.885),wait=3},
{cf=CFrame.new(558.685,118.507,4177.730,-0.887,0.000,-0.462,-0.000,1.000,0.000,0.462,0.000,-0.887),wait=3},
{cf=CFrame.new(565.685,121.073,4191.207,-0.887,0.000,-0.462,-0.000,1.000,0.000,0.462,0.000,-0.887),wait=3},
{cf=CFrame.new(582.562,15.404,4223.700,-0.887,-0.000,-0.462,0.000,1.000,-0.000,0.462,-0.000,-0.887),wait=3},
{cf=CFrame.new(578.958,15.411,4255.493,-0.624,0.000,0.781,-0.000,1.000,-0.000,-0.781,-0.000,-0.624),wait=3},
{cf=CFrame.new(522.385,17.346,4300.767,-0.624,-0.000,0.781,0.000,1.000,0.000,-0.781,0.000,-0.624),wait=3},
{cf=CFrame.new(466.653,15.476,4354.348,-0.692,0.000,0.721,-0.000,1.000,-0.000,-0.721,-0.000,-0.692),wait=3},
{cf=CFrame.new(433.107,15.404,4452.968,-0.964,0.000,0.267,0.000,1.000,-0.000,-0.267,-0.000,-0.964),wait=3},
{cf=CFrame.new(524.367,15.404,4546.150,-0.647,0.000,-0.762,-0.000,1.000,0.000,0.762,0.000,-0.647),wait=3},
{cf=CFrame.new(588.808,15.404,4582.287,-0.451,-0.000,-0.892,0.000,1.000,-0.000,0.892,-0.000,-0.451),wait=3},
{cf=CFrame.new(642.008,15.404,4589.418,-0.041,-0.000,-0.999,-0.000,1.000,-0.000,0.999,-0.000,-0.041),wait=3},
{cf=CFrame.new(648.548,18.044,4561.503,0.685,0.000,0.728,-0.000,1.000,-0.000,-0.728,0.000,0.685),wait=3},
{cf=CFrame.new(618.541,36.876,4527.510,0.810,0.000,0.587,0.000,1.000,-0.000,-0.587,0.000,0.810),wait=3},
{cf=CFrame.new(591.576,50.804,4493.723,0.775,-0.000,0.632,0.000,1.000,0.000,-0.632,-0.000,0.775),wait=3},
{cf=CFrame.new(572.657,64.757,4459.541,0.862,-0.000,0.507,0.000,1.000,0.000,-0.507,-0.000,0.862),wait=3},
{cf=CFrame.new(555.839,80.350,4425.387,0.908,0.000,0.419,0.000,1.000,-0.000,-0.419,0.000,0.908),wait=3},
{cf=CFrame.new(554.864,94.402,4398.473,0.994,0.000,-0.106,-0.000,1.000,0.000,0.106,-0.000,0.994),wait=3},
{cf=CFrame.new(569.513,103.634,4374.550,0.753,-0.000,-0.658,-0.000,1.000,-0.000,0.658,0.000,0.753),wait=3},
{cf=CFrame.new(604.056,122.664,4360.428,0.348,-0.000,-0.938,0.000,1.000,-0.000,0.938,0.000,0.348),wait=3},
{cf=CFrame.new(694.681,124.998,4355.267,0.062,-0.000,-0.998,0.000,1.000,-0.000,0.998,0.000,0.062),wait=3},
{cf=CFrame.new(979.678,125.657,4358.193,-0.015,-0.000,-1.000,0.000,1.000,-0.000,1.000,-0.000,-0.015),wait=3},
{cf=CFrame.new(1113.449,124.998,4276.164,0.523,-0.000,-0.852,0.000,1.000,-0.000,0.852,0.000,0.523),wait=3},
{cf=CFrame.new(1178.399,125.458,4228.901,0.598,0.000,-0.802,0.000,1.000,0.000,0.802,-0.000,0.598),wait=3},
{cf=CFrame.new(1220.245,127.643,4209.909,0.992,-0.000,-0.129,0.000,1.000,0.000,0.129,-0.000,0.992),wait=3},
{cf=CFrame.new(1233.014,136.885,4210.506,-0.041,0.000,-0.999,0.000,1.000,0.000,0.999,0.000,-0.041),wait=3},
{cf=CFrame.new(1284.670,134.788,4219.884,-0.193,0.000,-0.981,-0.000,1.000,0.000,0.981,0.000,-0.193),wait=3},
{cf=CFrame.new(1330.979,124.071,4228.977,-0.193,0.000,-0.981,-0.000,1.000,0.000,0.981,0.000,-0.193),wait=3},
{cf=CFrame.new(1339.514,128.901,4227.094,0.003,-0.000,-1.000,0.000,1.000,-0.000,1.000,-0.000,0.003),wait=3},
{cf=CFrame.new(1348.101,109.826,4225.173,0.203,-0.000,-0.979,0.000,1.000,-0.000,0.979,0.000,0.203),wait=3},
{cf=CFrame.new(1358.182,105.306,4222.917,0.218,-0.000,-0.976,-0.000,1.000,-0.000,0.976,0.000,0.218),wait=3},
{cf=CFrame.new(1373.367,99.183,4219.500,0.218,0.000,-0.976,0.000,1.000,0.000,0.976,-0.000,0.218),wait=3},
{cf=CFrame.new(1398.726,25.042,4213.787,0.218,-0.000,-0.976,-0.000,1.000,-0.000,0.976,0.000,0.218),wait=3},
{cf=CFrame.new(1440.435,15.404,4235.509,-0.502,0.000,-0.865,0.000,1.000,0.000,0.865,0.000,-0.502),wait=3},
{cf=CFrame.new(1490.822,15.404,4264.830,-0.502,0.000,-0.865,0.000,1.000,0.000,0.865,0.000,-0.502),wait=3},
{cf=CFrame.new(1558.949,24.258,4296.030,-0.395,-0.000,-0.919,-0.000,1.000,-0.000,0.919,-0.000,-0.395),wait=3},
{cf=CFrame.new(1578.852,36.271,4304.582,-0.395,-0.000,-0.919,-0.000,1.000,-0.000,0.919,-0.000,-0.395),wait=3},
{cf=CFrame.new(1595.157,43.711,4314.511,-0.555,0.000,-0.832,0.000,1.000,0.000,0.832,0.000,-0.555),wait=3},
{cf=CFrame.new(1643.916,53.170,4337.082,-0.450,0.000,-0.893,-0.000,1.000,0.000,0.893,0.000,-0.450),wait=3},
{cf=CFrame.new(1723.074,68.748,4313.147,0.289,0.000,-0.957,-0.000,1.000,0.000,0.957,-0.000,0.289),wait=3},
{cf=CFrame.new(1703.161,68.665,4323.866,-0.543,0.000,0.840,0.000,1.000,-0.000,-0.840,-0.000,-0.543),wait=3},
{cf=CFrame.new(1664.057,59.753,4349.122,-0.543,0.000,0.840,0.000,1.000,-0.000,-0.840,-0.000,-0.543),wait=3},
{cf=CFrame.new(1620.319,40.683,4377.418,-0.543,0.000,0.840,0.000,1.000,-0.000,-0.840,-0.000,-0.543),wait=3},
{cf=CFrame.new(1579.733,26.467,4395.972,-0.379,0.000,0.925,0.000,1.000,-0.000,-0.925,-0.000,-0.379),wait=3},
{cf=CFrame.new(1281.501,15.405,4543.171,-0.373,0.000,0.928,0.000,1.000,-0.000,-0.928,-0.000,-0.373),wait=3},
{cf=CFrame.new(1009.314,15.404,4639.104,-0.255,-0.000,0.967,-0.000,1.000,0.000,-0.967,0.000,-0.255),wait=3},
{cf=CFrame.new(301.623,21.450,4561.734,0.114,0.000,0.994,-0.000,1.000,-0.000,-0.994,0.000,0.114),wait=3},
{cf=CFrame.new(279.264,36.689,4559.198,0.114,0.000,0.994,-0.000,1.000,-0.000,-0.994,0.000,0.114),wait=3},
{cf=CFrame.new(249.230,38.710,4552.318,0.382,-0.000,0.924,0.000,1.000,0.000,-0.924,-0.000,0.382),wait=3},
{cf=CFrame.new(173.708,42.759,4520.735,0.386,0.000,0.923,0.000,1.000,-0.000,-0.923,0.000,0.386),wait=3},
{cf=CFrame.new(104.668,45.626,4516.335,-0.003,-0.000,1.000,0.000,1.000,0.000,-1.000,0.000,-0.003),wait=3},
{cf=CFrame.new(70.974,48.503,4512.525,0.211,-0.000,0.978,0.000,1.000,0.000,-0.978,-0.000,0.211),wait=3},
{cf=CFrame.new(49.863,30.059,4507.981,0.211,0.000,0.977,-0.000,1.000,-0.000,-0.977,0.000,0.211),wait=3},
{cf=CFrame.new(16.024,32.949,4500.685,0.211,-0.000,0.977,0.000,1.000,0.000,-0.977,-0.000,0.211),wait=3},
{cf=CFrame.new(-1.635,20.990,4496.885,0.211,0.000,0.977,-0.000,1.000,-0.000,-0.977,0.000,0.211),wait=3},
{cf=CFrame.new(-68.863,15.191,4480.426,0.212,-0.000,0.977,0.000,1.000,0.000,-0.977,-0.000,0.212),wait=3},
{cf=CFrame.new(-101.885,25.921,4473.296,0.212,0.000,0.977,-0.000,1.000,-0.000,-0.977,0.000,0.212),wait=3},
{cf=CFrame.new(-120.344,43.750,4469.272,0.212,-0.000,0.977,0.000,1.000,0.000,-0.977,-0.000,0.212),wait=3},
{cf=CFrame.new(-152.095,59.657,4462.384,0.212,-0.000,0.977,0.000,1.000,0.000,-0.977,-0.000,0.212),wait=3},
{cf=CFrame.new(-188.954,77.069,4454.394,0.212,0.000,0.977,-0.000,1.000,-0.000,-0.977,0.000,0.212),wait=3},
{cf=CFrame.new(-213.075,77.202,4395.866,0.960,0.000,0.279,0.000,1.000,-0.000,-0.279,0.000,0.960),wait=3},
{cf=CFrame.new(-244.238,79.802,4397.936,0.050,-0.000,0.999,0.000,1.000,0.000,-0.999,-0.000,0.050),wait=3},
{cf=CFrame.new(-259.935,54.724,4397.167,0.051,0.000,0.999,-0.000,1.000,-0.000,-0.999,0.000,0.051),wait=3},
{cf=CFrame.new(-274.797,57.852,4396.433,0.051,-0.000,0.999,0.000,1.000,0.000,-0.999,-0.000,0.051),wait=3},
{cf=CFrame.new(-290.506,27.870,4395.664,0.051,0.000,0.999,-0.000,1.000,-0.000,-0.999,0.000,0.051),wait=3},
{cf=CFrame.new(-332.966,16.190,4393.524,0.051,-0.000,0.999,0.000,1.000,0.000,-0.999,-0.000,0.051),wait=3},
{cf=CFrame.new(-335.497,21.248,4393.396,0.051,0.000,0.999,-0.000,1.000,-0.000,-0.999,0.000,0.051),wait=3},
{cf=CFrame.new(-358.088,25.866,4392.278,0.051,-0.000,0.999,0.000,1.000,0.000,-0.999,-0.000,0.051),wait=3},
{cf=CFrame.new(-405.154,24.485,4381.424,0.319,0.000,0.948,0.000,1.000,-0.000,-0.948,0.000,0.319),wait=3},
{cf=CFrame.new(-478.480,35.140,4356.734,0.319,0.000,0.948,0.000,1.000,-0.000,-0.948,0.000,0.319),wait=3},
{cf=CFrame.new(-539.395,37.069,4352.260,0.007,-0.000,1.000,-0.000,1.000,0.000,-1.000,-0.000,0.007),wait=3},
{cf=CFrame.new(-617.038,20.084,4351.868,0.007,-0.000,1.000,-0.000,1.000,0.000,-1.000,-0.000,0.007),wait=3},
{cf=CFrame.new(-701.676,15.404,4174.549,0.921,0.000,0.389,-0.000,1.000,-0.000,-0.389,0.000,0.921),wait=3},
{cf=CFrame.new(-849.961,16.440,4225.525,-0.484,-0.000,0.875,-0.000,1.000,0.000,-0.875,0.000,-0.484),wait=3},
{cf=CFrame.new(-595.434,19.568,4097.783,0.360,0.000,-0.933,-0.000,1.000,0.000,0.933,-0.000,0.360),wait=3},
{cf=CFrame.new(-490.070,22.958,4109.202,-0.107,0.000,-0.994,-0.000,1.000,0.000,0.994,0.000,-0.107),wait=3},
{cf=CFrame.new(-452.829,29.435,4113.232,-0.107,-0.000,-0.994,0.000,1.000,-0.000,0.994,-0.000,-0.107),wait=3},
{cf=CFrame.new(-409.751,21.727,4117.895,-0.107,0.000,-0.994,-0.000,1.000,0.000,0.994,0.000,-0.107),wait=3},
{cf=CFrame.new(-353.326,18.049,4124.011,-0.107,0.000,-0.994,-0.000,1.000,0.000,0.994,0.000,-0.107),wait=3},
{cf=CFrame.new(-295.072,15.489,4105.492,0.316,-0.000,-0.949,0.000,1.000,-0.000,0.949,0.000,0.316),wait=3},
{cf=CFrame.new(-222.842,15.400,4062.776,0.587,-0.000,-0.810,-0.000,1.000,-0.000,0.810,0.000,0.587),wait=3},
{cf=CFrame.new(-103.878,15.404,4007.100,0.431,0.000,-0.902,-0.000,1.000,0.000,0.902,-0.000,0.431),wait=3},
{cf=CFrame.new(-41.675,15.404,3992.213,0.200,-0.000,-0.980,0.000,1.000,-0.000,0.980,0.000,0.200),wait=3},
{cf=CFrame.new(-80.605,15.404,3822.590,0.779,-0.000,0.627,0.000,1.000,0.000,-0.627,-0.000,0.779),wait=3},
{cf=CFrame.new(-137.092,16.504,3752.339,0.779,0.000,0.627,-0.000,1.000,-0.000,-0.627,0.000,0.779),wait=3},
{cf=CFrame.new(-168.581,25.672,3713.180,0.779,0.000,0.627,-0.000,1.000,-0.000,-0.627,0.000,0.779),wait=3},
{cf=CFrame.new(-187.476,37.145,3689.681,0.779,-0.000,0.627,0.000,1.000,0.000,-0.627,-0.000,0.779),wait=3},
{cf=CFrame.new(-210.715,48.014,3660.780,0.779,0.000,0.627,-0.000,1.000,-0.000,-0.627,0.000,0.779),wait=3},
{cf=CFrame.new(-233.995,64.273,3631.823,0.779,-0.000,0.627,0.000,1.000,0.000,-0.627,-0.000,0.779),wait=3},
{cf=CFrame.new(-247.424,70.219,3592.910,0.987,0.000,0.164,0.000,1.000,-0.000,-0.164,0.000,0.987),wait=3},
{cf=CFrame.new(-161.275,66.763,3563.617,0.317,-0.000,-0.948,-0.000,1.000,-0.000,0.948,0.000,0.317),wait=3},
{cf=CFrame.new(55.573,65.597,3433.752,0.421,0.000,-0.907,0.000,1.000,0.000,0.907,-0.000,0.421),wait=3},
{cf=CFrame.new(218.651,66.050,3337.975,0.512,0.000,-0.859,0.000,1.000,0.000,0.859,-0.000,0.512),wait=3},
{cf=CFrame.new(250.099,70.480,3337.451,-0.137,-0.000,-0.991,0.000,1.000,-0.000,0.991,-0.000,-0.137),wait=3},
{cf=CFrame.new(325.379,54.792,3347.854,-0.137,-0.000,-0.991,0.000,1.000,-0.000,0.991,-0.000,-0.137),wait=3},
{cf=CFrame.new(342.539,58.391,3352.571,-0.322,-0.000,-0.947,0.000,1.000,-0.000,0.947,-0.000,-0.322),wait=3},
{cf=CFrame.new(403.692,36.587,3373.539,-0.324,-0.000,-0.946,0.000,1.000,-0.000,0.946,-0.000,-0.324),wait=3},
{cf=CFrame.new(416.168,38.957,3377.819,-0.324,-0.000,-0.946,0.000,1.000,-0.000,0.946,-0.000,-0.324),wait=3},
{cf=CFrame.new(485.131,15.404,3401.495,-0.324,0.000,-0.946,-0.000,1.000,0.000,0.946,0.000,-0.324),wait=3},
{cf=CFrame.new(728.520,15.404,3431.429,-0.108,0.000,-0.994,0.000,1.000,0.000,0.994,0.000,-0.108),wait=3},
{cf=CFrame.new(752.643,16.684,3382.012,0.851,0.000,-0.526,0.000,1.000,0.000,0.526,-0.000,0.851),wait=3},
},
["Glacier Island"]={

},
["Mountain Island"]={

},
["Jungle Island"]={
},
["Lunar Islands"]={
},
["Volcano Island"]={
},
}




local e={
"Blizzard Island","Forest Island","Royal Island",
"Desert Island","Glacier Island","Mountain Island",
"Jungle Island","Lunar Islands","Volcano Island",
}

local f={
["Mainland"]=8,["Stable Island"]=1,
["Training Island"]=1,["Royal Island"]=1,
["Volcano Island"]=1,["Blizzard Island"]=1,
["Forest Island"]=1,["Desert Island"]=1,
["Glacier Island"]=1,["Mountain Island"]=1,
["Jungle Island"]=1,["Lunar Islands"]=1,
}

local g={
["Blizzard Island"]=false,
["Forest Island"]=false,
["Royal Island"]=false,
["Desert Island"]=false,
["Glacier Island"]=false,
["Mountain Island"]=false,
["Jungle Island"]=false,
["Lunar Islands"]=false,
["Volcano Island"]=false,
}




local h=nil
local i=nil
local j=nil

local function k()
if i then i:Destroy();i=nil end
if h then h:Destroy();h=nil end
if j then
j.PlatformStand=false
j=nil
end
end

local function l()
local m=ae.Character
return m and m:FindFirstChild("HumanoidRootPart")
end

local function m()
local n=l()
if not n then return nil end
if i and i.Parent==n then
return i
end

k()

local o=ae.Character:FindFirstChildOfClass("Humanoid")
if o then
o.PlatformStand=true
j=o
end

h=Instance.new("Attachment")
h.Parent=n

i=Instance.new("LinearVelocity")
i.Attachment0=h
i.MaxForce=1e6
i.RelativeTo=Enum.ActuatorRelativeTo.World
i.VelocityConstraintMode=Enum.VelocityConstraintMode.Vector
i.VectorVelocity=Vector3.zero
i.Parent=n

return i
end

ae.CharacterAdded:Connect(function()
k()
end)








local function n(o,p)
local q=tick()

while true do
ac.Heartbeat:Wait()

if not at then return"disabled"end

local r=l()
local s=m()
if not r or not s then return"noroot"end

if tick()-q>p.timeout then
s.VectorVelocity=Vector3.zero
return"timeout"
end

local t=o()
if not t then
s.VectorVelocity=Vector3.zero
return"lost"
end

local u=t-r.Position
local v=u.Magnitude

if v<p.settle then
s.VectorVelocity=Vector3.zero
if not p.hold then return"arrived"end
else
s.VectorVelocity=u.Unit*math.min(v*p.gain,p.speed)
end
end
end




local function o(p)
if not p then return end
local q=f[p]or 1
pcall(function()ah.Travel(p,q)end)
end

local function p()
local q=workspace:FindFirstChild("Islands")
if not q then return nil end
for r,s in ipairs(q:GetChildren())do
if s:FindFirstChild(ae.Name)then return s end
end
return nil
end

local function q(r)
local s={}
for t,u in ipairs(e)do
if g[u]then table.insert(s,u)end
end
if#s==0 then return nil end
if#s==1 then return s[1]end
for t,u in ipairs(s)do
if u==r then return s[(t%#s)+1]end
end
return s[1]
end

local function r(s)
k()
task.wait(0.5)
o(s)

local t=tick()+30
repeat
task.wait(1)
local u=p()
if u and u.Name==s then break end
until tick()>t

task.wait(2)
end




local function s(t)
if not t or not t.Parent then return false end
local u=t:FindFirstAncestorOfClass("Model")
return u~=nil and u.Parent~=nil
end

local function t(u,v)
local w=nil
local x=ai

if c then
local y=v:FindFirstChild("WildHerdSpawners")
if not y then return nil end
for z,A in ipairs(y:GetChildren())do
for B,C in ipairs(A:GetDescendants())do
if C:IsA("Model")then
local D=C:FindFirstChild("HumanoidRootPart")
if D then
local E=(u.Position-D.Position).Magnitude
if E<=x then x=E;w=D end
end
end
end
end
return w
end

for y,z in ipairs(v:GetDescendants())do
if z:IsA("Model")
and z:GetAttribute("behaviour")=="WanderingAnimal"
and z:GetAttribute("origin")~="shop"
then
local A=z:FindFirstAncestor("Horse Sale Barn")
if A then continue end

local B=z:FindFirstChild("HumanoidRootPart")
if B then
local C=(u.Position-B.Position).Magnitude
if C<x then
x=C
w=B
end
end
end
end

return w
end

local function u(v)
n(function()
if s(v)then
return v.Position+Vector3.new(0,aj,0)
end
return nil
end,{
settle=am,
timeout=ak,
speed=al,
gain=60,
hold=true,
})
end




local function v()
local w=workspace:FindFirstChild("Islands")
if not w then return end
local x=w:FindFirstChild("Volcano Island")
if not x then return end
local y=x:FindFirstChild("LavaParts")
if not y then return end
for z,A in ipairs(y:GetDescendants())do
if A:IsA("TouchTransmitter")then A:Destroy()end
end
end

task.spawn(function()
while true do v();task.wait(3)end
end)




task.spawn(function()
local w=1
local x="move"
local y=0
local z=0
local A=0
local B=0
local C=nil
local D=false

while true do
local E=ac.Heartbeat:Wait()

if at~=D then
D=at
if not at then k()end
end
if not at then continue end

local F=l()
if not F then continue end

local G=p()
if not G then continue end

if G.Name~=C then
C=G.Name
w=1
x="move"
y=0
z=0
A=0
end

if b and not g[G.Name]then
local H=q(G.Name)
if H then r(H)end
continue
end

local H=d[G.Name]
if not H or#H==0 then
k()
continue
end

local I=m()
if not I then continue end

B+=E
if B>=an then
B=0
local J=t(F,G)
if J then
local K=F.Position
u(J)
n(function()return K end,{
settle=ap,
timeout=aq,
speed=ao,
gain=8,
hold=false,
})
continue
end
end

local J=H[w]
if not J then
w=1
continue
end

local K=false

if x=="move"then
z+=E
local L=J.cf.Position-F.Position
local M=L.Magnitude

if M<ap then
I.VectorVelocity=Vector3.zero
x="wait"
y=J.wait or ar
z=0
elseif z>aq then
K=true
z=0
else
I.VectorVelocity=L.Unit*math.min(M*8,ao)
end
else
I.VectorVelocity=Vector3.zero
y-=E
if y<=0 then K=true end
end

if K then
x="move"
w+=1

if w>#H then
w=1
A+=1

if b and A>=as then
local L=q(G.Name)
if L and L~=G.Name then
r(L)
end
A=0
end
end
end
end
end)




return{
setEnabled=function(w)at=w end,
setWildherd=function(w)c=w end,
getIslands=function()
local w={}
for x,y in pairs(g)do w[x]=y end
return w
end,
setAutotravel=function(w)b=w end,
setIsland=function(w,x)g[w]=x end,
setIdleLimit=function(w)end,
setPointWait=function(w)ar=tonumber(w)or ar end,
}end function a.d():typeof(aa())local ab=a.cache.d if not ab then ab={c=aa()}a.cache.d=ab end return ab.c end end do local function aa()

local ab=game:GetService("ReplicatedStorage")
local ac=game:GetService("Players")
local ad=game:GetService("RunService")

local ae=ac.LocalPlayer
local af=require(ab:WaitForChild("References"))
local ah=af.Utilities
local ai=require(ae.PlayerScripts.Priority:WaitForChild("Data"))
local aj=require(ae.PlayerScripts.Priority:WaitForChild("InventoryHandler"))

local ak={
{id=401,name="Prismatic Lasso",strength=30,craftable=true},
{id=32,name="Perfect Lasso",strength=25,craftable=false},
{id=1349,name="Rescue Lasso",strength=25,craftable=false},
{id=31,name="Moonstone Lasso",strength=24,craftable=true},
{id=30,name="Obsidian Lasso",strength=22,craftable=true},
{id=29,name="Amethyst Lasso",strength=20,craftable=true},
{id=28,name="Emerald Lasso",strength=18,craftable=true},
{id=27,name="Topaz Lasso",strength=16,craftable=true},
{id=26,name="Sapphire Lasso",strength=14,craftable=true},
{id=25,name="Diamond Lasso",strength=12,craftable=true},
{id=1243,name="Ice Lasso",strength=11,craftable=true},
{id=24,name="Ruby Lasso",strength=10,craftable=true},
{id=325,name="Clear Quartz Lasso",strength=7,craftable=true},
{id=21,name="Iron Lasso",strength=7,craftable=true},
{id=22,name="Silver Lasso",strength=7,craftable=true},
{id=23,name="Gold Lasso",strength=8,craftable=true},
{id=20,name="Bronze Lasso",strength=6,craftable=true},
{id=19,name="Copper Lasso",strength=5,craftable=true},
{id=18,name="Tin Lasso",strength=4,craftable=true},
{id=191,name="Stone Lasso",strength=3,craftable=true},
{id=17,name="Wooden Lasso",strength=2,craftable=true},
{id=1029,name="Corrupt Lasso",strength=20,craftable=false},
{id=1163,name="Lasso",strength=1,craftable=false},
}

local al={}
for am,an in ipairs(ak)do
al[an.id]=am
end


local am={
[17]={{id=102,qty=1},{id=70,qty=1}},
[18]={{id=102,qty=1},{id=35,qty=3}},
[19]={{id=102,qty=1},{id=34,qty=3}},
[20]={{id=102,qty=1},{id=36,qty=3}},
[21]={{id=102,qty=1},{id=37,qty=3}},
[22]={{id=102,qty=1},{id=38,qty=3}},
[23]={{id=102,qty=1},{id=39,qty=3}},
[24]={{id=102,qty=1},{id=40,qty=2}},
[25]={{id=102,qty=1},{id=41,qty=2}},
[26]={{id=102,qty=1},{id=42,qty=2}},
[27]={{id=102,qty=1},{id=43,qty=2}},
[28]={{id=102,qty=1},{id=44,qty=2}},
[29]={{id=102,qty=1},{id=45,qty=2}},
[30]={{id=102,qty=1},{id=46,qty=2}},
[31]={{id=102,qty=1},{id=47,qty=2}},
[191]={{id=102,qty=1},{id=33,qty=3}},
[325]={{id=102,qty=1},{id=323,qty=3}},
[401]={{id=102,qty=1},{id=381,qty=2}},
[1243]={{id=102,qty=1},{id=1238,qty=2}},
}


local an={
[102]={shop="Mainland Shop",slot=1},
[70]={shop="Mainland Shop",slot=8},
[33]={shop="Mainland Shop",slot=9},
[35]={shop="Mainland Shop",slot=10},
[34]={shop="Blizzard Island Shop",slot=8},
[36]={shop="Blizzard Island Shop",slot=9},
[37]={shop="Forest Island Shop",slot=8},
[38]={shop="Forest Island Shop",slot=9},
[39]={shop="Desert Island Shop",slot=8},
[40]={shop="Desert Island Shop",slot=9},
[41]={shop="Mountain Island Shop",slot=8},
[42]={shop="Mountain Island Shop",slot=9},
[43]={shop="Jungle Island Shop",slot=9},
[44]={shop="Jungle Island Shop",slot=10},
[45]={shop="Jungle Island Shop",slot=11},
[46]={shop="Lunar Islands Shop",slot=8},
[47]={shop="Lunar Islands Shop",slot=9},
[323]={shop="Royal Island Shop",slot=7},
[381]={shop="Volcano Island Shop",slot=7},
[1238]={shop="Glacier Island Shop",slot=6},
}

local ao={
autoEquipEnabled=false,
autoCraftEnabled=false,
selectedLassoId=191,
restockThreshold=50,
restockAmount=100,
pollInterval=0.5,
craftPollInterval=3,
buyCooldown=0.4,
craftCooldown=1.0,
confirmTimeout=5,
confirmInterval=0.1,
}

local ap=250
local aq=1000


local ar=false
local as=false
local at=0
local b=0.8
local c=1.2
local d=0.05
local e=3


local function f(g)
local h,i=pcall(aj.GetAmountOf,g)
return(h and tonumber(i))or 0
end

local function g()
return ai.GetLocal({"quickEquipment","Lasso"})
end

local function h()
return ai.GetLocal({"temporary","equippedEquipment"})
end

local function i()
local j=g()
if not j then return false end
return tostring(h())==tostring(j)
end

local j=1163
local k=0
local l=2.0

local function m()
local n=tick()
if n-k<l then return j end
k=n
for o,p in ipairs(ak)do
if f(p.id)>0 then
j=p.id
return j
end
end
j=1163
return j
end

local function n()
ah.Network:FireServer("QuickEquipment","Use","Lasso")
local o=tick()+c
while tick()<o do
task.wait(d)
if i()then return true end
end
return false
end

local function o(p)
local q=aj.GetGuidsOfItemId(p)
if not q or#q==0 then return false end
ah.Network:FireServer("QuickEquipment","Set","Lasso",q[1])
task.wait(0.3)
return true
end

local function p()
if not ao.autoEquipEnabled then return end
if ar then return end

local q=m()
local r=g()

local s=r and aj.GetGuidsOfItemId(q)
local t=false
if s then
for u,v in ipairs(s)do
if v==r then
t=true
break
end
end
end

if i()and t then return end

local u=tick()
if(u-at)<b then return end

if not t then
local v=o(q)
if not v then return end
end

ar=true
at=tick()

local v,w=pcall(function()
for v=1,e do
if n()then break end
task.wait(b*v)
end
end)

if not v then warn("equip error",w)end
ar=false
end

local function q(r,s)
local t=tick()+ao.confirmTimeout
while tick()<t do
task.wait(ao.confirmInterval)
if f(r)>s then return true end
end
return false
end

local function r(s,t)
local u=an[s]
if not u then
warn(string.format("buy material error: id=%d",s))
return 0
end

t=math.min(t,aq)
if t<=0 then return 0 end

local v=f(s)
ah.Network:FireServer("Shopping","BuyShopItem",u.shop,u.slot,t,nil)

local w=q(s,v)
if not w then
warn(string.format("buy material error: id=%d shop=%s slot=%d qty=%d",
s,u.shop,u.slot,t))
return 0
end
return f(s)-v
end

local function s(t,u)
u=math.min(u,ap)
if u<=0 then return 0 end

local v=f(t)
ah.Network:FireServer("Crafting","Craft",{
id=t,
variants={},
amt=u,
})

local w=q(t,v)
if not w then
warn(string.format("craft timed out id=%d qty=%d",t,u))
return 0
end
return f(t)-v
end

local function t(u,v)
local w=am[u]
if not w then
warn(string.format("restock error for lasso id=%d",u))
return
end

v=math.min(v,ap)

for x,y in ipairs(w)do
local z=y.qty*v
local A=f(y.id)
local B=math.max(0,z-A)
if B>0 then
local C=r(y.id,B)
if C<B then
warn(string.format("material short: id=%d needed=%d got=%d",
y.id,B,C))
end
task.wait(ao.buyCooldown)
end
end

local x=v
for y,z in ipairs(w)do
local A=f(z.id)
local B=math.floor(A/z.qty)
x=math.min(x,B)
end

x=math.min(x,ap)
if x<=0 then
warn("restock error: no materials to craft after buying")
return
end

task.wait(ao.craftCooldown)

local y=s(u,x)
if y>0 then
local z=m()
local A=al[u]or 999
local B=al[z]or 999
if A<=B then
o(u)
task.wait(0.3)
ah.Network:FireServer("QuickEquipment","Use","Lasso")
end
else
warn("craft error: Craft fired but no lassos received.")
end
end


task.spawn(function()
while true do
task.wait(ao.pollInterval)
p()
end
end)

task.spawn(function()
while true do
task.wait(ao.craftPollInterval)
if not ao.autoCraftEnabled then continue end
if as then continue end

local u=ao.selectedLassoId
if f(u)<=ao.restockThreshold then
as=true
local v,w=pcall(t,u,ao.restockAmount)
if not v then warn("restock error:",w)end
as=false
end
end
end)


ae.CharacterAdded:Connect(function()
task.wait(1.5)
ar=false
at=0
as=false
end)

return{

setEnabled=function(u)
ao.autoEquipEnabled=u
if not u then
ar=false
end
end,


setCraftEnabled=function(u)
ao.autoCraftEnabled=u
if not u then as=false end
end,


setSelectedLasso=function(u)
ao.selectedLassoId=tonumber(u)or 191
end,


setRestockThreshold=function(u)
ao.restockThreshold=tonumber(u)or 50
end,


setRestockAmount=function(u)
ao.restockAmount=math.min(tonumber(u)or 100,ap)
end,


getCraftableLassos=function()
local u={}
for v,w in ipairs(ak)do
if w.craftable then
table.insert(u,{id=w.id,name=w.name,strength=w.strength})
end
end
return u
end,


getStatus=function()
local u=m()
return{
autoEquipEnabled=ao.autoEquipEnabled,
autoCraftEnabled=ao.autoCraftEnabled,
isCycleRunning=as,
bestLassoId=u,
bestLassoName=(function()
for v,w in ipairs(ak)do
if w.id==u then return w.name end
end
return"Unknown"
end)(),
selectedCraftId=ao.selectedLassoId,
selectedCraftCount=f(ao.selectedLassoId),
threshold=ao.restockThreshold,
}
end,


triggerRestock=function()
if as then return end
as=true
local u,v=pcall(t,ao.selectedLassoId,ao.restockAmount)
as=false
if not u then warn("Manual restock error:",v)end
end,
}end function a.e():typeof(aa())local ab=a.cache.e if not ab then ab={c=aa()}a.cache.e=ab end return ab.c end end do local function aa()
local ab=require(game:GetService("ReplicatedStorage").References)
local ac=ab.Utilities
local ad=require(ab.PlayerScripts.Priority.Data)
local ae=game:GetService("Players")
local af=ae.LocalPlayer
local ah=require(ab.PlayerScripts.Secondary:WaitForChild("EquipmentHandler"))

local ai=false
local aj=0.1

local ak=game:GetService("CollectionService")

local function al()
local am=af.Character and af.Character:FindFirstChild("HumanoidRootPart")
if not am then return nil end

local an,ao=nil,math.huge

for ap,aq in ipairs(ak:GetTagged("LassoCapture"))do
if not aq:IsDescendantOf(workspace)then continue end

local ar=aq:FindFirstChild("HumanoidRootPart")
or aq:FindFirstChildWhichIsA("BasePart")
if not ar then continue end

local as=(am.Position-ar.Position).Magnitude
if as<ao then
ao=as
an=aq
end
end

return an
end

task.spawn(function()
while true do
task.wait(aj)
if not ai then continue end

local am=ah.object
if not am then continue end

local an=al()
if not an then continue end

pcall(function()am:Activate()end)
end
end)

return{
setEnabled=function(am)ai=am end,
setDuration=function(am)aj=tonumber(am)or 0.1 end,
isEnabled=function()return ai end,
}end function a.f():typeof(aa())local ab=a.cache.f if not ab then ab={c=aa()}a.cache.f=ab end return ab.c end end do local function aa()




local ab=game:GetService("Players")
local ac=ab.LocalPlayer




local ad=0
local ae=0
local af=0
local ah=0
local ai=nil


local aj={
mismatchHairColour=0,
halloween=0,
autumn2026=0,
naturallyDyedHairColour=0,
islandUniqueCoat=0,
islandUniqueHorn=0,
islandUniqueHairColour=0,
specialIslandUniqueCoat=0,
specialCoat=0,
specialHair=0,
horned=0,
rareCoat=0,
}




local function ak(al)
if not al or al==""then return nil end
al=al:gsub(",",""):gsub("%s+","")
local am=1
if al:sub(1,1)=="-"then am=-1;al=al:sub(2)
elseif al:sub(1,1)=="+"then al=al:sub(2)end
local an=tonumber(al)
return an and(am*math.floor(an))or nil
end

local function al()
local am=ac:FindFirstChild("PlayerGui");if not am then return nil end
local an=am:FindFirstChild("HUD");if not an then return nil end
local ao=an:FindFirstChild("TopBar");if not ao then return nil end
local ap=ao:FindFirstChild("Tokens");if not ap then return nil end
return ap:FindFirstChild("ChangeLabel")
end

local am=0
local an=10

local function ao()
if ai then ai:Disconnect();ai=nil end

local ap=al()
if not ap then
am+=1
if am<an then
task.delay(3,ao)
else
warn("nigger error counter")
end
return
end

am=0
ai=ap:GetPropertyChangedSignal("Text"):Connect(function()
local aq=ak(ap.Text)
if aq and aq>0 then
ae+=aq
end
end)
end




local ap={}

function ap.recordSell()
ad+=1
af+=1
end


function ap.recordLock(aq)
ad+=1
ah+=1
if aq and aj[aq]~=nil then
aj[aq]+=1
end
end

function ap.getStats()

local aq={}
for ar,as in pairs(aj)do
aq[ar]=as
end
return{
captures=ad,
sold=af,
locked=ah,
coins=ae,

lockedByReason=aq,
}
end

function ap.reset()
ad=0
ae=0
af=0
ah=0
for aq in pairs(aj)do
aj[aq]=0
end
end

function ap.destroy()
if ai then ai:Disconnect();ai=nil end
end

ao()

return ap end function a.g():typeof(aa())local ab=a.cache.g if not ab then ab={c=aa()}a.cache.g=ab end return ab.c end end do local function aa()

local ab=game:GetService("ReplicatedStorage")
local ac=game:GetService("HttpService")
local ad=require(ab.References.HorseVariants)
local ae=a.g()
local af=game:GetService("Players")
local ah=af.LocalPlayer
local ai=require(ab.References.Utilities).Network
local aj=require(ah.PlayerScripts.Priority:WaitForChild("InventoryHandler"))
local ak=require(ab:WaitForChild("References"))
local al=require(ak.PlayerScripts.Priority:WaitForChild("AnimalHandler"))

local am={
"halloween",
"autumn2026",
"mismatchHairColour",
"naturallyDyedHairColour",
"islandUniqueHairColour",
"rareCoat",
"islandUniqueCoat",
"specialIslandUniqueCoat",
"specialCoat",
"hybridUniqueCoat",
"breedingUnique",
"cobreedingUnique",
"legacyCoat",
"collectionLogReward",
"volcanicMineralsUnique",
"trainingReceiptsUnique",
"goldenAppleBasket",

"horned",
"islandUniqueHorn",
"specialHair",
"event",
"throwback",
"summer2022",
"summer2023",
"summer2024",
"summer2025",
"summer2026",
"autumn2022",
"autumn2023",
"autumn2024",
"autumn2025",
"winter2022",
"winter2023",
"winter2024",
"winter2025",
"spring2023",
"spring2024",
"spring2025",
"spring2026",

"halloween2022",
"halloween2023",
"halloween2024",
"halloween2025",
"holiday",
"holiday2023",
"holiday2024",
"holiday2025",
"valentines",
"valentines2022",
"valentines2023",
"valentines2024",
"valentines2025",
"valentines2026",
"easter2022",
"stpatricksday2022",
"stpatricksday2025",
"stpatricksday2026",
"competitionHubUnique",
"summer",
"autumn",
"winter",
"spring",
"halloween",
"holiday",
"valentines",
"stpatricksday",
"throwback",
"trainingReceiptsUnique",
"competitionHubUnique",
"islandUniqueHairColour",
"unreleasedEventCoat",
}


do
local an={}
local ao={}
for ap,aq in ipairs(am)do
if not an[aq]then
an[aq]=true
table.insert(ao,aq)
end
end
am=ao
end

local an={}
for ao,ap in ipairs(am)do
an[ap]=false
end

local ao=0.975
local ap=0.5

local aq=""
local ar=false

local as={
halloween="Halloween 2026",
autumn2026="Autumn 2026",
mismatchHairColour="Mismatched Hair",
naturallyDyedHairColour="Naturally Dyed Hair",
islandUniqueHairColour="Island Unique Hair Colour",
specialHair="Special Hair",
rareCoat="Rare Coat",
islandUniqueCoat="Island Unique Coat",
specialIslandUniqueCoat="Special Island Unique Coat",
specialCoat="Special Coat",
hybridUniqueCoat="Hybrid Unique Coat",
breedingUnique="Breeding Unique",
cobreedingUnique="Co-Breeding Unique",
legacyCoat="Legacy Coat",
collectionLogReward="Collection Log Reward",
volcanicMineralsUnique="Volcanic Minerals Unique",
trainingReceiptsUnique="Training Receipts Unique",
goldenAppleBasket="Golden Apple Basket",
horned="Horned",
islandUniqueHorn="Island Unique Horn",
event="Event",
throwback="Throwback",
summer2022="Summer 2022",
summer2023="Summer 2023",
summer2024="Summer 2024",
summer2025="Summer 2025",
summer2026="Summer 2026",
autumn2022="Autumn 2022",
autumn2023="Autumn 2023",
autumn2024="Autumn 2024",
autumn2025="Autumn 2025",
winter2022="Winter 2022",
winter2023="Winter 2023",
winter2024="Winter 2024",
winter2025="Winter 2025",
spring2023="Spring 2023",
spring2024="Spring 2024",
spring2025="Spring 2025",
spring2026="Spring 2026",

halloween2022="Halloween 2022",
halloween2023="Halloween 2023",
halloween2024="Halloween 2024",
halloween2025="Halloween 2025",
holiday="Holiday",
holiday2023="Holiday 2023",
holiday2024="Holiday 2024",
holiday2025="Holiday 2025",
valentines="Valentines",
valentines2022="Valentines 2022",
valentines2023="Valentines 2023",
valentines2024="Valentines 2024",
valentines2025="Valentines 2025",
valentines2026="Valentines 2026",
easter2022="Easter 2022",
stpatricksday2022="St. Patrick's Day 2022",
stpatricksday2025="St. Patrick's Day 2025",
stpatricksday2026="St. Patrick's Day 2026",
competitionHubUnique="Competition Hub Unique",
summer="Summer Hair",
autumn="Autumn Hair",
winter="Winter Hair",
spring="Spring Hair",
stpatricksday="St. Patrick's Day Hair",
unreleasedEventCoat="Unreleased Event Coat",
}

local at={
["sandy"]=true,["pearly purple"]=true,["pearly gold"]=true,["clear sea glass"]=true,
["blessed"]=true,["iceyBlue"]=true,["iceyWhite"]=true,["iceyPink"]=true,
["iceyBlack"]=true,["iceyGreen"]=true,["winterStreaks"]=true,["flowery"]=true,
["pearlyGreen"]=true,["leafy"]=true,["pearly"]=true,["pastelStreaks"]=true,
["leathery"]=true,["royalStreaks"]=true,["cowPrint"]=true,["pearlyPink"]=true,
["clearQuartz"]=true,["zebraStripes"]=true,["dustyFade"]=true,["limestone"]=true,
["sandstone"]=true,["ruby"]=true,["pearlyRed"]=true,["glacierGreen"]=true,
["glacierPink"]=true,["glacierBlue"]=true,["snowyGlacierFade"]=true,
["pinkCowPrint"]=true,["diamond"]=true,["sapphire"]=true,["pearlyOrange"]=true,
["sunriseStreaks"]=true,["amethyst"]=true,["topaz"]=true,["jaguarSpots"]=true,
["mossy"]=true,["tigerStripes"]=true,["emerald"]=true,["deepSpace"]=true,
["neonBlue"]=true,["obsidian"]=true,["neonPurple"]=true,["moonstone"]=true,
["pearlyBlue"]=true,["volcanicOrange"]=true,["pearlyBlack"]=true,
["crackedLavaFade"]=true,["volcanicBlack"]=true,["prismatic"]=true,
}

local function b(c,d,e)
if not ar or aq==""then return end

local f=d and d.variants or{}
local g={}

table.insert(g,{
name="Lock Reason",
value=as[e]or e or"Unknown",
inline=true,
})

if f.colour then
local h=ad.colour[f.colour]
table.insert(g,{
name="Coat",
value=(h and h.name)or f.colour,
inline=true,
})
if h then
table.insert(g,{
name="Rarity",
value=tostring(math.floor((h.rarityFloat or 0)*100)).."%",
inline=true,
})
end
end

if f.maneColour then
local h=ad.maneAndTailColour[f.maneColour]
table.insert(g,{
name="Mane Colour",
value=(h and h.name)or f.maneColour,
inline=true,
})
end

if f.tailColour then
local h=ad.maneAndTailColour[f.tailColour]
table.insert(g,{
name="Tail Colour",
value=(h and h.name)or f.tailColour,
inline=true,
})
end

if f.maneColour and f.tailColour
and f.maneColour~=f.tailColour then
table.insert(g,{name="Mismatch",value="Yes",inline=true})
end

if f.hornStyle and f.hornStyle~=""then
table.insert(g,{name="Horn Style",value=f.hornStyle,inline=true})
end

if f.hornColour and f.hornColour~=""then
table.insert(g,{name="Horn Colour",value=f.hornColour,inline=true})
end

if d.isNatDyed then
table.insert(g,{name="Naturally Dyed",value="Yes",inline=true})
end

if f.maneStyle then
table.insert(g,{name="Mane Style",value=f.maneStyle,inline=true})
end

if f.tailStyle then
table.insert(g,{name="Tail Style",value=f.tailStyle,inline=true})
end

table.insert(g,{
name="GUID",
value="`"..tostring(c).."`",
inline=false,
})

local h=ae.getStats()
table.insert(g,{
name="Session Stats",
value=string.format("Sold: %d | Locked: %d | Coins: %d",
h.sold,h.locked,h.coins),
inline=false,
})

local i=ac:JSONEncode({
embeds={{
title="Horse Locked — "..(as[e]or e or"Unknown"),
color=0xF5A623,
fields=g,
footer={text="fantasyhaxx • "..os.date("!%Y-%m-%d %H:%M:%S UTC")},
timestamp=os.date("!%Y-%m-%dT%H:%M:%SZ"),
}}
})

task.spawn(function()
local j,k=pcall(function()
local j=(syn and syn.request)or http_request or request
if not j then warn("webhook failed: no http function available")return end
j({Url=aq,Method="POST",Headers={["Content-Type"]="application/json"},Body=i})
end)
if not j then warn("webhook failed:",k)end
end)
end

local function c(d)
if not d then return false,nil end
local e=d.variants
if not e then return false,nil end

if an["horned"]==true then
if(e.hornStyle and e.hornStyle~="")
or(e.hornColour and e.hornColour~="")then
return true,"horned"
end
end

if e.colour then
local f=ad.colour[e.colour]
if f then
local g=f.specialItemIndicator
if g and an[g]==true then
return true,g
end
if an["rareCoat"]==true
and(f.rarityFloat or 0)>=ao then
return true,"rareCoat"
end
end
end

for f,g in ipairs({"maneColour","tailColour"})do
local h=e[g]
if h then
local i=ad.maneAndTailColour[h]
if i then
local j=i.specialItemIndicator
if j and an[j]==true then
return true,j
end
end
if an["islandUniqueHairColour"]==true
and at[h]==true then
return true,"islandUniqueHairColour"
end
end
end

if an["mismatchHairColour"]==true then
local f=e.maneColour
local g=e.tailColour
if f and g and f~=g then return true,"mismatchHairColour"end
end

if an["naturallyDyedHairColour"]==true
and d.isNatDyed==true then
return true,"naturallyDyedHairColour"
end

if d.specialItemIndicator
and an[d.specialItemIndicator]==true then
return true,d.specialItemIndicator
end

return false,nil
end

local d=false
local e=nil

local function f(g)
d=(g~=nil)and g or(not d)

if d then
if not e then
e=aj.Bind("Added",function(h,i)
local j,k=pcall(function()
local j,k=c(i)
task.delay(ap,function()
if not d then return end
if j then
ai:FireServer("Inventory","Lock",h)
b(h,i,k)
ae.recordLock(k)

task.delay(ap,function()
if not d then return end
local l=al.GetFollowerInstance()
if l then
al.Interact(l,"Pickup")
else
task.delay(0.3,function()
local m=al.GetFollowerInstance()
if m then
al.Interact(m,"Pickup")
else

end
end)
end
end)
else
ai:FireServer("Shopping","QuickSellItem",h)
ae.recordSell()
end
end)
end)
if not j then warn("bind callback error:",k)end
end)
end
else
if e then
aj.Unbind(e)
e=nil
end
end
end

return{
setEnabled=function(g)f(g)end,
isEnabled=function()return d end,

getStats=ae.getStats,
resetCounters=ae.reset,
snapshotBalance=ae.snapshotBalance,

setWebhook=function(g)aq=g or""end,
setWebhookEnabled=function(g)ar=g==true end,
testWebhook=function()
b("{test-0000-0000-0000-000000000000}",{
isNatDyed=true,
specialItemIndicator=nil,
variants={
colour="buckskinAp2",
maneColour="grey",
tailColour="brown",
maneStyle="shortAp2",
tailStyle="ratAp2",
hornStyle="forestFlower",
hornColour="pinkForestFlower",
},
},"horned")
end,

setLockOption=function(g,h)
local i=an[g]~=nil
if not i then
for j,k in ipairs(am)do
if k==g then i=true break end
end
end
if not i then warn("unknown lock option:",g)return end
an[g]=h
end,
getLockOption=function(g)return an[g]==true end,
getAllLockOptions=function()
local g={}
for h,i in ipairs(am)do g[i]=an[i]==true end
return g
end,
pickupFollower=function()
local g=al.GetFollowerInstance()
if g then al.Interact(g,"Pickup")end
end,

setRareThreshold=function(g)ao=tonumber(g)or ao end,
getRareThreshold=function()return ao end,
setActionDelay=function(g)ap=tonumber(g)or ap end,
getActionDelay=function()return ap end,
checkHorse=function(g)return c(g)end,
getLockOptionNames=function()return am end,
}end function a.h():typeof(aa())local ab=a.cache.h if not ab then ab={c=aa()}a.cache.h=ab end return ab.c end end do local function aa()
local function ab(ac,ad)
local ae=game:GetService("ReplicatedStorage")
local af=game:GetService("RunService")
local ah=game:GetService("Players")
local ai=ah.LocalPlayer

local aj=require(ae.References)
local ak=aj.Utilities
local al=require(aj.PlayerScripts.Priority.Data)
local am=require(aj.PlayerScripts.Secondary:WaitForChild("EquipmentHandler"))

local an={
CFrame.new(3536.414,20.998,-8541.338,-0.986777,0.000000,0.162083,0.000000,1.000000,-0.000000,-0.162083,-0.000000,-0.986777),
CFrame.new(3081.965,20.998,-8160.560,0.430185,0.000000,-0.902741,0.000000,1.000000,0.000000,0.902741,-0.000000,0.430185),
CFrame.new(3040.943,21.278,-7674.188,0.183440,0.000000,-0.983031,0.000000,1.000000,0.000000,0.983031,-0.000000,0.183440),
CFrame.new(3216.217,31.396,-7417.089,-0.624938,0.000000,-0.780675,0.000000,1.000000,-0.000000,0.780675,-0.000000,-0.624938),
CFrame.new(3437.597,20.998,-7198.555,-0.661883,-0.000000,-0.749607,0.000000,1.000000,-0.000000,0.749607,-0.000000,-0.661883),
CFrame.new(3773.379,20.998,-7077.844,-0.083580,-0.000000,-0.996501,-0.000000,1.000000,-0.000000,0.996501,0.000000,-0.083580),
CFrame.new(4060.921,20.998,-7068.069,-0.231128,0.000000,-0.972923,0.000000,1.000000,0.000000,0.972923,-0.000000,-0.231128),
CFrame.new(4364.559,20.998,-7172.213,0.760222,-0.000000,-0.649663,-0.000000,1.000000,-0.000000,0.649663,0.000000,0.760222),
CFrame.new(4582.479,20.998,-7443.499,0.967904,0.000000,0.251320,0.000000,1.000000,-0.000000,-0.251320,0.000000,0.967904),
CFrame.new(4611.561,20.998,-7778.034,0.980821,0.000000,-0.194913,-0.000000,1.000000,-0.000000,0.194913,0.000000,0.980821),
CFrame.new(4505.688,21.692,-8218.074,-0.065622,0.000000,0.997845,-0.000000,1.000000,-0.000000,-0.997845,-0.000000,-0.065622),
CFrame.new(4175.913,21.119,-8487.763,0.747902,0.000000,0.663810,-0.000000,1.000000,0.000000,-0.663810,-0.000000,0.747902),
CFrame.new(3854.704,20.998,-8574.500,0.874451,0.000000,-0.485114,-0.000000,1.000000,0.000000,0.485114,-0.000000,0.874451),
CFrame.new(3382.399,20.998,-8496.440,-0.170347,0.000000,0.985384,-0.000000,1.000000,-0.000000,-0.985384,-0.000000,-0.170347),
CFrame.new(3150.118,27.933,-8297.297,-0.923549,-0.000000,0.383481,-0.000000,1.000000,0.000000,-0.383481,0.000000,-0.923549),
CFrame.new(3583.769,524.847,-7929.497,-0.971305,0.000000,-0.237838,-0.000000,1.000000,0.000000,0.237838,0.000000,-0.971305),
CFrame.new(3740.703,547.900,-8010.287,0.990457,0.000000,-0.137825,-0.000000,1.000000,-0.000000,0.137825,0.000000,0.990457),
CFrame.new(3907.742,526.523,-7917.505,-0.471205,-0.000000,-0.882024,-0.000000,1.000000,-0.000000,0.882024,0.000000,-0.471205),
}


local ao=false
local ap=false
local aq=false
local ar=0.05
local as=5
local at=false
local b=false
local c=false
local d=false

local e={
["Rock"]=false,
["Tin Rock"]=false,
["Copper Rock"]=false,
["Bronze Rock"]=false,
["Iron Rock"]=false,
["Random Crystal"]=false,
["Random Rock"]=false,
["Silver Rock"]=false,
["Gold Rock"]=false,
["Ruby Crystal"]=false,
["Frozen Crystal"]=false,
["Clear Quartz Crystal"]=false,
["Archaeological Deposit"]=false,
["Diamond Crystal"]=false,
["Sapphire Crystal"]=false,
["Topaz Crystal"]=false,
["Amethyst Crystal"]=false,
["Emerald Crystal"]=false,
["Obsidian Rock"]=false,
["Moonstone Rock"]=false,
["Prismatic Crystal"]=false,
["Erupted Deposit"]=false,
}

local f={
"Rock","Tin Rock","Copper Rock","Bronze Rock","Iron Rock",
"Random Crystal","Random Rock","Silver Rock","Gold Rock",
"Ruby Crystal","Frozen Crystal","Clear Quartz Crystal",
"Archaeological Deposit","Diamond Crystal","Sapphire Crystal",
"Topaz Crystal","Amethyst Crystal","Emerald Crystal",
"Obsidian Rock","Moonstone Rock","Prismatic Crystal","Erupted Deposit",
}

local g="itemName"
local h="health"

local i=Vector3.zero
local j=tick()


local k=Instance.new("Highlight")
k.FillColor=Color3.fromRGB(0,255,255)
k.OutlineColor=Color3.fromRGB(255,255,255)
k.FillTransparency=0.5
k.OutlineTransparency=0
k.Parent=game:GetService("CoreGui")
k.Enabled=false


local l=Instance.new("Attachment")
local m=Instance.new("LinearVelocity")
m.Attachment0=l
m.MaxForce=1e6
m.RelativeTo=Enum.ActuatorRelativeTo.World
m.VelocityConstraintMode=Enum.VelocityConstraintMode.Vector
m.VectorVelocity=Vector3.zero

local n=120
local o=1.5

local function p(q)
if l.Parent~=q then
l.Parent=q
m.Parent=q
end
end

local function q()
m.VectorVelocity=Vector3.zero
l.Parent=nil
m.Parent=nil
end


local r=nil
local s=false

local function t(u,v,w)
if s then return end
s=true

local x=200
local y=3
local z=12
local A=tick()
local B=u.Parent and u.Parent:FindFirstChildOfClass("Humanoid")
if B then B.PlatformStand=true end

p(u)
if r then r:Disconnect()end
r=af.Heartbeat:Connect(function()
local C=ai.Character and ai.Character:FindFirstChild("HumanoidRootPart")
if not C or not m.Parent then
if r then r:Disconnect();r=nil end
if B then B.PlatformStand=false end
q();s=false
return
end
if tick()-A>z then
r:Disconnect();r=nil
if B then B.PlatformStand=false end
q();s=false
if w then w()end
return
end
local D=v-C.Position
local E=D.Magnitude
if E<=y then
m.VectorVelocity=Vector3.zero
r:Disconnect();r=nil
if B then B.PlatformStand=false end
q();s=false
if w then w()end
else
m.VectorVelocity=D.Unit*math.min(E*15,x)
end
end)
end


local u=nil

local function v()
local w=ai.Character
if not w then return end
for x,y in ipairs(w:GetDescendants())do
if y:IsA("BasePart")then y.CanCollide=false end
end
end

local function w()
local x=ai.Character
if not x then return end
for y,z in ipairs(x:GetDescendants())do
if z:IsA("BasePart")then z.CanCollide=true end
end
end

local function x(y)
d=y
if u then u:Disconnect();u=nil end
if y then
u=af.Heartbeat:Connect(function()
local z=ai.Character
if not z then return end
for A,B in ipairs(z:GetDescendants())do
if B:IsA("BasePart")and B.CanCollide then
B.CanCollide=false
end
end
end)
else
w()
end
end

ai.CharacterAdded:Connect(function()
if d then task.wait(0.1);v()end
end)


local function y()
pcall(function()
if not at then return end
local z=al.GetLocal({"quickEquipment","Harvester"})
if not z then return end
if not b then
b=true
ak.Network:FireServer("QuickEquipment","Use","Harvester")
end
end)
end

local function z()
b=false
task.wait(1.5)
y()
end

am.ObjectChanged:Connect(function()
local A=al.GetLocal({"quickEquipment","Harvester"})
local B=al.GetLocal({"temporary","equippedEquipment"})
if B~=A then
b=false
task.wait(0.1)
y()
end
end)

if ai.Character then z()end
ai.CharacterAdded:Connect(z)


local function A()
local B=workspace:FindFirstChild("Islands")
if not B then return nil end
for C,D in ipairs(B:GetChildren())do
if D:FindFirstChild(ai.Name)then return D end
end
return nil
end


local B={}
local C=nil
local D=nil
local E=nil

local function F(G)
if not G:IsA("Model")then return false end
local H=G:GetAttribute(g)
return H~=nil and e[H]~=nil
end

local function G(H)
if D then D:Disconnect();D=nil end
if E then E:Disconnect();E=nil end

B={}
C=H

for I,J in ipairs(H:GetDescendants())do
if F(J)then B[J]=true end
end


D=H.DescendantAdded:Connect(function(I)
task.defer(function()
if F(I)then B[I]=true end
end)
end)

E=H.DescendantRemoving:Connect(function(I)
B[I]=nil
end)
end

local function H(I)
if I~=C then G(I)end

local J=ai.Character and ai.Character:FindFirstChild("HumanoidRootPart")
if not J then return nil end

local K,L=nil,math.huge

for M in pairs(B)do
if not M.Parent then B[M]=nil;continue end

local N=M:GetAttribute(g)
if e[N]~=true then continue end

local O=M:GetAttribute(h)
if not O or O<=0 then continue end



local P
if N=="Erupted Deposit"then
local Q,R=pcall(function()return M:GetBoundingBox()end)
P=Q and R and R.Position or M:GetPivot().Position
else
local Q=M.PrimaryPart or M:FindFirstChildWhichIsA("BasePart")
P=Q and Q.Position or M:GetPivot().Position
end

local Q=(J.Position-P).Magnitude
if Q<L then
L=Q
K=M
end
end

return K
end





local I=cloneref(game:GetService("VirtualInputManager"))


local J=0.28

local function K(L)
task.spawn(function()
for M=1,8 do
if not ao then break end
local N=workspace.CurrentCamera.CFrame
workspace.CurrentCamera.CFrame=N:Lerp(
CFrame.new(N.Position,L),
J
)
af.Heartbeat:Wait()
end
end)
end

local function L(M)
if not M or not M.Parent or(M:GetAttribute(h)or 0)<=0 then
return false
end

local N=workspace.CurrentCamera
local O=M.PrimaryPart or M:FindFirstChildWhichIsA("BasePart")
if not O then return false end

local P=O.Position


if M:GetAttribute(g)=="Erupted Deposit"then
local Q,R=pcall(function()return M:GetBoundingBox()end)
if Q and R then P=R.Position end
end

local Q,R=N:WorldToViewportPoint(P)
if not R or Q.Z<=0 then return false end

local S=math.floor(Q.X)
local T=math.floor(Q.Y)

pcall(function()
I:SendMouseMoveEvent(S,T,game,0)
I:SendMouseButtonEvent(S,T,0,true,game,0)
task.wait(0.05)
I:SendMouseButtonEvent(S,T,0,false,game,0)
end)

return true
end


task.spawn(function()
while true do
task.wait(1)
if not ao or not aq or c then
j=tick()
continue
end
local M=ai.Character
local N=M and M:FindFirstChild("HumanoidRootPart")
if not N then continue end
if(N.Position-i).Magnitude>2 then
i=N.Position
j=tick()
elseif tick()-j>as then
local O=A()
if O then
local P=(O.Name=="Volcano Island")
and an
or(ad and ad[O.Name])
if P and#P>0 then
local Q=ai.Character and ai.Character:FindFirstChild("HumanoidRootPart")
if Q then
local R=P[math.random(1,#P)]
t(Q,R.Position,nil)
end
end
end
j=tick()
end
end
end)


local M=nil

local function N()
if M then M:Disconnect();M=nil end
q()
c=false
k.Enabled=false
end

task.spawn(function()
while true do
task.wait(0.3)

if not ao then N();continue end

local O=A()
if not O then continue end

local P=H(O)
if not P then N();continue end

local Q=P:GetAttribute(g)=="Erupted Deposit"



if Q then
local R=tick()
repeat
task.wait(0.1)
if not P.Parent then break end
until(P:GetAttribute(h)or 0)>0 or tick()-R>6
if not P.Parent or(P:GetAttribute(h)or 0)<=0 then continue end
end


local R
if Q then
local S,T=pcall(function()return P:GetBoundingBox()end)
R=S and T and T.Position or P:GetPivot().Position
else
local S=P.PrimaryPart or P:FindFirstChildWhichIsA("BasePart")
R=S and S.Position or P:GetPivot().Position
end

local S=Q and Vector3.new(0,6,0)or Vector3.new(0,2,2)
local T=R+S

if ap then
k.Adornee=P
k.Enabled=true
end

N()


K(R)

c=true

M=af.Heartbeat:Connect(function()
local U=ai.Character and ai.Character:FindFirstChild("HumanoidRootPart")
if not U then N();return end
if not P or not P.Parent or(P:GetAttribute(h)or 0)<=0 then
N();return
end


local V
if Q then
local W,X=pcall(function()return P:GetBoundingBox()end)
V=(W and X and X.Position or P:GetPivot().Position)+S
else
V=T
end

p(U)
local W=V-U.Position
local X=W.Magnitude
if X<=o then
m.VectorVelocity=Vector3.zero
else
m.VectorVelocity=W.Unit*math.min(X*10,n)
end
end)


local U=tick()
repeat
task.wait(0.05)
local V=ai.Character and ai.Character:FindFirstChild("HumanoidRootPart")
if not V or not P.Parent then break end
local W=Q
and((function()
local W,X=pcall(function()return P:GetBoundingBox()end)
return(W and X and X.Position or P:GetPivot().Position)+S
end)())
or T
if(V.Position-W).Magnitude<=o+1 then break end
until tick()-U>8

local V=P:GetAttribute(h)

while ao
and P.Parent
and(P:GetAttribute(h)or 0)>0
and e[P:GetAttribute(g)]==true
do

K(R)
L(P)

local W=tick()
while tick()-W<1 do
task.wait(0.05)
if not P.Parent or(P:GetAttribute(h)or 0)<=0 then break end
if P:GetAttribute(h)~=V then
V=P:GetAttribute(h)
break
end
end

local X=tick()-W
local Y=0.55-X
if Y>0 then task.wait(Y)end
end

N()
end
end)


return{
setEnabled=function(O)
ao=O
if not O then N();x(false)end
end,
setPickaxeEnabled=function(O)
at=O
if O then y()end
end,
isEnabled=function()return ao end,
setHighlight=function(O)
ap=O
if not O then k.Enabled=false end
end,
setRandomTeleport=function(O)aq=O end,
setIdleThreshold=function(O)as=tonumber(O)or 5 end,
setClickCooldown=function(O)ar=tonumber(O)or 0.05 end,
setOreTarget=function(O,P)
if e[O]~=nil then e[O]=P end
end,
getOreValues=function()return f end,
setNoclip=function(O)x(O)end,
isNoclipEnabled=function()return d end,
}
end

return ab end function a.i():typeof(aa())local ab=a.cache.i if not ab then ab={c=aa()}a.cache.i=ab end return ab.c end end do local function aa()
local ab=game:GetService("RunService")
local ac=game:GetService("Players")

local ad=ac.LocalPlayer

getgenv().WalkSpeed_Enabled=false
getgenv().WalkSpeed_Value=16
getgenv().JumpPower_Enabled=false
getgenv().JumpPower_Value=50

local ae=nil
local af=nil
local ah=nil
local ai=false
local aj=false





local function ak()
local al=ad.Character
return al and al:FindFirstChildOfClass("Humanoid")
end

local function al(am)
if am==ah then return end


if ah and ah.Parent then
if ae then
ah.WalkSpeed=ae
end
if af then
ah.JumpPower=af
ah.UseJumpPower=false
end
end

if am then
ae=am.WalkSpeed
af=am.JumpPower
else
ae=nil
af=nil
end

ah=am
end




ab.Heartbeat:Connect(function()
local am=ak()
if not am then return end

al(am)

local an=getgenv().WalkSpeed_Enabled
local ao=getgenv().JumpPower_Enabled


if an then
am.WalkSpeed=getgenv().WalkSpeed_Value
elseif ai and not an then
if ae then
am.WalkSpeed=ae
end
end


if ao then
am.UseJumpPower=true
am.JumpPower=getgenv().JumpPower_Value
elseif aj and not ao then
am.UseJumpPower=false
if af then
am.JumpPower=af
end
end

ai=an
aj=ao
end)




return{
setEnabled=function(am)getgenv().WalkSpeed_Enabled=am end,
setValue=function(am)getgenv().WalkSpeed_Value=am end,
setJumpEnabled=function(am)getgenv().JumpPower_Enabled=am end,
setJumpValue=function(am)getgenv().JumpPower_Value=am end,
}end function a.j():typeof(aa())local ab=a.cache.j if not ab then ab={c=aa()}a.cache.j=ab end return ab.c end end do local function aa()
local ab=game:GetService("RunService")
local ac=game:GetService("Players").LocalPlayer

getgenv().MountSpeedEnabled=false
getgenv().MountJumpEnabled=false
getgenv().MountSpeedValue=16
getgenv().MountJumpValue=50

local ad=nil
local ae=nil
local af=nil
local ah=nil


local ai=false
local aj=false




task.spawn(function()
while true do
local ak=ac.Character
local al=ak and ak:FindFirstChild("HumanoidRootPart")
local am=workspace:FindFirstChild("Islands")

if al and am then
local an=nil
local ao=250

for ap,aq in ipairs(am:GetChildren())do
if aq:FindFirstChild(ac.Name)then
for ar,as in ipairs(aq:GetDescendants())do
if as:IsA("Model")then
local at=as:FindFirstChild("HumanoidRootPart")
local b=as:FindFirstChildOfClass("Humanoid")

if at and b and(
as:FindFirstChildWhichIsA("AlignPosition")or
as:FindFirstChildWhichIsA("AlignOrientation")
)then
local c=(al.Position-at.Position).Magnitude
if c<ao then
ao=c
an=b
end
end
end
end
end
end

if an~=ah then

if ah and ah.Parent then
if ae then ah.WalkSpeed=ae end
if af then
ah.UseJumpPower=true
ah.JumpPower=af
end
end

if an then
ae=an.WalkSpeed
af=an.JumpPower
else
ae=nil
af=nil
end

ah=an
ad=an
end
end

task.wait(1)
end
end)



ab.Heartbeat:Connect(function()
local ak=ad
if not ak or not ak.Parent then return end

local al=getgenv().MountSpeedEnabled
local am=getgenv().MountJumpEnabled


if al then
ak.WalkSpeed=getgenv().MountSpeedValue
elseif ai and not al then

if ae then
ak.WalkSpeed=ae
end
end


if am then
ak.UseJumpPower=true
ak.JumpPower=getgenv().MountJumpValue
elseif aj and not am then

if af then
ak.UseJumpPower=true
ak.JumpPower=af
end
end

ai=al
aj=am
end)

return{
setEnabled=function(ak)getgenv().MountSpeedEnabled=ak end,
setValue=function(ak)getgenv().MountSpeedValue=ak end,
setJumpEnabled=function(ak)getgenv().MountJumpEnabled=ak end,
setJumpValue=function(ak)getgenv().MountJumpValue=ak end,
}end function a.k():typeof(aa())local ab=a.cache.k if not ab then ab={c=aa()}a.cache.k=ab end return ab.c end end do local function aa()

local function ab()

local ac=false
local ad=42
local ae=6
local af=20
local ah=5
local ai=0.6
local aj=1.5
local ak=false



local al={
{cf=CFrame.new(3618.303,17.291,-6518.400,0.540,0.021,-0.841,-0.000,1.000,0.025,0.842,-0.014,0.540)},
{cf=CFrame.new(3636.441,24.702,-6530.036,0.540,-0.138,-0.830,-0.000,0.987,-0.164,0.842,0.088,0.533)},
{cf=CFrame.new(3672.740,23.105,-6553.326,0.540,0.067,-0.839,0.000,0.997,0.080,0.842,-0.043,0.538)},
{cf=CFrame.new(3730.503,23.139,-6624.939,0.810,0.016,-0.587,-0.003,1.000,0.024,0.587,-0.018,0.809)},
{cf=CFrame.new(3765.630,22.995,-7006.550,0.997,0.001,-0.083,0.000,1.000,0.016,0.083,-0.016,0.996)},
{cf=CFrame.new(3683.595,23.215,-7098.825,0.754,-0.012,0.657,-0.000,1.000,0.018,-0.657,-0.014,0.754)},
{cf=CFrame.new(3666.812,23.186,-7142.859,0.938,-0.007,0.347,0.000,1.000,0.021,-0.347,-0.020,0.938)},
}
local am=60
local an=4
local ao=30

local ap=game:GetService("RunService")
local aq=game:GetService("Players")
local ar=aq.LocalPlayer

local as,at,b,c,d,e

local function f()
if at then return true end

local g=game:GetService("ReplicatedStorage")
local h,i=pcall(require,g.References)
if not h then warn("nigger lol:",i);return false end

as=i
at=as.Utilities.Network
b=as.Utilities.Time

local j=ar.PlayerScripts:FindFirstChild("RidingHandler",true)
if not j then warn("nigger lol");return false end
c=require(j)

local k=ar.PlayerScripts:FindFirstChild("CheckpointActivityHandler",true)
if not k then warn("nigger lol");return false end
d=require(k)

local l,m=pcall(function()
return workspace.Islands["Training Island"]["Cross Country"].CheckpointActivity
end)
if not l then warn("nigger lol:",m);return false end
e=m

return true
end


local function g()
local h=workspace:FindFirstChild("Islands")
local i=h and h:FindFirstChild("Training Island")
local j=i and i:FindFirstChild("Trees")
if j then
j:Destroy()
elseif ak then
warn("nigger lol")
end
end


local function h(i)
local j=Instance.new("Attachment")
j.Parent=i
local k=Instance.new("LinearVelocity")
k.Attachment0=j
k.MaxForce=1e6
k.RelativeTo=Enum.ActuatorRelativeTo.World
k.VelocityConstraintMode=Enum.VelocityConstraintMode.Vector
k.VectorVelocity=Vector3.zero
k.Parent=i
return k,j
end






local i=nil
local j=nil
local k=nil

local function l(m)
if k then return end

i=Instance.new("Attachment")
i.Parent=m


j=Instance.new("Attachment")
j.WorldCFrame=CFrame.new(m.Position)
j.Parent=workspace.Terrain

k=Instance.new("AlignOrientation")
k.Attachment0=i
k.Attachment1=j
k.MaxTorque=1e6
k.MaxAngularVelocity=40
k.Responsiveness=50
k.RigidityEnabled=false

k.PrimaryAxisOnly=false
k.ReactionTorqueEnabled=false
k.Parent=m



end

local function m()
if k then k:Destroy();k=nil end
if i then i:Destroy();i=nil end
if j then j:Destroy();j=nil end
end


local function n()
return c and c.GetCurrentMount and c.GetCurrentMount()
end

local function o(p)
return p and p.instance and p.instance:FindFirstChild("HumanoidRootPart")
end




local p=nil

local function q(r)
local s=r and r.instance and
r.instance:FindFirstChildOfClass("Humanoid")
if not s then return end
p=s
s:ChangeState(Enum.HumanoidStateType.Physics)
end

local function r()
if p then
p:ChangeState(Enum.HumanoidStateType.Running)
p=nil
end
end


local s={}
local t=100

local function u(v)
return math.round(v.X*t)..","..
math.round(v.Y*t)..","..
math.round(v.Z*t)
end

local function v()
s={}
for w,x in e:GetDescendants()do
if x:IsA("Part")and x.Shape==Enum.PartType.Ball then
s[u(x.Position)]=x
end
end
end

local function w(x)
return s[u(x)]
end


local x,y,z,A,B,C
local D=false
local E=0

local function F()
D=false
E+=1
if z then pcall(function()z:Disconnect()end);z=nil end
if A then pcall(function()A:Disconnect()end);A=nil end
if x then
pcall(function()x.VectorVelocity=Vector3.zero;x:Destroy()end)
x=nil
end
if y then pcall(function()y:Destroy()end);y=nil end
r()
m()
s={}
C=nil
end

local function G()
at:FireServer("CheckpointActivity","TriggerInteractable",e)
task.wait(2)
v()
B=0
end






local function H(I)
if typeof(I)=="Vector3"then return I end
if typeof(I)=="CFrame"then return I.Position end
if type(I)=="table"and typeof(I.cf)=="CFrame"then
return I.cf.Position
end
return nil
end
local function I(J)
return typeof(J)=="Vector3"
and J.X==J.X and J.Y==J.Y and J.Z==J.Z
and math.abs(J.X)<math.huge
and math.abs(J.Y)<math.huge
and math.abs(J.Z)<math.huge
end

local function J(K)
pcall(function()K.AssemblyLinearVelocity=Vector3.zero end)
end

local function K(L,M)
local N=1
local O=os.clock()+ao

while D and ac and E==M do
if not L.Parent then
warn("nigger lol")
return false
end
if os.clock()>O then
warn(("nigger lol"):format(N,#al))
J(L)
return false
end

local P=H(al[N])
if not P or not I(P)then
warn(("nigger lol"):format(N))
J(L)
return false
end

local Q=P-L.Position
if Q.Magnitude<=an then
if N==#al then
J(L)
return true
end
N+=1
else
L.AssemblyLinearVelocity=Q.Unit*am
end

ap.Heartbeat:Wait()
end

J(L)
return false
end

local function L()
if D then return end
if not f()then
warn("nigger lol")
return
end

local M=n()
if not M then warn("nigger lol");return end
local N=o(M)
if not N then warn("nigger lol");return end

E+=1
local O=E
C=M
D=true
B=0



q(M)
l(N)

if al then
if not K(N,O)then
if E==O then
warn("nigger lol")
F()
end
return
end
else
warn("nigger lol")
end

if E~=O then return end



x,y=h(N)
G()

A=d.ActivityChanged:Connect(function()
if not D then return end
task.wait(0.3)
if d.currentObject==nil then
if x then x.VectorVelocity=Vector3.zero end
s={}
task.wait(aj)
if D and ac then
local P=n()
if P then
q(P)
local Q=o(P)
if Q then l(Q)end
end
G()
end
end
end)

z=ap.Heartbeat:Connect(function()
if not ac or not D then
if x then x.VectorVelocity=Vector3.zero end
return
end

local P=n()
if not P then if x then x.VectorVelocity=Vector3.zero end;return end
local Q=o(P)
if not Q then if x then x.VectorVelocity=Vector3.zero end;return end


local R=os.clock()
if R-B>=ai then
B=R
P.lastTimeJumped=b.Get()
end


local S=d.currentObject
if not S then
if x then x.VectorVelocity=Vector3.zero end
return
end

local T=S.checkpointStep
local U=S.checkpoints[T]
local V=U and U.checkpoints and U.checkpoints[1]
if not V then
if x then x.VectorVelocity=Vector3.zero end
return
end

local W=V.position
local X=Q.Position
local Y=(W-X).Magnitude


local Z=Y<=af and ae or 0
local _=(Vector3.new(W.X,W.Y+Z,W.Z)-X).Unit
x.VectorVelocity=_*ad


if j then
local au=Vector3.new(_.X,0,_.Z)
local av=au.Magnitude>0.01
and CFrame.new(Q.Position,Q.Position+au)
or CFrame.new(Q.Position)

j.WorldCFrame=CFrame.fromMatrix(
Q.Position,
av.RightVector,
Vector3.new(0,1,0),
-av.LookVector
)
end


if Y<=ah then
local au=w(W)
if au then
firetouchinterest(Q,au,0)
end
end
end)
end


return{
setEnabled=function(au)
ac=au
if au then
g()
if not D then
task.spawn(L)
end
elseif D then
F()
end
end,



setWaypoints=function(au)
if au==nil then
al=nil
return true
end
if type(au)~="table"or#au==0 then
warn("nigger lol")
return false
end
local av={}
for M,N in ipairs(au)do
local O=H(N)
if not O or not I(O)then
warn("nigger lol")
return false
end
av[M]=N
end
al=av
return true
end,

setTravelSpeed=function(au)am=au end,
setArriveDist=function(au)an=au end,
setTravelTimeout=function(au)ao=au end,



setNoclip=function(au)end,

setMoveSpeed=function(au)ad=au end,
setYBias=function(au)ae=au end,
setCloseDist=function(au)af=au end,
setTriggerDist=function(au)ah=au end,
setJumpInterval=function(au)ai=au end,
setRetriggerDelay=function(au)aj=au end,
setDebug=function(au)ak=au end,
stop=F,
}
end

return ab end function a.l():typeof(aa())local ab=a.cache.l if not ab then ab={c=aa()}a.cache.l=ab end return ab.c end end do local function aa()









local function ab()


local ac=false
local ad=0.15
local ae=0.5
local af=3
local ah=0.3
local ai=30
local aj=8
local ak=0.1
local al=120
local am=1.5
local an=false
local ao=false


local ap=game:GetService("RunService")
local aq=game:GetService("Players")
local ar=game:GetService("VirtualUser")
local as=aq.LocalPlayer
local at=workspace.CurrentCamera


local au=false
local av=nil
local b=false
local c=0
local d={}


local e,f,g,h

local function i()
if f then return true end

local j,k=pcall(require,game:GetService("ReplicatedStorage").References)
if not j then warn("[AT] References failed:",k);return false end
e=k
f=e.Utilities

local l=as.PlayerScripts:FindFirstChild("Data",true)
if not l then warn("[AT] Data not found");return false end
local m,n=pcall(require,l)
if not m then warn("[AT] Data require failed:",n);return false end
g=n

local o=as.PlayerScripts:FindFirstChild("CharacterHandler",true)
if not o then warn("[AT] CharacterHandler not found");return false end
local p,q=pcall(require,o)
if not p then warn("[AT] CharacterHandler require failed:",q);return false end
h=q

return true
end


local j={"LowerTorso","UpperTorso","HumanoidRootPart"}

local function k()
for l,m in d do pcall(function()m:Disconnect()end)end
d={}
if not an then return end

local l=as.Character
if not l then return end

for m,n in j do
local o=l:FindFirstChild(n,true)
if o and o:IsA("BasePart")then
o.CanCollide=false
table.insert(d,o:GetPropertyChangedSignal("CanCollide"):Connect(function()
if an and o.CanCollide then
o.CanCollide=false
end
end))
end
end
end

local function l()
for m,n in d do pcall(function()n:Disconnect()end)end
d={}

local m=as.Character
if not m then return end
for n,o in j do
local p=m:FindFirstChild(o,true)
if p and p:IsA("BasePart")then p.CanCollide=true end
end
end


as.CharacterAdded:Connect(function()
task.wait(1.5)
b=false
c=0
if an then k()end
end)


local function m(n)
local o=as.Character
if not o then return end
local p=o:FindFirstChild("HumanoidRootPart")
if not p then return end

local q=o:FindFirstChildOfClass("Humanoid")
if q then q.PlatformStand=true end

local r=Instance.new("Attachment")
r.Parent=p

local s=Instance.new("LinearVelocity")
s.Attachment0=r
s.MaxForce=1e6
s.RelativeTo=Enum.ActuatorRelativeTo.World
s.VelocityConstraintMode=Enum.VelocityConstraintMode.Vector
s.VectorVelocity=Vector3.zero
s.Parent=p

local t=false

local u=ap.Heartbeat:Connect(function()
local u=as.Character and as.Character:FindFirstChild("HumanoidRootPart")
if not u or not s.Parent then t=true;return end

local v=n-u.Position
local w=v.Magnitude

if w<am then
s.VectorVelocity=Vector3.zero
t=true
else
s.VectorVelocity=v.Unit*math.min(w*8,al)
end
end)

local v=tick()+8
while not t and tick()<v do
task.wait(0.05)
end

u:Disconnect()
s:Destroy()
r:Destroy()
if q then q.PlatformStand=false end


if an then k()end
end

local function n(o)
m(o+Vector3.new(0,4,0))
end


local function o()
if b then return end
local p=tick()
if(p-c)<ae then return end

local q,r=pcall(function()
local q=g.GetLocal({"quickEquipment","Tool"})
if not q then return end

local r=g.GetLocal({"temporary","equippedEquipment"})
if tostring(r)==tostring(q)then return end

b=true
c=tick()

for s=1,af do
f.Network:FireServer("QuickEquipment","Use","Tool")
task.wait(ah)
local t=g.GetLocal({"temporary","equippedEquipment"})
if tostring(t)==tostring(q)then break end
end

b=false
end)

if not q then
b=false
warn("[AT] equipShovel error:",r)
end
end

local function p()
pcall(function()
f.Network:FireServer(
"Inventory","Use",
g.GetLocal({"quickEquipment","Tool"}),
"Unequip"
)
end)
task.wait(0.4)
b=false
c=0
o()
task.wait(0.4)
end


local function q()
local r,s=pcall(function()
return f.Network:InvokeServer("BuriedTreasure","GetPoint")
end)
if r and s then return s end
return nil
end



local function r(s)
pcall(function()
local t=at.ViewportSize
local u=Vector2.new(t.X/2,t.Y/2)
for v=1,s do
ar:ClickButton1(u,at.CFrame)
task.wait(ak)
end
end)
end


local function s()
au=true

if an then k()end

av=task.spawn(function()
while au and ac do
task.wait(ad)


o()
task.wait(0.6)


local t=nil
local u=0

while not t and u<10 do
if not au or not ac then break end
t=q()
if not t then
u+=1
p()
task.wait(0.5)
end
end

if not t then
if ao then print("[AT] No treasure point found — retrying")end
task.wait(1)
continue
end

if ao then print("[AT] Treasure at",tostring(t))end


n(t)


if not h.object:InRange(t,ai)then
if ao then print("[AT] Not in range — re-teleporting")end
n(t)
end


p()
p()
task.wait(0.3)


r(aj)
task.wait(1.5)


p()
task.wait(1)
end

au=false
if ao then print("[AT] Loop exited.")end
end)
end

local function t()
au=false
av=nil
l()
end


return{
setEnabled=function(u)
ac=u
if u and not au then
if not i()then
warn("[AT] Cannot start — refs failed")
ac=false
return
end
s()
elseif not u and au then
t()
end
end,

setNoclip=function(u)
an=u
if au then
if u then k()else l()end
end
end,

setDigClicks=function(u)aj=u end,
setDigClickDelay=function(u)ak=u end,
setDigRange=function(u)ai=u end,
setTeleSpeed=function(u)al=u end,
setPollInterval=function(u)ad=u end,
setEquipCooldown=function(u)ae=u end,
setDebug=function(u)ao=u end,
stop=t,
}
end

return ab end function a.m():typeof(aa())local ab=a.cache.m if not ab then ab={c=aa()}a.cache.m=ab end return ab.c end end do local function aa()









local function ab()


local ac=false
local ad=42
local ae=6
local af=20
local ah=4
local ai=0.6
local aj=1.5
local ak=false
local al=false


local am=game:GetService("RunService")
local an=game:GetService("Players")
local ao=an.LocalPlayer


local ap,aq,ar,as
local at

local function au()
if ap then return true end

local av=game:GetService("ReplicatedStorage")
local b,c=pcall(require,av.References)
if not b then warn("[SS] References failed:",c);return false end

ap=c.Utilities.Network
aq=c.Utilities.Time

local d=ao.PlayerScripts:FindFirstChild("RidingHandler",true)
if not d then warn("[SS] RidingHandler not found");return false end
ar=require(d)

local e=ao.PlayerScripts:FindFirstChild("CheckpointActivityHandler",true)
if not e then warn("[SS] CheckpointActivityHandler not found");return false end
as=require(e)


local f,g=pcall(function()
return workspace.Islands["Training Island"]["Outdoor Arena"]
.DynamicArena._LAYOUT.CheckpointActivity
end)
if not f or not g then
warn("[SS] CheckpointActivity instance not found:",g)
return false
end
at=g

return true
end


local av={"Collision","BallCollision","HumanoidRootPart"}
local b={"LowerTorso","UpperTorso"}
local c={}

local function d(e)
for f,g in c do pcall(function()g:Disconnect()end)end
c={}
if not ak or not e then return end

for f,g in av do
local h=e.instance:FindFirstChild(g,true)
if h and h:IsA("BasePart")then
h.CanCollide=false
table.insert(c,h:GetPropertyChangedSignal("CanCollide"):Connect(function()
if ak and h.CanCollide then h.CanCollide=false end
end))
end
end

local f=ao.Character
if f then
for g,h in b do
local i=f:FindFirstChild(h,true)
if i and i:IsA("BasePart")then
i.CanCollide=false
table.insert(c,i:GetPropertyChangedSignal("CanCollide"):Connect(function()
if ak and i.CanCollide then i.CanCollide=false end
end))
end
end
end
end

local function e(f)
for g,h in c do pcall(function()h:Disconnect()end)end
c={}
if not f then return end
for g,h in av do
local i=f.instance:FindFirstChild(h,true)
if i and i:IsA("BasePart")then i.CanCollide=true end
end
local g=ao.Character
if g then
for h,i in b do
local j=g:FindFirstChild(i,true)
if j and j:IsA("BasePart")then j.CanCollide=true end
end
end
end


local function f(g)
local h=Instance.new("Attachment")
h.Parent=g
local i=Instance.new("LinearVelocity")
i.Attachment0=h
i.MaxForce=1e6
i.RelativeTo=Enum.ActuatorRelativeTo.World
i.VelocityConstraintMode=Enum.VelocityConstraintMode.Vector
i.VectorVelocity=Vector3.zero
i.Parent=g
return i,h
end


local function g()
return ar and ar.GetCurrentMount and ar.GetCurrentMount()
end

local function h(i)
return i and i.instance and i.instance:FindFirstChild("HumanoidRootPart")
end






local function i()
local j=as and as.currentObject
if not j then return nil end


local k=j.actualCheckpointStep or j.checkpointStep
if not k then return nil end


local l={}
for m,n in ipairs(j.checkpoints or{})do
for o,p in ipairs(n.checkpoints or{})do
if p.position then
table.insert(l,{
position=p.position,
size=p.size or 7.5,
})
end
end
end

if#l==0 then return nil end
return l,k
end



local function j()
local k=as and as.currentObject
if not k then return nil end

local l,m=i()
if not l then return nil end

local n=((m-1)%#l)+1
return l[n],n,#l
end


local k,l,m,n,o,p
local q=false

local function r()
q=false
if m then pcall(function()m:Disconnect()end);m=nil end
if n then pcall(function()n:Disconnect()end);n=nil end
if k then
pcall(function()k.VectorVelocity=Vector3.zero;k:Destroy()end)
k=nil
end
if l then pcall(function()l:Destroy()end);l=nil end
e(p)
p=nil
end

local function s()
ap:FireServer("CheckpointActivity","TriggerInteractable",at)
task.wait(2)
o=0
end

local function t()
if q then return end
if not au()then
warn("[SS] Cannot start — refs failed")
return
end

local u=g()
if not u then warn("[SS] Mount up before enabling");return end
local v=h(u)
if not v then warn("[SS] No HumanoidRootPart on mount");return end

p=u
q=true
o=0
k,l=f(v)

d(u)


if not as.currentObject then
s()
end


n=as.ActivityChanged:Connect(function()
if not q then return end
task.wait(0.3)
if as.currentObject==nil then
if k then k.VectorVelocity=Vector3.zero end
task.wait(aj)
if q and ac then
local w=g()
if w then d(w)end
s()
end
end
end)


m=am.Heartbeat:Connect(function()
if not ac or not q then
if k then k.VectorVelocity=Vector3.zero end
return
end

local w=g()
if not w then
if k then k.VectorVelocity=Vector3.zero end
return
end
local x=h(w)
if not x then
if k then k.VectorVelocity=Vector3.zero end
return
end


local y=os.clock()
if y-o>=ai then
o=y
w.lastTimeJumped=aq.Get()
end


if not as.currentObject then
if k then k.VectorVelocity=Vector3.zero end
return
end

local z,A,B=j()
if not z then
if k then k.VectorVelocity=Vector3.zero end
return
end

local C=x.Position
local D=z.position
local E=(D-C).Magnitude
local F=E<=af and ae or 0
local G=(Vector3.new(D.X,D.Y+F,D.Z)-C).Unit

k.VectorVelocity=G*ad

if al then
print(string.format("[SS] cp %d/%d | dist=%.1f | target=%s",A,B,E,tostring(D)))
end
end)
end


return{
setEnabled=function(u)
ac=u
if u and not q then
t()
elseif not u and q then
r()
end
end,

setNoclip=function(u)
ak=u
if q then
local v=g()
if u then d(v)else e(v)end
end
end,

setMoveSpeed=function(u)ad=u end,
setYBias=function(u)ae=u end,
setCloseDist=function(u)af=u end,
setTriggerDist=function(u)ah=u end,
setJumpInterval=function(u)ai=u end,
setRetriggerDelay=function(u)aj=u end,
setDebug=function(u)al=u end,
stop=r,
}
end

return ab end function a.n():typeof(aa())local ab=a.cache.n if not ab then ab={c=aa()}a.cache.n=ab end return ab.c end end end





loadstring([[
    function LPH_NO_VIRTUALIZE(f) return f end;
]])();


local aa=os.clock()

task.wait(4)

task.spawn(function()
local ab=game:GetService("Players")

local ac=ab.LocalPlayer
local ad=ac.PlayerGui

local ae=ad:WaitForChild("Loading",10)
if not ae then return end

local af=ae:WaitForChild("Main",10)
if not af then return end

local ah=af:WaitForChild("Bottom",10)
if not ah then return end

local ai=ah:WaitForChild("Play",10)
if not ai then return end

repeat task.wait(0.1)until ai.Visible==true
firesignal(ai.Activated)
end)

local ab=getgenv()
if ab.__ButtonReactionAuto then
ab.__ButtonReactionAuto.stop()
end

local ac=0.06
local ad=20

local ae=game:GetService("Players")
local af=ae.LocalPlayer
local ah=af:WaitForChild("PlayerGui"):WaitForChild("Prompts"):WaitForChild("ButtonReactionGame")
local ai=ah:WaitForChild("Buttons")

local aj=true
local ak=false
local al={}

local function am()
for an,ao in ipairs(ai:GetChildren())do
if ao.Name=="ButtonFrame"then
local ap=ao:FindFirstChild("DisabledFrame")
if ap and not ap.Visible then
return ao
end
end
end
return nil
end

local function an()
if ak then return end
ak=true
local ao=os.clock()+ad
while aj and ah.Visible and os.clock()<ao do
local ap=am()
if ap then
firesignal(ap.Activated)
task.wait(ac)
else
task.wait(0.05)
end
end
ak=false
end

al[#al+1]=ah:GetPropertyChangedSignal("Visible"):Connect(function()
if ah.Visible then
task.defer(an)
end
end)

if ah.Visible then
task.defer(an)
end

ab.__ButtonReactionAuto={
stop=function()
aj=false
for ao,ap in ipairs(al)do ap:Disconnect()end
table.clear(al)
ab.__ButtonReactionAuto=nil
end,
}

local ao=a.a()
local ap=a.b()
local aq=a.c()
local ar=a.d()
local as=a.e()
local at=a.f()
local au=a.h()
local av=a.i()
local b=av(m_References,IslandTeleports)
local c=a.j()
local d=a.k()
local e=a.g()
local f=a.l()
local g=f()
local h=a.m()
local i=h()
local j=a.n()
local k=j()

local l=getgenv().Options
local m=getgenv().Toggles

ao.ShowToggleFrameInKeybinds=true
ao.ShowCustomCursor=true
ao.NotifySide="Left"

local n=ao:CreateWindow({









Title="yukino",
Center=true,
AutoShow=false,
Resizable=true,
ShowCustomCursor=true,
UnlockMouseWhileOpen=true,
NotifySide="Left",
TabPadding=8,
Size=UDim2.new(0,556,0,480),
MenuFadeTime=0.2
})

local o=game:GetService("Players").LocalPlayer
local p=game:GetService("VirtualUser")

o.Idled:Connect(function()
p:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
task.wait(1)
p:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
end)







local q={

HomePageLowkey=n:AddTab("Home"),
Main=n:AddTab("Automation"),

Misc=n:AddTab("Misc"),
["UI Settings"]=n:AddTab("UI Settings"),
}


local r=q.HomePageLowkey:AddLeftGroupbox("Dev Notes")

r:AddLabel('[+] Added Kouko Kaga')
r:AddLabel('[+] Added Yukino Yukinoshita')
r:AddLabel('[+] Fixed detections')

local s=q.HomePageLowkey:AddRightGroupbox("Session Information")

local t=tick()
local u=s:AddLabel('Time Played: 0s')

task.spawn(function()
while true do
task.wait(1)

local v=math.floor(tick()-t)

local w=math.floor(v/3600)
local x=math.floor((v%3600)/60)
local y=v%60

u:SetText(string.format(
"Time Played: %02dh %02dm %02ds",
w,x,y
))
end
end)

local v=s:AddLabel('Coins Earned: 0')

task.spawn(function()
while true do
task.wait(2)
local w=au.getStats()
v:SetText(string.format("Coins Earned: %d",w.coins))
end
end)

local w=s:AddLabel('Horses Captured: 0')

task.spawn(function()
while true do
task.wait(2)
local x=au.getStats()
w:SetText(string.format("Horses Captured: %d",x.captures))
end
end)

local x=q.Main:AddLeftTabbox()

local y=x:AddTab("Horses")
local z=x:AddTab("Sell")
local A=x:AddTab("Lassos")

y:AddToggle('Autofarm_Enable',{
Text='Enable',
Default=false,
Tooltip='Enables Autofarm',

Callback=function(B)
ar.setEnabled(B)
end
})

y:AddToggle("AutoLasso",{
Text="Lasso",
Default=false,
Tooltip="Pulls out lasso",
Callback=function(B)
as.setEnabled(B)
end,
})

y:AddToggle('AutoCapture',{
Text='Capture',
Default=false,
Tooltip='Captures the horse',

Callback=function(B)
at.setEnabled(B)
end
})












y:AddSlider('CaptureRate',{
Text='Capture Rate',
Default=1,
Min=1,
Max=5,
Rounding=2,
Compact=true,
HideMax=true,

Callback=function(B)
at.setDuration(B)
end
})















y:AddToggle('autotravel',{
Text='Travel',
Default=false,
Tooltip='Enables autotravel',

Callback=function(B)
ar.setAutotravel(B)
end
})

local B={
["Stable Island"]=true,
["Private"]=true,
["Tutorial Island"]=true,
}

local function C()
local D={}
local E=workspace:FindFirstChild("Islands")
if E then
for F,G in ipairs(E:GetChildren())do
if not B[G.Name]then
table.insert(D,G.Name)
end
end
end
table.sort(D)
return D
end

local D=C()

y:AddDropdown("IslandSelection",{
Text="Select Islands",
Values=D,
Default={},
Multi=true,
Tooltip="Select which islands to farm",

Callback=function(E)
for F,G in ipairs(D)do
ar.setIsland(G,false)
end
for F,G in pairs(E)do
if G then
ar.setIsland(F,true)
end
end
end,

Disabled=false,
Visible=true,
})

z:AddToggle('Autosell',{
Text='Auto Sell',
Default=false,
Tooltip='Automatically sells horses',

Callback=function(E)
au.setEnabled(E)
end
})

local E={

["Halloween 2026"]="halloween",
["Autumn 2026"]="autumn2026",
["Mismatched Hair Colour"]="mismatchHairColour",
["Naturally Dyed Hair"]="naturallyDyedHairColour",
["Island Unique Hair Colour"]="islandUniqueHairColour",
["Special Hair"]="specialHair",



["Special Island Unique Coat"]="specialIslandUniqueCoat",
["Special Coat"]="specialCoat",
["Hybrid Unique Coat"]="hybridUniqueCoat",
["Breeding Unique"]="breedingUnique",
["Co-Breeding Unique"]="cobreedingUnique",
["Legacy Coat"]="legacyCoat",
["Collection Log Reward"]="collectionLogReward",
["Volcanic Minerals Unique"]="volcanicMineralsUnique",
["Training Receipts Unique"]="trainingReceiptsUnique",
["Golden Apple Basket"]="goldenAppleBasket",

["Horned"]="horned",
["Island Unique Horn"]="islandUniqueHorn",

["Event"]="event",












































["Autumn Hair"]="autumn",







["Training Receipts Hair"]="trainingReceiptsUnique",


}


local F={}
for G,H in pairs(E)do
F[H]=G
end


local G={}
for H,I in pairs(E)do
table.insert(G,H)
end
table.sort(G)

z:AddDropdown("FilterTypeDropdown",{
Text="Filter",
Values=G,
Default=0,
Multi=true,
Tooltip="Select which horse types to lock instead of sell",

Callback=function(H)

for I,J in pairs(E)do
au.setLockOption(J,false)
end


for I,J in pairs(H)do
if J then
local K=E[I]
if K then
au.setLockOption(K,true)
end
end
end
end,

Disabled=false,
Visible=true,
})

print("If you're reading this, you're a nigger on wallahi..")

z:AddButton("Pickup Horse",function()
au.pickupFollower()
end)

z:AddDivider()

z:AddToggle("WebhookEnabled",{
Text="Use Webhook",
Default=false,
Tooltip="sends a message thru webhook each time a horse is locked",
Callback=function(H)
au.setWebhookEnabled(H)
end,
})


z:AddInput("WebhookURL",{
Text="Webhook URL",
Default="",
Numeric=false,
Finished=false,
Tooltip="discord webhook input",
Placeholder="https://discord.com/api/webhooks/...",
Callback=function(H)
au.setWebhook(H)
end,
})

z:AddButton("Test Webhook",function()
au.testWebhook()
end)

local H=as.getCraftableLassos()
local I={}
local J={}

for K,L in ipairs(H)do
local M=L.name.." (str "..L.strength..")"
table.insert(I,M)
J[M]=L.id
end

A:AddToggle("AutoCraftLasso",{
Text="Auto Craft",
Default=false,
Tooltip="makes lassos when ur ur running low",
Callback=function(K)
as.setCraftEnabled(K)
end,
})

A:AddDropdown("LassoToCraft",{
Text="Lasso Type",
Values=I,
Default=1,
Multi=false,
Tooltip="which lasso to restock",
Callback=function(K)
local L=J[K]
if L then as.setSelectedLasso(L)end
end,
Disabled=false,
Visible=true,
})

A:AddSlider("LassoRestockThreshold",{
Text="Restock Threshold",
Default=50,
Min=1,
Max=250,
Rounding=0,
Compact=true,
HideMax=true,
Tooltip="threshold til buying more lassos",
Callback=function(K)
as.setRestockThreshold(K)
end,
})

A:AddSlider("LassoRestockAmount",{
Text="Restock Amount",
Default=100,
Min=1,
Max=250,
Rounding=0,
Compact=true,
HideMax=true,
Tooltip="how many lassos u want",
Callback=function(K)
as.setRestockAmount(K)
end,
})

A:AddButton("Restock Now",function()
as.triggerRestock()
end)
























































































































































































local K=q.Main:AddLeftTabbox()

local L=K:AddTab("Train")

L:AddToggle("AutoTrainEnabled",{
Text="Cross Country",
Default=false,
Tooltip="Automatically completes cross country",
Callback=function(M)
g.setEnabled(M)
g.setNoclip(M)
end,
})












local M=K:AddTab("Settings")

M:AddSlider("TrainSpeed",{
Text="Speed",
Default=42,
Min=20,
Max=80,
Rounding=0,
Compact=true,
HideMax=true,
Tooltip="training speed",
Callback=function(N)
g.setMoveSpeed(N)
end,
})

























local N=q.Misc:AddLeftTabbox()

local O=N:AddTab("Player")
local P=N:AddTab("Horse")

O:AddToggle("WalkspeedEnabled",{
Text="Walkspeed",
Default=false,
Tooltip="Enhances characters speed",
Callback=function(Q)
c.setEnabled(Q)
end,
})

O:AddSlider("WalkspeedValue",{
Text="Walkspeed Value",
Default=16,
Min=16,
Max=100,
Rounding=0,
Compact=true,
HideMax=true,
Tooltip="walkspeed value",
Callback=function(Q)
c.setValue(Q)
end,
})

O:AddToggle("JumpPowerEnabled",{
Text="JumpPower",
Default=false,
Tooltip="Enhances JumpPower",
Callback=function(Q)
c.setJumpEnabled(Q)
end,
})

O:AddSlider("JumpPowerValue",{
Text="JumpPower Value",
Default=50,
Min=0,
Max=1000,
Rounding=0,
Compact=true,
HideMax=true,
Tooltip="jumppower value",
Callback=function(Q)
c.setJumpValue(Q)
end,
})

P:AddToggle("HWalkspeedEnabled",{
Text="Walkspeed",
Default=false,
Tooltip="Enhances horses speed",
Callback=function(Q)
d.setEnabled(Q)
end,
})

P:AddSlider("HWalkspeedValue",{
Text="Walkspeed Value",
Default=16,
Min=16,
Max=100,
Rounding=0,
Compact=true,
HideMax=true,
Tooltip="walkspeed value",
Callback=function(Q)
d.setValue(Q)
end,
})

P:AddToggle("HJumpPowerEnabled",{
Text="JumpPower",
Default=false,
Tooltip="Enhances horses JumpPower",
Callback=function(Q)
d.setJumpEnabled(Q)
end,
})

P:AddSlider("HJumpPowerValue",{
Text="JumpPower Value",
Default=50,
Min=0,
Max=1000,
Rounding=0,
Compact=true,
HideMax=true,
Tooltip="jumppower value",
Callback=function(Q)
d.setJumpValue(Q)
end,
})

local Q=q.Misc:AddRightGroupbox("Performance")

local R=Instance.new("ScreenGui")
R.Name="BackgroundCover"
R.DisplayOrder=-1
R.IgnoreGuiInset=true
R.Parent=game:GetService("CoreGui")

local S=Instance.new("Frame",R)
S.Size=UDim2.new(1,0,1,0)
S.BackgroundColor3=Color3.fromRGB(0,0,0)
S.ZIndex=1
S.BorderSizePixel=0
S.Visible=false

local T=Instance.new("TextLabel",S)
T.Size=UDim2.new(1,0,1,0)
T.Position=UDim2.new(0,0,0,0)
T.BackgroundTransparency=1
T.TextColor3=Color3.fromRGB(255,255,255)
T.Font=Enum.Font.SourceSansBold
T.TextSize=18
T.ZIndex=2
T.TextXAlignment=Enum.TextXAlignment.Center
T.TextYAlignment=Enum.TextYAlignment.Center
T.TextWrapped=true
T.Text=""


local U={
mismatchHairColour="Mismatch Hair",
halloween="Halloween 2026",
autumn2026="Autumn 2026",
naturallyDyedHairColour="Nat. Dyed",
islandUniqueCoat="IS Coat",
islandUniqueHorn="IS Horn",
islandUniqueHairColour="IUH",
specialIslandUniqueCoat="Special IS Coat",
specialCoat="Special Coat",
specialHair="Special Hair",
horned="Horned",
rareCoat="Rare Coat",
}


local V={
"horned",
"mismatchHairColour",
"naturallyDyedHairColour",
"islandUniqueCoat",
"islandUniqueHorn",
"islandUniqueHairColour",
"specialIslandUniqueCoat",
"specialCoat",
"specialHair",
"rareCoat",
"autumn2026",
"halloween",
}


local W={}
for X,Y in ipairs(V)do
W[Y]=true
end

local X={}
for Y,Z in ipairs(V)do
table.insert(X,U[Z])
end

local Y={}
for Z,_ in pairs(U)do
Y[_]=Z
end

task.spawn(function()
while true do
task.wait(1)

if not S.Visible then continue end
if not au then continue end

local Z,_=pcall(function()return au.getStats()end)
if not Z or not _ then continue end

local aw={}
table.insert(aw,string.format("Sold: %d   Locked: %d   Coins: %d",
_.sold,_.locked,_.coins))
table.insert(aw,"")

for ax,ay in ipairs(V)do
if W[ay]then
local az=_.lockedByReason and _.lockedByReason[ay]or 0
table.insert(aw,string.format("%s: %d",U[ay],az))
end
end

T.Text=table.concat(aw,"\n")
end
end)
local aw={}

Q:AddToggle('MuteAmbientMusic',{
Text='Ambient Music',
Default=false,
Tooltip='Turns on or off ambient music or sounds',
Callback=function(ax)
local ay=game:GetService("SoundService")
local az=ay:GetDescendants()

for Z,_ in ipairs(az)do
if _:IsA("Sound")then
if ax then

_.Playing=false
else

_.Playing=true
end
end
end
end
})

Q:AddToggle('NoGraphics',{
Text='No Graphics',
Default=false,
Tooltip='Disables 3D rendering with a black background',
Callback=function(ax)
do
game:GetService("RunService"):Set3dRenderingEnabled(not ax)
S.Visible=ax
end
end
})

Q:AddDropdown("OverlayStatsDisplay",{
Text="Overlay Stats",
Values=X,
Default=X,
Multi=true,
Tooltip="Choose which lock types to show on the black screen overlay",

Callback=function(ax)

for ay in pairs(W)do
W[ay]=false
end

for ay,az in pairs(ax)do
if az then
local Z=Y[ay]
if Z then W[Z]=true end
end
end
end,

Disabled=false,
Visible=true,
})

local ax=false
local ay=60

Q:AddToggle('SetFPS',{
Text='FPS Cap',
Default=false,
Tooltip='Caps the game FPS at the slider value',
Callback=function(az)
do
ax=az
if ax then
setfpscap(ay)
else
setfpscap(0)
end
end
end
})

Q:AddSlider('FPSCap',{
Text='FPS Cap Value',
Default=60,
Min=1,
Max=240,
Rounding=1,
Compact=false,
Callback=function(az)
do
ay=az
if ax then
setfpscap(az)
end
end
end
})

local az=q.Misc:AddLeftGroupbox("Redeem")

az:AddButton("Redeem Codes",function()
task.spawn(function()
local Z=game:GetService("ReplicatedStorage")
local _=require(Z:WaitForChild("References"))
local aA=_.Flags
local aB=require(_.PlayerScripts.Priority:WaitForChild("Data"))
local aC=_.Utilities.Network

local aD=aA.flags and aA.flags.codes or{}
local aE,aF=0,0

for aG,aH in pairs(aD)do
if aB.GetLocal({"codesRedeemed",aG})==true then
aF+=1
else
aC:FireServer("Codes","Submit",aG)


aE+=1
task.wait(1.5)
end
end


end)
end)

local function aA(aB,aC,aD)
task.spawn(function()
local aE=game:GetService("ReplicatedStorage")
local aF=require(aE:WaitForChild("References"))
local aG=aF.Utilities.Network


for aH=1,aD do
local Z,_=pcall(function()
return aG:InvokeServer("TradeIn","Trade",aB)
end)
if Z and _ then

else

end
if aH<aD then task.wait(0.8)end
end

end)
end

az:AddButton("Golden Apples (20)",function()
aA("goldenAppleBasket","Golden Apples",1)
end)

az:AddButton("Volcanic Minerals (5)",function()
aA("volcanicMinerals","Volcanic Minerals",1)
end)

az:AddButton("Training Receipts (100)",function()
aA("trainingReceipts","Training Receipts",1)
end)



































































































local aB=q.Misc:AddLeftGroupbox("Inherited")

aB:AddToggle("ServerHopEnabled",{
Text="Server Hop",
Default=false,
Tooltip="After all islands are exhausted, hop via Training Island to the selected island",
Callback=function(aC)
ar.setServerHop(aC)
end,
})

aB:AddDropdown("IslandToGoBackTo",{
Text="Return Island",
Values={
"LowTier",
"MidTier",
"HighTier",
},
Default=1,
Multi=false,
Tooltip="Select an island to return to after server hop",
Callback=function(aC)
ar.setIslandChoice(aC)
end,
Disabled=false,
Visible=true,
})

local aC=q.Misc:AddRightGroupbox("Teleport")




local aD=game:GetService("ReplicatedStorage")
local aE=require(aD:WaitForChild("References"))
local aF=require(aE.PlayerScripts:WaitForChild("Secondary"):WaitForChild("TravelHandler"))

local aG={

"Mainland",
"Blizzard Island",
"Forest Island",
"Royal Island",
"Desert Island",
"Glacier Island",
"Mountain Island",
"Jungle Island",
"Lunar Islands",
"Volcano Island",
"Henry Homestead",

"Training Island",
"Rescue Island",
}

local aH={
["Mainland"]=8,
["Blizzard Island"]=1,
["Forest Island"]=1,
["Royal Island"]=1,
["Desert Island"]=1,
["Glacier Island"]=1,
["Mountain Island"]=1,
["Jungle Island"]=1,
["Lunar Islands"]=1,
["Volcano Island"]=1,
["Henry Homestead"]=1,
["Training Island"]=1,
["Rescue Island"]=1,
["Stable Island"]=1,
["Competition Hub"]=1,
["Breeding Hub"]=1,
["Trading Hub"]=1,
["RP Island"]=1,
["Wild Island"]=1,
}

local function Z(_)
if not _ then return end
local aI=aH[_]or 1
pcall(function()
aF.Travel(_,aI)
end)
end

aC:AddDropdown("IslandTravel",{
Text="Travel to Island",
Values=aG,
Default=1,
Multi=false,
Tooltip="Select an island to travel to",
Callback=function(aI)
selected_island=aI
end,
Disabled=false,
Visible=true,
})

aC:AddButton("Travel",function()
Z(selected_island)
end)

ao:SetWatermarkVisibility(true)

local aI=tick()
local _=0;
local aJ=60;
local aK=(function()return math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue())end)
local aL=pcall(function()return aK()end)

local aM=game:GetService("RunService").RenderStepped:Connect(function()
_+=1;

if(tick()-aI)>=1 then
aJ=_;
aI=tick();
_=0;
end;

if aL then
ao:SetWatermark(("yukino - [buyer build] / %d fps / %d ms"):format(
math.floor(aJ),
aK()
));
else
ao:SetWatermark(("yukino - [buyer build] / %d fps"):format(
math.floor(aJ)
));
end
end);

ao:OnUnload(function()
aM:Disconnect()
ao.Unloaded=true
end)



local aN=q["UI Settings"]:AddLeftGroupbox("Menu")




aN:AddLabel("Menu bind"):AddKeyPicker("MenuKeybind",{Default="RightShift",NoUI=true,Text="Menu keybind"})
aN:AddButton("Unload",function()ao:Unload()end)
aN:AddButton("Switch UI",function()
ao:Unload()
task.wait(2)
loadstring(game:HttpGet("https://raw.githubusercontent.com/bananasxyz/satanas/refs/heads/main/olduimandem.lua"))()
end)

ao.ToggleKeybind=l.MenuKeybind






ap:SetLibrary(ao)
aq:SetLibrary(ao)



aq:IgnoreThemeSettings()



aq:SetIgnoreIndexes({"MenuKeybind"})




ap:SetFolder("coconut")
aq:SetFolder("coconut/whi")






aq:BuildConfigSection(q["UI Settings"])



ap:ApplyToTab(q["UI Settings"])




aq:LoadAutoloadConfig()

ao:Notify("Loaded in "..tostring(string.format("%."..tostring(3).."f",os.clock()-aa)).." seconds",5)
