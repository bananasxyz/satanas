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
local ae=game:GetService("PathfindingService")

local af=ab.LocalPlayer

local ah=require(ad:WaitForChild("References"))
local ai=require(ah.PlayerScripts:WaitForChild("Secondary"):WaitForChild("TravelHandler"))




local aj=400
local ak=3
local al=45
local am=120
local an=0.5
local ao=0.5

local ap=40
local aq=2
local ar=30
local as=40
local at=2
local b=false
local c=1

local d=80
local e=4
local f=3
local g=1.5
local h=2.5
local i=2
local j=60
local k=25
local l=30
local m={AgentRadius=2,AgentHeight=5,AgentCanJump=true,AgentCanClimb=true}

local n=false
local o=false
local p=false

local q={state="off",island="-",point=0,target="-",finished=0,skipped=0,fallbacks=0,lastReason="-"}









local r={
["Blizzard Island"]={
{cf=CFrame.new(-330.382,15.404,-3268.098,-0.494,0.000,-0.869,0.000,1.000,0.000,0.869,0.000,-0.494),wait=3},
{cf=CFrame.new(-83.439,15.404,-3277.146,0.036,0.000,-0.999,-0.000,1.000,0.000,0.999,-0.000,0.036),wait=3},
{cf=CFrame.new(50.017,15.404,-3253.353,-0.188,-0.000,-0.982,-0.000,1.000,-0.000,0.982,-0.000,-0.188),wait=3,scan=true},
{cf=CFrame.new(144.193,14.537,-3303.655,0.553,-0.000,-0.833,-0.000,1.000,-0.000,0.833,0.000,0.553),wait=3,scan=true},
{cf=CFrame.new(101.534,20.467,-3416.641,0.858,-0.000,0.514,0.000,1.000,0.000,-0.514,-0.000,0.858),wait=3},
{cf=CFrame.new(94.249,17.575,-3475.872,1.000,0.000,-0.028,-0.000,1.000,0.000,0.028,-0.000,1.000),wait=3,scan=true},
{cf=CFrame.new(115.967,15.522,-3561.006,0.975,0.000,-0.222,-0.000,1.000,0.000,0.222,-0.000,0.975),wait=3},
{cf=CFrame.new(105.483,15.396,-3658.433,0.994,-0.000,0.107,-0.000,1.000,0.000,-0.107,-0.000,0.994),wait=3,scan=true},
{cf=CFrame.new(115.570,23.001,-3681.906,0.753,0.000,-0.658,0.000,1.000,0.000,0.658,-0.000,0.753),wait=3},
{cf=CFrame.new(151.736,22.250,-3723.035,0.751,-0.000,-0.660,-0.000,1.000,-0.000,0.660,0.000,0.751),wait=3,scan=true},
{cf=CFrame.new(210.945,22.124,-3693.560,-0.537,-0.000,-0.843,-0.000,1.000,-0.000,0.843,-0.000,-0.537),wait=3},
{cf=CFrame.new(239.892,26.372,-3675.118,-0.537,0.000,-0.843,0.000,1.000,0.000,0.843,0.000,-0.537),wait=3},
{cf=CFrame.new(263.882,15.264,-3656.294,-0.632,-0.000,-0.775,-0.000,1.000,-0.000,0.775,-0.000,-0.632),wait=3,scan=true},
{cf=CFrame.new(387.653,17.496,-3645.440,0.017,-0.000,-1.000,0.000,1.000,-0.000,1.000,-0.000,0.017),wait=3},
{cf=CFrame.new(418.871,24.101,-3666.473,-0.987,-0.000,-0.163,0.000,1.000,-0.000,0.163,-0.000,-0.987),wait=3},
{cf=CFrame.new(463.710,30.554,-3682.565,0.289,-0.000,-0.957,0.000,1.000,-0.000,0.957,0.000,0.289),wait=3,scan=true},
{cf=CFrame.new(495.454,34.253,-3671.451,-0.541,-0.000,-0.841,-0.000,1.000,-0.000,0.841,-0.000,-0.541),wait=3},
{cf=CFrame.new(553.357,30.681,-3634.171,-0.541,0.000,-0.841,0.000,1.000,0.000,0.841,0.000,-0.541),wait=3},
{cf=CFrame.new(607.287,40.494,-3591.218,0.969,0.000,0.249,-0.000,1.000,-0.000,-0.249,0.000,0.969),wait=3},
{cf=CFrame.new(698.700,44.049,-3545.820,-0.291,-0.000,-0.957,0.000,1.000,-0.000,0.957,-0.000,-0.291),wait=3},
{cf=CFrame.new(726.577,37.199,-3539.464,-0.223,0.000,-0.975,-0.000,1.000,0.000,0.975,0.000,-0.223),wait=3,scan=true},
{cf=CFrame.new(833.415,35.783,-3528.657,0.009,0.000,-1.000,0.000,1.000,0.000,1.000,-0.000,0.009),wait=3,scan=true},
{cf=CFrame.new(851.776,38.309,-3526.766,-0.102,0.000,-0.995,-0.000,1.000,0.000,0.995,0.000,-0.102),wait=3},
{cf=CFrame.new(874.858,32.158,-3524.387,-0.102,-0.000,-0.995,0.000,1.000,-0.000,0.995,-0.000,-0.102),wait=3},
{cf=CFrame.new(921.885,26.179,-3519.537,-0.102,-0.000,-0.995,0.000,1.000,-0.000,0.995,-0.000,-0.102),wait=3},
{cf=CFrame.new(947.533,15.370,-3516.891,-0.102,0.000,-0.995,-0.000,1.000,0.000,0.995,0.000,-0.102),wait=3,scan=true},
{cf=CFrame.new(1029.581,16.661,-3508.427,0.104,-0.000,0.995,-0.000,1.000,0.000,-0.995,-0.000,0.104),wait=3},
{cf=CFrame.new(1118.795,16.755,-3499.233,-0.102,-0.000,-0.995,-0.000,1.000,-0.000,0.995,-0.000,-0.102),wait=3},
{cf=CFrame.new(1133.382,15.573,-3497.729,0.952,-0.000,0.307,0.000,1.000,-0.000,-0.307,0.000,0.952),wait=3},
{cf=CFrame.new(1139.790,23.487,-3497.052,0.799,0.000,0.602,0.000,1.000,-0.000,-0.602,0.000,0.799),wait=3},
{cf=CFrame.new(1173.415,18.693,-3493.574,-0.102,-0.000,-0.995,-0.000,1.000,-0.000,0.995,-0.000,-0.102),wait=3,scan=true},
{cf=CFrame.new(1158.952,19.082,-3486.461,-0.397,-0.000,0.918,0.000,1.000,0.000,-0.918,0.000,-0.397),wait=3},
{cf=CFrame.new(1123.584,20.163,-3471.124,-0.398,-0.000,0.918,-0.000,1.000,0.000,-0.918,0.000,-0.398),wait=3},
{cf=CFrame.new(990.548,18.202,-3390.299,-0.531,-0.000,0.847,0.000,1.000,0.000,-0.847,0.000,-0.531),wait=3},
{cf=CFrame.new(983.678,20.037,-3385.994,-0.531,0.000,0.847,-0.000,1.000,-0.000,-0.847,-0.000,-0.531),wait=3},
{cf=CFrame.new(902.771,15.404,-3340.580,0.600,0.000,-0.800,0.000,1.000,0.000,0.800,-0.000,0.600),wait=3},
{cf=CFrame.new(732.544,15.089,-3342.500,0.007,0.000,1.000,0.000,1.000,-0.000,-1.000,0.000,0.007),wait=3},
{cf=CFrame.new(672.565,15.404,-3294.184,-0.705,0.000,0.709,-0.000,1.000,-0.000,-0.709,-0.000,-0.705),wait=3,scan=true},
{cf=CFrame.new(567.505,15.750,-3310.225,0.269,-0.000,0.963,0.000,1.000,0.000,-0.963,-0.000,0.269),wait=3},
{cf=CFrame.new(521.831,18.887,-3316.412,0.087,0.000,0.996,-0.000,1.000,-0.000,-0.996,0.000,0.087),wait=3},
{cf=CFrame.new(480.464,20.249,-3320.048,0.087,-0.000,0.996,0.000,1.000,0.000,-0.996,-0.000,0.087),wait=3},
{cf=CFrame.new(479.025,24.770,-3323.715,-0.607,0.000,0.795,0.000,1.000,-0.000,-0.795,-0.000,-0.607),wait=3},
{cf=CFrame.new(471.732,25.644,-3336.107,0.942,0.000,0.335,0.000,1.000,-0.000,-0.335,0.000,0.942),wait=3},
{cf=CFrame.new(378.383,14.537,-3344.890,0.087,-0.000,0.996,-0.000,1.000,0.000,-0.996,-0.000,0.087),wait=3,scan=true},
{cf=CFrame.new(114.819,14.537,-3368.135,0.087,0.000,0.996,0.000,1.000,-0.000,-0.996,0.000,0.087),wait=3},
{cf=CFrame.new(100.679,19.583,-3369.383,0.087,-0.000,0.996,-0.000,1.000,0.000,-0.996,-0.000,0.087),wait=3},
{cf=CFrame.new(24.324,15.408,-3376.120,0.087,-0.000,0.996,-0.000,1.000,0.000,-0.996,-0.000,0.087),wait=3},
{cf=CFrame.new(-16.307,25.086,-3375.814,0.027,0.000,1.000,-0.000,1.000,-0.000,-1.000,-0.000,0.027),wait=3},
{cf=CFrame.new(-35.367,37.140,-3382.352,0.466,0.000,0.885,-0.000,1.000,-0.000,-0.885,0.000,0.466),wait=3},
{cf=CFrame.new(-58.248,46.839,-3386.801,0.397,0.000,0.918,0.000,1.000,-0.000,-0.918,0.000,0.397),wait=3},
{cf=CFrame.new(-93.370,54.962,-3402.120,0.400,-0.000,0.917,0.000,1.000,0.000,-0.917,-0.000,0.400),wait=3},
{cf=CFrame.new(-106.345,62.165,-3407.777,0.400,-0.000,0.917,0.000,1.000,0.000,-0.917,-0.000,0.400),wait=3},
{cf=CFrame.new(-139.440,71.006,-3422.200,0.400,0.000,0.917,-0.000,1.000,-0.000,-0.917,0.000,0.400),wait=3},
{cf=CFrame.new(-155.001,78.994,-3428.982,0.400,-0.000,0.917,0.000,1.000,0.000,-0.917,-0.000,0.400),wait=3},
{cf=CFrame.new(-182.146,87.666,-3440.813,0.400,-0.000,0.917,0.000,1.000,0.000,-0.917,-0.000,0.400),wait=3},
{cf=CFrame.new(-198.082,93.163,-3454.538,0.752,0.000,0.659,0.000,1.000,-0.000,-0.659,0.000,0.752),wait=3},
{cf=CFrame.new(-215.714,92.973,-3478.226,0.822,-0.000,0.570,0.000,1.000,0.000,-0.570,-0.000,0.822),wait=3,scan=true},
{cf=CFrame.new(-275.598,93.083,-3503.891,0.273,-0.000,0.962,0.000,1.000,0.000,-0.962,-0.000,0.273),wait=3,scan=true},
{cf=CFrame.new(-289.563,96.181,-3507.860,0.273,-0.000,0.962,0.000,1.000,0.000,-0.962,-0.000,0.273),wait=3},
{cf=CFrame.new(-298.457,99.277,-3510.390,0.273,0.000,0.962,-0.000,1.000,-0.000,-0.962,0.000,0.273),wait=3},
{cf=CFrame.new(-314.465,101.262,-3513.114,0.018,0.000,1.000,0.000,1.000,-0.000,-1.000,0.000,0.018),wait=3},
{cf=CFrame.new(-337.173,97.340,-3512.671,-0.019,0.000,1.000,-0.000,1.000,-0.000,-1.000,-0.000,-0.019),wait=3},
{cf=CFrame.new(-451.029,93.182,-3503.175,-0.216,0.000,0.976,-0.000,1.000,-0.000,-0.976,-0.000,-0.216),wait=3},
{cf=CFrame.new(-480.831,93.801,-3501.646,0.042,0.000,0.999,-0.000,1.000,-0.000,-0.999,0.000,0.042),wait=3},
{cf=CFrame.new(-533.549,69.362,-3512.158,0.258,0.000,0.966,0.000,1.000,-0.000,-0.966,0.000,0.258),wait=3},
{cf=CFrame.new(-554.783,55.445,-3517.848,0.259,-0.000,0.966,-0.000,1.000,0.000,-0.966,-0.000,0.259),wait=3},
{cf=CFrame.new(-580.790,35.326,-3524.808,0.259,0.000,0.966,0.000,1.000,-0.000,-0.966,0.000,0.259),wait=3},
{cf=CFrame.new(-611.235,43.126,-3529.068,-0.025,0.000,1.000,-0.000,1.000,-0.000,-1.000,-0.000,-0.025),wait=3},
{cf=CFrame.new(-643.094,45.420,-3528.213,-0.027,0.000,1.000,-0.000,1.000,-0.000,-1.000,-0.000,-0.027),wait=3,scan=true},
{cf=CFrame.new(-665.555,47.941,-3527.606,-0.027,-0.000,1.000,0.000,1.000,0.000,-1.000,0.000,-0.027),wait=3},
{cf=CFrame.new(-691.573,53.245,-3526.909,-0.027,-0.000,1.000,0.000,1.000,0.000,-1.000,0.000,-0.027),wait=3},
{cf=CFrame.new(-720.112,64.073,-3526.152,-0.027,-0.000,1.000,0.000,1.000,0.000,-1.000,0.000,-0.027),wait=3},
{cf=CFrame.new(-728.560,65.082,-3525.908,0.236,-0.000,-0.972,0.000,1.000,-0.000,0.972,0.000,0.236),wait=3},
{cf=CFrame.new(-770.258,61.036,-3515.754,-0.236,-0.000,0.972,0.000,1.000,0.000,-0.972,0.000,-0.236),wait=3,scan=true},
{cf=CFrame.new(-867.916,62.402,-3546.327,0.359,0.000,0.933,-0.000,1.000,-0.000,-0.933,-0.000,0.359),wait=3},
{cf=CFrame.new(-886.126,74.196,-3541.603,0.427,0.000,-0.904,0.000,1.000,0.000,0.904,-0.000,0.427),wait=3},
{cf=CFrame.new(-903.594,77.911,-3537.074,-0.247,0.000,0.969,0.000,1.000,-0.000,-0.969,-0.000,-0.247),wait=3},
{cf=CFrame.new(-903.594,77.912,-3537.074,-0.247,-0.000,0.969,-0.000,1.000,0.000,-0.969,0.000,-0.247),wait=3,scan=true},
{cf=CFrame.new(-919.463,77.418,-3569.335,0.905,-0.000,0.425,-0.000,1.000,0.000,-0.425,-0.000,0.905),wait=3},
{cf=CFrame.new(-939.771,77.416,-3597.527,0.766,-0.000,0.643,-0.000,1.000,0.000,-0.643,-0.000,0.766),wait=3},
{cf=CFrame.new(-959.408,78.028,-3631.707,0.999,-0.000,-0.049,-0.000,1.000,-0.000,0.049,0.000,0.999),wait=3},
{cf=CFrame.new(-958.120,81.428,-3646.535,0.996,-0.000,-0.086,-0.000,1.000,-0.000,0.086,0.000,0.996),wait=3},
{cf=CFrame.new(-955.904,72.123,-3672.008,0.996,-0.000,-0.086,-0.000,1.000,-0.000,0.086,0.000,0.996),wait=3},
{cf=CFrame.new(-952.733,67.199,-3708.496,0.996,0.000,-0.086,0.000,1.000,0.000,0.086,-0.000,0.996),wait=3},
{cf=CFrame.new(-949.853,50.482,-3741.638,0.996,0.000,-0.086,0.000,1.000,0.000,0.086,-0.000,0.996),wait=3},
{cf=CFrame.new(-947.459,40.731,-3769.189,0.996,-0.000,-0.086,-0.000,1.000,-0.000,0.086,0.000,0.996),wait=3},
{cf=CFrame.new(-943.984,31.459,-3809.144,0.996,-0.000,-0.086,-0.000,1.000,-0.000,0.086,0.000,0.996),wait=3},
{cf=CFrame.new(-939.486,14.404,-3860.841,0.996,0.000,-0.086,0.000,1.000,0.000,0.086,-0.000,0.996),wait=3},
{cf=CFrame.new(-937.093,14.404,-3888.333,0.996,-0.000,-0.086,-0.000,1.000,-0.000,0.086,0.000,0.996),wait=3,scan=true},
{cf=CFrame.new(-881.852,14.404,-3998.520,0.881,0.000,-0.474,0.000,1.000,0.000,0.474,-0.000,0.881),wait=3},
{cf=CFrame.new(-865.653,18.998,-4028.662,0.881,0.000,-0.474,0.000,1.000,0.000,0.474,-0.000,0.881),wait=3},
{cf=CFrame.new(-846.534,20.615,-4064.212,0.881,0.000,-0.474,0.000,1.000,0.000,0.474,-0.000,0.881),wait=3},
{cf=CFrame.new(-844.416,27.906,-4072.569,0.901,-0.000,-0.434,0.000,1.000,-0.000,0.434,0.000,0.901),wait=3},
{cf=CFrame.new(-844.281,33.869,-4084.534,1.000,-0.000,0.012,0.000,1.000,0.000,-0.012,-0.000,1.000),wait=3},
{cf=CFrame.new(-821.995,41.726,-4093.057,0.371,0.000,-0.929,0.000,1.000,0.000,0.929,-0.000,0.371),wait=3},
{cf=CFrame.new(-809.291,46.401,-4094.705,0.038,0.000,-0.999,0.000,1.000,0.000,0.999,-0.000,0.038),wait=3},
{cf=CFrame.new(-791.357,51.280,-4095.194,0.028,0.000,-1.000,-0.000,1.000,0.000,1.000,-0.000,0.028),wait=3},
{cf=CFrame.new(-778.127,58.320,-4098.127,0.245,-0.000,-0.969,-0.000,1.000,-0.000,0.969,0.000,0.245),wait=3},
{cf=CFrame.new(-693.992,60.998,-4097.183,-0.127,-0.000,-0.992,0.000,1.000,-0.000,0.992,-0.000,-0.127),wait=3},
{cf=CFrame.new(-631.020,61.029,-4099.458,0.067,0.000,-0.998,0.000,1.000,0.000,0.998,-0.000,0.067),wait=3},
{cf=CFrame.new(-603.816,61.399,-4098.485,-0.079,0.000,-0.997,0.000,1.000,0.000,0.997,0.000,-0.079),wait=3,scan=true},
{cf=CFrame.new(-499.918,60.998,-4093.156,-0.022,-0.000,-1.000,0.000,1.000,-0.000,1.000,-0.000,-0.022),wait=3},
{cf=CFrame.new(-481.358,60.851,-4093.789,0.102,-0.000,-0.995,0.000,1.000,-0.000,0.995,0.000,0.102),wait=3},
{cf=CFrame.new(-467.031,63.237,-4095.372,0.110,-0.000,-0.994,0.000,1.000,-0.000,0.994,0.000,0.110),wait=3},
{cf=CFrame.new(-431.924,44.036,-4095.709,-0.219,-0.000,0.976,-0.000,1.000,0.000,-0.976,0.000,-0.219),wait=3},
{cf=CFrame.new(-411.726,44.083,-4095.049,-0.034,0.000,-0.999,-0.000,1.000,0.000,0.999,0.000,-0.034),wait=3},
{cf=CFrame.new(-383.155,32.130,-4094.137,-0.032,-0.000,-0.999,0.000,1.000,-0.000,0.999,-0.000,-0.032),wait=3},
{cf=CFrame.new(-331.953,15.404,-4092.504,-0.032,-0.000,-0.999,0.000,1.000,-0.000,0.999,-0.000,-0.032),wait=3},
{cf=CFrame.new(-273.530,15.252,-4114.538,0.411,-0.000,-0.912,0.000,1.000,-0.000,0.912,0.000,0.411),wait=3},
{cf=CFrame.new(-231.651,15.181,-4111.719,-0.212,0.000,-0.977,0.000,1.000,0.000,0.977,0.000,-0.212),wait=3},
{cf=CFrame.new(-127.460,15.404,-4081.864,-0.292,-0.000,-0.956,0.000,1.000,-0.000,0.956,-0.000,-0.292),wait=3,scan=true},
{cf=CFrame.new(-26.556,15.404,-4035.345,-0.435,-0.000,-0.900,0.000,1.000,-0.000,0.900,-0.000,-0.435),wait=3,scan=true},
{cf=CFrame.new(-22.043,15.404,-3791.816,-0.998,0.000,0.069,0.000,1.000,-0.000,-0.069,-0.000,-0.998),wait=3,scan=true},
{cf=CFrame.new(-56.405,15.528,-3745.542,-0.733,-0.000,0.681,-0.000,1.000,0.000,-0.681,0.000,-0.733),wait=3,scan=true},
{cf=CFrame.new(-11.652,15.404,-3650.521,-0.866,0.000,-0.500,-0.000,1.000,0.000,0.500,0.000,-0.866),wait=3,scan=true},
{cf=CFrame.new(27.659,15.958,-3543.078,-0.961,-0.000,-0.277,0.000,1.000,-0.000,0.277,-0.000,-0.961),wait=3},
{cf=CFrame.new(29.301,17.468,-3522.778,-0.998,0.000,0.055,0.000,1.000,-0.000,-0.055,-0.000,-0.998),wait=3},
{cf=CFrame.new(27.364,17.193,-3490.365,-0.998,0.000,0.060,-0.000,1.000,-0.000,-0.060,-0.000,-0.998),wait=3},
{cf=CFrame.new(22.791,18.690,-3441.404,-0.999,-0.000,0.047,-0.000,1.000,0.000,-0.047,0.000,-0.999),wait=3},
{cf=CFrame.new(21.934,17.103,-3422.508,-0.999,0.000,0.045,0.000,1.000,-0.000,-0.045,-0.000,-0.999),wait=3},
{cf=CFrame.new(20.758,15.380,-3396.552,-0.999,0.000,0.045,0.000,1.000,-0.000,-0.045,-0.000,-0.999),wait=3},
{cf=CFrame.new(19.576,15.560,-3370.490,-0.999,-0.000,0.045,-0.000,1.000,0.000,-0.045,0.000,-0.999),wait=3},
{cf=CFrame.new(17.748,17.525,-3330.147,-0.999,-0.000,0.045,-0.000,1.000,0.000,-0.045,0.000,-0.999),wait=3},
{cf=CFrame.new(14.046,15.771,-3310.544,-0.949,0.000,0.315,-0.000,1.000,-0.000,-0.315,-0.000,-0.949),wait=3},
{cf=CFrame.new(-1.595,15.404,-3290.760,-0.602,0.000,0.798,0.000,1.000,-0.000,-0.798,-0.000,-0.602),wait=3},
{cf=CFrame.new(-25.573,15.404,-3272.750,-0.599,-0.000,0.801,-0.000,1.000,0.000,-0.801,-0.000,-0.599),wait=3},
{cf=CFrame.new(-98.940,15.404,-3271.401,0.075,0.000,0.997,0.000,1.000,-0.000,-0.997,0.000,0.075),wait=3,scan=true},
{cf=CFrame.new(-181.662,15.404,-3273.358,0.014,-0.000,1.000,0.000,1.000,0.000,-1.000,0.000,0.014),wait=3},
{cf=CFrame.new(-252.433,15.404,-3266.000,-0.133,-0.000,0.991,0.000,1.000,0.000,-0.991,0.000,-0.133),wait=3},
{cf=CFrame.new(-311.263,15.404,-3258.026,-0.133,0.000,0.991,-0.000,1.000,-0.000,-0.991,-0.000,-0.133),wait=3},
},
["Forest Island"]={
{cf=CFrame.new(-7160.521,18.951,4576.256,0.735,0.000,-0.678,0.000,1.000,0.000,0.678,0.000,0.735),wait=3},
{cf=CFrame.new(-7316.554,22.628,4552.285,0.154,0.000,0.988,0.000,1.000,-0.000,-0.988,0.000,0.154),wait=3},
{cf=CFrame.new(-7378.294,28.543,4508.489,0.617,0.000,0.787,0.000,1.000,-0.000,-0.787,0.000,0.617),wait=3},
{cf=CFrame.new(-7474.694,28.764,4498.917,0.038,0.000,0.999,-0.000,1.000,-0.000,-0.999,0.000,0.038),wait=3},
{cf=CFrame.new(-7453.709,28.764,4314.903,0.979,0.000,-0.204,-0.000,1.000,0.000,0.204,-0.000,0.979),wait=3},
{cf=CFrame.new(-7511.392,29.672,4254.017,0.619,0.000,0.786,-0.000,1.000,-0.000,-0.786,0.000,0.619),wait=3},
{cf=CFrame.new(-7526.705,31.392,4241.958,0.619,0.000,0.786,-0.000,1.000,-0.000,-0.786,0.000,0.619),wait=3,scan=true},
{cf=CFrame.new(-7529.950,38.068,4219.917,0.839,-0.000,-0.544,-0.000,1.000,-0.000,0.544,0.000,0.839),wait=3},
{cf=CFrame.new(-7501.401,28.764,4162.920,0.926,0.000,-0.377,0.000,1.000,0.000,0.377,-0.000,0.926),wait=3,scan=true},
{cf=CFrame.new(-7523.659,32.905,4121.510,0.639,0.000,0.769,-0.000,1.000,-0.000,-0.769,0.000,0.639),wait=3},
{cf=CFrame.new(-7540.711,41.161,4109.604,0.492,0.000,0.871,0.000,1.000,-0.000,-0.871,0.000,0.492),wait=3},
{cf=CFrame.new(-7569.206,43.503,4089.480,0.628,0.000,0.778,-0.000,1.000,-0.000,-0.778,0.000,0.628),wait=3},
{cf=CFrame.new(-7612.249,44.550,4014.806,0.778,0.000,0.629,-0.000,1.000,-0.000,-0.629,0.000,0.778),wait=3},
{cf=CFrame.new(-7667.210,40.965,3971.004,0.628,0.000,0.778,-0.000,1.000,-0.000,-0.778,0.000,0.628),wait=3,scan=true},
{cf=CFrame.new(-7712.526,40.994,3954.808,0.020,-0.000,1.000,-0.000,1.000,0.000,-1.000,-0.000,0.020),wait=3},
{cf=CFrame.new(-7762.197,45.713,3958.553,-0.138,-0.000,0.990,-0.000,1.000,0.000,-0.990,0.000,-0.138),wait=3},
{cf=CFrame.new(-7805.334,39.220,3969.796,-0.464,0.000,0.886,-0.000,1.000,-0.000,-0.886,-0.000,-0.464),wait=3},
{cf=CFrame.new(-7818.740,43.007,3979.565,-0.699,0.000,0.715,0.000,1.000,-0.000,-0.715,-0.000,-0.699),wait=3},
{cf=CFrame.new(-7850.552,45.457,4010.176,-0.605,0.000,0.796,-0.000,1.000,-0.000,-0.796,-0.000,-0.605),wait=3},
{cf=CFrame.new(-7906.895,44.998,4056.742,-0.674,0.000,0.739,-0.000,1.000,-0.000,-0.739,-0.000,-0.674),wait=3},
{cf=CFrame.new(-7929.499,48.622,4083.958,-0.804,-0.000,0.595,0.000,1.000,0.000,-0.595,0.000,-0.804),wait=3},
{cf=CFrame.new(-7960.294,48.966,4116.845,-0.708,-0.000,0.706,0.000,1.000,0.000,-0.706,0.000,-0.708),wait=3,scan=true},
{cf=CFrame.new(-7980.132,51.901,4121.732,0.149,0.000,0.989,-0.000,1.000,-0.000,-0.989,0.000,0.149),wait=3},
{cf=CFrame.new(-8003.568,46.984,4102.316,0.847,0.000,0.532,-0.000,1.000,-0.000,-0.532,0.000,0.847),wait=3},
{cf=CFrame.new(-8066.367,45.790,4013.656,0.808,0.000,0.589,-0.000,1.000,-0.000,-0.589,0.000,0.808),wait=3},
{cf=CFrame.new(-8083.844,49.763,3972.614,0.972,0.000,0.235,0.000,1.000,-0.000,-0.235,0.000,0.972),wait=3},
{cf=CFrame.new(-8088.346,36.998,3913.163,0.995,-0.000,0.099,-0.000,1.000,0.000,-0.099,-0.000,0.995),wait=3,scan=true},
{cf=CFrame.new(-8090.221,41.565,3894.084,0.995,-0.000,0.099,-0.000,1.000,0.000,-0.099,-0.000,0.995),wait=3},
{cf=CFrame.new(-8089.926,29.483,3851.020,0.999,0.000,-0.055,0.000,1.000,0.000,0.055,-0.000,0.999),wait=3},
{cf=CFrame.new(-8073.761,25.224,3792.794,0.972,-0.000,-0.234,0.000,1.000,-0.000,0.234,0.000,0.972),wait=3},
{cf=CFrame.new(-8064.166,20.998,3714.899,0.992,-0.000,-0.125,0.000,1.000,-0.000,0.125,0.000,0.992),wait=3,scan=true},
{cf=CFrame.new(-7887.252,18.823,3593.573,0.458,0.000,-0.889,0.000,1.000,0.000,0.889,-0.000,0.458),wait=3},
{cf=CFrame.new(-7847.630,20.757,3551.737,0.799,0.000,-0.601,-0.000,1.000,0.000,0.601,-0.000,0.799),wait=3},
{cf=CFrame.new(-7831.536,30.205,3526.714,0.865,-0.000,-0.501,0.000,1.000,-0.000,0.501,0.000,0.865),wait=3},
{cf=CFrame.new(-7799.848,33.062,3497.628,0.577,0.000,-0.817,0.000,1.000,0.000,0.817,-0.000,0.577),wait=3},
{cf=CFrame.new(-7774.152,37.505,3470.725,0.757,-0.000,-0.653,-0.000,1.000,-0.000,0.653,0.000,0.757),wait=3},
{cf=CFrame.new(-7726.394,45.393,3425.042,0.710,0.000,-0.704,0.000,1.000,0.000,0.704,-0.000,0.710),wait=3},
{cf=CFrame.new(-7681.315,35.138,3379.498,0.710,-0.000,-0.704,-0.000,1.000,-0.000,0.704,0.000,0.710),wait=3},
{cf=CFrame.new(-7637.707,35.065,3362.121,0.327,0.000,-0.945,0.000,1.000,0.000,0.945,-0.000,0.327),wait=3},
{cf=CFrame.new(-7604.419,18.937,3342.250,0.589,-0.000,-0.808,0.000,1.000,-0.000,0.808,0.000,0.589),wait=3},
{cf=CFrame.new(-7564.799,16.998,3313.330,0.589,-0.000,-0.808,0.000,1.000,-0.000,0.808,0.000,0.589),wait=3},
{cf=CFrame.new(-7644.271,18.436,3208.521,0.705,-0.000,0.709,0.000,1.000,0.000,-0.709,-0.000,0.705),wait=3},
{cf=CFrame.new(-7713.613,19.324,3200.618,-0.035,0.000,0.999,-0.000,1.000,-0.000,-0.999,-0.000,-0.035),wait=3},
{cf=CFrame.new(-7773.432,20.996,3244.045,-0.588,-0.000,0.809,0.000,1.000,0.000,-0.809,0.000,-0.588),wait=3},
{cf=CFrame.new(-7785.184,18.527,3227.561,0.814,0.000,0.581,0.000,1.000,-0.000,-0.581,0.000,0.814),wait=3},
{cf=CFrame.new(-7844.677,16.998,3178.906,0.546,0.000,0.838,-0.000,1.000,-0.000,-0.838,0.000,0.546),wait=3},
{cf=CFrame.new(-7877.690,22.314,3171.154,0.072,0.000,0.997,-0.000,1.000,-0.000,-0.997,0.000,0.072),wait=3},
{cf=CFrame.new(-7934.719,20.967,3190.059,-0.370,-0.000,0.929,0.000,1.000,0.000,-0.929,0.000,-0.370),wait=3,scan=true},
{cf=CFrame.new(-7944.253,24.996,3153.443,0.973,0.000,0.232,0.000,1.000,-0.000,-0.232,0.000,0.973),wait=3},
{cf=CFrame.new(-7959.793,29.714,3112.817,0.906,-0.000,0.423,-0.000,1.000,0.000,-0.423,-0.000,0.906),wait=3},
{cf=CFrame.new(-7976.545,20.831,3087.939,0.814,0.000,0.580,0.000,1.000,-0.000,-0.580,0.000,0.814),wait=3},
{cf=CFrame.new(-7986.331,22.678,3074.051,0.817,-0.000,0.576,-0.000,1.000,0.000,-0.576,-0.000,0.817),wait=3},
{cf=CFrame.new(-7999.458,24.778,3046.875,0.940,-0.000,0.340,0.000,1.000,0.000,-0.340,-0.000,0.940),wait=3},
{cf=CFrame.new(-8067.392,24.998,2887.342,0.931,0.000,0.366,-0.000,1.000,-0.000,-0.366,0.000,0.931),wait=3},
{cf=CFrame.new(-8075.209,26.593,2849.184,-0.992,0.000,-0.128,-0.000,1.000,0.000,0.128,0.000,-0.992),wait=3,scan=true},
{cf=CFrame.new(-8080.018,19.906,2819.822,-0.547,-0.000,0.837,-0.000,1.000,0.000,-0.837,0.000,-0.547),wait=3},
{cf=CFrame.new(-8086.858,16.998,2778.026,0.987,0.000,0.163,0.000,1.000,-0.000,-0.163,0.000,0.987),wait=3},
{cf=CFrame.new(-8088.714,16.998,2712.119,1.000,0.000,0.006,-0.000,1.000,0.000,-0.006,-0.000,1.000),wait=3},
{cf=CFrame.new(-8025.314,16.998,2677.666,0.307,0.000,-0.952,0.000,1.000,0.000,0.952,-0.000,0.307),wait=3,scan=true},
{cf=CFrame.new(-7933.577,16.998,2655.672,0.215,0.000,-0.977,0.000,1.000,0.000,0.977,-0.000,0.215),wait=3},
{cf=CFrame.new(-7881.467,16.998,2654.617,0.090,-0.000,-0.996,-0.000,1.000,-0.000,0.996,0.000,0.090),wait=3},
{cf=CFrame.new(-7842.165,18.795,2687.402,-0.782,-0.000,-0.623,0.000,1.000,-0.000,0.623,-0.000,-0.782),wait=3,scan=true},
{cf=CFrame.new(-7738.616,18.550,2663.741,0.348,0.000,-0.937,0.000,1.000,0.000,0.937,-0.000,0.348),wait=3},
{cf=CFrame.new(-7689.590,18.152,2619.415,0.714,-0.000,-0.701,-0.000,1.000,-0.000,0.701,0.000,0.714),wait=3},
{cf=CFrame.new(-7666.268,23.131,2614.146,-0.099,-0.000,-0.995,0.000,1.000,-0.000,0.995,-0.000,-0.099),wait=3},
{cf=CFrame.new(-7604.460,24.344,2643.166,-0.520,-0.000,-0.854,0.000,1.000,-0.000,0.854,-0.000,-0.520),wait=3},
{cf=CFrame.new(-7578.704,24.688,2682.521,-0.996,-0.000,-0.084,0.000,1.000,-0.000,0.084,-0.000,-0.996),wait=3},
{cf=CFrame.new(-7578.077,24.227,2690.034,-0.996,-0.000,-0.084,0.000,1.000,-0.000,0.084,-0.000,-0.996),wait=3,scan=true},
{cf=CFrame.new(-7572.686,23.986,2754.651,-0.996,-0.000,-0.084,0.000,1.000,-0.000,0.084,-0.000,-0.996),wait=3},
{cf=CFrame.new(-7572.069,23.656,2803.854,-0.968,0.000,0.250,-0.000,1.000,-0.000,-0.250,-0.000,-0.968),wait=3},
{cf=CFrame.new(-7611.243,24.998,2844.906,-0.698,0.000,0.716,0.000,1.000,-0.000,-0.716,-0.000,-0.698),wait=3,scan=true},
{cf=CFrame.new(-7668.954,24.901,2896.519,-0.651,0.000,0.759,-0.000,1.000,-0.000,-0.759,-0.000,-0.651),wait=3},
{cf=CFrame.new(-7693.679,20.998,2917.783,-0.651,0.000,0.759,-0.000,1.000,-0.000,-0.759,-0.000,-0.651),wait=3},
{cf=CFrame.new(-7740.376,20.998,2957.980,-0.651,-0.000,0.759,0.000,1.000,0.000,-0.759,0.000,-0.651),wait=3},
{cf=CFrame.new(-7763.469,22.437,3003.291,-0.943,0.000,0.332,0.000,1.000,-0.000,-0.332,-0.000,-0.943),wait=3},
{cf=CFrame.new(-7781.797,20.998,3055.258,-0.943,-0.000,0.332,-0.000,1.000,0.000,-0.332,0.000,-0.943),wait=3,scan=true},
{cf=CFrame.new(-7875.990,20.967,3024.290,0.478,-0.000,0.879,-0.000,1.000,0.000,-0.879,-0.000,0.478),wait=3},
{cf=CFrame.new(-7949.167,23.592,3020.674,-0.008,0.000,1.000,-0.000,1.000,-0.000,-1.000,-0.000,-0.008),wait=3},
{cf=CFrame.new(-8008.441,24.917,3021.108,-0.008,0.000,1.000,-0.000,1.000,-0.000,-1.000,-0.000,-0.008),wait=3},
{cf=CFrame.new(-8071.075,24.588,3047.084,-0.447,0.000,0.894,-0.000,1.000,-0.000,-0.894,-0.000,-0.447),wait=3},
{cf=CFrame.new(-8091.006,27.061,3059.837,-0.585,0.000,0.811,-0.000,1.000,-0.000,-0.811,-0.000,-0.585),wait=3},
{cf=CFrame.new(-8150.208,21.299,3102.607,-0.585,0.000,0.811,0.000,1.000,-0.000,-0.811,-0.000,-0.585),wait=3,scan=true},
{cf=CFrame.new(-8202.170,21.507,3048.151,0.726,-0.000,0.688,0.000,1.000,0.000,-0.688,-0.000,0.726),wait=3},
{cf=CFrame.new(-8273.314,20.717,3050.801,-0.187,0.000,0.982,-0.000,1.000,-0.000,-0.982,-0.000,-0.187),wait=3},
{cf=CFrame.new(-8297.750,19.049,3080.893,-0.918,-0.000,0.397,0.000,1.000,0.000,-0.397,0.000,-0.918),wait=3,scan=true},
{cf=CFrame.new(-8303.093,20.102,3116.742,-0.997,0.000,0.080,0.000,1.000,-0.000,-0.080,-0.000,-0.997),wait=3},
{cf=CFrame.new(-8306.069,31.035,3152.989,-0.997,0.000,0.083,-0.000,1.000,-0.000,-0.083,-0.000,-0.997),wait=3},
{cf=CFrame.new(-8303.354,33.857,3232.586,-0.996,-0.000,-0.090,0.000,1.000,-0.000,0.090,-0.000,-0.996),wait=3},
{cf=CFrame.new(-8290.151,36.126,3288.827,-0.975,0.000,-0.222,-0.000,1.000,0.000,0.222,0.000,-0.975),wait=3},
{cf=CFrame.new(-8284.290,40.948,3308.520,-0.944,-0.000,-0.329,-0.000,1.000,-0.000,0.329,-0.000,-0.944),wait=3},
{cf=CFrame.new(-8258.823,40.997,3380.801,-0.944,0.000,-0.331,0.000,1.000,0.000,0.331,0.000,-0.944),wait=3,scan=true},
{cf=CFrame.new(-8238.831,40.998,3423.468,-0.883,-0.000,-0.470,0.000,1.000,-0.000,0.470,-0.000,-0.883),wait=3},
{cf=CFrame.new(-8229.347,44.112,3441.294,-0.883,-0.000,-0.470,0.000,1.000,-0.000,0.470,-0.000,-0.883),wait=3},
{cf=CFrame.new(-8179.826,18.967,3515.971,-0.821,0.000,-0.572,-0.000,1.000,0.000,0.572,0.000,-0.821),wait=3},
{cf=CFrame.new(-8167.957,20.819,3578.584,-0.995,0.000,-0.101,0.000,1.000,0.000,0.101,0.000,-0.995),wait=3},
{cf=CFrame.new(-8151.885,18.939,3666.889,-0.972,0.000,-0.237,0.000,1.000,0.000,0.237,0.000,-0.972),wait=3,scan=true},
{cf=CFrame.new(-8284.778,18.951,3908.552,-0.888,0.000,0.459,0.000,1.000,-0.000,-0.459,-0.000,-0.888),wait=3},
{cf=CFrame.new(-8303.143,18.951,4051.540,-0.999,-0.000,0.032,0.000,1.000,0.000,-0.032,0.000,-0.999),wait=3,scan=true},
{cf=CFrame.new(-8303.655,18.951,4069.015,-0.999,0.000,0.032,-0.000,1.000,-0.000,-0.032,-0.000,-0.999),wait=3,scan=true},
{cf=CFrame.new(-8262.204,18.951,4410.624,-0.965,-0.000,-0.264,-0.000,1.000,-0.000,0.264,-0.000,-0.965),wait=3,scan=true},
{cf=CFrame.new(-8317.196,25.460,4133.402,-0.993,-0.000,-0.116,-0.000,1.000,-0.000,0.116,-0.000,-0.993),wait=3},
{cf=CFrame.new(-8334.388,18.951,3987.433,0.993,0.000,0.116,0.000,1.000,-0.000,-0.116,0.000,0.993),wait=3,scan=true},
{cf=CFrame.new(-8172.116,18.951,3710.894,0.854,0.000,-0.520,0.000,1.000,0.000,0.520,-0.000,0.854),wait=3},
{cf=CFrame.new(-8075.755,20.998,3707.866,-0.070,-0.000,-0.998,0.000,1.000,-0.000,0.998,-0.000,-0.070),wait=3,scan=true},
{cf=CFrame.new(-7925.598,20.998,3681.049,0.186,-0.000,-0.983,-0.000,1.000,-0.000,0.983,0.000,0.186),wait=3,scan=true},
{cf=CFrame.new(-7840.193,23.116,3652.408,0.411,0.000,-0.912,0.000,1.000,0.000,0.912,-0.000,0.411),wait=3},
{cf=CFrame.new(-7829.015,22.858,3648.758,0.312,0.000,-0.950,0.000,1.000,0.000,0.950,-0.000,0.312),wait=3},
{cf=CFrame.new(-7799.881,27.537,3636.949,0.442,-0.000,-0.897,-0.000,1.000,-0.000,0.897,0.000,0.442),wait=3},
{cf=CFrame.new(-7789.812,31.520,3633.495,0.648,-0.000,0.762,-0.000,1.000,0.000,-0.762,-0.000,0.648),wait=3},
{cf=CFrame.new(-7742.375,32.348,3621.854,0.251,0.000,-0.968,0.000,1.000,0.000,0.968,-0.000,0.251),wait=3},
{cf=CFrame.new(-7729.748,37.380,3615.747,0.435,0.000,-0.901,-0.000,1.000,0.000,0.901,-0.000,0.435),wait=3},
{cf=CFrame.new(-7713.541,45.030,3610.895,0.287,0.000,-0.958,0.000,1.000,0.000,0.958,-0.000,0.287),wait=3},
{cf=CFrame.new(-7689.053,51.567,3603.567,0.287,-0.000,-0.958,-0.000,1.000,-0.000,0.958,0.000,0.287),wait=3,scan=true},
{cf=CFrame.new(-7647.669,52.502,3599.903,-0.457,-0.000,-0.890,0.000,1.000,-0.000,0.890,-0.000,-0.457),wait=3},
{cf=CFrame.new(-7630.429,19.613,3608.807,-0.458,-0.000,-0.889,-0.000,1.000,-0.000,0.889,-0.000,-0.458),wait=3},
{cf=CFrame.new(-7610.132,23.447,3619.257,0.113,-0.000,0.994,0.000,1.000,0.000,-0.994,0.000,0.113),wait=3},
{cf=CFrame.new(-7601.216,20.838,3623.836,-0.510,0.000,-0.860,-0.000,1.000,0.000,0.860,0.000,-0.510),wait=3},
{cf=CFrame.new(-7541.104,18.951,3635.885,-0.164,0.000,-0.986,-0.000,1.000,0.000,0.986,0.000,-0.164),wait=3},
{cf=CFrame.new(-7513.664,60.267,3751.703,-0.991,0.000,-0.132,-0.000,1.000,0.000,0.132,0.000,-0.991),wait=3},
{cf=CFrame.new(-7513.175,62.247,3767.833,-0.832,0.000,-0.554,-0.000,1.000,0.000,0.554,0.000,-0.832),wait=3},
{cf=CFrame.new(-7538.722,70.398,3772.288,-0.172,-0.000,0.985,-0.000,1.000,0.000,-0.985,0.000,-0.172),wait=3},
{cf=CFrame.new(-7560.979,90.729,3704.693,0.950,0.000,0.313,-0.000,1.000,-0.000,-0.313,0.000,0.950),wait=3},
{cf=CFrame.new(-7571.384,91.576,3673.076,0.950,0.000,0.313,-0.000,1.000,-0.000,-0.313,0.000,0.950),wait=3},
{cf=CFrame.new(-7601.184,95.843,3672.417,-0.140,-0.000,0.990,-0.000,1.000,0.000,-0.990,0.000,-0.140),wait=3},
{cf=CFrame.new(-7628.626,102.382,3676.297,-0.140,0.000,0.990,0.000,1.000,-0.000,-0.990,-0.000,-0.140),wait=3},
{cf=CFrame.new(-7626.003,115.313,3694.702,0.989,-0.000,0.147,0.000,1.000,0.000,-0.147,-0.000,0.989),wait=3},
{cf=CFrame.new(-7614.103,111.956,3814.140,-0.999,0.000,-0.050,0.000,1.000,0.000,0.050,0.000,-0.999),wait=3,scan=true},
{cf=CFrame.new(-7614.406,114.605,3853.881,-0.998,0.000,-0.069,0.000,1.000,0.000,0.069,0.000,-0.998),wait=3},
{cf=CFrame.new(-7622.616,97.173,3876.322,-0.781,-0.000,0.625,-0.000,1.000,0.000,-0.625,0.000,-0.781),wait=3},
{cf=CFrame.new(-7636.707,82.585,3893.759,-0.778,0.000,0.628,0.000,1.000,-0.000,-0.628,-0.000,-0.778),wait=3},
{cf=CFrame.new(-7644.549,53.473,3924.917,-0.970,0.000,0.242,-0.000,1.000,-0.000,-0.242,-0.000,-0.970),wait=3},
{cf=CFrame.new(-7651.061,40.491,3950.918,-0.970,-0.000,0.242,0.000,1.000,0.000,-0.242,0.000,-0.970),wait=3},
{cf=CFrame.new(-7688.827,40.892,3941.768,0.237,-0.000,0.971,0.000,1.000,0.000,-0.971,-0.000,0.237),wait=3},
{cf=CFrame.new(-7748.845,40.987,3960.690,-0.306,-0.000,0.952,0.000,1.000,0.000,-0.952,0.000,-0.306),wait=3},
{cf=CFrame.new(-7796.286,36.999,3960.716,-0.002,-0.000,1.000,-0.000,1.000,0.000,-1.000,0.000,-0.002),wait=3,scan=true},
{cf=CFrame.new(-7817.820,42.163,3975.096,-0.848,0.000,0.530,-0.000,1.000,-0.000,-0.530,-0.000,-0.848),wait=3},
{cf=CFrame.new(-7873.026,44.998,4030.873,-0.652,-0.000,0.758,-0.000,1.000,0.000,-0.758,0.000,-0.652),wait=3},
{cf=CFrame.new(-7920.310,45.431,4065.289,-0.621,0.000,0.784,-0.000,1.000,-0.000,-0.784,-0.000,-0.621),wait=3},
{cf=CFrame.new(-7947.518,48.998,4103.113,-0.848,-0.000,0.530,0.000,1.000,0.000,-0.530,0.000,-0.848),wait=3},
{cf=CFrame.new(-7958.533,53.047,4131.534,-0.974,0.000,0.225,-0.000,1.000,-0.000,-0.225,-0.000,-0.974),wait=3},
{cf=CFrame.new(-7971.731,46.989,4168.255,-0.919,-0.000,0.394,-0.000,1.000,0.000,-0.394,0.000,-0.919),wait=3},
{cf=CFrame.new(-7995.644,47.575,4241.992,-0.964,0.000,0.265,0.000,1.000,-0.000,-0.265,-0.000,-0.964),wait=3},
{cf=CFrame.new(-8000.185,48.997,4287.072,-0.999,-0.000,-0.037,-0.000,1.000,-0.000,0.037,-0.000,-0.999),wait=3},
{cf=CFrame.new(-7926.054,48.601,4320.849,-0.260,0.000,-0.965,0.000,1.000,0.000,0.965,0.000,-0.260),wait=3},
{cf=CFrame.new(-7874.224,37.443,4334.749,-0.260,-0.000,-0.965,-0.000,1.000,-0.000,0.965,-0.000,-0.260),wait=3},
{cf=CFrame.new(-7796.281,38.085,4355.633,-0.260,0.000,-0.965,0.000,1.000,0.000,0.965,0.000,-0.260),wait=3,scan=true},
{cf=CFrame.new(-7674.122,37.404,4244.093,0.732,0.000,-0.682,-0.000,1.000,0.000,0.682,-0.000,0.732),wait=3,scan=true},
{cf=CFrame.new(-7609.159,37.410,4249.720,-0.302,-0.000,-0.953,0.000,1.000,-0.000,0.953,-0.000,-0.302),wait=3},
{cf=CFrame.new(-7579.213,34.804,4259.244,-0.302,-0.000,-0.953,0.000,1.000,-0.000,0.953,-0.000,-0.302),wait=3},
{cf=CFrame.new(-7536.188,30.841,4272.977,-0.302,0.000,-0.953,-0.000,1.000,0.000,0.953,0.000,-0.302),wait=3,scan=true},
{cf=CFrame.new(-7470.206,28.764,4319.758,-0.668,0.000,-0.744,-0.000,1.000,0.000,0.744,0.000,-0.668),wait=3},
{cf=CFrame.new(-7478.682,28.764,4475.268,-0.994,-0.000,0.113,-0.000,1.000,0.000,-0.113,0.000,-0.994),wait=3},
{cf=CFrame.new(-7334.967,24.826,4523.585,-0.250,0.000,-0.968,-0.000,1.000,0.000,0.968,0.000,-0.250),wait=3},
{cf=CFrame.new(-7273.275,19.205,4564.418,-0.583,-0.000,-0.813,0.000,1.000,-0.000,0.813,-0.000,-0.583),wait=3},
{cf=CFrame.new(-7146.479,18.951,4562.512,0.071,-0.000,-0.997,0.000,1.000,-0.000,0.997,0.000,0.071),wait=3},
},
["Royal Island"]={
{cf=CFrame.new(911.435,15.604,-4842.260,0.444,0.000,-0.896,0.000,1.000,0.000,0.896,0.000,0.444),wait=3},
{cf=CFrame.new(896.054,14.686,-4877.907,0.918,0.000,0.396,0.000,1.000,-0.000,-0.396,0.000,0.918),wait=3},
{cf=CFrame.new(872.325,20.704,-4964.384,0.964,-0.000,0.264,0.000,1.000,0.000,-0.264,-0.000,0.964),wait=3},
{cf=CFrame.new(682.419,20.798,-5001.195,0.189,-0.000,0.982,0.000,1.000,0.000,-0.982,-0.000,0.189),wait=3},
{cf=CFrame.new(603.990,20.756,-4998.161,-0.015,0.000,1.000,0.000,1.000,-0.000,-1.000,0.000,-0.015),wait=3},
{cf=CFrame.new(540.863,20.798,-5062.479,0.699,0.000,0.715,-0.000,1.000,-0.000,-0.715,0.000,0.699),wait=3,scan=true},
{cf=CFrame.new(468.997,19.292,-5064.546,0.054,0.000,0.999,0.000,1.000,-0.000,-0.999,0.000,0.054),wait=3},
{cf=CFrame.new(410.509,26.041,-5065.776,-0.024,-0.000,1.000,0.000,1.000,0.000,-1.000,0.000,-0.024),wait=3},
{cf=CFrame.new(392.591,31.499,-5065.333,-0.024,0.000,1.000,-0.000,1.000,-0.000,-1.000,-0.000,-0.024),wait=3},
{cf=CFrame.new(376.081,37.602,-5066.643,0.135,-0.000,0.991,0.000,1.000,0.000,-0.991,-0.000,0.135),wait=3},
{cf=CFrame.new(341.064,43.366,-5071.519,0.138,-0.000,0.990,0.000,1.000,0.000,-0.990,-0.000,0.138),wait=3},
{cf=CFrame.new(261.292,45.833,-5087.641,0.250,0.000,0.968,0.000,1.000,-0.000,-0.968,0.000,0.250),wait=3},
{cf=CFrame.new(211.682,47.208,-5076.198,-0.225,-0.000,0.974,0.000,1.000,0.000,-0.974,0.000,-0.225),wait=3},
{cf=CFrame.new(185.789,46.438,-5070.220,-0.225,0.000,0.974,-0.000,1.000,-0.000,-0.974,-0.000,-0.225),wait=3},
{cf=CFrame.new(175.055,52.879,-5071.431,0.108,0.000,0.994,0.000,1.000,-0.000,-0.994,0.000,0.108),wait=3},
{cf=CFrame.new(110.267,45.699,-5078.775,0.113,0.000,0.994,-0.000,1.000,-0.000,-0.994,0.000,0.113),wait=3},
{cf=CFrame.new(91.358,55.019,-5100.636,0.808,-0.000,0.589,-0.000,1.000,0.000,-0.589,-0.000,0.808),wait=3},
{cf=CFrame.new(-36.974,57.175,-5206.062,0.573,-0.000,0.820,-0.000,1.000,0.000,-0.820,-0.000,0.573),wait=3},
{cf=CFrame.new(-131.613,60.291,-5177.056,-0.309,-0.000,0.951,0.000,1.000,0.000,-0.951,0.000,-0.309),wait=3},
{cf=CFrame.new(-143.242,66.971,-5173.277,-0.309,0.000,0.951,-0.000,1.000,-0.000,-0.951,-0.000,-0.309),wait=3},
{cf=CFrame.new(-172.966,70.543,-5163.638,-0.309,-0.000,0.951,0.000,1.000,0.000,-0.951,0.000,-0.309),wait=3},
{cf=CFrame.new(-217.619,79.769,-5148.599,-0.314,0.000,0.950,-0.000,1.000,-0.000,-0.950,-0.000,-0.314),wait=3},
{cf=CFrame.new(-234.661,82.790,-5142.970,-0.314,-0.000,0.950,0.000,1.000,0.000,-0.950,0.000,-0.314),wait=3},
{cf=CFrame.new(-252.352,83.148,-5157.301,0.734,-0.000,0.679,0.000,1.000,0.000,-0.679,-0.000,0.734),wait=3,scan=true},
{cf=CFrame.new(-245.519,83.248,-5180.934,0.345,-0.000,0.939,-0.000,1.000,0.000,-0.939,-0.000,0.345),wait=3},
{cf=CFrame.new(-242.237,83.034,-5192.361,0.965,-0.000,-0.261,0.000,1.000,-0.000,0.261,0.000,0.965),wait=3},
{cf=CFrame.new(-237.998,48.251,-5207.099,0.961,-0.000,-0.277,0.000,1.000,-0.000,0.277,0.000,0.961),wait=3},
{cf=CFrame.new(-233.346,44.183,-5222.514,0.957,0.000,-0.289,0.000,1.000,0.000,0.289,-0.000,0.957),wait=3,scan=true},
{cf=CFrame.new(-221.118,47.873,-5233.009,0.652,0.000,-0.758,0.000,1.000,0.000,0.758,-0.000,0.652),wait=3},
{cf=CFrame.new(-197.029,51.971,-5259.398,0.744,0.000,-0.669,0.000,1.000,0.000,0.669,-0.000,0.744),wait=3},
{cf=CFrame.new(-183.746,56.397,-5286.926,0.918,-0.000,-0.396,-0.000,1.000,-0.000,0.396,0.000,0.918),wait=3},
{cf=CFrame.new(-177.751,57.078,-5300.843,0.918,0.000,-0.396,0.000,1.000,0.000,0.396,-0.000,0.918),wait=3},
{cf=CFrame.new(-172.656,60.964,-5312.668,0.918,0.000,-0.396,0.000,1.000,0.000,0.396,-0.000,0.918),wait=3},
{cf=CFrame.new(-155.754,53.390,-5339.591,0.792,-0.000,-0.611,0.000,1.000,-0.000,0.611,0.000,0.792),wait=3},
{cf=CFrame.new(-145.527,56.243,-5352.840,0.792,-0.000,-0.611,0.000,1.000,-0.000,0.611,0.000,0.792),wait=3},
{cf=CFrame.new(-125.949,41.625,-5378.209,0.792,-0.000,-0.611,0.000,1.000,-0.000,0.611,0.000,0.792),wait=3},
{cf=CFrame.new(-112.724,14.899,-5395.342,0.792,-0.000,-0.611,0.000,1.000,-0.000,0.611,0.000,0.792),wait=3},
{cf=CFrame.new(-52.608,14.686,-5464.188,0.754,-0.000,-0.657,-0.000,1.000,-0.000,0.657,0.000,0.754),wait=3,scan=true},
{cf=CFrame.new(-8.504,23.983,-5514.685,0.754,0.000,-0.657,0.000,1.000,0.000,0.657,-0.000,0.754),wait=3},
{cf=CFrame.new(-2.232,27.069,-5521.871,0.754,-0.000,-0.657,-0.000,1.000,-0.000,0.657,0.000,0.754),wait=3},
{cf=CFrame.new(4.283,35.583,-5529.346,0.754,-0.000,-0.657,-0.000,1.000,-0.000,0.657,0.000,0.754),wait=3},
{cf=CFrame.new(15.574,41.110,-5542.291,0.754,-0.000,-0.657,-0.000,1.000,-0.000,0.657,0.000,0.754),wait=3},
{cf=CFrame.new(71.407,41.099,-5564.917,0.373,0.000,-0.928,0.000,1.000,0.000,0.928,-0.000,0.373),wait=3,scan=true},
{cf=CFrame.new(-8.344,41.157,-5571.173,0.078,0.000,0.997,-0.000,1.000,-0.000,-0.997,0.000,0.078),wait=3},
{cf=CFrame.new(-25.585,42.944,-5572.540,0.583,-0.000,-0.812,0.000,1.000,-0.000,0.812,-0.000,0.583),wait=3},
{cf=CFrame.new(-35.991,42.023,-5566.842,-0.622,0.000,0.783,0.000,1.000,-0.000,-0.783,-0.000,-0.622),wait=3},
{cf=CFrame.new(-48.152,27.649,-5556.452,-0.649,0.000,0.760,-0.000,1.000,-0.000,-0.760,-0.000,-0.649),wait=3},
{cf=CFrame.new(-131.550,14.565,-5555.763,0.078,-0.000,0.997,0.000,1.000,0.000,-0.997,-0.000,0.078),wait=3},
{cf=CFrame.new(-155.594,14.686,-5533.936,-0.569,-0.000,0.823,-0.000,1.000,0.000,-0.823,0.000,-0.569),wait=3},
{cf=CFrame.new(-178.456,19.743,-5572.148,0.858,-0.000,0.513,-0.000,1.000,0.000,-0.513,-0.000,0.858),wait=3},
{cf=CFrame.new(-252.770,24.010,-5649.508,0.708,0.000,0.707,-0.000,1.000,-0.000,-0.707,0.000,0.708),wait=3},
{cf=CFrame.new(-255.405,26.465,-5653.895,0.843,0.000,0.538,-0.000,1.000,-0.000,-0.538,0.000,0.843),wait=3},
{cf=CFrame.new(-265.540,33.679,-5670.801,0.857,-0.000,0.515,-0.000,1.000,0.000,-0.515,-0.000,0.857),wait=3},
{cf=CFrame.new(-275.239,34.298,-5675.969,0.203,0.000,0.979,0.000,1.000,-0.000,-0.979,0.000,0.203),wait=3},
{cf=CFrame.new(-296.946,41.607,-5686.583,0.575,0.000,0.818,-0.000,1.000,-0.000,-0.818,0.000,0.575),wait=3},
{cf=CFrame.new(-320.872,45.796,-5698.369,0.580,0.000,0.815,-0.000,1.000,-0.000,-0.815,0.000,0.580),wait=3},
{cf=CFrame.new(-344.361,51.526,-5733.779,0.896,-0.000,0.444,0.000,1.000,0.000,-0.444,-0.000,0.896),wait=3},
{cf=CFrame.new(-353.601,56.676,-5746.140,0.852,0.000,0.524,-0.000,1.000,-0.000,-0.524,0.000,0.852),wait=3},
{cf=CFrame.new(-370.341,61.676,-5775.803,0.896,0.000,0.444,-0.000,1.000,-0.000,-0.444,0.000,0.896),wait=3},
{cf=CFrame.new(-383.925,64.613,-5803.199,0.896,0.000,0.444,-0.000,1.000,-0.000,-0.444,0.000,0.896),wait=3},
{cf=CFrame.new(-394.207,69.028,-5834.952,0.975,0.000,0.223,0.000,1.000,-0.000,-0.223,0.000,0.975),wait=3},
{cf=CFrame.new(-413.803,74.268,-5908.298,0.997,0.000,0.075,0.000,1.000,-0.000,-0.075,0.000,0.997),wait=3},
{cf=CFrame.new(-412.728,79.169,-5929.748,0.927,-0.000,-0.374,-0.000,1.000,-0.000,0.374,0.000,0.927),wait=3},
{cf=CFrame.new(-407.008,83.193,-5943.036,0.919,0.000,-0.395,-0.000,1.000,0.000,0.395,-0.000,0.919),wait=3},
{cf=CFrame.new(-398.989,90.764,-5961.657,0.918,-0.000,-0.395,0.000,1.000,-0.000,0.395,0.000,0.918),wait=3},
{cf=CFrame.new(-392.264,94.673,-5977.274,0.918,-0.000,-0.395,0.000,1.000,-0.000,0.395,0.000,0.918),wait=3},
{cf=CFrame.new(-375.153,105.268,-6029.912,0.979,0.000,-0.204,0.000,1.000,0.000,0.204,-0.000,0.979),wait=3},
{cf=CFrame.new(-377.462,112.126,-6046.690,0.817,0.000,0.577,0.000,1.000,-0.000,-0.577,0.000,0.817),wait=3},
{cf=CFrame.new(-413.265,116.544,-6062.114,0.396,-0.000,0.918,-0.000,1.000,0.000,-0.918,-0.000,0.396),wait=3},
{cf=CFrame.new(-474.822,135.668,-6067.369,0.117,0.000,0.993,-0.000,1.000,-0.000,-0.993,0.000,0.117),wait=3},
{cf=CFrame.new(-498.057,143.426,-6082.107,0.684,-0.000,0.730,0.000,1.000,0.000,-0.730,-0.000,0.684),wait=3},
{cf=CFrame.new(-511.697,150.912,-6103.052,0.858,0.000,0.514,-0.000,1.000,-0.000,-0.514,0.000,0.858),wait=3},
{cf=CFrame.new(-523.963,158.450,-6130.727,0.961,0.000,0.276,-0.000,1.000,-0.000,-0.276,0.000,0.961),wait=3},
{cf=CFrame.new(-532.788,178.268,-6174.610,0.985,-0.000,0.175,-0.000,1.000,0.000,-0.175,-0.000,0.985),wait=3},
{cf=CFrame.new(-534.256,180.892,-6182.408,0.983,0.000,0.184,-0.000,1.000,-0.000,-0.184,0.000,0.983),wait=3},
{cf=CFrame.new(-536.037,187.343,-6191.876,0.983,0.000,0.185,-0.000,1.000,-0.000,-0.185,0.000,0.983),wait=3},
{cf=CFrame.new(-568.454,196.752,-6237.592,0.827,-0.000,0.562,0.000,1.000,0.000,-0.562,-0.000,0.827),wait=3},
{cf=CFrame.new(-612.055,212.635,-6308.493,0.880,0.000,0.474,0.000,1.000,-0.000,-0.474,0.000,0.880),wait=3},
{cf=CFrame.new(-625.774,221.763,-6338.160,-0.908,0.000,0.419,0.000,1.000,-0.000,-0.419,-0.000,-0.908),wait=3},
{cf=CFrame.new(-637.195,233.398,-6368.387,0.935,0.000,0.354,0.000,1.000,-0.000,-0.354,0.000,0.935),wait=3},
{cf=CFrame.new(-642.933,237.813,-6387.967,-0.971,-0.000,0.240,-0.000,1.000,-0.000,-0.240,-0.000,-0.971),wait=3},
{cf=CFrame.new(-638.527,243.332,-6428.347,0.973,0.000,-0.230,-0.000,1.000,0.000,0.230,-0.000,0.973),wait=3},
{cf=CFrame.new(-635.317,249.733,-6453.059,0.988,0.000,0.155,0.000,1.000,-0.000,-0.155,0.000,0.988),wait=3},
{cf=CFrame.new(-642.230,264.901,-6484.945,0.977,-0.000,0.212,-0.000,1.000,0.000,-0.212,-0.000,0.977),wait=3},
{cf=CFrame.new(-655.425,279.056,-6507.521,0.863,-0.000,0.505,-0.000,1.000,0.000,-0.505,-0.000,0.863),wait=3},
{cf=CFrame.new(-699.593,284.119,-6508.603,0.077,0.000,0.997,-0.000,1.000,-0.000,-0.997,0.000,0.077),wait=3},
{cf=CFrame.new(-746.118,284.456,-6512.840,0.215,0.000,0.977,-0.000,1.000,-0.000,-0.977,0.000,0.215),wait=3,scan=true},
{cf=CFrame.new(-691.587,283.656,-6534.346,0.348,-0.000,-0.937,0.000,1.000,-0.000,0.937,0.000,0.348),wait=3,scan=true},
{cf=CFrame.new(-696.135,282.274,-6521.291,-0.678,-0.000,0.735,0.000,1.000,0.000,-0.735,0.000,-0.678),wait=3},
{cf=CFrame.new(-557.778,283.911,-6581.709,0.755,-0.000,0.655,0.000,1.000,0.000,-0.655,-0.000,0.755),wait=3,scan=true},
{cf=CFrame.new(-551.280,290.366,-6583.763,0.420,-0.000,-0.908,-0.000,1.000,-0.000,0.908,0.000,0.420),wait=3},
{cf=CFrame.new(-525.404,271.260,-6594.313,0.372,0.000,-0.928,0.000,1.000,0.000,0.928,-0.000,0.372),wait=3},
{cf=CFrame.new(-506.838,223.916,-6601.735,0.371,0.000,-0.929,0.000,1.000,0.000,0.929,-0.000,0.371),wait=3},
{cf=CFrame.new(-492.077,141.683,-6607.635,0.371,0.000,-0.929,0.000,1.000,0.000,0.929,-0.000,0.371),wait=3},
{cf=CFrame.new(-480.101,45.941,-6612.422,0.371,-0.000,-0.929,-0.000,1.000,-0.000,0.929,0.000,0.371),wait=3},
{cf=CFrame.new(-459.100,23.764,-6618.247,0.289,-0.000,0.957,0.000,1.000,0.000,-0.957,0.000,0.289),wait=3},
{cf=CFrame.new(-449.617,28.788,-6623.441,0.506,-0.000,-0.862,-0.000,1.000,-0.000,0.862,0.000,0.506),wait=3},
{cf=CFrame.new(-435.331,10.196,-6631.242,0.481,0.000,-0.877,-0.000,1.000,0.000,0.877,-0.000,0.481),wait=3},
{cf=CFrame.new(-423.808,15.535,-6637.507,0.500,-0.000,-0.866,0.000,1.000,-0.000,0.866,0.000,0.500),wait=3},
{cf=CFrame.new(-407.310,14.331,-6643.897,0.279,-0.000,-0.960,-0.000,1.000,-0.000,0.960,0.000,0.279),wait=3},
{cf=CFrame.new(-388.960,14.885,-6649.111,0.272,0.000,-0.962,0.000,1.000,0.000,0.962,-0.000,0.272),wait=3},
{cf=CFrame.new(-374.338,14.316,-6652.719,0.190,-0.000,-0.982,0.000,1.000,-0.000,0.982,0.000,0.190),wait=3},
{cf=CFrame.new(-355.052,14.263,-6656.069,0.173,0.000,-0.985,0.000,1.000,0.000,0.985,-0.000,0.173),wait=3},
{cf=CFrame.new(-335.962,13.329,-6659.385,0.173,0.000,-0.985,0.000,1.000,0.000,0.985,-0.000,0.173),wait=3},
{cf=CFrame.new(-317.956,12.310,-6662.512,0.173,0.000,-0.985,0.000,1.000,0.000,0.985,-0.000,0.173),wait=3},
{cf=CFrame.new(-289.522,14.259,-6658.636,-0.131,-0.000,-0.991,0.000,1.000,-0.000,0.991,-0.000,-0.131),wait=3},
{cf=CFrame.new(-266.136,9.123,-6655.762,-0.119,0.169,-0.978,-0.001,0.985,0.170,0.993,0.021,-0.118),wait=3},
{cf=CFrame.new(-241.933,14.403,-6652.787,-0.120,0.000,-0.993,0.000,1.000,0.000,0.993,0.000,-0.120),wait=3},
{cf=CFrame.new(-224.180,14.425,-6650.605,-0.120,0.000,-0.993,0.000,1.000,0.000,0.993,0.000,-0.120),wait=3},
{cf=CFrame.new(-205.354,14.871,-6648.291,-0.120,-0.000,-0.993,0.000,1.000,-0.000,0.993,-0.000,-0.120),wait=3},
{cf=CFrame.new(-27.848,18.750,-6619.269,-0.257,-0.000,-0.966,0.000,1.000,-0.000,0.966,-0.000,-0.257),wait=3},
{cf=CFrame.new(7.632,15.074,-6591.969,-0.609,0.000,-0.793,-0.000,1.000,0.000,0.793,0.000,-0.609),wait=3},
{cf=CFrame.new(16.898,26.980,-6587.726,-0.418,0.000,-0.909,-0.000,1.000,0.000,0.909,0.000,-0.418),wait=3},
{cf=CFrame.new(31.842,45.474,-6580.875,-0.416,-0.000,-0.909,0.000,1.000,-0.000,0.909,-0.000,-0.416),wait=3},
{cf=CFrame.new(39.694,45.483,-6574.243,-0.642,0.000,-0.767,0.000,1.000,0.000,0.767,0.000,-0.642),wait=3},
{cf=CFrame.new(61.127,56.953,-6556.133,-0.645,-0.000,-0.764,0.000,1.000,-0.000,0.764,-0.000,-0.645),wait=3},
{cf=CFrame.new(70.257,55.918,-6548.416,0.698,-0.000,0.716,-0.000,1.000,0.000,-0.716,-0.000,0.698),wait=3},
{cf=CFrame.new(109.164,57.238,-6515.554,-0.645,0.000,-0.764,-0.000,1.000,0.000,0.764,0.000,-0.645),wait=3,scan=true},
{cf=CFrame.new(117.362,62.132,-6508.631,-0.645,-0.000,-0.764,0.000,1.000,-0.000,0.764,-0.000,-0.645),wait=3},
{cf=CFrame.new(144.365,54.597,-6485.827,-0.645,0.000,-0.764,-0.000,1.000,0.000,0.764,0.000,-0.645),wait=3},
{cf=CFrame.new(164.992,40.853,-6468.395,-0.639,-0.000,-0.769,-0.000,1.000,-0.000,0.769,-0.000,-0.639),wait=3},
{cf=CFrame.new(174.947,25.455,-6459.992,-0.645,-0.000,-0.764,-0.000,1.000,-0.000,0.764,-0.000,-0.645),wait=3},
{cf=CFrame.new(233.723,24.998,-6410.369,-0.645,-0.000,-0.764,-0.000,1.000,-0.000,0.764,-0.000,-0.645),wait=3,scan=true},
{cf=CFrame.new(239.806,24.594,-6320.257,-0.998,-0.000,-0.067,0.000,1.000,-0.000,0.067,-0.000,-0.998),wait=3},
{cf=CFrame.new(271.716,28.125,-6278.827,-0.792,0.000,-0.611,0.000,1.000,0.000,0.611,0.000,-0.792),wait=3},
{cf=CFrame.new(271.733,32.230,-6258.438,-0.997,-0.000,0.080,-0.000,1.000,0.000,-0.080,0.000,-0.997),wait=3},
{cf=CFrame.new(305.896,32.400,-5975.511,-0.992,0.000,-0.129,-0.000,1.000,0.000,0.129,0.000,-0.992),wait=3,scan=true},
{cf=CFrame.new(289.227,44.037,-5938.938,-0.977,0.000,0.212,0.000,1.000,-0.000,-0.212,-0.000,-0.977),wait=3},
{cf=CFrame.new(286.358,47.788,-5924.968,-0.979,0.000,0.202,-0.000,1.000,-0.000,-0.202,-0.000,-0.979),wait=3},
{cf=CFrame.new(282.993,50.288,-5908.577,-0.979,0.000,0.202,0.000,1.000,-0.000,-0.202,-0.000,-0.979),wait=3},
{cf=CFrame.new(283.210,51.606,-5782.253,-0.982,-0.000,-0.190,-0.000,1.000,-0.000,0.190,-0.000,-0.982),wait=3},
{cf=CFrame.new(288.394,54.980,-5755.499,-0.982,-0.000,-0.190,-0.000,1.000,-0.000,0.190,-0.000,-0.982),wait=3},
{cf=CFrame.new(320.398,56.912,-5668.851,-0.963,-0.000,-0.270,-0.000,1.000,-0.000,0.270,-0.000,-0.963),wait=3,scan=true},
{cf=CFrame.new(321.027,56.539,-5589.265,-1.000,-0.000,0.011,-0.000,1.000,-0.000,-0.011,-0.000,-1.000),wait=3},
{cf=CFrame.new(405.449,57.230,-5540.662,-0.385,-0.000,-0.923,0.000,1.000,-0.000,0.923,-0.000,-0.385),wait=3},
{cf=CFrame.new(451.489,60.156,-5556.717,0.330,0.000,-0.944,0.000,1.000,0.000,0.944,-0.000,0.330),wait=3},
{cf=CFrame.new(457.728,65.065,-5558.895,0.955,0.000,0.298,-0.000,1.000,-0.000,-0.298,0.000,0.955),wait=3},
{cf=CFrame.new(515.197,69.085,-5579.038,0.330,-0.000,-0.944,0.000,1.000,-0.000,0.944,0.000,0.330),wait=3,scan=true},
{cf=CFrame.new(561.583,72.943,-5595.349,0.330,0.000,-0.944,-0.000,1.000,0.000,0.944,-0.000,0.330),wait=3},
{cf=CFrame.new(575.025,57.983,-5600.069,0.330,0.000,-0.944,-0.000,1.000,0.000,0.944,-0.000,0.330),wait=3},
{cf=CFrame.new(688.449,58.004,-5639.871,0.759,-0.000,0.651,-0.000,1.000,0.000,-0.651,-0.000,0.759),wait=3},
{cf=CFrame.new(700.667,61.124,-5644.137,0.345,-0.000,-0.939,-0.000,1.000,-0.000,0.939,0.000,0.345),wait=3},
{cf=CFrame.new(788.341,58.548,-5679.406,0.411,0.000,-0.912,-0.000,1.000,0.000,0.912,-0.000,0.411),wait=3},
{cf=CFrame.new(767.347,61.080,-5670.929,-0.654,0.000,0.756,0.000,1.000,-0.000,-0.756,-0.000,-0.654),wait=3},
{cf=CFrame.new(779.264,64.259,-5685.662,0.780,0.000,-0.626,0.000,1.000,0.000,0.626,-0.000,0.780),wait=3},
{cf=CFrame.new(786.968,59.176,-5695.178,0.777,-0.000,-0.629,-0.000,1.000,-0.000,0.629,0.000,0.777),wait=3},
{cf=CFrame.new(795.388,56.451,-5705.984,0.535,0.000,-0.845,0.000,1.000,0.000,0.845,-0.000,0.535),wait=3},
{cf=CFrame.new(807.168,61.234,-5712.072,0.459,0.000,-0.888,-0.000,1.000,0.000,0.888,-0.000,0.459),wait=3},
{cf=CFrame.new(819.479,44.990,-5718.434,0.459,0.000,-0.889,0.000,1.000,0.000,0.889,-0.000,0.459),wait=3},
{cf=CFrame.new(835.567,42.004,-5726.748,0.459,-0.000,-0.889,-0.000,1.000,-0.000,0.889,0.000,0.459),wait=3},
{cf=CFrame.new(851.801,35.162,-5735.136,0.459,0.000,-0.889,0.000,1.000,0.000,0.889,-0.000,0.459),wait=3},
{cf=CFrame.new(905.751,29.645,-5762.526,0.452,-0.000,-0.892,0.000,1.000,-0.000,0.892,0.000,0.452),wait=3},
{cf=CFrame.new(934.492,37.620,-5777.086,0.452,-0.000,-0.892,0.000,1.000,-0.000,0.892,0.000,0.452),wait=3},
{cf=CFrame.new(943.809,45.454,-5781.809,0.452,0.000,-0.892,-0.000,1.000,0.000,0.892,-0.000,0.452),wait=3},
{cf=CFrame.new(956.570,51.808,-5788.275,0.452,-0.000,-0.892,0.000,1.000,-0.000,0.892,0.000,0.452),wait=3},
{cf=CFrame.new(1016.427,53.072,-5888.897,0.888,-0.000,-0.459,0.000,1.000,-0.000,0.459,0.000,0.888),wait=3,scan=true},
{cf=CFrame.new(991.311,53.101,-5847.120,-0.431,-0.000,0.902,-0.000,1.000,0.000,-0.902,0.000,-0.431),wait=3},
{cf=CFrame.new(975.640,50.325,-5839.636,-0.431,-0.000,0.902,-0.000,1.000,0.000,-0.902,0.000,-0.431),wait=3},
{cf=CFrame.new(957.583,51.950,-5831.020,-0.431,0.000,0.902,0.000,1.000,-0.000,-0.902,-0.000,-0.431),wait=3},
{cf=CFrame.new(943.026,34.037,-5824.074,-0.431,-0.000,0.902,-0.000,1.000,0.000,-0.902,0.000,-0.431),wait=3},
{cf=CFrame.new(931.581,37.802,-5818.620,-0.431,0.000,0.902,0.000,1.000,-0.000,-0.902,-0.000,-0.431),wait=3},
{cf=CFrame.new(908.312,30.499,-5780.453,-0.955,0.000,0.296,-0.000,1.000,-0.000,-0.296,-0.000,-0.955),wait=3},
{cf=CFrame.new(902.293,23.332,-5715.083,-0.998,-0.000,0.057,-0.000,1.000,0.000,-0.057,0.000,-0.998),wait=3},
{cf=CFrame.new(900.265,26.687,-5679.798,-0.998,0.000,0.057,0.000,1.000,-0.000,-0.057,-0.000,-0.998),wait=3},
{cf=CFrame.new(897.104,39.926,-5624.798,-0.998,-0.000,0.057,-0.000,1.000,0.000,-0.057,0.000,-0.998),wait=3},
{cf=CFrame.new(897.319,45.150,-5622.986,-0.999,-0.000,-0.042,-0.000,1.000,-0.000,0.042,-0.000,-0.999),wait=3},
{cf=CFrame.new(898.458,47.669,-5615.577,-0.989,-0.000,-0.145,-0.000,1.000,-0.000,0.145,-0.000,-0.989),wait=3},
{cf=CFrame.new(900.384,49.955,-5603.070,-0.988,-0.000,-0.152,0.000,1.000,-0.000,0.152,-0.000,-0.988),wait=3},
{cf=CFrame.new(902.443,53.471,-5589.701,-0.988,-0.000,-0.152,0.000,1.000,-0.000,0.152,-0.000,-0.988),wait=3},
{cf=CFrame.new(897.848,53.125,-5536.062,-0.990,-0.000,0.139,0.000,1.000,0.000,-0.139,0.000,-0.990),wait=3},
{cf=CFrame.new(875.576,52.998,-5440.743,-0.967,0.000,0.255,-0.000,1.000,-0.000,-0.255,-0.000,-0.967),wait=3,scan=true},
{cf=CFrame.new(861.110,55.057,-5334.411,-0.995,0.000,-0.103,0.000,1.000,0.000,0.103,0.000,-0.995),wait=3},
{cf=CFrame.new(867.679,47.773,-5308.747,-0.909,-0.000,-0.417,-0.000,1.000,-0.000,0.417,-0.000,-0.909),wait=3},
{cf=CFrame.new(877.756,40.297,-5287.022,-0.907,-0.000,-0.421,0.000,1.000,-0.000,0.421,-0.000,-0.907),wait=3},
{cf=CFrame.new(886.135,35.532,-5268.957,-0.907,-0.000,-0.421,0.000,1.000,-0.000,0.421,-0.000,-0.907),wait=3},
{cf=CFrame.new(891.092,33.186,-5251.046,-0.999,-0.000,-0.052,-0.000,1.000,-0.000,0.052,-0.000,-0.999),wait=3},
{cf=CFrame.new(891.502,26.005,-5229.395,-1.000,0.000,-0.019,0.000,1.000,0.000,0.019,0.000,-1.000),wait=3},
{cf=CFrame.new(891.851,22.344,-5210.937,-1.000,-0.000,-0.019,-0.000,1.000,-0.000,0.019,-0.000,-1.000),wait=3},
{cf=CFrame.new(897.682,20.665,-5209.324,0.982,0.000,0.191,-0.000,1.000,-0.000,-0.191,0.000,0.982),wait=3},
{cf=CFrame.new(899.990,21.419,-5168.752,-1.000,0.000,-0.014,0.000,1.000,0.000,0.014,0.000,-1.000),wait=3},
{cf=CFrame.new(847.837,20.786,-5120.301,-0.660,0.000,0.751,-0.000,1.000,-0.000,-0.751,-0.000,-0.660),wait=3},
{cf=CFrame.new(853.168,25.257,-5087.987,-0.983,0.000,-0.184,0.000,1.000,0.000,0.184,0.000,-0.983),wait=3},
{cf=CFrame.new(855.894,28.368,-5073.451,0.303,0.000,0.953,0.000,1.000,-0.000,-0.953,0.000,0.303),wait=3},
{cf=CFrame.new(869.548,26.943,-5000.444,-0.983,-0.000,-0.184,0.000,1.000,-0.000,0.184,-0.000,-0.983),wait=3},
{cf=CFrame.new(868.013,30.709,-4989.142,0.960,0.000,-0.279,-0.000,1.000,0.000,0.279,-0.000,0.960),wait=3},
{cf=CFrame.new(864.509,20.716,-4964.485,-0.990,-0.000,0.141,0.000,1.000,0.000,-0.141,0.000,-0.990),wait=3},
{cf=CFrame.new(894.677,18.619,-4937.646,-0.664,-0.000,-0.747,-0.000,1.000,-0.000,0.747,-0.000,-0.664),wait=3},
{cf=CFrame.new(887.707,14.773,-4900.541,-0.977,-0.000,0.211,-0.000,1.000,0.000,-0.211,0.000,-0.977),wait=3},
{cf=CFrame.new(898.718,14.692,-4885.807,-0.801,0.000,-0.598,0.000,1.000,0.000,0.598,0.000,-0.801),wait=3},
{cf=CFrame.new(891.201,14.621,-4855.026,-0.969,0.000,0.245,-0.000,1.000,-0.000,-0.245,-0.000,-0.969),wait=3},
},
["Desert Island"]={
{cf=CFrame.new(765.314,16.770,3378.930,-0.756,0.000,-0.654,-0.000,1.000,0.000,0.654,0.000,-0.756),wait=3},
{cf=CFrame.new(826.652,15.404,3440.401,-0.686,0.000,-0.727,0.000,1.000,0.000,0.727,0.000,-0.686),wait=3},
{cf=CFrame.new(824.452,17.241,3490.479,-0.999,-0.000,0.045,-0.000,1.000,0.000,-0.045,0.000,-0.999),wait=3},
{cf=CFrame.new(856.664,27.436,3488.402,0.112,0.000,-0.994,-0.000,1.000,0.000,0.994,-0.000,0.112),wait=3},
{cf=CFrame.new(888.550,40.973,3484.816,0.112,-0.000,-0.994,0.000,1.000,-0.000,0.994,0.000,0.112),wait=3},
{cf=CFrame.new(928.446,53.075,3492.304,-0.185,-0.000,-0.983,-0.000,1.000,-0.000,0.983,-0.000,-0.185),wait=3},
{cf=CFrame.new(950.450,57.584,3496.433,-0.185,0.000,-0.983,0.000,1.000,0.000,0.983,0.000,-0.185),wait=3},
{cf=CFrame.new(972.553,64.138,3497.299,0.091,-0.000,-0.996,-0.000,1.000,-0.000,0.996,0.000,0.091),wait=3},
{cf=CFrame.new(987.501,65.628,3493.795,-0.523,0.000,0.852,0.000,1.000,-0.000,-0.852,-0.000,-0.523),wait=3},
{cf=CFrame.new(1059.083,64.998,3473.621,0.272,0.000,-0.962,0.000,1.000,0.000,0.962,-0.000,0.272),wait=3,scan=true},
{cf=CFrame.new(1063.280,68.479,3565.565,-0.998,-0.000,-0.061,-0.000,1.000,-0.000,0.061,-0.000,-0.998),wait=3},
{cf=CFrame.new(1064.469,52.681,3585.026,-0.998,-0.000,-0.061,-0.000,1.000,-0.000,0.061,-0.000,-0.998),wait=3},
{cf=CFrame.new(1065.304,56.368,3598.693,-0.998,0.000,-0.061,0.000,1.000,0.000,0.061,0.000,-0.998),wait=3},
{cf=CFrame.new(1065.961,39.423,3609.436,-0.998,0.000,-0.061,0.000,1.000,0.000,0.061,0.000,-0.998),wait=3},
{cf=CFrame.new(1066.885,42.175,3624.568,-0.998,-0.000,-0.061,-0.000,1.000,-0.000,0.061,-0.000,-0.998),wait=3},
{cf=CFrame.new(1067.922,17.203,3641.526,-0.998,0.000,-0.061,0.000,1.000,0.000,0.061,0.000,-0.998),wait=3},
{cf=CFrame.new(1070.252,15.397,3679.624,-0.998,-0.000,-0.061,-0.000,1.000,-0.000,0.061,-0.000,-0.998),wait=3},
{cf=CFrame.new(1086.683,15.401,3687.134,-0.422,0.000,-0.907,-0.000,1.000,0.000,0.907,0.000,-0.422),wait=3,scan=true},
{cf=CFrame.new(1231.299,15.404,3674.859,0.099,-0.000,-0.995,0.000,1.000,-0.000,0.995,0.000,0.099),wait=3},
{cf=CFrame.new(1237.876,15.404,3677.779,-0.370,0.000,-0.929,0.000,1.000,0.000,0.929,0.000,-0.370),wait=3},
{cf=CFrame.new(1430.798,15.404,3814.046,-0.599,0.000,-0.801,-0.000,1.000,0.000,0.801,0.000,-0.599),wait=3},
{cf=CFrame.new(1626.299,15.404,4091.792,-0.822,0.000,-0.569,-0.000,1.000,0.000,0.569,0.000,-0.822),wait=3},
{cf=CFrame.new(1729.707,15.404,4134.228,-0.424,-0.000,-0.906,0.000,1.000,-0.000,0.906,-0.000,-0.424),wait=3,scan=true},
{cf=CFrame.new(1794.851,16.879,4238.805,-0.890,0.000,-0.456,0.000,1.000,0.000,0.456,0.000,-0.890),wait=3,scan=true},
{cf=CFrame.new(1828.883,17.446,4341.385,-0.963,0.000,-0.269,0.000,1.000,0.000,0.269,0.000,-0.963),wait=3},
{cf=CFrame.new(1814.123,20.705,4374.971,-0.778,0.000,0.628,0.000,1.000,-0.000,-0.628,-0.000,-0.778),wait=3},
{cf=CFrame.new(1778.508,22.527,4399.090,-0.501,0.000,0.865,-0.000,1.000,-0.000,-0.865,-0.000,-0.501),wait=3},
{cf=CFrame.new(1744.999,16.963,4418.495,-0.501,-0.000,0.865,0.000,1.000,0.000,-0.865,0.000,-0.501),wait=3},
{cf=CFrame.new(1706.708,17.560,4431.280,-0.269,0.000,0.963,-0.000,1.000,-0.000,-0.963,-0.000,-0.269),wait=3},
{cf=CFrame.new(1614.391,16.531,4452.652,-0.218,-0.000,0.976,-0.000,1.000,0.000,-0.976,0.000,-0.218),wait=3},
{cf=CFrame.new(1549.891,15.404,4454.329,0.028,0.000,1.000,-0.000,1.000,-0.000,-1.000,0.000,0.028),wait=3},
{cf=CFrame.new(1509.030,16.428,4359.333,0.975,0.000,0.224,-0.000,1.000,-0.000,-0.224,0.000,0.975),wait=3},
{cf=CFrame.new(1500.720,16.823,4323.080,0.975,0.000,0.224,-0.000,1.000,-0.000,-0.224,0.000,0.975),wait=3},
{cf=CFrame.new(1473.430,15.404,4203.844,0.975,-0.000,0.224,0.000,1.000,0.000,-0.224,-0.000,0.975),wait=3,scan=true},
{cf=CFrame.new(1499.819,17.232,4117.698,0.931,-0.000,-0.364,0.000,1.000,-0.000,0.364,0.000,0.931),wait=3},
{cf=CFrame.new(1504.719,21.098,4105.169,0.931,0.000,-0.364,-0.000,1.000,0.000,0.364,-0.000,0.931),wait=3},
{cf=CFrame.new(1431.264,27.034,4091.648,0.090,-0.000,0.996,-0.000,1.000,0.000,-0.996,-0.000,0.090),wait=3},
{cf=CFrame.new(1438.300,34.266,4078.573,0.470,0.000,-0.883,-0.000,1.000,0.000,0.883,-0.000,0.470),wait=3},
{cf=CFrame.new(1457.233,24.378,4068.516,0.470,-0.000,-0.883,-0.000,1.000,-0.000,0.883,0.000,0.470),wait=3},
{cf=CFrame.new(1502.849,15.595,4037.094,0.623,-0.000,-0.782,-0.000,1.000,-0.000,0.782,0.000,0.623),wait=3},
{cf=CFrame.new(1509.039,16.678,4009.934,0.962,0.000,-0.273,0.000,1.000,0.000,0.273,-0.000,0.962),wait=3},
{cf=CFrame.new(1491.584,23.417,4010.098,-0.275,-0.000,0.961,0.000,1.000,0.000,-0.961,0.000,-0.275),wait=3},
{cf=CFrame.new(1480.301,32.380,4014.731,-0.480,0.000,0.877,0.000,1.000,-0.000,-0.877,-0.000,-0.480),wait=3},
{cf=CFrame.new(1470.075,42.179,4020.670,0.717,-0.000,-0.697,0.000,1.000,-0.000,0.697,0.000,0.717),wait=3},
{cf=CFrame.new(1458.579,48.422,4029.491,-0.601,0.000,0.799,0.000,1.000,-0.000,-0.799,-0.000,-0.601),wait=3},
{cf=CFrame.new(1434.083,73.073,4048.274,-0.609,0.000,0.794,-0.000,1.000,-0.000,-0.794,-0.000,-0.609),wait=3},
{cf=CFrame.new(1423.538,83.434,4054.224,-0.361,0.000,0.933,-0.000,1.000,-0.000,-0.933,-0.000,-0.361),wait=3},
{cf=CFrame.new(1389.645,104.793,4066.503,-0.341,0.000,0.940,0.000,1.000,-0.000,-0.940,-0.000,-0.341),wait=3},
{cf=CFrame.new(1361.516,115.806,4060.526,0.391,0.000,0.920,0.000,1.000,-0.000,-0.920,0.000,0.391),wait=3},
{cf=CFrame.new(1314.937,118.323,4025.566,0.727,-0.000,0.687,-0.000,1.000,0.000,-0.687,-0.000,0.727),wait=3},
{cf=CFrame.new(1301.721,125.651,3986.959,0.973,0.000,0.231,-0.000,1.000,-0.000,-0.231,0.000,0.973),wait=3},
{cf=CFrame.new(1191.027,124.664,3903.070,0.558,-0.000,0.830,-0.000,1.000,0.000,-0.830,-0.000,0.558),wait=3},
{cf=CFrame.new(903.407,130.381,3936.281,-0.114,0.000,0.993,0.000,1.000,-0.000,-0.993,-0.000,-0.114),wait=3},
{cf=CFrame.new(796.548,125.196,3948.629,-0.114,-0.000,0.993,-0.000,1.000,0.000,-0.993,0.000,-0.114),wait=3,scan=true},
{cf=CFrame.new(654.136,124.948,4021.699,-0.490,0.000,0.872,0.000,1.000,-0.000,-0.872,-0.000,-0.490),wait=3},
{cf=CFrame.new(644.190,130.094,4027.297,-0.490,-0.000,0.872,-0.000,1.000,0.000,-0.872,0.000,-0.490),wait=3},
{cf=CFrame.new(606.793,131.489,4048.344,-0.490,0.000,0.872,0.000,1.000,-0.000,-0.872,-0.000,-0.490),wait=3},
{cf=CFrame.new(541.357,125.157,4085.175,-0.490,0.000,0.872,0.000,1.000,-0.000,-0.872,-0.000,-0.490),wait=3},
{cf=CFrame.new(537.801,125.199,4133.395,-0.993,-0.000,0.115,0.000,1.000,0.000,-0.115,0.000,-0.993),wait=3},
{cf=CFrame.new(547.510,129.388,4153.640,-0.859,0.000,-0.512,-0.000,1.000,0.000,0.512,0.000,-0.859),wait=3},
{cf=CFrame.new(560.707,125.212,4175.483,-0.856,0.000,-0.517,-0.000,1.000,0.000,0.517,0.000,-0.856),wait=3},
{cf=CFrame.new(568.482,122.679,4188.344,-0.856,0.000,-0.517,-0.000,1.000,0.000,0.517,0.000,-0.856),wait=3},
{cf=CFrame.new(580.269,79.395,4207.826,-0.856,-0.000,-0.517,0.000,1.000,-0.000,0.517,-0.000,-0.856),wait=3},
{cf=CFrame.new(588.573,16.832,4221.555,-0.856,0.000,-0.517,-0.000,1.000,0.000,0.517,0.000,-0.856),wait=3},
{cf=CFrame.new(558.251,17.403,4262.942,-0.805,0.000,0.593,0.000,1.000,-0.000,-0.593,-0.000,-0.805),wait=3},
{cf=CFrame.new(478.573,16.130,4353.213,-0.738,0.000,0.675,0.000,1.000,-0.000,-0.675,-0.000,-0.738),wait=3},
{cf=CFrame.new(424.594,15.404,4412.195,-0.738,0.000,0.675,0.000,1.000,-0.000,-0.675,-0.000,-0.738),wait=3,scan=true},
{cf=CFrame.new(537.241,15.404,4567.441,-0.759,0.000,-0.651,0.000,1.000,0.000,0.651,0.000,-0.759),wait=3},
{cf=CFrame.new(636.323,15.543,4579.425,0.012,0.000,-1.000,-0.000,1.000,0.000,1.000,-0.000,0.012),wait=3},
{cf=CFrame.new(622.887,21.309,4554.842,0.857,-0.000,0.515,-0.000,1.000,0.000,-0.515,-0.000,0.857),wait=3,scan=true},
{cf=CFrame.new(599.814,45.767,4516.501,0.857,-0.000,0.515,-0.000,1.000,0.000,-0.515,-0.000,0.857),wait=3},
{cf=CFrame.new(581.286,55.720,4485.672,0.857,-0.000,0.515,-0.000,1.000,0.000,-0.515,-0.000,0.857),wait=3},
{cf=CFrame.new(573.672,60.574,4473.022,0.857,-0.000,0.515,-0.000,1.000,0.000,-0.515,-0.000,0.857),wait=3},
{cf=CFrame.new(549.612,78.614,4433.053,0.857,-0.000,0.515,-0.000,1.000,0.000,-0.515,-0.000,0.857),wait=3},
{cf=CFrame.new(560.589,103.045,4383.811,0.886,-0.000,-0.463,0.000,1.000,-0.000,0.463,0.000,0.886),wait=3},
{cf=CFrame.new(595.926,121.114,4353.174,0.573,-0.000,-0.820,-0.000,1.000,-0.000,0.820,0.000,0.573),wait=3},
{cf=CFrame.new(610.970,127.898,4345.115,0.882,-0.000,-0.471,0.000,1.000,-0.000,0.471,0.000,0.882),wait=3},
{cf=CFrame.new(717.611,124.998,4351.101,0.006,0.000,-1.000,-0.000,1.000,0.000,1.000,-0.000,0.006),wait=3,scan=true},
{cf=CFrame.new(902.361,125.222,4350.198,0.006,0.000,-1.000,-0.000,1.000,0.000,1.000,-0.000,0.006),wait=3},
{cf=CFrame.new(1207.385,125.154,4217.953,0.399,-0.000,-0.917,-0.000,1.000,-0.000,0.917,0.000,0.399),wait=3,scan=true},
{cf=CFrame.new(1219.119,132.282,4213.267,0.264,-0.000,-0.964,-0.000,1.000,-0.000,0.964,0.000,0.264),wait=3},
{cf=CFrame.new(1227.967,140.467,4215.274,0.958,-0.000,-0.288,0.000,1.000,-0.000,0.288,0.000,0.958),wait=3},
{cf=CFrame.new(1247.118,137.900,4208.701,0.794,-0.000,-0.608,-0.000,1.000,-0.000,0.608,0.000,0.794),wait=3},
{cf=CFrame.new(1275.223,139.039,4180.366,0.787,0.000,-0.616,0.000,1.000,0.000,0.616,-0.000,0.787),wait=3},
{cf=CFrame.new(1280.081,139.596,4174.205,1.000,0.000,0.016,-0.000,1.000,0.000,-0.016,-0.000,1.000),wait=3,scan=true},
{cf=CFrame.new(1275.927,130.496,4162.114,0.983,-0.000,0.185,-0.000,1.000,0.000,-0.185,-0.000,0.983),wait=3},
{cf=CFrame.new(1282.636,134.921,4153.595,0.798,-0.000,-0.602,0.000,1.000,-0.000,0.602,0.000,0.798),wait=3},
{cf=CFrame.new(1286.374,128.951,4148.851,0.642,0.000,0.766,-0.000,1.000,-0.000,-0.766,0.000,0.642),wait=3},
{cf=CFrame.new(1296.497,125.321,4135.957,0.787,-0.000,-0.617,0.000,1.000,-0.000,0.617,0.000,0.787),wait=3},
{cf=CFrame.new(1312.807,85.391,4129.171,0.124,-0.000,-0.992,-0.000,1.000,-0.000,0.992,0.000,0.124),wait=3},
{cf=CFrame.new(1324.794,26.381,4127.802,0.066,0.000,-0.998,0.000,1.000,0.000,0.998,-0.000,0.066),wait=3},
{cf=CFrame.new(1337.427,30.016,4126.232,0.118,-0.000,-0.993,0.000,1.000,-0.000,0.993,0.000,0.118),wait=3},
{cf=CFrame.new(1471.763,15.404,4329.051,-0.886,0.000,-0.464,0.000,1.000,0.000,0.464,0.000,-0.886),wait=3},
{cf=CFrame.new(1362.468,15.406,4513.748,-0.818,-0.000,0.575,-0.000,1.000,0.000,-0.575,0.000,-0.818),wait=3,scan=true},
{cf=CFrame.new(1162.378,15.404,4597.285,-0.360,-0.000,0.933,-0.000,1.000,0.000,-0.933,0.000,-0.360),wait=3,scan=true},
{cf=CFrame.new(1068.188,15.404,4622.896,-0.076,0.000,0.997,0.000,1.000,-0.000,-0.997,-0.000,-0.076),wait=3},
{cf=CFrame.new(818.641,15.404,4642.458,-0.076,0.000,0.997,0.000,1.000,-0.000,-0.997,-0.000,-0.076),wait=3},
{cf=CFrame.new(440.127,15.404,4561.195,0.218,0.000,0.976,-0.000,1.000,-0.000,-0.976,0.000,0.218),wait=3,scan=true},
{cf=CFrame.new(238.897,15.404,4635.084,-0.376,-0.000,0.927,-0.000,1.000,0.000,-0.927,0.000,-0.376),wait=3},
{cf=CFrame.new(60.877,15.404,4665.220,-0.150,0.000,0.989,-0.000,1.000,-0.000,-0.989,-0.000,-0.150),wait=3},
{cf=CFrame.new(-89.738,15.404,4587.308,0.589,0.000,0.808,0.000,1.000,-0.000,-0.808,0.000,0.589),wait=3,scan=true},
{cf=CFrame.new(-131.545,18.858,4552.682,0.658,-0.000,0.753,0.000,1.000,0.000,-0.753,-0.000,0.658),wait=3},
{cf=CFrame.new(-145.403,34.651,4540.569,0.658,-0.000,0.753,0.000,1.000,0.000,-0.753,-0.000,0.658),wait=3},
{cf=CFrame.new(-152.894,45.921,4534.020,-0.992,0.000,-0.125,0.000,1.000,-0.000,0.125,-0.000,-0.992),wait=3},
{cf=CFrame.new(-172.632,56.981,4516.763,0.658,0.000,0.753,0.000,1.000,-0.000,-0.753,0.000,0.658),wait=3},
{cf=CFrame.new(-182.891,63.682,4507.796,0.658,0.000,0.753,0.000,1.000,-0.000,-0.753,0.000,0.658),wait=3},
{cf=CFrame.new(-192.598,72.653,4499.304,-0.940,-0.000,0.341,-0.000,1.000,0.000,-0.341,0.000,-0.940),wait=3},
{cf=CFrame.new(-200.768,76.968,4492.163,0.636,-0.000,0.772,-0.000,1.000,0.000,-0.772,-0.000,0.636),wait=3},
{cf=CFrame.new(-216.084,77.136,4469.461,0.829,0.000,0.560,0.000,1.000,-0.000,-0.560,0.000,0.829),wait=3,scan=true},
{cf=CFrame.new(-231.044,82.593,4455.042,-0.418,0.000,-0.908,0.000,1.000,0.000,0.908,0.000,-0.418),wait=3},
{cf=CFrame.new(-241.347,80.411,4449.629,0.491,0.000,0.871,0.000,1.000,-0.000,-0.871,0.000,0.491),wait=3},
{cf=CFrame.new(-254.079,71.298,4442.949,0.466,0.000,0.885,-0.000,1.000,-0.000,-0.885,0.000,0.466),wait=3},
{cf=CFrame.new(-272.492,61.171,4433.271,0.466,-0.000,0.885,0.000,1.000,0.000,-0.885,-0.000,0.466),wait=3},
{cf=CFrame.new(-283.547,51.601,4427.473,0.466,0.000,0.885,-0.000,1.000,-0.000,-0.885,0.000,0.466),wait=3},
{cf=CFrame.new(-299.977,42.408,4418.845,0.466,-0.000,0.885,0.000,1.000,0.000,-0.885,-0.000,0.466),wait=3},
{cf=CFrame.new(-311.550,23.167,4412.774,0.466,0.000,0.885,-0.000,1.000,-0.000,-0.885,0.000,0.466),wait=3},
{cf=CFrame.new(-329.388,15.377,4403.412,0.466,-0.000,0.885,0.000,1.000,0.000,-0.885,-0.000,0.466),wait=3},
{cf=CFrame.new(-342.197,21.291,4396.686,0.466,-0.000,0.885,0.000,1.000,0.000,-0.885,-0.000,0.466),wait=3},
{cf=CFrame.new(-354.988,24.819,4389.973,0.466,0.000,0.885,-0.000,1.000,-0.000,-0.885,0.000,0.466),wait=3},
{cf=CFrame.new(-397.826,23.552,4367.419,0.466,0.000,0.885,-0.000,1.000,-0.000,-0.885,0.000,0.466),wait=3},
{cf=CFrame.new(-463.841,35.955,4332.635,0.466,-0.000,0.885,0.000,1.000,0.000,-0.885,-0.000,0.466),wait=3},
{cf=CFrame.new(-553.998,33.643,4323.487,0.100,-0.000,0.995,-0.000,1.000,0.000,-0.995,-0.000,0.100),wait=3},
{cf=CFrame.new(-568.348,37.701,4322.025,0.100,0.000,0.995,0.000,1.000,-0.000,-0.995,0.000,0.100),wait=3},
{cf=CFrame.new(-648.925,15.403,4313.934,0.100,0.000,0.995,0.000,1.000,-0.000,-0.995,0.000,0.100),wait=3},
{cf=CFrame.new(-709.282,15.404,4186.047,0.926,0.000,0.377,-0.000,1.000,-0.000,-0.377,0.000,0.926),wait=3,scan=true},
{cf=CFrame.new(-850.598,16.929,4187.103,-0.014,-0.000,1.000,-0.000,1.000,0.000,-1.000,-0.000,-0.014),wait=3,scan=true},
{cf=CFrame.new(-497.741,21.825,4105.502,0.225,-0.000,-0.974,-0.000,1.000,-0.000,0.974,0.000,0.225),wait=3},
{cf=CFrame.new(-431.114,21.490,4083.550,0.332,-0.000,-0.943,0.000,1.000,-0.000,0.943,0.000,0.332),wait=3,scan=true},
{cf=CFrame.new(-420.148,29.253,4058.302,0.917,-0.000,-0.398,0.000,1.000,-0.000,0.398,0.000,0.917),wait=3},
{cf=CFrame.new(-426.398,38.666,4028.788,0.976,-0.000,0.218,-0.000,1.000,0.000,-0.218,-0.000,0.976),wait=3},
{cf=CFrame.new(-431.557,41.016,4005.745,0.976,-0.000,0.218,-0.000,1.000,0.000,-0.218,-0.000,0.976),wait=3},
{cf=CFrame.new(-442.603,51.992,3956.416,0.976,-0.000,0.218,-0.000,1.000,0.000,-0.218,-0.000,0.976),wait=3},
{cf=CFrame.new(-453.435,54.035,3908.048,0.976,0.000,0.218,0.000,1.000,-0.000,-0.218,0.000,0.976),wait=3},
{cf=CFrame.new(-455.867,59.109,3886.017,0.999,0.000,0.034,0.000,1.000,-0.000,-0.034,0.000,0.999),wait=3},
{cf=CFrame.new(-457.812,55.831,3824.898,0.999,0.000,0.032,0.000,1.000,-0.000,-0.032,0.000,0.999),wait=3},
{cf=CFrame.new(-459.035,57.659,3786.495,0.999,-0.000,0.032,-0.000,1.000,0.000,-0.032,-0.000,0.999),wait=3},
{cf=CFrame.new(-460.058,63.265,3754.363,0.999,0.000,0.032,0.000,1.000,-0.000,-0.032,0.000,0.999),wait=3},
{cf=CFrame.new(-454.255,73.818,3735.452,0.826,-0.000,-0.564,-0.000,1.000,-0.000,0.564,0.000,0.826),wait=3},
{cf=CFrame.new(-412.730,73.399,3696.047,0.652,-0.000,-0.758,0.000,1.000,-0.000,0.758,0.000,0.652),wait=3,scan=true},
{cf=CFrame.new(-354.242,68.245,3661.881,0.478,-0.000,-0.879,-0.000,1.000,-0.000,0.879,0.000,0.478),wait=3,scan=true},
{cf=CFrame.new(-161.801,66.760,3581.713,0.372,0.000,-0.928,0.000,1.000,0.000,0.928,-0.000,0.372),wait=3,scan=true},
{cf=CFrame.new(37.951,66.297,3442.640,0.589,0.000,-0.808,-0.000,1.000,0.000,0.808,-0.000,0.589),wait=3},
{cf=CFrame.new(152.513,65.467,3378.819,0.489,0.000,-0.872,0.000,1.000,0.000,0.872,-0.000,0.489),wait=3},
{cf=CFrame.new(244.626,65.430,3350.853,0.243,0.000,-0.970,-0.000,1.000,0.000,0.970,-0.000,0.243),wait=3},
{cf=CFrame.new(259.065,68.721,3347.247,0.243,0.000,-0.970,-0.000,1.000,0.000,0.970,-0.000,0.243),wait=3},
{cf=CFrame.new(290.488,55.285,3339.403,0.243,-0.000,-0.970,0.000,1.000,-0.000,0.970,0.000,0.243),wait=3},
{cf=CFrame.new(339.387,59.552,3348.597,-0.216,0.000,-0.976,0.000,1.000,0.000,0.976,0.000,-0.216),wait=3},
{cf=CFrame.new(359.128,43.087,3352.946,-0.216,-0.000,-0.976,0.000,1.000,-0.000,0.976,-0.000,-0.216),wait=3},
{cf=CFrame.new(399.157,40.754,3361.775,-0.216,0.000,-0.976,-0.000,1.000,0.000,0.976,0.000,-0.216),wait=3},
{cf=CFrame.new(416.423,41.847,3365.583,-0.216,-0.000,-0.976,0.000,1.000,-0.000,0.976,-0.000,-0.216),wait=3},
{cf=CFrame.new(427.549,32.674,3368.032,-0.216,0.000,-0.976,-0.000,1.000,0.000,0.976,0.000,-0.216),wait=3},
{cf=CFrame.new(462.378,15.455,3375.714,-0.216,-0.000,-0.976,0.000,1.000,-0.000,0.976,-0.000,-0.216),wait=3},
{cf=CFrame.new(667.706,15.404,3420.916,-0.216,0.000,-0.976,-0.000,1.000,0.000,0.976,0.000,-0.216),wait=3},
{cf=CFrame.new(732.489,16.998,3381.703,0.518,-0.000,-0.855,0.000,1.000,-0.000,0.855,0.000,0.518),wait=3,scan=true},
{cf=CFrame.new(753.649,16.998,3397.948,-0.609,0.000,-0.793,0.000,1.000,0.000,0.793,0.000,-0.609),wait=3,scan=true},
},
["Glacier Island"]={
{cf=CFrame.new(2676.236,-7.009,255.833,0.705,0.000,-0.709,0.000,1.000,0.000,0.709,0.000,0.705),wait=3},
{cf=CFrame.new(2734.125,-7.002,217.284,0.554,0.000,-0.832,0.000,1.000,0.000,0.832,-0.000,0.554),wait=3},
{cf=CFrame.new(2821.197,-7.209,214.459,0.032,0.000,-0.999,-0.000,1.000,0.000,0.999,-0.000,0.032),wait=3},
{cf=CFrame.new(2857.319,-7.002,186.533,0.612,-0.000,-0.791,-0.000,1.000,-0.000,0.791,0.000,0.612),wait=3},
{cf=CFrame.new(2947.659,-7.004,174.856,0.119,-0.000,-0.993,0.000,1.000,-0.000,0.993,0.000,0.119),wait=3},
{cf=CFrame.new(3003.944,-7.011,180.934,-0.119,-0.000,-0.993,-0.000,1.000,-0.000,0.993,-0.000,-0.119),wait=3},
{cf=CFrame.new(3039.198,-3.311,170.377,0.287,-0.000,-0.958,-0.000,1.000,-0.000,0.958,0.000,0.287),wait=3},
{cf=CFrame.new(3197.027,-3.040,123.099,0.287,-0.000,-0.958,-0.000,1.000,-0.000,0.958,0.000,0.287),wait=3},
{cf=CFrame.new(3233.380,-7.002,112.210,0.287,-0.000,-0.958,-0.000,1.000,-0.000,0.958,0.000,0.287),wait=3},
{cf=CFrame.new(3310.956,-7.002,106.656,0.039,-0.000,-0.999,0.000,1.000,-0.000,0.999,0.000,0.039),wait=3,scan=true},
{cf=CFrame.new(3425.499,-7.002,77.185,0.277,-0.000,-0.961,-0.000,1.000,-0.000,0.961,0.000,0.277),wait=3},
{cf=CFrame.new(3493.532,-7.002,121.625,-0.550,0.000,-0.835,0.000,1.000,0.000,0.835,0.000,-0.550),wait=3},
{cf=CFrame.new(3592.120,-7.002,1.780,0.804,-0.000,-0.594,0.000,1.000,-0.000,0.594,0.000,0.804),wait=3,scan=true},
{cf=CFrame.new(3519.840,-5.436,48.823,-0.551,-0.000,0.834,-0.000,1.000,0.000,-0.834,0.000,-0.551),wait=3},
{cf=CFrame.new(3507.550,-3.275,56.945,-0.551,-0.000,0.834,-0.000,1.000,0.000,-0.834,0.000,-0.551),wait=3},
{cf=CFrame.new(3490.946,-3.023,67.906,-0.551,0.000,0.834,0.000,1.000,-0.000,-0.834,-0.000,-0.551),wait=3},
{cf=CFrame.new(3478.718,-5.423,75.985,-0.551,0.000,0.834,0.000,1.000,-0.000,-0.834,-0.000,-0.551),wait=3},
{cf=CFrame.new(3372.076,-7.002,146.357,-0.551,-0.000,0.834,-0.000,1.000,0.000,-0.834,0.000,-0.551),wait=3},
{cf=CFrame.new(3270.109,-7.002,133.310,0.181,-0.000,0.984,0.000,1.000,0.000,-0.984,-0.000,0.181),wait=3,scan=true},
{cf=CFrame.new(3176.398,-7.002,61.508,0.608,-0.000,0.794,-0.000,1.000,0.000,-0.794,-0.000,0.608),wait=3},
{cf=CFrame.new(3043.297,-7.007,70.069,-0.064,-0.000,0.998,-0.000,1.000,0.000,-0.998,0.000,-0.064),wait=3},
{cf=CFrame.new(2975.721,-7.016,87.272,-0.234,-0.000,0.972,0.000,1.000,0.000,-0.972,0.000,-0.234),wait=3},
{cf=CFrame.new(2906.247,-7.002,41.680,0.548,0.000,0.836,0.000,1.000,-0.000,-0.836,0.000,0.548),wait=3},
{cf=CFrame.new(2844.455,-7.018,45.009,-0.043,0.000,0.999,0.000,1.000,-0.000,-0.999,0.000,-0.043),wait=3},
{cf=CFrame.new(2782.252,-6.763,-47.790,0.831,0.000,0.557,-0.000,1.000,-0.000,-0.557,0.000,0.831),wait=3},
{cf=CFrame.new(2749.583,-7.018,-96.531,0.831,-0.000,0.557,0.000,1.000,0.000,-0.557,-0.000,0.831),wait=3},
{cf=CFrame.new(2747.902,-5.108,-186.218,1.000,0.000,0.007,-0.000,1.000,0.000,-0.007,-0.000,1.000),wait=3},
{cf=CFrame.new(2747.574,-6.993,-230.787,1.000,0.000,0.007,-0.000,1.000,0.000,-0.007,-0.000,1.000),wait=3},
{cf=CFrame.new(2715.485,-7.002,-421.685,0.984,0.000,0.178,-0.000,1.000,-0.000,-0.178,0.000,0.984),wait=3,scan=true},
{cf=CFrame.new(2941.557,-7.018,-446.488,0.094,0.000,-0.996,0.000,1.000,0.000,0.996,-0.000,0.094),wait=3,scan=true},
{cf=CFrame.new(3211.806,-7.018,-471.824,0.094,0.000,-0.996,0.000,1.000,0.000,0.996,-0.000,0.094),wait=3,scan=true},
{cf=CFrame.new(3218.530,-7.018,-607.982,1.000,0.000,-0.030,-0.000,1.000,0.000,0.030,-0.000,1.000),wait=3,scan=true},
{cf=CFrame.new(3154.420,-3.879,-610.773,0.048,0.000,0.999,0.000,1.000,-0.000,-0.999,0.000,0.048),wait=3},
{cf=CFrame.new(3138.524,0.403,-611.542,0.048,0.000,0.999,0.000,1.000,-0.000,-0.999,0.000,0.048),wait=3},
{cf=CFrame.new(3046.372,24.715,-616.006,0.048,0.000,0.999,0.000,1.000,-0.000,-0.999,0.000,0.048),wait=3},
{cf=CFrame.new(2970.443,27.080,-612.467,-0.067,0.000,0.998,-0.000,1.000,-0.000,-0.998,-0.000,-0.067),wait=3,scan=true},
{cf=CFrame.new(2952.455,31.377,-612.219,0.619,-0.000,-0.785,0.000,1.000,-0.000,0.785,0.000,0.619),wait=3},
{cf=CFrame.new(2941.427,26.254,-612.070,0.004,0.000,1.000,0.000,1.000,-0.000,-1.000,0.000,0.004),wait=3},
{cf=CFrame.new(2902.708,27.186,-608.412,-0.068,-0.000,0.998,0.000,1.000,0.000,-0.998,0.000,-0.068),wait=3,scan=true},
{cf=CFrame.new(2858.190,27.180,-598.458,-0.728,0.000,-0.685,0.000,1.000,0.000,0.685,0.000,-0.728),wait=3},
{cf=CFrame.new(2943.297,32.284,-507.733,-0.729,-0.000,-0.685,-0.000,1.000,-0.000,0.685,-0.000,-0.729),wait=3},
{cf=CFrame.new(2955.602,7.112,-494.615,-0.729,0.000,-0.685,0.000,1.000,0.000,0.685,0.000,-0.729),wait=3},
{cf=CFrame.new(2975.414,-7.015,-473.505,-0.729,-0.000,-0.685,-0.000,1.000,-0.000,0.685,-0.000,-0.729),wait=3},
{cf=CFrame.new(2885.803,-7.014,-422.913,-0.480,0.000,0.877,0.000,1.000,-0.000,-0.877,-0.000,-0.480),wait=3},
{cf=CFrame.new(2738.045,-7.014,-428.456,-0.155,0.000,0.988,0.000,1.000,-0.000,-0.988,-0.000,-0.155),wait=3},
{cf=CFrame.new(2689.984,-7.015,-169.360,-0.978,-0.000,0.210,0.000,1.000,0.000,-0.210,0.000,-0.978),wait=3},
{cf=CFrame.new(2548.791,-7.018,-165.239,-0.029,-0.000,1.000,0.000,1.000,0.000,-1.000,0.000,-0.029),wait=3},
{cf=CFrame.new(2518.042,-4.592,-137.896,-0.665,-0.000,0.747,-0.000,1.000,0.000,-0.747,0.000,-0.665),wait=3,scan=true},
{cf=CFrame.new(2437.599,-7.051,-66.339,-0.665,0.000,0.747,0.000,1.000,-0.000,-0.747,-0.000,-0.665),wait=3,scan=true},
{cf=CFrame.new(2411.059,-0.490,-146.192,0.949,-0.000,0.315,-0.000,1.000,0.000,-0.315,-0.000,0.949),wait=3},
{cf=CFrame.new(2405.056,3.911,-164.243,0.949,0.000,0.315,0.000,1.000,-0.000,-0.315,0.000,0.949),wait=3},
{cf=CFrame.new(2402.218,6.111,-193.086,0.002,-0.000,1.000,0.000,1.000,0.000,-1.000,0.000,0.002),wait=3},
{cf=CFrame.new(2432.676,7.810,-237.103,0.822,0.000,-0.569,0.000,1.000,0.000,0.569,-0.000,0.822),wait=3},
{cf=CFrame.new(2439.053,11.694,-246.319,0.822,-0.000,-0.569,-0.000,1.000,-0.000,0.569,0.000,0.822),wait=3},
{cf=CFrame.new(2539.970,-7.002,-392.198,0.822,-0.000,-0.569,-0.000,1.000,-0.000,0.569,0.000,0.822),wait=3},
{cf=CFrame.new(2521.198,-7.002,-531.892,0.990,0.000,0.139,0.000,1.000,-0.000,-0.139,0.000,0.990),wait=3,scan=true},
{cf=CFrame.new(2358.794,-7.033,-475.976,-0.325,-0.000,0.946,-0.000,1.000,0.000,-0.946,0.000,-0.325),wait=3,scan=true},
{cf=CFrame.new(2293.057,-7.007,-554.501,0.854,0.000,0.520,0.000,1.000,-0.000,-0.520,0.000,0.854),wait=3,scan=true},
{cf=CFrame.new(2289.933,-7.004,-708.987,0.180,0.000,0.984,0.000,1.000,-0.000,-0.984,0.000,0.180),wait=3},
{cf=CFrame.new(2229.310,-7.007,-714.524,0.091,0.000,0.996,0.000,1.000,-0.000,-0.996,0.000,0.091),wait=3},
{cf=CFrame.new(2215.887,-7.002,-811.916,1.000,-0.000,-0.017,0.000,1.000,-0.000,0.017,0.000,1.000),wait=3},
{cf=CFrame.new(2277.980,-7.004,-894.261,0.761,-0.000,-0.649,0.000,1.000,-0.000,0.649,0.000,0.761),wait=3},
{cf=CFrame.new(2334.595,-5.632,-1027.091,0.893,-0.000,-0.449,-0.000,1.000,-0.000,0.449,0.000,0.893),wait=3},
{cf=CFrame.new(2343.502,5.943,-1081.918,0.996,0.000,-0.095,0.000,1.000,0.000,0.095,-0.000,0.996),wait=3},
{cf=CFrame.new(2400.839,19.636,-1107.629,0.227,0.000,-0.974,0.000,1.000,0.000,0.974,-0.000,0.227),wait=3},
{cf=CFrame.new(2431.486,20.436,-1237.649,0.994,-0.000,0.107,0.000,1.000,0.000,-0.107,-0.000,0.994),wait=3,scan=true},
{cf=CFrame.new(2342.883,17.099,-1270.193,0.035,0.000,0.999,0.000,1.000,-0.000,-0.999,0.000,0.035),wait=3,scan=true},
{cf=CFrame.new(2323.689,18.074,-1267.424,-0.138,0.000,0.990,0.000,1.000,-0.000,-0.990,-0.000,-0.138),wait=3},
{cf=CFrame.new(2306.938,-5.427,-1265.093,-0.138,0.000,0.990,0.000,1.000,-0.000,-0.990,-0.000,-0.138),wait=3},
{cf=CFrame.new(2294.419,-10.504,-1263.351,-0.138,-0.000,0.990,-0.000,1.000,0.000,-0.990,0.000,-0.138),wait=3,scan=true},
{cf=CFrame.new(2292.221,-9.071,-1196.217,-1.000,0.000,-0.016,-0.000,1.000,0.000,0.016,0.000,-1.000),wait=3},
{cf=CFrame.new(2292.949,-9.068,-1153.563,-1.000,0.000,-0.016,-0.000,1.000,0.000,0.016,0.000,-1.000),wait=3},
{cf=CFrame.new(2293.232,-9.186,-1136.968,-1.000,-0.000,-0.016,0.000,1.000,-0.000,0.016,-0.000,-1.000),wait=3},
{cf=CFrame.new(2293.537,-9.482,-1119.172,-1.000,-0.000,-0.016,0.000,1.000,-0.000,0.016,-0.000,-1.000),wait=3},
{cf=CFrame.new(2293.837,-9.868,-1101.576,-1.000,-0.000,-0.016,0.000,1.000,-0.000,0.016,-0.000,-1.000),wait=3},
{cf=CFrame.new(2295.324,-9.108,-1014.503,-1.000,-0.000,-0.016,0.000,1.000,-0.000,0.016,-0.000,-1.000),wait=3},
{cf=CFrame.new(2295.410,-4.693,-1009.197,-1.000,-0.000,-0.016,0.000,1.000,-0.000,0.016,-0.000,-1.000),wait=3},
{cf=CFrame.new(2295.699,-7.018,-991.867,-1.000,0.000,-0.016,-0.000,1.000,0.000,0.016,0.000,-1.000),wait=3},
{cf=CFrame.new(2298.633,-7.498,-819.390,-1.000,0.000,-0.016,-0.000,1.000,0.000,0.016,0.000,-1.000),wait=3},
{cf=CFrame.new(2298.848,-3.637,-806.453,-1.000,0.000,-0.016,-0.000,1.000,0.000,0.016,0.000,-1.000),wait=3},
{cf=CFrame.new(2299.089,-7.052,-792.579,-0.282,0.000,0.959,-0.000,1.000,-0.000,-0.959,-0.000,-0.282),wait=3},
{cf=CFrame.new(2299.642,-7.484,-759.345,-1.000,-0.000,-0.016,-0.000,1.000,-0.000,0.016,-0.000,-1.000),wait=3},
{cf=CFrame.new(2299.857,-3.068,-746.559,-1.000,-0.000,-0.016,-0.000,1.000,-0.000,0.016,-0.000,-1.000),wait=3},
{cf=CFrame.new(2300.127,-7.632,-730.299,-1.000,-0.000,-0.016,-0.000,1.000,-0.000,0.016,-0.000,-1.000),wait=3},
{cf=CFrame.new(2303.780,-7.018,-516.480,-1.000,-0.000,-0.016,-0.000,1.000,-0.000,0.016,-0.000,-1.000),wait=3,scan=true},
{cf=CFrame.new(2498.983,-7.002,-488.605,-0.107,0.000,-0.994,0.000,1.000,0.000,0.994,0.000,-0.107),wait=3,scan=true},
{cf=CFrame.new(2540.251,-7.018,-190.627,-0.996,-0.000,-0.088,-0.000,1.000,-0.000,0.088,-0.000,-0.996),wait=3},
{cf=CFrame.new(2657.419,-7.018,-162.357,-0.234,0.000,-0.972,-0.000,1.000,0.000,0.972,0.000,-0.234),wait=3},
{cf=CFrame.new(2738.106,-7.018,-171.312,-0.049,-0.000,-0.999,0.000,1.000,-0.000,0.999,-0.000,-0.049),wait=3},
{cf=CFrame.new(2857.254,-7.003,-150.617,0.043,0.011,-0.999,-0.012,1.000,0.010,0.999,0.012,0.043),wait=3},
{cf=CFrame.new(2898.074,-7.002,-199.702,0.792,0.000,-0.611,0.000,1.000,0.000,0.611,-0.000,0.792),wait=3},
{cf=CFrame.new(2920.925,7.950,-164.409,-0.942,-0.000,-0.335,0.000,1.000,-0.000,0.335,-0.000,-0.942),wait=3},
{cf=CFrame.new(2930.513,24.309,-110.654,-0.993,0.000,-0.116,-0.000,1.000,0.000,0.116,0.000,-0.993),wait=3},
{cf=CFrame.new(2991.240,24.998,-26.278,-0.810,-0.000,-0.587,-0.000,1.000,-0.000,0.587,-0.000,-0.810),wait=3},
{cf=CFrame.new(3007.230,28.174,-43.082,0.724,-0.000,-0.690,-0.000,1.000,-0.000,0.690,0.000,0.724),wait=3},
{cf=CFrame.new(2998.436,46.758,-118.324,0.993,0.000,0.116,-0.000,1.000,-0.000,-0.116,0.000,0.993),wait=3,scan=true},
{cf=CFrame.new(2979.502,47.874,-173.766,0.946,-0.000,0.324,-0.000,1.000,0.000,-0.324,-0.000,0.946),wait=3,scan=true},
{cf=CFrame.new(2969.640,68.421,-266.718,0.997,0.000,0.081,-0.000,1.000,-0.000,-0.081,0.000,0.997),wait=3},
{cf=CFrame.new(3020.993,79.627,-280.595,-0.115,-0.000,-0.993,0.000,1.000,-0.000,0.993,-0.000,-0.115),wait=3},
{cf=CFrame.new(3119.081,82.592,-182.521,-0.738,-0.000,-0.675,-0.000,1.000,-0.000,0.675,-0.000,-0.738),wait=3,scan=true},
{cf=CFrame.new(3178.172,82.592,-197.896,0.252,0.000,-0.968,0.000,1.000,0.000,0.968,-0.000,0.252),wait=3},
{cf=CFrame.new(3216.849,85.272,-288.682,0.916,0.000,-0.401,-0.000,1.000,0.000,0.401,-0.000,0.916),wait=3,scan=true},
{cf=CFrame.new(3222.837,89.808,-302.345,0.916,0.000,-0.401,-0.000,1.000,0.000,0.401,-0.000,0.916),wait=3},
{cf=CFrame.new(3230.442,100.757,-319.715,0.916,0.000,-0.401,-0.000,1.000,0.000,0.401,-0.000,0.916),wait=3},
{cf=CFrame.new(3241.390,106.796,-344.707,0.916,0.000,-0.401,-0.000,1.000,0.000,0.401,-0.000,0.916),wait=3},
{cf=CFrame.new(3206.188,111.237,-382.968,0.717,0.000,0.697,-0.000,1.000,-0.000,-0.697,0.000,0.717),wait=3},
{cf=CFrame.new(2990.903,116.998,-398.790,0.054,-0.000,0.999,0.000,1.000,0.000,-0.999,-0.000,0.054),wait=3,scan=true},
{cf=CFrame.new(2817.060,116.998,-363.209,-0.188,0.000,0.982,-0.000,1.000,-0.000,-0.982,-0.000,-0.188),wait=3},
{cf=CFrame.new(2752.868,117.030,-354.376,0.101,0.000,0.995,-0.000,1.000,-0.000,-0.995,0.000,0.101),wait=3},
{cf=CFrame.new(2744.769,119.690,-354.261,-0.010,0.000,1.000,-0.000,1.000,-0.000,-1.000,-0.000,-0.010),wait=3},
{cf=CFrame.new(2732.340,115.960,-354.082,-0.014,-0.000,1.000,-0.000,1.000,0.000,-1.000,0.000,-0.014),wait=3},
{cf=CFrame.new(2562.443,116.389,-399.970,1.000,-0.000,-0.002,0.000,1.000,-0.000,0.002,0.000,1.000),wait=3},
{cf=CFrame.new(2562.949,116.373,-606.985,1.000,-0.000,-0.003,0.000,1.000,-0.000,0.003,0.000,1.000),wait=3,scan=true},
{cf=CFrame.new(2563.449,116.373,-811.935,1.000,-0.000,-0.003,0.000,1.000,-0.000,0.003,0.000,1.000),wait=3,scan=true},
{cf=CFrame.new(2613.508,116.389,-861.776,0.941,0.000,0.339,-0.000,1.000,-0.000,-0.339,0.000,0.941),wait=3,scan=true},
{cf=CFrame.new(2553.081,116.436,-1023.860,0.999,-0.000,-0.049,-0.000,1.000,-0.000,0.049,0.000,0.999),wait=3,scan=true},
{cf=CFrame.new(2554.849,116.436,-1069.999,0.995,-0.000,0.097,-0.000,1.000,0.000,-0.097,-0.000,0.995),wait=3,scan=true},
{cf=CFrame.new(2590.712,116.547,-1154.017,0.907,-0.000,-0.422,-0.000,1.000,-0.000,0.422,0.000,0.907),wait=3,scan=true},
{cf=CFrame.new(2615.943,116.436,-1217.488,0.959,0.000,-0.283,-0.000,1.000,0.000,0.283,-0.000,0.959),wait=3,scan=true},
{cf=CFrame.new(2566.376,116.679,-1097.810,-0.892,0.000,0.452,0.000,1.000,-0.000,-0.452,-0.000,-0.892),wait=3},
{cf=CFrame.new(2564.504,116.573,-1004.622,-0.998,-0.000,-0.060,0.000,1.000,-0.000,0.060,-0.000,-0.998),wait=3},
{cf=CFrame.new(2624.772,116.389,-845.158,-0.933,0.000,-0.359,0.000,1.000,0.000,0.359,0.000,-0.933),wait=3},
{cf=CFrame.new(2778.716,133.458,-859.710,0.112,0.000,-0.994,-0.000,1.000,0.000,0.994,0.000,0.112),wait=3},
{cf=CFrame.new(2785.925,143.642,-850.676,-0.778,-0.000,-0.629,-0.000,1.000,-0.000,0.629,-0.000,-0.778),wait=3},
{cf=CFrame.new(2796.896,146.921,-850.018,-0.073,-0.000,-0.997,0.000,1.000,-0.000,0.997,-0.000,-0.073),wait=3},
{cf=CFrame.new(2809.677,146.417,-849.258,-0.060,-0.000,-0.998,-0.000,1.000,-0.000,0.998,0.000,-0.060),wait=3},
{cf=CFrame.new(2894.110,146.795,-844.240,-0.060,-0.000,-0.998,-0.000,1.000,-0.000,0.998,0.000,-0.060),wait=3},
{cf=CFrame.new(2956.083,146.768,-813.812,-0.419,0.000,-0.908,0.000,1.000,0.000,0.908,0.000,-0.419),wait=3,scan=true},
{cf=CFrame.new(3173.067,146.810,-908.138,0.428,-0.000,-0.904,-0.000,1.000,-0.000,0.904,0.000,0.428),wait=3,scan=true},
{cf=CFrame.new(3209.794,146.842,-1029.191,0.813,0.000,-0.583,-0.000,1.000,0.000,0.583,-0.000,0.813),wait=3},
{cf=CFrame.new(3251.793,146.805,-1179.674,0.971,-0.000,-0.241,0.000,1.000,-0.000,0.241,0.000,0.971),wait=3,scan=true},
{cf=CFrame.new(3093.907,146.935,-1239.234,0.201,-0.000,0.980,-0.000,1.000,0.000,-0.980,-0.000,0.201),wait=3,scan=true},
{cf=CFrame.new(2988.701,146.904,-1239.510,-0.999,-0.000,-0.048,0.000,1.000,-0.000,0.048,-0.000,-0.999),wait=3},
{cf=CFrame.new(2994.817,146.777,-1021.242,-1.000,-0.000,-0.018,-0.000,1.000,-0.000,0.018,-0.000,-1.000),wait=3},
{cf=CFrame.new(3089.460,146.776,-880.644,-0.811,-0.000,-0.585,-0.000,1.000,-0.000,0.585,-0.000,-0.811),wait=3},
{cf=CFrame.new(3085.623,146.649,-820.592,-0.984,-0.000,0.178,0.000,1.000,0.000,-0.178,0.000,-0.984),wait=3},
{cf=CFrame.new(3109.182,147.067,-765.554,-0.870,0.000,-0.492,0.000,1.000,0.000,0.492,0.000,-0.870),wait=3,scan=true},
{cf=CFrame.new(3158.032,146.826,-699.055,-0.808,-0.000,-0.589,0.000,1.000,-0.000,0.589,-0.000,-0.808),wait=3},
{cf=CFrame.new(3179.596,147.027,-484.972,-0.997,-0.000,-0.079,-0.000,1.000,-0.000,0.079,-0.000,-0.997),wait=3},
{cf=CFrame.new(3179.688,152.090,-466.695,-1.000,0.000,-0.006,0.000,1.000,0.000,0.006,0.000,-1.000),wait=3},
{cf=CFrame.new(3179.768,128.150,-450.404,-1.000,0.000,-0.006,0.000,1.000,0.000,0.006,0.000,-1.000),wait=3},
{cf=CFrame.new(3179.829,116.998,-437.911,-1.000,-0.000,-0.006,-0.000,1.000,-0.000,0.006,-0.000,-1.000),wait=3},
{cf=CFrame.new(3180.054,113.388,-392.141,-1.000,0.000,-0.006,0.000,1.000,0.000,0.006,0.000,-1.000),wait=3,scan=true},
{cf=CFrame.new(2822.773,116.998,-387.877,-0.006,0.000,1.000,-0.000,1.000,-0.000,-1.000,-0.000,-0.006),wait=3},
{cf=CFrame.new(2753.858,116.675,-372.446,-0.006,0.000,1.000,-0.000,1.000,-0.000,-1.000,-0.000,-0.006),wait=3},
{cf=CFrame.new(2738.415,119.914,-372.358,-0.006,-0.000,1.000,0.000,1.000,0.000,-1.000,0.000,-0.006),wait=3},
{cf=CFrame.new(2722.087,119.471,-372.266,-0.996,-0.000,-0.088,-0.000,1.000,-0.000,0.088,-0.000,-0.996),wait=3},
{cf=CFrame.new(2540.872,116.389,-371.217,-0.006,-0.000,1.000,-0.000,1.000,0.000,-1.000,0.000,-0.006),wait=3},
{cf=CFrame.new(2510.317,115.479,-371.040,-0.006,0.000,1.000,0.000,1.000,-0.000,-1.000,-0.000,-0.006),wait=3},
{cf=CFrame.new(2501.957,119.908,-370.992,-0.006,-0.000,1.000,-0.000,1.000,0.000,-1.000,0.000,-0.006),wait=3},
{cf=CFrame.new(2487.525,116.902,-370.909,-0.006,0.000,1.000,0.000,1.000,-0.000,-1.000,-0.000,-0.006),wait=3},
{cf=CFrame.new(2396.411,116.998,-370.384,-0.006,0.000,1.000,0.000,1.000,-0.000,-1.000,-0.000,-0.006),wait=3},
{cf=CFrame.new(2386.612,116.998,-439.763,0.988,-0.000,0.154,0.000,1.000,0.000,-0.154,-0.000,0.988),wait=3,scan=true},
{cf=CFrame.new(2297.451,116.998,-510.669,0.585,0.000,0.811,0.000,1.000,-0.000,-0.811,0.000,0.585),wait=3,scan=true},
{cf=CFrame.new(2282.423,116.998,-796.184,0.994,-0.000,-0.110,0.000,1.000,-0.000,0.110,0.000,0.994),wait=3,scan=true},
{cf=CFrame.new(2337.267,116.998,-843.984,0.601,-0.000,-0.799,0.000,1.000,-0.000,0.799,0.000,0.601),wait=3,scan=true},
{cf=CFrame.new(2344.396,116.998,-1068.733,1.000,-0.000,0.006,-0.000,1.000,0.000,-0.006,-0.000,1.000),wait=3,scan=true},
{cf=CFrame.new(2427.026,116.998,-1142.260,0.587,-0.000,-0.809,0.000,1.000,-0.000,0.809,0.000,0.587),wait=3,scan=true},
{cf=CFrame.new(2436.768,116.998,-1248.583,0.998,0.000,0.068,-0.000,1.000,-0.000,-0.068,0.000,0.998),wait=3,scan=true},
{cf=CFrame.new(2428.942,116.998,-1146.497,-0.998,-0.000,0.069,-0.000,1.000,-0.000,-0.069,-0.000,-0.998),wait=3},
{cf=CFrame.new(2366.806,116.998,-1097.751,-0.525,0.000,0.851,0.000,1.000,-0.000,-0.851,-0.000,-0.525),wait=3},
{cf=CFrame.new(2338.848,116.998,-849.966,-0.998,-0.000,0.071,0.000,1.000,0.000,-0.071,0.000,-0.998),wait=3,scan=true},
{cf=CFrame.new(2296.041,116.998,-798.681,-0.708,-0.000,0.706,0.000,1.000,0.000,-0.706,0.000,-0.708),wait=3},
{cf=CFrame.new(2283.683,116.998,-520.128,-0.999,0.000,-0.033,-0.000,1.000,0.000,0.033,0.000,-0.999),wait=3},
{cf=CFrame.new(2316.169,116.998,-484.959,-0.577,-0.000,-0.817,0.000,1.000,-0.000,0.817,-0.000,-0.577),wait=3,scan=true},
{cf=CFrame.new(2325.554,117.928,-450.357,-1.000,0.000,0.007,0.000,1.000,-0.000,-0.007,-0.000,-1.000),wait=3},
{cf=CFrame.new(2324.740,146.227,-372.166,-1.000,-0.000,0.011,0.000,1.000,0.000,-0.011,0.000,-1.000),wait=3},
{cf=CFrame.new(2272.242,153.784,-368.520,0.166,0.000,0.986,-0.000,1.000,-0.000,-0.986,0.000,0.166),wait=3},
{cf=CFrame.new(2247.930,164.540,-391.434,0.736,-0.000,0.677,-0.000,1.000,0.000,-0.677,-0.000,0.736),wait=3},
{cf=CFrame.new(2068.328,166.982,-408.932,0.087,0.000,0.996,-0.000,1.000,-0.000,-0.996,0.000,0.087),wait=3,scan=true},
{cf=CFrame.new(2048.420,171.146,-457.138,0.970,-0.000,0.244,-0.000,1.000,0.000,-0.244,-0.000,0.970),wait=3},
{cf=CFrame.new(2053.223,183.678,-518.335,0.991,-0.000,-0.135,0.000,1.000,-0.000,0.135,0.000,0.991),wait=3},
{cf=CFrame.new(2059.165,186.264,-562.156,0.991,-0.000,-0.135,0.000,1.000,-0.000,0.135,0.000,0.991),wait=3,scan=true},
{cf=CFrame.new(2283.722,186.324,-610.517,0.082,-0.000,-0.997,-0.000,1.000,-0.000,0.997,0.000,0.082),wait=3,scan=true},
{cf=CFrame.new(2291.683,186.232,-603.734,-0.634,0.000,-0.774,-0.000,1.000,0.000,0.774,0.000,-0.634),wait=3},
{cf=CFrame.new(2301.008,193.040,-603.059,-0.081,-0.000,-0.997,0.000,1.000,-0.000,0.997,-0.000,-0.081),wait=3},
{cf=CFrame.new(2319.734,186.199,-601.718,-0.071,-0.000,-0.997,0.000,1.000,-0.000,0.997,-0.000,-0.071),wait=3},
{cf=CFrame.new(2513.142,186.232,-587.852,-0.071,-0.000,-0.997,0.000,1.000,-0.000,0.997,-0.000,-0.071),wait=3},
{cf=CFrame.new(2568.048,186.286,-643.622,0.716,0.000,-0.698,0.000,1.000,0.000,0.698,-0.000,0.716),wait=3},
{cf=CFrame.new(2575.471,191.162,-651.265,0.717,-0.000,-0.697,-0.000,1.000,-0.000,0.697,0.000,0.717),wait=3},
{cf=CFrame.new(2593.150,193.364,-667.923,0.717,-0.000,-0.697,0.000,1.000,-0.000,0.697,0.000,0.717),wait=3},
{cf=CFrame.new(2813.471,193.545,-637.485,-0.185,-0.000,-0.983,-0.000,1.000,-0.000,0.983,-0.000,-0.185),wait=3,scan=true},
{cf=CFrame.new(2850.060,193.545,-700.869,0.882,0.000,-0.471,-0.000,1.000,0.000,0.471,-0.000,0.882),wait=3,scan=true},
{cf=CFrame.new(2732.683,193.505,-826.801,0.689,-0.000,0.725,0.000,1.000,0.000,-0.725,-0.000,0.689),wait=3,scan=true},
{cf=CFrame.new(2737.014,193.280,-848.199,0.957,0.000,-0.290,0.000,1.000,0.000,0.290,-0.000,0.957),wait=3},
{cf=CFrame.new(2734.497,204.234,-854.815,0.993,-0.000,0.116,0.000,1.000,-0.000,-0.116,0.000,0.993),wait=3},
{cf=CFrame.new(2732.115,200.545,-875.325,0.993,-0.000,0.116,0.000,1.000,-0.000,-0.116,0.000,0.993),wait=3},
{cf=CFrame.new(2727.256,200.998,-951.251,0.999,0.000,0.047,-0.000,1.000,-0.000,-0.047,0.000,0.999),wait=3,scan=true},
{cf=CFrame.new(2847.630,200.576,-1067.350,0.946,-0.000,-0.323,0.000,1.000,-0.000,0.323,0.000,0.946),wait=3,scan=true},
{cf=CFrame.new(2771.270,201.014,-1037.544,-0.460,0.000,0.888,0.000,1.000,-0.000,-0.888,-0.000,-0.460),wait=3},
{cf=CFrame.new(2746.065,210.080,-1033.464,0.056,0.000,0.998,0.000,1.000,-0.000,-0.998,0.000,0.056),wait=3},
{cf=CFrame.new(2719.753,220.384,-1089.546,0.977,0.000,0.213,0.000,1.000,-0.000,-0.213,0.000,0.977),wait=3},
{cf=CFrame.new(2656.633,224.998,-1132.539,0.303,-0.000,0.953,0.000,1.000,0.000,-0.953,-0.000,0.303),wait=3,scan=true},
{cf=CFrame.new(2616.494,224.998,-1126.170,-0.792,0.000,0.611,0.000,1.000,-0.000,-0.611,-0.000,-0.792),wait=3,scan=true},
{cf=CFrame.new(2610.156,228.518,-1086.948,-0.998,0.000,0.061,-0.000,1.000,-0.000,-0.061,-0.000,-0.998),wait=3},
{cf=CFrame.new(2594.976,247.565,-959.326,-0.985,0.000,0.173,-0.000,1.000,-0.000,-0.173,-0.000,-0.985),wait=3},
{cf=CFrame.new(2571.379,253.996,-929.005,-0.568,0.000,0.823,0.000,1.000,-0.000,-0.823,-0.000,-0.568),wait=3},
{cf=CFrame.new(2526.828,255.217,-919.024,-0.035,-0.000,0.999,-0.000,1.000,0.000,-0.999,0.000,-0.035),wait=3,scan=true},
{cf=CFrame.new(2485.366,256.738,-959.370,0.999,-0.000,-0.053,0.000,1.000,-0.000,0.053,0.000,0.999),wait=3},
{cf=CFrame.new(2489.620,275.343,-1039.783,0.998,0.000,-0.069,-0.000,1.000,0.000,0.069,-0.000,0.998),wait=3},
{cf=CFrame.new(2330.931,276.452,-1169.251,0.499,0.000,0.866,0.000,1.000,-0.000,-0.866,0.000,0.499),wait=3,scan=true},
{cf=CFrame.new(2284.892,275.765,-1253.973,0.938,0.000,0.346,0.000,1.000,-0.000,-0.346,0.000,0.938),wait=3,scan=true},
{cf=CFrame.new(2262.220,278.927,-1109.383,-0.999,-0.000,0.035,0.000,1.000,0.000,-0.035,0.000,-0.999),wait=3,scan=true},
{cf=CFrame.new(2216.098,296.093,-1109.184,0.021,-0.000,1.000,0.000,1.000,0.000,-1.000,0.000,0.021),wait=3},
{cf=CFrame.new(2211.592,314.532,-1192.313,1.000,0.000,0.030,0.000,1.000,-0.000,-0.030,0.000,1.000),wait=3},
{cf=CFrame.new(2204.187,316.969,-1228.674,0.940,0.000,0.340,-0.000,1.000,-0.000,-0.340,0.000,0.940),wait=3},
{cf=CFrame.new(2157.586,326.156,-1249.998,0.334,0.000,0.943,0.000,1.000,-0.000,-0.943,0.000,0.334),wait=3},
{cf=CFrame.new(2084.370,326.483,-1290.561,0.348,0.000,0.938,0.000,1.000,-0.000,-0.938,0.000,0.348),wait=3,scan=true},
{cf=CFrame.new(2002.205,326.370,-1288.075,-0.176,0.000,0.984,0.000,1.000,-0.000,-0.984,-0.000,-0.176),wait=3},
{cf=CFrame.new(1998.519,334.738,-1250.442,-0.998,-0.000,0.055,-0.000,1.000,0.000,-0.055,0.000,-0.998),wait=3},
{cf=CFrame.new(1994.838,349.400,-1183.735,-0.998,0.000,0.055,0.000,1.000,-0.000,-0.055,-0.000,-0.998),wait=3},
{cf=CFrame.new(2043.178,360.961,-1160.664,-0.136,0.000,-0.991,0.000,1.000,0.000,0.991,0.000,-0.136),wait=3,scan=true},
{cf=CFrame.new(2045.917,387.457,-1121.998,0.999,-0.000,-0.049,-0.000,1.000,-0.000,0.049,0.000,0.999),wait=3},
{cf=CFrame.new(2045.360,387.663,-1103.971,-1.000,0.000,0.026,-0.000,1.000,-0.000,-0.026,-0.000,-1.000),wait=3},
{cf=CFrame.new(2044.491,347.288,-1075.513,-1.000,-0.000,0.031,0.000,1.000,0.000,-0.031,0.000,-1.000),wait=3},
{cf=CFrame.new(2043.352,320.474,-1038.599,-1.000,-0.000,0.031,0.000,1.000,0.000,-0.031,0.000,-1.000),wait=3},
{cf=CFrame.new(2042.368,332.069,-1015.708,-0.992,0.000,0.128,0.000,1.000,-0.000,-0.128,-0.000,-0.992),wait=3},
{cf=CFrame.new(2038.646,258.563,-987.450,-0.991,0.000,0.130,-0.000,1.000,-0.000,-0.130,-0.000,-0.991),wait=3},
{cf=CFrame.new(2048.875,255.326,-914.242,-1.000,-0.000,0.010,-0.000,1.000,-0.000,-0.010,-0.000,-1.000),wait=3},
{cf=CFrame.new(2112.187,255.326,-794.146,-0.885,0.000,-0.466,0.000,1.000,0.000,0.466,0.000,-0.885),wait=3,scan=true},
{cf=CFrame.new(2151.802,255.310,-722.375,-0.881,0.000,-0.472,0.000,1.000,-0.000,0.472,-0.000,-0.881),wait=3,scan=true},
{cf=CFrame.new(2128.879,255.314,-675.871,-0.933,0.000,0.360,-0.000,1.000,-0.000,-0.360,-0.000,-0.933),wait=3,scan=true},
{cf=CFrame.new(2122.229,261.809,-659.484,-0.978,0.000,0.209,0.000,1.000,0.000,-0.209,0.000,-0.978),wait=3,scan=true},
{cf=CFrame.new(2115.875,278.200,-644.507,-0.925,0.000,0.380,-0.000,1.000,-0.000,-0.380,-0.000,-0.925),wait=3,scan=true},
{cf=CFrame.new(2101.126,186.264,-603.426,-0.959,0.000,0.284,0.000,1.000,-0.000,-0.284,-0.000,-0.959),wait=3,scan=true},
{cf=CFrame.new(2101.667,181.605,-523.714,-0.997,-0.000,-0.072,-0.000,1.000,-0.000,0.072,-0.000,-0.997),wait=3},
{cf=CFrame.new(2104.937,189.256,-478.030,-0.997,-0.000,-0.072,-0.000,1.000,-0.000,0.072,-0.000,-0.997),wait=3},
{cf=CFrame.new(2108.930,166.979,-421.928,-0.997,0.000,-0.072,0.000,1.000,0.000,0.072,0.000,-0.997),wait=3},
{cf=CFrame.new(2111.401,166.982,-387.132,-0.997,0.000,-0.072,0.000,1.000,0.000,0.072,0.000,-0.997),wait=3,scan=true},
{cf=CFrame.new(2116.589,168.998,-314.079,-0.997,0.000,-0.072,0.000,1.000,0.000,0.072,0.000,-0.997),wait=3,scan=true},
{cf=CFrame.new(2119.681,168.954,-270.555,-0.997,-0.000,-0.072,-0.000,1.000,-0.000,0.072,-0.000,-0.997),wait=3,scan=true},
{cf=CFrame.new(2123.766,181.847,-255.337,-0.968,0.000,-0.251,0.000,1.000,0.000,0.251,0.000,-0.968),wait=3,scan=true},
{cf=CFrame.new(2131.655,127.378,-224.859,-0.968,0.000,-0.250,0.000,1.000,0.000,0.250,0.000,-0.968),wait=3},
{cf=CFrame.new(2136.974,8.970,-204.185,-0.968,-0.000,-0.250,-0.000,1.000,-0.000,0.250,-0.000,-0.968),wait=3},
{cf=CFrame.new(2174.650,18.790,-157.646,-0.773,0.000,-0.634,-0.000,1.000,0.000,0.634,0.000,-0.773),wait=3},
{cf=CFrame.new(2206.018,-6.833,-119.414,-0.773,-0.000,-0.634,0.000,1.000,-0.000,0.634,-0.000,-0.773),wait=3},
{cf=CFrame.new(2285.079,-7.016,-62.839,-0.557,-0.000,-0.831,0.000,1.000,-0.000,0.831,-0.000,-0.557),wait=3,scan=true},
{cf=CFrame.new(2298.257,4.574,-54.009,-0.557,-0.000,-0.831,0.000,1.000,-0.000,0.831,-0.000,-0.557),wait=3,scan=true},
{cf=CFrame.new(2372.971,-10.504,-3.942,-0.557,0.000,-0.831,-0.000,1.000,0.000,0.831,0.000,-0.557),wait=3},
{cf=CFrame.new(2490.805,2.998,87.071,-0.620,-0.000,-0.785,0.000,1.000,-0.000,0.785,-0.000,-0.620),wait=3},
{cf=CFrame.new(2547.929,-7.018,132.215,-0.620,-0.000,-0.785,0.000,1.000,-0.000,0.785,-0.000,-0.620),wait=3},
{cf=CFrame.new(2591.457,-7.018,176.282,-0.724,-0.000,-0.690,0.000,1.000,-0.000,0.690,-0.000,-0.724),wait=3},
{cf=CFrame.new(2603.756,5.535,189.156,-0.724,0.000,-0.690,-0.000,1.000,0.000,0.690,0.000,-0.724),wait=3},
{cf=CFrame.new(2647.583,-7.003,236.092,-0.724,0.000,-0.690,-0.000,1.000,0.000,0.690,0.000,-0.724),wait=3},
{cf=CFrame.new(2674.340,-7.245,274.463,-0.471,0.000,-0.882,0.000,1.000,0.000,0.882,0.000,-0.471),wait=3},
},
["Mountain Island"]={
{cf=CFrame.new(-7473.389,8.998,249.546,0.193,0.000,0.981,-0.000,1.000,-0.000,-0.981,-0.000,0.193),wait=3},
{cf=CFrame.new(-7365.678,25.509,308.961,-0.483,-0.000,-0.875,0.000,1.000,-0.000,0.875,-0.000,-0.483),wait=3},
{cf=CFrame.new(-7311.166,9.927,339.036,-0.483,0.000,-0.876,-0.000,1.000,0.000,0.876,0.000,-0.483),wait=3},
{cf=CFrame.new(-7244.565,31.201,292.230,0.789,0.000,-0.614,0.000,1.000,0.000,0.614,-0.000,0.789),wait=3},
{cf=CFrame.new(-7182.367,55.222,215.095,0.618,-0.000,-0.786,-0.000,1.000,-0.000,0.786,0.000,0.618),wait=3,scan=true},
{cf=CFrame.new(-7158.042,69.645,207.225,0.176,-0.001,-0.984,-0.000,1.000,-0.001,0.984,0.000,0.176),wait=3},
{cf=CFrame.new(-7012.322,138.312,185.192,0.079,0.000,-0.997,-0.000,1.000,0.000,0.997,0.000,0.079),wait=3},
{cf=CFrame.new(-6946.748,146.542,197.993,-0.217,0.000,-0.976,0.000,1.000,0.000,0.976,0.000,-0.217),wait=3},
{cf=CFrame.new(-6854.811,161.339,218.507,-0.218,-0.000,-0.976,-0.000,1.000,-0.000,0.976,-0.000,-0.218),wait=3},
{cf=CFrame.new(-6828.567,161.921,222.624,0.069,-0.000,-0.998,0.000,1.000,-0.000,0.998,-0.000,0.069),wait=3},
{cf=CFrame.new(-6851.294,184.543,155.819,0.950,0.000,0.313,-0.000,1.000,-0.000,-0.313,0.000,0.950),wait=3,scan=true},
{cf=CFrame.new(-6787.717,199.316,177.760,-0.438,0.000,-0.899,-0.000,1.000,0.000,0.899,0.000,-0.438),wait=3,scan=true},
{cf=CFrame.new(-6803.739,218.332,112.589,0.963,0.000,0.270,0.000,1.000,-0.000,-0.270,0.000,0.963),wait=3,scan=true},
{cf=CFrame.new(-6811.905,237.196,30.410,0.998,-0.000,0.062,0.000,1.000,0.000,-0.062,-0.000,0.998),wait=3,scan=true},
{cf=CFrame.new(-6815.981,260.708,-48.273,0.988,-0.000,0.155,0.000,1.000,-0.000,-0.155,0.000,0.988),wait=3,scan=true},
{cf=CFrame.new(-6800.725,276.134,-121.947,0.966,0.000,-0.257,-0.000,1.000,-0.000,0.257,0.000,0.966),wait=3,scan=true},
{cf=CFrame.new(-6695.141,276.888,-55.581,-0.532,0.000,-0.847,0.000,1.000,0.000,0.847,0.000,-0.532),wait=3},
{cf=CFrame.new(-6555.493,276.998,-75.271,0.140,0.000,-0.990,-0.000,1.000,0.000,0.990,-0.000,0.140),wait=3,scan=true},
{cf=CFrame.new(-6587.652,296.496,-15.129,-0.883,0.000,0.469,0.000,1.000,-0.000,-0.469,-0.000,-0.883),wait=3},
{cf=CFrame.new(-6661.140,231.802,89.314,-0.797,0.000,0.604,-0.000,1.000,-0.000,-0.604,-0.000,-0.797),wait=3},
{cf=CFrame.new(-6726.263,245.917,150.313,-0.634,0.000,0.774,0.000,1.000,-0.000,-0.774,-0.000,-0.634),wait=3},
{cf=CFrame.new(-6802.670,200.432,243.009,-0.870,-0.000,0.493,0.000,1.000,0.000,-0.493,0.000,-0.870),wait=3},
{cf=CFrame.new(-6841.192,108.454,311.106,-0.870,0.000,0.492,0.000,1.000,-0.000,-0.492,-0.000,-0.870),wait=3},
{cf=CFrame.new(-6826.439,126.537,389.946,-0.964,0.000,-0.265,0.000,1.000,0.000,0.265,0.000,-0.964),wait=3},
{cf=CFrame.new(-6765.068,10.669,407.993,0.270,-0.000,-0.963,0.000,1.000,-0.000,0.963,0.000,0.270),wait=3,scan=true},
{cf=CFrame.new(-6672.726,25.946,396.275,0.126,0.000,-0.992,0.000,1.000,0.000,0.992,-0.000,0.126),wait=3},
{cf=CFrame.new(-6289.493,24.218,347.648,0.126,0.000,-0.992,0.000,1.000,0.000,0.992,-0.000,0.126),wait=3},
{cf=CFrame.new(-6160.909,8.968,185.185,0.913,0.000,-0.408,0.000,1.000,0.000,0.408,-0.000,0.913),wait=3},
{cf=CFrame.new(-6190.602,28.758,119.712,0.434,0.000,0.901,0.000,1.000,-0.000,-0.901,0.000,0.434),wait=3},
{cf=CFrame.new(-6336.749,33.275,254.555,-0.678,-0.000,0.735,0.000,1.000,0.000,-0.735,0.000,-0.678),wait=3,scan=true},
{cf=CFrame.new(-6202.828,48.484,135.187,0.661,0.000,-0.751,-0.000,1.000,0.000,0.751,-0.000,0.661),wait=3},
{cf=CFrame.new(-6072.105,47.057,35.348,0.495,0.000,-0.869,0.000,1.000,0.000,0.869,-0.000,0.495),wait=3},
{cf=CFrame.new(-5902.494,34.864,26.424,-0.140,-0.000,-0.990,0.000,1.000,-0.000,0.990,-0.000,-0.140),wait=3,scan=true},
{cf=CFrame.new(-5820.319,53.572,38.153,-0.141,-0.000,-0.990,0.000,1.000,-0.000,0.990,-0.000,-0.141),wait=3},
{cf=CFrame.new(-5680.968,55.120,33.565,0.144,-0.000,-0.990,-0.000,1.000,-0.000,0.990,0.000,0.144),wait=3},
{cf=CFrame.new(-5580.112,56.025,-22.515,0.565,0.000,-0.825,-0.000,1.000,0.000,0.825,-0.000,0.565),wait=3,scan=true},
{cf=CFrame.new(-5616.054,76.796,-84.781,0.880,-0.000,0.474,-0.000,1.000,0.000,-0.474,-0.000,0.880),wait=3},
{cf=CFrame.new(-5621.087,96.298,-127.679,1.000,-0.000,-0.007,0.000,1.000,-0.000,0.007,0.000,1.000),wait=3},
{cf=CFrame.new(-5627.784,109.457,-201.745,0.697,0.000,0.717,0.000,1.000,-0.000,-0.717,0.000,0.697),wait=3},
{cf=CFrame.new(-5673.184,114.431,-232.387,0.513,-0.000,0.858,0.000,1.000,0.000,-0.858,0.000,0.513),wait=3},
{cf=CFrame.new(-5718.301,151.421,-168.030,0.364,0.000,-0.932,0.000,1.000,0.000,0.932,-0.000,0.364),wait=3},
{cf=CFrame.new(-5748.836,168.737,-139.230,-0.587,-0.000,0.809,0.000,1.000,0.000,-0.809,0.000,-0.587),wait=3},
{cf=CFrame.new(-5823.439,181.783,-112.814,-0.334,-0.000,0.943,-0.000,1.000,0.000,-0.943,0.000,-0.334),wait=3},
{cf=CFrame.new(-5997.118,169.014,-103.347,0.156,0.000,0.988,-0.000,1.000,-0.000,-0.988,0.000,0.156),wait=3,scan=true},
{cf=CFrame.new(-6053.604,172.998,-174.819,0.973,-0.000,0.230,0.000,1.000,-0.000,-0.230,0.000,0.973),wait=3},
{cf=CFrame.new(-6019.036,172.562,-226.740,0.506,0.000,-0.863,0.000,1.000,0.000,0.863,-0.000,0.506),wait=3},
{cf=CFrame.new(-5888.016,180.747,-264.452,0.231,-0.000,-0.973,0.000,1.000,-0.000,0.973,0.000,0.231),wait=3},
{cf=CFrame.new(-5867.362,192.998,-376.687,0.997,-0.000,0.079,-0.000,1.000,0.000,-0.079,-0.000,0.997),wait=3},
{cf=CFrame.new(-5986.188,195.689,-399.298,-0.046,-0.000,0.999,-0.000,1.000,0.000,-0.999,0.000,-0.046),wait=3},
{cf=CFrame.new(-6020.566,215.035,-400.516,0.881,0.000,0.473,0.000,1.000,-0.000,-0.473,0.000,0.881),wait=3},
{cf=CFrame.new(-6156.188,196.998,-395.222,0.137,-0.000,0.991,-0.000,1.000,0.000,-0.991,-0.000,0.137),wait=3,scan=true},
{cf=CFrame.new(-6143.466,212.729,-292.094,-0.960,0.000,-0.279,-0.000,1.000,0.000,0.279,0.000,-0.960),wait=3,scan=true},
{cf=CFrame.new(-6159.328,188.125,-463.923,0.996,-0.000,0.088,-0.000,1.000,0.000,-0.088,-0.000,0.996),wait=3,scan=true},
{cf=CFrame.new(-6278.164,166.972,-524.682,0.452,-0.000,0.892,0.000,1.000,0.000,-0.892,-0.000,0.452),wait=3,scan=true},
{cf=CFrame.new(-6158.806,187.137,-466.251,-0.419,0.000,-0.908,-0.000,1.000,0.000,0.908,0.000,-0.419),wait=3},
{cf=CFrame.new(-6182.966,196.932,-410.373,-0.910,-0.000,0.414,0.000,1.000,0.000,-0.414,0.000,-0.910),wait=3},
{cf=CFrame.new(-6289.522,208.273,-435.742,0.457,-0.000,0.889,0.000,1.000,0.000,-0.889,-0.000,0.457),wait=3,scan=true},
{cf=CFrame.new(-6382.314,249.519,-500.788,0.574,-0.000,0.819,0.000,1.000,0.000,-0.819,-0.000,0.574),wait=3},
{cf=CFrame.new(-6578.535,281.111,-711.836,0.749,0.000,0.663,0.000,1.000,-0.000,-0.663,0.000,0.749),wait=3},
{cf=CFrame.new(-6560.247,285.113,-751.452,0.979,-0.000,-0.205,-0.000,1.000,-0.000,0.205,0.000,0.979),wait=3},
{cf=CFrame.new(-6554.840,25.261,-762.292,0.919,-0.000,-0.395,0.000,1.000,-0.000,0.395,0.000,0.919),wait=3},
{cf=CFrame.new(-6522.832,40.974,-831.422,0.908,-0.000,-0.420,-0.000,1.000,-0.000,0.420,0.000,0.908),wait=3},
{cf=CFrame.new(-6660.853,10.498,-935.971,0.563,-0.000,0.826,0.000,1.000,0.000,-0.826,-0.000,0.563),wait=3,scan=true},
{cf=CFrame.new(-6926.789,30.103,-1073.106,0.364,-0.000,0.931,-0.000,1.000,0.000,-0.931,-0.000,0.364),wait=3,scan=true},
{cf=CFrame.new(-6970.210,145.093,-1057.155,-0.853,0.000,-0.522,0.000,1.000,-0.000,0.522,-0.000,-0.853),wait=3},
{cf=CFrame.new(-7017.106,102.784,-1051.855,-0.841,0.000,0.541,0.000,1.000,-0.000,-0.541,-0.000,-0.841),wait=3},
{cf=CFrame.new(-7038.230,104.998,-1060.805,0.276,-0.000,0.961,-0.000,1.000,0.000,-0.961,-0.000,0.276),wait=3},
{cf=CFrame.new(-7122.855,108.962,-1084.147,0.266,-0.000,0.964,0.000,1.000,0.000,-0.964,0.000,0.266),wait=3},
{cf=CFrame.new(-7213.614,109.582,-1187.442,0.699,0.000,0.716,0.000,1.000,-0.000,-0.716,0.000,0.699),wait=3,scan=true},
{cf=CFrame.new(-7294.389,116.615,-1224.054,0.329,-0.000,0.944,0.000,1.000,0.000,-0.944,-0.000,0.329),wait=3,scan=true},
{cf=CFrame.new(-7349.729,122.908,-1198.201,-0.441,0.000,0.898,-0.000,1.000,-0.000,-0.898,-0.000,-0.441),wait=3,scan=true},
{cf=CFrame.new(-7372.835,124.549,-1186.771,-0.443,-0.000,0.897,-0.000,1.000,0.000,-0.897,0.000,-0.443),wait=3,scan=true},
{cf=CFrame.new(-7412.562,161.027,-1172.587,-0.369,0.000,0.929,0.000,1.000,-0.000,-0.929,-0.000,-0.369),wait=3},
{cf=CFrame.new(-7412.562,42.722,-1172.587,-0.369,0.000,0.929,0.000,1.000,-0.000,-0.929,-0.000,-0.369),wait=3},
{cf=CFrame.new(-7384.160,33.573,-1046.698,-0.962,-0.000,-0.273,0.000,1.000,-0.000,0.273,-0.000,-0.962),wait=3,scan=true},
{cf=CFrame.new(-7384.160,164.548,-1046.698,-0.962,-0.000,-0.273,0.000,1.000,-0.000,0.273,-0.000,-0.962),wait=3},
{cf=CFrame.new(-7360.919,103.650,-1043.944,-0.136,0.000,-0.991,0.000,1.000,0.000,0.991,-0.000,-0.136),wait=3},
{cf=CFrame.new(-7276.403,104.842,-1009.245,-0.090,0.000,-0.996,-0.000,1.000,0.000,0.996,0.000,-0.090),wait=3,scan=true},
{cf=CFrame.new(-7167.902,122.238,-987.206,-0.308,-0.000,-0.951,-0.000,1.000,-0.000,0.951,-0.000,-0.308),wait=3},
{cf=CFrame.new(-7113.521,132.579,-938.295,-0.788,0.000,-0.616,-0.000,1.000,0.000,0.616,0.000,-0.788),wait=3},
{cf=CFrame.new(-7117.299,132.980,-908.831,-0.997,-0.000,0.073,-0.000,1.000,-0.000,-0.073,-0.000,-0.997),wait=3},
{cf=CFrame.new(-7090.400,132.986,-868.082,-0.838,0.000,-0.546,0.000,1.000,0.000,0.546,0.000,-0.838),wait=3},
{cf=CFrame.new(-7053.779,132.784,-824.780,-0.818,-0.000,-0.575,-0.000,1.000,-0.000,0.575,-0.000,-0.818),wait=3,scan=true},
{cf=CFrame.new(-7056.615,130.582,-804.905,-1.000,0.000,0.017,0.000,1.000,-0.000,-0.017,-0.000,-1.000),wait=3},
{cf=CFrame.new(-7060.044,123.547,-747.629,-0.998,0.000,0.057,0.000,1.000,-0.000,-0.057,-0.000,-0.998),wait=3},
{cf=CFrame.new(-7089.723,128.319,-724.550,-0.631,-0.000,0.776,0.000,1.000,0.000,-0.776,0.000,-0.631),wait=3},
{cf=CFrame.new(-7174.883,129.797,-715.065,-0.111,0.000,0.994,0.000,1.000,-0.000,-0.994,-0.000,-0.111),wait=3,scan=true},
{cf=CFrame.new(-7231.775,120.135,-661.862,-0.683,0.000,0.731,-0.000,1.000,-0.000,-0.731,-0.000,-0.683),wait=3},
{cf=CFrame.new(-7273.699,106.475,-606.481,-0.797,0.000,0.604,0.000,1.000,-0.000,-0.604,-0.000,-0.797),wait=3},
{cf=CFrame.new(-7313.019,97.537,-515.265,-0.977,-0.000,0.212,-0.000,1.000,0.000,-0.212,0.000,-0.977),wait=3,scan=true},
{cf=CFrame.new(-7247.167,111.048,-443.902,-0.706,0.000,-0.708,-0.000,1.000,0.000,0.708,0.000,-0.706),wait=3},
{cf=CFrame.new(-7181.508,178.012,-388.538,-0.652,-0.000,-0.758,-0.000,1.000,-0.000,0.758,0.000,-0.652),wait=3},
{cf=CFrame.new(-7176.396,266.230,-408.596,0.986,-0.000,-0.164,-0.000,1.000,-0.000,0.164,0.000,0.986),wait=3},
{cf=CFrame.new(-7169.514,242.098,-443.881,0.941,0.000,-0.337,0.000,1.000,0.000,0.337,-0.000,0.941),wait=3},
{cf=CFrame.new(-7147.383,334.228,-454.383,0.433,-0.000,-0.902,-0.000,1.000,-0.000,0.902,0.000,0.433),wait=3},
{cf=CFrame.new(-7090.969,383.894,-481.101,0.428,-0.000,-0.904,0.000,1.000,-0.000,0.904,0.000,0.428),wait=3},
{cf=CFrame.new(-7044.739,283.570,-502.983,0.789,-0.000,-0.615,0.000,1.000,-0.000,0.615,0.000,0.789),wait=3},
{cf=CFrame.new(-7031.039,280.076,-498.433,0.990,0.000,0.141,-0.000,1.000,-0.000,-0.141,0.000,0.990),wait=3,scan=true},
{cf=CFrame.new(-6868.391,265.777,-352.804,-0.745,0.000,-0.667,0.000,1.000,0.000,0.667,0.000,-0.745),wait=3,scan=true},
{cf=CFrame.new(-6728.024,282.590,-339.400,-0.044,0.000,-0.999,-0.000,1.000,0.000,0.999,0.000,-0.044),wait=3,scan=true},
{cf=CFrame.new(-6694.735,306.253,-337.256,0.195,-0.000,-0.981,0.000,1.000,-0.000,0.981,-0.000,0.195),wait=3,scan=true},
{cf=CFrame.new(-6671.101,313.567,-324.451,-0.463,-0.000,-0.887,-0.000,1.000,-0.000,0.887,-0.000,-0.463),wait=3,scan=true},
{cf=CFrame.new(-6662.173,320.480,-274.172,-1.000,0.000,0.025,-0.000,1.000,-0.000,-0.025,-0.000,-1.000),wait=3,scan=true},
{cf=CFrame.new(-6703.151,377.948,-287.624,0.538,0.000,0.843,-0.000,1.000,-0.000,-0.843,0.000,0.538),wait=3},
{cf=CFrame.new(-6792.907,464.097,-355.032,0.666,0.000,0.746,0.000,1.000,-0.000,-0.746,0.000,0.666),wait=3},
{cf=CFrame.new(-6871.611,430.170,-435.330,0.755,0.000,0.655,0.000,1.000,-0.000,-0.655,0.000,0.755),wait=3},
{cf=CFrame.new(-6934.593,305.342,-508.032,0.756,0.000,0.655,0.000,1.000,-0.000,-0.655,0.000,0.756),wait=3},
{cf=CFrame.new(-7019.717,272.998,-572.527,0.584,-0.000,0.812,0.000,1.000,0.000,-0.812,-0.000,0.584),wait=3},
{cf=CFrame.new(-7028.851,272.998,-694.324,1.000,0.000,-0.021,0.000,1.000,0.000,0.021,-0.000,1.000),wait=3,scan=true},
{cf=CFrame.new(-7102.700,268.672,-780.332,0.820,0.000,0.573,-0.000,1.000,-0.000,-0.573,0.000,0.820),wait=3,scan=true},
{cf=CFrame.new(-7153.598,356.508,-720.011,-0.997,-0.000,0.083,-0.000,1.000,0.000,-0.083,0.000,-0.997),wait=3},
{cf=CFrame.new(-7174.997,245.061,-704.727,0.812,0.000,0.584,-0.000,1.000,-0.000,-0.584,0.000,0.812),wait=3,scan=true},
{cf=CFrame.new(-7169.724,224.616,-889.596,0.963,-0.000,-0.268,-0.000,1.000,-0.000,0.268,0.000,0.963),wait=3,scan=true},
{cf=CFrame.new(-7219.729,361.577,-744.075,-0.987,-0.000,0.158,0.000,1.000,0.000,-0.158,0.000,-0.987),wait=3},
{cf=CFrame.new(-7304.016,319.370,-589.611,-0.830,0.000,0.558,0.000,1.000,-0.000,-0.558,-0.000,-0.830),wait=3},
{cf=CFrame.new(-7383.763,79.455,-470.946,-0.830,-0.000,0.558,-0.000,1.000,0.000,-0.558,0.000,-0.830),wait=3},
{cf=CFrame.new(-7407.839,169.730,-426.954,-0.870,-0.000,0.494,0.000,1.000,0.000,-0.494,0.000,-0.870),wait=3},
{cf=CFrame.new(-7416.457,58.429,-413.602,-0.842,0.000,0.540,-0.000,1.000,-0.000,-0.540,-0.000,-0.842),wait=3,scan=true},
{cf=CFrame.new(-7477.281,113.238,-414.082,-0.358,0.000,0.934,-0.000,1.000,-0.000,-0.934,-0.000,-0.358),wait=3,scan=true},
{cf=CFrame.new(-7615.367,10.041,-460.118,0.413,0.000,0.911,0.000,1.000,-0.000,-0.911,0.000,0.413),wait=3,scan=true},
{cf=CFrame.new(-7576.290,66.358,-326.240,-0.975,0.000,-0.220,0.000,1.000,0.000,0.220,0.000,-0.975),wait=3},
{cf=CFrame.new(-7538.779,152.992,-189.398,-0.938,-0.000,-0.346,-0.000,1.000,-0.000,0.346,-0.000,-0.938),wait=3},
{cf=CFrame.new(-7485.572,34.531,-45.746,-0.938,0.000,-0.347,-0.000,1.000,0.000,0.347,0.000,-0.938),wait=3},
{cf=CFrame.new(-7478.037,69.359,-24.633,-0.931,-0.000,-0.364,-0.000,1.000,-0.000,0.364,-0.000,-0.931),wait=3},
{cf=CFrame.new(-7462.581,150.045,73.685,-0.990,0.000,-0.139,0.000,1.000,0.000,0.139,0.000,-0.990),wait=3},
{cf=CFrame.new(-7467.603,8.998,242.171,-0.955,0.000,0.295,0.000,1.000,0.000,-0.295,0.000,-0.955),wait=3},
},
["Jungle Island"]={
{cf=CFrame.new(2832.306,14.404,2206.414,-0.777,0.000,-0.629,0.000,1.000,0.000,0.629,0.000,-0.777),wait=3},
{cf=CFrame.new(2854.572,34.130,2207.837,-0.071,-0.000,-0.997,0.000,1.000,-0.000,0.997,-0.000,-0.071),wait=3},
{cf=CFrame.new(2909.759,40.764,2193.988,0.380,0.000,-0.925,-0.000,1.000,0.000,0.925,-0.000,0.380),wait=3},
{cf=CFrame.new(2965.241,57.533,2181.916,0.126,0.000,-0.992,-0.000,1.000,0.000,0.992,-0.000,0.126),wait=3},
{cf=CFrame.new(3018.506,68.525,2175.167,0.126,-0.000,-0.992,0.000,1.000,-0.000,0.992,0.000,0.126),wait=3},
{cf=CFrame.new(3073.524,74.035,2205.525,-0.706,-0.000,-0.708,0.000,1.000,-0.000,0.708,-0.000,-0.706),wait=3},
{cf=CFrame.new(3104.748,57.345,2252.869,-0.111,-0.000,-0.994,-0.000,1.000,-0.000,0.994,-0.000,-0.111),wait=3},
{cf=CFrame.new(3131.396,78.622,2284.278,-0.760,-0.000,-0.650,0.000,1.000,-0.000,0.650,-0.000,-0.760),wait=3},
{cf=CFrame.new(3179.919,14.883,2361.990,-0.893,0.000,-0.450,-0.000,1.000,0.000,0.450,0.000,-0.893),wait=3,scan=true},
{cf=CFrame.new(3162.290,33.658,2391.399,-0.863,0.000,0.505,-0.000,1.000,-0.000,-0.505,-0.000,-0.863),wait=3},
{cf=CFrame.new(3135.124,32.570,2480.051,-0.988,-0.000,0.157,-0.000,1.000,0.000,-0.157,0.000,-0.988),wait=3},
{cf=CFrame.new(3156.689,29.874,2573.692,-0.904,-0.000,-0.427,0.000,1.000,-0.000,0.427,-0.000,-0.904),wait=3},
{cf=CFrame.new(3239.550,34.829,2631.097,-0.457,0.000,-0.890,-0.000,1.000,0.000,0.890,0.000,-0.457),wait=3},
{cf=CFrame.new(3309.341,27.771,2700.929,-0.801,-0.000,-0.598,-0.000,1.000,-0.000,0.598,-0.000,-0.801),wait=3},
{cf=CFrame.new(3343.634,39.456,2760.860,-0.907,0.000,-0.421,0.000,1.000,0.000,0.421,0.000,-0.907),wait=3},
{cf=CFrame.new(3357.052,55.961,2790.040,-0.908,-0.000,-0.418,0.000,1.000,-0.000,0.418,-0.000,-0.908),wait=3},
{cf=CFrame.new(3389.168,65.667,2832.168,-0.612,-0.000,-0.791,0.000,1.000,-0.000,0.791,-0.000,-0.612),wait=3,scan=true},
{cf=CFrame.new(3417.196,34.422,2863.441,-0.997,0.000,0.077,0.000,1.000,-0.000,-0.077,-0.000,-0.997),wait=3},
{cf=CFrame.new(3420.385,43.773,2951.446,-0.989,-0.000,-0.148,-0.000,1.000,-0.000,0.148,-0.000,-0.989),wait=3},
{cf=CFrame.new(3401.276,50.154,2977.957,-0.669,-0.000,0.743,-0.000,1.000,0.000,-0.743,0.000,-0.669),wait=3},
{cf=CFrame.new(3342.276,56.011,3018.015,-0.587,0.000,0.810,0.000,1.000,-0.000,-0.810,-0.000,-0.587),wait=3},
{cf=CFrame.new(3290.304,15.363,3055.725,-0.587,0.000,0.809,0.000,1.000,-0.000,-0.809,-0.000,-0.587),wait=3},
{cf=CFrame.new(3266.140,35.550,3090.248,-0.868,0.000,0.497,0.000,1.000,-0.000,-0.497,-0.000,-0.868),wait=3},
{cf=CFrame.new(3260.052,51.111,3119.127,-0.991,-0.000,-0.131,0.000,1.000,-0.000,0.131,-0.000,-0.991),wait=3},
{cf=CFrame.new(3225.916,52.566,3225.795,-0.891,-0.000,0.455,0.000,1.000,0.000,-0.455,0.000,-0.891),wait=3},
{cf=CFrame.new(3205.280,58.205,3287.421,-0.953,0.000,0.302,-0.000,1.000,-0.000,-0.302,-0.000,-0.953),wait=3},
{cf=CFrame.new(3183.116,77.842,3355.745,-0.951,0.000,0.309,-0.000,1.000,-0.000,-0.309,-0.000,-0.951),wait=3},
{cf=CFrame.new(3156.078,96.159,3439.096,-0.951,0.000,0.309,-0.000,1.000,-0.000,-0.309,-0.000,-0.951),wait=3},
{cf=CFrame.new(3159.852,76.908,3445.706,-0.981,-0.000,-0.196,-0.000,1.000,0.000,0.196,0.000,-0.981),wait=3,scan=true},
{cf=CFrame.new(3074.561,92.967,3452.498,-0.078,0.000,0.997,0.000,1.000,-0.000,-0.997,0.000,-0.078),wait=3},
{cf=CFrame.new(2987.288,91.369,3459.305,-0.078,-0.000,0.997,0.000,1.000,0.000,-0.997,0.000,-0.078),wait=3},
{cf=CFrame.new(2896.855,66.583,3454.898,0.088,0.000,0.996,-0.000,1.000,-0.000,-0.996,0.000,0.088),wait=3},
{cf=CFrame.new(2820.771,42.303,3438.101,0.280,-0.000,0.960,0.000,1.000,0.000,-0.960,-0.000,0.280),wait=3,scan=true},
{cf=CFrame.new(2824.785,57.191,3401.962,0.951,-0.000,-0.308,-0.000,1.000,-0.000,0.308,0.000,0.951),wait=3},
{cf=CFrame.new(2855.653,16.610,3316.377,0.941,0.000,-0.339,-0.000,1.000,0.000,0.339,-0.000,0.941),wait=3},
{cf=CFrame.new(3037.843,15.404,3031.146,0.834,-0.000,-0.552,-0.000,1.000,-0.000,0.552,0.000,0.834),wait=3},
{cf=CFrame.new(3221.993,15.404,2971.001,0.303,0.000,-0.953,0.000,1.000,0.000,0.953,-0.000,0.303),wait=3},
{cf=CFrame.new(3363.525,15.404,3056.737,-0.544,-0.000,-0.839,0.000,1.000,-0.000,0.839,-0.000,-0.544),wait=3},
{cf=CFrame.new(3693.666,15.426,3194.981,-0.448,0.000,-0.894,0.000,1.000,-0.000,0.894,-0.000,-0.448),wait=3},
{cf=CFrame.new(3715.242,34.396,3282.922,-0.972,0.000,-0.234,0.000,1.000,0.000,0.234,0.000,-0.972),wait=3},
{cf=CFrame.new(3725.503,40.935,3330.273,-0.999,-0.000,-0.041,-0.000,1.000,-0.000,0.041,-0.000,-0.999),wait=3},
{cf=CFrame.new(3719.163,54.756,3401.763,-0.985,0.000,0.172,0.000,1.000,-0.000,-0.172,-0.000,-0.985),wait=3},
{cf=CFrame.new(3727.179,58.791,3528.535,-0.988,-0.000,-0.154,0.000,1.000,-0.000,0.154,-0.000,-0.988),wait=3},
{cf=CFrame.new(3805.649,41.039,3633.923,-0.888,-0.000,-0.460,-0.000,1.000,-0.000,0.460,-0.000,-0.888),wait=3},
{cf=CFrame.new(3817.546,17.645,3710.809,-0.999,0.000,-0.034,0.000,1.000,0.000,0.034,0.000,-0.999),wait=3,scan=true},
{cf=CFrame.new(3717.544,15.404,3960.481,-0.921,-0.000,0.390,-0.000,1.000,0.000,-0.390,0.000,-0.921),wait=3},
{cf=CFrame.new(3661.239,17.004,4201.638,-0.984,-0.000,0.180,-0.000,1.000,0.000,-0.180,0.000,-0.984),wait=3},
{cf=CFrame.new(3627.967,15.404,4334.581,-0.965,-0.000,0.264,-0.000,1.000,0.000,-0.264,0.000,-0.965),wait=3},
{cf=CFrame.new(3709.939,15.404,4395.411,-0.471,-0.000,-0.882,-0.000,1.000,-0.000,0.882,-0.000,-0.471),wait=3},
{cf=CFrame.new(3862.436,15.404,4294.426,0.637,-0.000,-0.771,0.000,1.000,-0.000,0.771,0.000,0.637),wait=3,scan=true},
{cf=CFrame.new(4041.680,15.724,4355.308,-0.473,0.000,-0.881,-0.000,1.000,0.000,0.881,0.000,-0.473),wait=3},
{cf=CFrame.new(4049.542,187.704,4346.626,0.757,0.000,-0.653,0.000,1.000,0.000,0.653,-0.000,0.757),wait=3},
{cf=CFrame.new(4096.279,119.595,4273.327,0.843,-0.000,-0.538,0.000,1.000,-0.000,0.538,0.000,0.843),wait=3},
{cf=CFrame.new(4128.778,263.291,4236.380,0.742,-0.000,-0.670,-0.000,1.000,-0.000,0.670,0.000,0.742),wait=3},
{cf=CFrame.new(4232.564,190.202,4122.646,0.769,0.000,-0.639,0.000,1.000,0.000,0.639,-0.000,0.769),wait=3,scan=true},
{cf=CFrame.new(4267.999,288.436,4032.603,0.993,-0.000,-0.115,0.000,1.000,-0.000,0.115,0.000,0.993),wait=3},
{cf=CFrame.new(4278.130,120.524,3919.932,0.996,-0.000,-0.089,0.000,1.000,-0.000,0.089,0.000,0.996),wait=3},
{cf=CFrame.new(4278.201,124.144,3670.461,1.000,-0.000,0.010,0.000,1.000,0.000,-0.010,-0.000,1.000),wait=3},
{cf=CFrame.new(4246.987,120.998,3354.763,0.993,0.000,0.122,-0.000,1.000,-0.000,-0.122,0.000,0.993),wait=3,scan=true},
{cf=CFrame.new(4195.251,121.150,3185.693,0.954,0.000,0.299,0.000,1.000,-0.000,-0.299,0.000,0.954),wait=3},
{cf=CFrame.new(4175.487,236.842,3122.694,0.954,-0.000,0.299,-0.000,1.000,0.000,-0.299,-0.000,0.954),wait=3},
{cf=CFrame.new(4100.352,38.558,2883.125,0.954,0.000,0.299,0.000,1.000,-0.000,-0.299,0.000,0.954),wait=3},
{cf=CFrame.new(4083.051,32.998,2827.994,0.954,-0.000,0.299,-0.000,1.000,0.000,-0.299,-0.000,0.954),wait=3,scan=true},
{cf=CFrame.new(4054.774,31.277,2737.876,0.954,-0.000,0.299,-0.000,1.000,0.000,-0.299,-0.000,0.954),wait=3},
{cf=CFrame.new(4090.568,30.170,2708.675,0.635,-0.000,-0.773,0.000,1.000,-0.000,0.773,0.000,0.635),wait=3},
{cf=CFrame.new(4141.928,35.865,2646.133,0.816,-0.000,-0.578,-0.000,1.000,-0.000,0.578,0.000,0.816),wait=3},
{cf=CFrame.new(4173.199,36.905,2601.952,-0.884,0.000,0.468,0.000,1.000,-0.000,-0.468,-0.000,-0.884),wait=3},
{cf=CFrame.new(4177.739,34.557,2582.988,1.000,0.000,0.025,-0.000,1.000,-0.000,-0.025,0.000,1.000),wait=3,scan=true},
{cf=CFrame.new(4151.356,83.477,2583.849,0.012,0.000,1.000,0.000,1.000,-0.000,-1.000,0.000,0.012),wait=3},
{cf=CFrame.new(4020.182,215.399,2594.821,-0.151,0.000,0.989,0.000,1.000,-0.000,-0.989,-0.000,-0.151),wait=3},
{cf=CFrame.new(3938.004,16.004,2607.370,-0.151,0.000,0.989,0.000,1.000,-0.000,-0.989,-0.000,-0.151),wait=3,scan=true},
{cf=CFrame.new(3968.723,100.928,2571.669,0.761,-0.000,-0.648,-0.000,1.000,-0.000,0.648,0.000,0.761),wait=3},
{cf=CFrame.new(4034.976,170.179,2428.690,0.932,-0.000,-0.363,0.000,1.000,-0.000,0.363,0.000,0.932),wait=3},
{cf=CFrame.new(4054.782,151.874,2377.776,0.932,-0.000,-0.363,0.000,1.000,-0.000,0.363,0.000,0.932),wait=3},
{cf=CFrame.new(4099.230,273.574,2263.517,0.932,-0.000,-0.363,0.000,1.000,-0.000,0.363,0.000,0.932),wait=3},
{cf=CFrame.new(4116.048,120.998,2213.219,0.913,0.000,0.408,-0.000,1.000,0.000,-0.408,-0.000,0.913),wait=3,scan=true},
{cf=CFrame.new(3934.552,120.998,2147.078,0.342,-0.000,0.940,-0.000,1.000,0.000,-0.940,-0.000,0.342),wait=3,scan=true},
{cf=CFrame.new(3833.434,172.049,2122.997,-0.118,-0.000,0.993,-0.000,1.000,0.000,-0.993,0.000,-0.118),wait=3},
{cf=CFrame.new(3718.678,297.244,2136.352,-0.114,0.000,0.993,0.000,1.000,-0.000,-0.993,-0.000,-0.114),wait=3},
{cf=CFrame.new(3686.872,15.404,2132.971,0.616,0.000,0.788,-0.000,1.000,-0.000,-0.788,0.000,0.616),wait=3,scan=true},
{cf=CFrame.new(3600.094,15.188,1992.209,0.847,-0.000,0.531,-0.000,1.000,0.000,-0.531,-0.000,0.847),wait=3,scan=true},
{cf=CFrame.new(3613.929,86.901,1949.269,0.891,-0.000,-0.454,-0.000,1.000,-0.000,0.454,0.000,0.891),wait=3},
{cf=CFrame.new(3688.849,129.370,1774.608,0.931,-0.000,-0.366,-0.000,1.000,-0.000,0.366,0.000,0.931),wait=3},
{cf=CFrame.new(3727.134,81.655,1677.175,0.931,0.000,-0.366,0.000,1.000,0.000,0.366,-0.000,0.931),wait=3},
{cf=CFrame.new(3866.715,39.046,1473.821,0.773,-0.000,-0.634,0.000,1.000,-0.000,0.634,0.000,0.773),wait=3},
{cf=CFrame.new(3964.446,183.559,1442.205,0.035,0.000,-0.999,-0.000,1.000,0.000,0.999,-0.000,0.035),wait=3},
{cf=CFrame.new(4095.661,15.354,1437.782,0.034,-0.000,-0.999,-0.000,1.000,-0.000,0.999,0.000,0.034),wait=3,scan=true},
{cf=CFrame.new(3998.166,195.456,1339.673,1.000,0.000,0.021,-0.000,1.000,-0.000,-0.021,0.000,1.000),wait=3},
{cf=CFrame.new(3973.925,81.413,1230.854,0.933,0.000,0.359,-0.000,1.000,-0.000,-0.359,0.000,0.933),wait=3},
{cf=CFrame.new(3938.686,185.698,1155.372,0.215,0.000,0.977,0.000,1.000,-0.000,-0.977,0.000,0.215),wait=3},
{cf=CFrame.new(3873.847,120.880,1097.851,0.723,-0.000,0.691,-0.000,1.000,0.000,-0.691,-0.000,0.723),wait=3},
{cf=CFrame.new(3778.803,274.453,1091.521,0.055,0.000,0.998,0.000,1.000,-0.000,-0.998,0.000,0.055),wait=3},
{cf=CFrame.new(3617.001,141.799,1034.606,0.745,0.000,0.667,0.000,1.000,-0.000,-0.667,0.000,0.745),wait=3},
{cf=CFrame.new(3459.474,191.530,744.099,0.824,0.000,0.566,-0.000,1.000,-0.000,-0.566,0.000,0.824),wait=3,scan=true},
{cf=CFrame.new(3351.228,170.906,518.581,0.866,0.000,0.500,0.000,1.000,-0.000,-0.500,0.000,0.866),wait=3,scan=true},
{cf=CFrame.new(3295.669,17.294,830.944,-0.944,0.000,0.329,-0.000,1.000,-0.000,-0.329,-0.000,-0.944),wait=3,scan=true},
{cf=CFrame.new(3274.352,15.404,1001.942,-0.999,-0.000,-0.045,0.000,1.000,-0.000,0.045,-0.000,-0.999),wait=3,scan=true},
{cf=CFrame.new(3249.709,191.384,1190.223,-0.998,0.000,0.065,-0.000,1.000,-0.000,-0.065,-0.000,-0.998),wait=3,scan=true},
{cf=CFrame.new(3242.793,74.304,1304.623,-0.999,0.000,0.051,0.000,1.000,-0.000,-0.051,-0.000,-0.999),wait=3,scan=true},
{cf=CFrame.new(3289.893,127.464,1423.160,-0.920,-0.000,-0.392,-0.000,1.000,-0.000,0.392,-0.000,-0.920),wait=3,scan=true},
{cf=CFrame.new(3397.411,53.458,1696.815,-0.950,-0.000,-0.312,-0.000,1.000,-0.000,0.312,-0.000,-0.950),wait=3,scan=true},
{cf=CFrame.new(3294.124,112.754,1905.335,-0.248,0.000,-0.969,0.000,1.000,0.000,0.969,-0.000,-0.248),wait=3},
{cf=CFrame.new(3193.203,36.567,1968.067,-0.828,0.000,0.561,0.000,1.000,-0.000,-0.561,-0.000,-0.828),wait=3,scan=true},
{cf=CFrame.new(3152.119,45.407,2016.186,-0.894,-0.000,-0.448,-0.000,1.000,-0.000,0.448,-0.000,-0.894),wait=3},
{cf=CFrame.new(3147.918,52.555,2021.513,0.968,0.000,-0.250,-0.000,1.000,0.000,0.250,-0.000,0.968),wait=3},
{cf=CFrame.new(3090.113,52.998,2108.267,-0.751,0.000,0.660,0.000,1.000,-0.000,-0.660,-0.000,-0.751),wait=3},
{cf=CFrame.new(3015.577,52.724,2148.365,-0.466,0.000,0.885,-0.000,1.000,-0.000,-0.885,-0.000,-0.466),wait=3},
{cf=CFrame.new(2993.258,46.984,2170.618,-0.700,-0.000,0.714,-0.000,1.000,0.000,-0.714,0.000,-0.700),wait=3},
{cf=CFrame.new(2932.651,35.343,2188.374,-0.363,0.000,0.932,0.000,1.000,-0.000,-0.932,-0.000,-0.363),wait=3},
{cf=CFrame.new(2890.081,22.337,2200.502,0.184,0.000,-0.983,-0.000,1.000,0.000,0.983,-0.000,0.184),wait=3},
{cf=CFrame.new(2825.954,14.404,2213.440,-0.926,-0.000,-0.379,-0.000,1.000,0.000,0.379,0.000,-0.926),wait=3},
},
["Lunar Islands"]={
{cf=CFrame.new(-3566.982,15.404,-1855.682,-0.992,-0.000,-0.126,-0.000,1.000,-0.000,0.126,-0.000,-0.992),wait=3},
{cf=CFrame.new(-3549.482,92.426,-1735.428,-0.991,-0.000,-0.135,0.000,1.000,-0.000,0.135,-0.000,-0.991),wait=3},
{cf=CFrame.new(-3481.806,83.236,-1519.924,-0.523,-0.000,-0.852,0.000,1.000,-0.000,0.852,-0.000,-0.523),wait=3},
{cf=CFrame.new(-3383.349,20.810,-953.291,-0.880,0.000,-0.474,0.000,1.000,0.000,0.474,0.000,-0.880),wait=3},
{cf=CFrame.new(-3333.331,25.079,-880.922,-0.754,-0.000,-0.657,-0.000,1.000,-0.000,0.657,-0.000,-0.754),wait=3},
{cf=CFrame.new(-3254.535,28.700,-849.540,-0.206,0.000,-0.979,0.000,1.000,0.000,0.979,0.000,-0.206),wait=3},
{cf=CFrame.new(-3207.146,31.719,-809.685,-0.629,0.000,-0.778,0.000,1.000,0.000,0.778,0.000,-0.629),wait=3},
{cf=CFrame.new(-3165.052,38.130,-812.538,0.051,-0.000,-0.999,0.000,1.000,-0.000,0.999,-0.000,0.051),wait=3},
{cf=CFrame.new(-3091.431,61.744,-811.504,0.490,-0.000,-0.872,-0.000,1.000,-0.000,0.872,0.000,0.490),wait=3},
{cf=CFrame.new(-2915.895,37.800,-824.873,-0.331,-0.000,-0.943,0.000,1.000,-0.000,0.943,-0.000,-0.331),wait=3,scan=true},
{cf=CFrame.new(-2829.139,69.867,-788.402,-0.389,-0.000,-0.921,-0.000,1.000,-0.000,0.921,-0.000,-0.389),wait=3,scan=true},
{cf=CFrame.new(-2659.537,64.420,-749.919,0.323,-0.000,-0.946,0.000,1.000,-0.000,0.946,0.000,0.323),wait=3,scan=true},
{cf=CFrame.new(-2432.322,80.941,-829.002,0.363,-0.000,-0.932,0.000,1.000,-0.000,0.932,0.000,0.363),wait=3,scan=true},
{cf=CFrame.new(-2243.313,117.036,-937.138,0.204,-0.000,-0.979,0.000,1.000,-0.000,0.979,0.000,0.204),wait=3},
{cf=CFrame.new(-2199.903,146.845,-1027.722,0.929,0.000,-0.371,0.000,1.000,0.000,0.371,-0.000,0.929),wait=3},
{cf=CFrame.new(-2150.602,149.025,-1250.054,0.996,0.000,-0.094,-0.000,1.000,0.000,0.094,-0.000,0.996),wait=3},
{cf=CFrame.new(-2120.933,175.966,-1366.859,0.949,-0.000,-0.314,-0.000,1.000,-0.000,0.314,0.000,0.949),wait=3},
{cf=CFrame.new(-2072.898,228.079,-1484.699,0.998,0.000,-0.058,-0.000,1.000,0.000,0.058,-0.000,0.998),wait=3},
{cf=CFrame.new(-2098.403,256.887,-1666.687,0.968,0.000,0.252,0.000,1.000,-0.000,-0.252,0.000,0.968),wait=3},
{cf=CFrame.new(-2131.072,230.082,-1772.889,0.965,0.000,0.264,-0.000,1.000,-0.000,-0.264,0.000,0.965),wait=3,scan=true},
{cf=CFrame.new(-2162.972,270.445,-1899.933,0.883,0.000,0.469,0.000,1.000,-0.000,-0.469,0.000,0.883),wait=3},
{cf=CFrame.new(-2235.416,91.653,-1964.446,0.293,-0.000,0.956,-0.000,1.000,0.000,-0.956,-0.000,0.293),wait=3},
{cf=CFrame.new(-2330.790,109.814,-2011.691,0.931,0.000,0.366,-0.000,1.000,-0.000,-0.366,0.000,0.931),wait=3,scan=true},
{cf=CFrame.new(-2446.876,33.204,-2088.827,0.073,0.000,0.997,-0.000,1.000,-0.000,-0.997,0.000,0.073),wait=3,scan=true},
{cf=CFrame.new(-2272.325,83.586,-2062.562,-0.293,-0.000,-0.956,-0.000,1.000,-0.000,0.956,-0.000,-0.293),wait=3},
{cf=CFrame.new(-2143.198,21.091,-1988.723,0.043,-0.000,-0.999,0.000,1.000,-0.000,0.999,0.000,0.043),wait=3,scan=true},
{cf=CFrame.new(-2348.467,73.722,-2015.449,0.129,0.000,0.992,-0.000,1.000,-0.000,-0.992,0.000,0.129),wait=3},
{cf=CFrame.new(-2510.109,15.404,-2018.507,-0.326,-0.000,0.945,0.000,1.000,0.000,-0.945,0.000,-0.326),wait=3},
{cf=CFrame.new(-2615.375,49.402,-1998.574,-0.186,0.000,0.983,-0.000,1.000,-0.000,-0.983,-0.000,-0.186),wait=3},
{cf=CFrame.new(-2767.781,63.646,-1969.716,-0.186,0.000,0.983,-0.000,1.000,-0.000,-0.983,-0.000,-0.186),wait=3},
{cf=CFrame.new(-2975.222,41.197,-1930.432,-0.186,0.000,0.983,0.000,1.000,-0.000,-0.983,-0.000,-0.186),wait=3},
{cf=CFrame.new(-3147.423,56.506,-1897.827,-0.186,-0.000,0.983,0.000,1.000,0.000,-0.983,0.000,-0.186),wait=3},
{cf=CFrame.new(-3375.158,32.832,-1854.706,-0.186,0.000,0.983,0.000,1.000,-0.000,-0.983,-0.000,-0.186),wait=3},
{cf=CFrame.new(-3639.342,52.114,-1804.685,-0.186,0.000,0.983,0.000,1.000,-0.000,-0.983,-0.000,-0.186),wait=3},
{cf=CFrame.new(-3751.606,38.161,-1747.972,-0.573,-0.000,0.819,-0.000,1.000,0.000,-0.819,-0.000,-0.573),wait=3,scan=true},
{cf=CFrame.new(-3899.972,84.206,-1968.208,0.942,-0.000,0.336,0.000,1.000,0.000,-0.336,-0.000,0.942),wait=3,scan=true},
{cf=CFrame.new(-3899.420,50.088,-2060.818,0.690,-0.000,-0.724,-0.000,1.000,-0.000,0.724,0.000,0.690),wait=3,scan=true},
{cf=CFrame.new(-3649.964,25.010,-2271.236,0.666,-0.000,-0.746,0.000,1.000,-0.000,0.746,0.000,0.666),wait=3,scan=true},
{cf=CFrame.new(-3549.499,67.337,-2366.728,0.699,0.000,-0.715,-0.000,1.000,0.000,0.715,-0.000,0.699),wait=3,scan=true},
{cf=CFrame.new(-3439.354,71.979,-2449.161,0.513,0.000,-0.858,0.000,1.000,0.000,0.858,-0.000,0.513),wait=3,scan=true},
{cf=CFrame.new(-3362.379,77.703,-2530.154,0.765,0.000,-0.644,0.000,1.000,0.000,0.644,-0.000,0.765),wait=3,scan=true},
{cf=CFrame.new(-3221.190,17.310,-2836.396,0.924,0.000,-0.383,0.000,1.000,0.000,0.383,-0.000,0.924),wait=3,scan=true},
{cf=CFrame.new(-3108.306,70.837,-2914.911,0.461,0.000,-0.887,-0.000,1.000,0.000,0.887,-0.000,0.461),wait=3},
{cf=CFrame.new(-3076.698,132.143,-2946.918,-0.927,0.000,-0.376,-0.000,1.000,0.000,0.376,0.000,-0.927),wait=3},
{cf=CFrame.new(-2971.763,145.170,-2947.293,0.004,-0.000,-1.000,0.000,1.000,-0.000,1.000,-0.000,0.004),wait=3},
{cf=CFrame.new(-2971.763,239.805,-2947.293,0.004,-0.000,-1.000,0.000,1.000,-0.000,1.000,-0.000,0.004),wait=3},
{cf=CFrame.new(-2893.347,338.576,-2926.109,-0.241,0.000,-0.971,-0.000,1.000,0.000,0.971,0.000,-0.241),wait=3},
{cf=CFrame.new(-2867.401,204.998,-2919.688,-0.240,0.000,-0.971,-0.000,1.000,0.000,0.971,0.000,-0.240),wait=3,scan=true},
{cf=CFrame.new(-2824.743,204.998,-2979.510,0.803,0.000,-0.596,0.000,1.000,0.000,0.596,-0.000,0.803),wait=3,scan=true},
{cf=CFrame.new(-2602.792,247.985,-3192.771,0.684,0.000,-0.729,0.000,1.000,0.000,0.729,-0.000,0.684),wait=3,scan=true},
{cf=CFrame.new(-2625.643,180.931,-3310.459,0.876,0.000,0.482,-0.000,1.000,-0.000,-0.482,0.000,0.876),wait=3,scan=true},
{cf=CFrame.new(-2691.636,209.859,-3390.336,-0.961,-0.000,0.276,-0.000,1.000,0.000,-0.276,0.000,-0.961),wait=3,scan=true},
{cf=CFrame.new(-2813.210,145.574,-3506.267,-0.983,0.000,0.182,0.000,1.000,-0.000,-0.182,-0.000,-0.983),wait=3},
{cf=CFrame.new(-2737.185,64.983,-3579.747,0.706,-0.000,-0.708,-0.000,1.000,-0.000,0.708,0.000,0.706),wait=3,scan=true},
{cf=CFrame.new(-2620.617,159.366,-3630.941,0.112,-0.000,-0.994,-0.000,1.000,-0.000,0.994,0.000,0.112),wait=3,scan=true},
{cf=CFrame.new(-2789.154,151.243,-3695.192,0.632,-0.000,0.775,0.000,1.000,0.000,-0.775,-0.000,0.632),wait=3},
{cf=CFrame.new(-2998.157,15.404,-3774.649,0.141,0.000,0.990,0.000,1.000,-0.000,-0.990,0.000,0.141),wait=3,scan=true},
{cf=CFrame.new(-3195.014,169.094,-3796.756,0.288,0.000,0.958,-0.000,1.000,-0.000,-0.958,0.000,0.288),wait=3,scan=true},
{cf=CFrame.new(-3248.837,200.111,-3804.927,0.143,-0.000,0.990,0.000,1.000,0.000,-0.990,-0.000,0.143),wait=3},
{cf=CFrame.new(-3252.625,206.096,-3913.916,0.966,-0.000,-0.259,0.000,1.000,-0.000,0.259,0.000,0.966),wait=3},
{cf=CFrame.new(-3327.998,128.891,-4207.248,0.486,-0.000,0.874,0.000,1.000,0.000,-0.874,-0.000,0.486),wait=3,scan=true},
{cf=CFrame.new(-3678.521,146.292,-4305.713,0.076,0.000,0.997,0.000,1.000,-0.000,-0.997,0.000,0.076),wait=3,scan=true},
{cf=CFrame.new(-3874.861,119.713,-4073.331,-0.637,-0.000,0.771,0.000,1.000,0.000,-0.771,0.000,-0.637),wait=3,scan=true},
{cf=CFrame.new(-3587.448,216.027,-4022.890,-0.175,0.000,-0.985,-0.000,1.000,0.000,0.985,0.000,-0.175),wait=3,scan=true},
{cf=CFrame.new(-3546.522,12.303,-4015.624,-0.175,-0.000,-0.985,0.000,1.000,-0.000,0.985,-0.000,-0.175),wait=3,scan=true},
{cf=CFrame.new(-3570.128,91.090,-3890.712,-0.983,0.000,0.186,0.000,1.000,-0.000,-0.186,-0.000,-0.983),wait=3,scan=true},
{cf=CFrame.new(-3604.154,153.738,-3755.794,-0.961,0.000,0.278,0.000,1.000,0.000,-0.278,0.000,-0.961),wait=3},
{cf=CFrame.new(-3595.962,146.353,-3670.196,-0.997,-0.000,0.079,-0.000,1.000,-0.000,-0.079,-0.000,-0.997),wait=3,scan=true},
{cf=CFrame.new(-3468.312,207.888,-3610.185,-0.409,-0.000,-0.913,0.000,1.000,-0.000,0.913,-0.000,-0.409),wait=3},
{cf=CFrame.new(-3348.435,35.809,-3559.825,-0.343,-0.000,-0.939,0.000,1.000,-0.000,0.939,-0.000,-0.343),wait=3,scan=true},
{cf=CFrame.new(-3368.495,104.541,-3412.791,-0.991,-0.000,0.137,0.000,1.000,0.000,-0.137,0.000,-0.991),wait=3},
{cf=CFrame.new(-3396.010,127.857,-3214.563,-0.991,-0.000,0.138,0.000,1.000,0.000,-0.138,0.000,-0.991),wait=3},
{cf=CFrame.new(-3415.296,94.325,-3075.625,-0.991,0.000,0.138,-0.000,1.000,-0.000,-0.138,-0.000,-0.991),wait=3},
{cf=CFrame.new(-3450.437,60.920,-2822.469,-0.991,-0.000,0.137,-0.000,1.000,0.000,-0.137,0.000,-0.991),wait=3},
{cf=CFrame.new(-3487.802,100.640,-2553.274,-0.991,0.000,0.138,0.000,1.000,-0.000,-0.138,-0.000,-0.991),wait=3,scan=true},
{cf=CFrame.new(-3536.604,41.651,-2379.638,-0.954,0.000,0.300,0.000,1.000,-0.000,-0.300,-0.000,-0.954),wait=3,scan=true},
{cf=CFrame.new(-3569.417,70.236,-2275.447,-0.954,0.000,0.300,0.000,1.000,-0.000,-0.300,-0.000,-0.954),wait=3,scan=true},
{cf=CFrame.new(-3602.083,114.089,-2142.624,-0.995,0.000,0.105,0.000,1.000,-0.000,-0.105,-0.000,-0.995),wait=3,scan=true},
{cf=CFrame.new(-3575.229,15.452,-1900.929,-0.938,0.000,-0.348,0.000,1.000,-0.000,0.348,-0.000,-0.938),wait=3,scan=true},
},
["Volcano Island"]={
},
}




local s={
"Blizzard Island","Forest Island","Royal Island",
"Desert Island","Glacier Island","Mountain Island",
"Jungle Island","Lunar Islands","Volcano Island",
}

local t={
["Mainland"]=8,["Stable Island"]=1,["Training Island"]=1,["Royal Island"]=1,
["Volcano Island"]=1,["Blizzard Island"]=1,["Forest Island"]=1,["Desert Island"]=1,
["Glacier Island"]=1,["Mountain Island"]=1,["Jungle Island"]=1,["Lunar Islands"]=1,
}

local u={
["Blizzard Island"]=false,["Forest Island"]=false,["Royal Island"]=false,
["Desert Island"]=false,["Glacier Island"]=false,["Mountain Island"]=false,
["Jungle Island"]=false,["Lunar Islands"]=false,["Volcano Island"]=false,
}




local v,w,x=nil,nil,nil

local function y()
if w then w:Destroy();w=nil end
if v then v:Destroy();v=nil end
if x then x.PlatformStand=false;x=nil end
end

local function z()
local A=af.Character
return A and A:FindFirstChild("HumanoidRootPart")
end

local function A()
local B=z()
if not B then return nil end
if w and w.Parent==B then return w end

y()

local C=af.Character:FindFirstChildOfClass("Humanoid")
if C then C.PlatformStand=true;x=C end

v=Instance.new("Attachment")
v.Parent=B

w=Instance.new("LinearVelocity")
w.Attachment0=v
w.MaxForce=1e6
w.RelativeTo=Enum.ActuatorRelativeTo.World
w.VelocityConstraintMode=Enum.VelocityConstraintMode.Vector
w.VectorVelocity=Vector3.zero
w.Parent=B
return w
end

af.CharacterAdded:Connect(function()y()end)




local function B(C,D)
local E=tick()
while true do
ac.Heartbeat:Wait()
if not n then return"disabled"end
local F=z()
local G=A()
if not F or not G then return"noroot"end
if tick()-E>D.timeout then G.VectorVelocity=Vector3.zero;return"timeout"end
local H=C()
if not H then G.VectorVelocity=Vector3.zero;return"lost"end
local I=H-F.Position
local J=I.Magnitude
if J<D.settle then
G.VectorVelocity=Vector3.zero
if not D.hold then return"arrived"end
else
G.VectorVelocity=I.Unit*math.min(J*D.gain,D.speed)
end
end
end




local function C(D,E)
local F=ae:CreatePath(m)
local G=pcall(function()F:ComputeAsync(D,E)end)
if not G or F.Status~=Enum.PathStatus.Success then return nil end
local H=F:GetWaypoints()
if#H<2 then return nil end
return H
end


local function D(E,F,G)
local H=2
local I,J=nil,tick()
while H<=#E do
ac.Heartbeat:Wait()
if not n then return"disabled"end
local K=z()
local L=A()
if not K or not L then return"noroot"end
if G()then L.VectorVelocity=Vector3.zero;return"stop"end

I=I or K.Position
if tick()-J>h then
if(K.Position-I).Magnitude<i then
L.VectorVelocity=Vector3.zero
return"stuck"
end
I,J=K.Position,tick()
end

local M=E[H].Position+Vector3.new(0,f,0)
local N=M-K.Position
if N.Magnitude<e then
H+=1
else
L.VectorVelocity=N.Unit*F
end
end
return"done"
end




local function E(F,G)
local H=tick()
local I=0
local function J()
return B(function()return F end,{
settle=aq,timeout=math.max(G-(tick()-H),0.1),
speed=ap,gain=8,hold=false,
})
end
while true do
if not n then return"disabled"end
if tick()-H>=G then
if w then w.VectorVelocity=Vector3.zero end
return"timeout"
end
local K=z()
if not K then return"noroot"end
if(F-K.Position).Magnitude<=aq then return"arrived"end

local L=C(K.Position,F)
if not L then
q.fallbacks+=1
return J()
end
local M=D(L,ap,function()return tick()-H>=G end)
if M=="done"then
return J()
elseif M=="stuck"then
I+=1
if I>=3 then return"stuck"end
elseif M~="stop"then
return M
end
end
end




local function F(G)
if not G then return end
local H=t[G]or 1
pcall(function()ai.Travel(G,H)end)
end

local function G()
local H=workspace:FindFirstChild("Islands")
if not H then return nil end
for I,J in ipairs(H:GetChildren())do
if J:FindFirstChild(af.Name)then return J end
end
return nil
end

local function H(I)
local J={}
for K,L in ipairs(s)do
if u[L]then table.insert(J,L)end
end
if#J==0 then return nil end
if#J==1 then return J[1]end
for K,L in ipairs(J)do
if L==I then return J[(K%#J)+1]end
end
return J[1]
end

local function I(J)
y()
task.wait(0.5)
F(J)
local K=tick()+30
repeat
task.wait(1)
local L=G()
if L and L.Name==J then break end
until tick()>K
task.wait(2)
end




local J={}

local function K(L)
if not L or not L.Parent then return false end
local M=L:FindFirstAncestorOfClass("Model")
return M~=nil and M.Parent~=nil
end


local function L(M,N,O,P)
local Q,R=nil,O
local S=tick()

local function T(U)
local V=U:FindFirstChild("HumanoidRootPart")
if not V then return end
if P and P[V]then return end
if J[V]and J[V]>S then return end
local W=(M-V.Position).Magnitude
if W<R then R=W;Q=V end
end

if p then
local U=N:FindFirstChild("WildHerdSpawners")
if not U then return nil end
for V,W in ipairs(U:GetChildren())do
for X,Y in ipairs(W:GetDescendants())do
if Y:IsA("Model")then T(Y)end
end
end
return Q
end

for U,V in ipairs(N:GetDescendants())do
if V:IsA("Model")
and V:GetAttribute("behaviour")=="WanderingAnimal"
and V:GetAttribute("origin")~="shop"
and not V:FindFirstAncestor("Horse Sale Barn")then
T(V)
end
end
return Q
end


local function M(N)
local O=tick()
while true do
if not n then return"disabled"end
if not K(N)then return"lost"end
local P=z()
if not P then return"noroot"end
if tick()-O>j then return"timeout"end
if(N.Position-P.Position).Magnitude<=k then return"near"end

local Q=C(P.Position,N.Position)
if not Q then return"nopath"end
local R=tick()
local S=D(Q,d,function()
local S=z()
return tick()-R>g
or not K(N)
or(S~=nil and(N.Position-S.Position).Magnitude<=k)
end)
if S~="stop"and S~="done"then return S end
end
end

local function N(O)
return B(function()
if K(O)then return O.Position+Vector3.new(0,ak,0)end
return nil
end,{settle=an,timeout=al,speed=am,gain=60,hold=true})
end

local function O(P)
q.target=P.Parent and P.Parent.Name or"?"
q.state="approach"
local Q=M(P)
q.lastReason=Q
if Q=="near"then
q.state="catch"
local R=N(P)
q.lastReason="catch:"..R
if R=="lost"then
q.finished+=1
elseif R=="timeout"then
J[P]=tick()+l
q.skipped+=1
end
elseif Q=="nopath"or Q=="stuck"or Q=="timeout"then
J[P]=tick()+l
q.skipped+=1
end
end




local function P()
local Q=workspace:FindFirstChild("Islands")
if not Q then return end
local R=Q:FindFirstChild("Volcano Island")
if not R then return end
local S=R:FindFirstChild("LavaParts")
if not S then return end
for T,U in ipairs(S:GetDescendants())do
if U:IsA("TouchTransmitter")then U:Destroy()end
end
end

task.spawn(function()
while true do P();task.wait(3)end
end)




local function Q(R)
local S=R.scan
if S==nil then S=b end
if S==true then return aj end
if type(S)=="number"and S>0 then return S end
return nil
end



local function R(S,T)
local U=S.cf.Position
local V=Q(S)
local W=tick()+(S.wait or at)
local X={}

while n do
local Y=A()
if not Y then return end
Y.VectorVelocity=Vector3.zero

local Z=V and L(U,T,V,X)
if Z then
X[Z]=true
O(Z)
q.state="return"
E(U,as)
elseif tick()>=W then
return
else
q.state="wait"
task.wait(math.min(ao,math.max(W-tick(),0.03)))
end
end
end




task.spawn(function()
local S,T=1,0
local U=nil
local V=false

while true do
ac.Heartbeat:Wait()

if n~=V then
V=n
if not n then y();q.state="off"end
end
if not n then continue end

local W=z()
if not W then continue end
local X=G()
if not X then continue end

if X.Name~=U then
U=X.Name
S,T=1,0
J={}
end
q.island=X.Name

if o and not u[X.Name]then
local Y=H(X.Name)
if Y then q.state="travel";I(Y)end
continue
end

local Y=r[X.Name]
if not Y or#Y==0 then
q.state="noroute"
y()
continue
end

if not A()then continue end

local Z=Y[S]
if not Z then S=1;continue end

q.state,q.point="move",S
local _=E(Z.cf.Position,ar)
q.lastReason="move:".._
if _=="disabled"or _=="noroot"then continue end

if _=="arrived"then
R(Z,X)
if not n then continue end
end

S+=1
if S>#Y then
S=1
T+=1
if o and T>=c then
local au=H(X.Name)
if au and au~=X.Name then I(au)end
T=0
end
end
end
end)




return{
setEnabled=function(au)n=au end,
setWildherd=function(au)p=au end,
getIslands=function()
local au={}
for S,T in pairs(u)do au[S]=T end
return au
end,
setAutotravel=function(au)o=au end,
setIsland=function(au,S)u[au]=S end,
setIdleLimit=function(au)end,
setPointWait=function(au)at=tonumber(au)or at end,
getStatus=function()
local au=z()
return{state=q.state,island=q.island,point=q.point,target=q.target,
finished=q.finished,skipped=q.skipped,fallbacks=q.fallbacks,
lastReason=q.lastReason,pos=au and tostring(au.Position)or"-"}
end,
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
local au=0.8
local b=1.2
local c=0.05
local d=3


local function e(f)
local g,h=pcall(aj.GetAmountOf,f)
return(g and tonumber(h))or 0
end

local function f()
return ai.GetLocal({"quickEquipment","Lasso"})
end

local function g()
return ai.GetLocal({"temporary","equippedEquipment"})
end

local function h()
local i=f()
if not i then return false end
return tostring(g())==tostring(i)
end

local i=1163
local j=0
local k=2.0

local function l()
local m=tick()
if m-j<k then return i end
j=m
for n,o in ipairs(ak)do
if e(o.id)>0 then
i=o.id
return i
end
end
i=1163
return i
end

local function m()
ah.Network:FireServer("QuickEquipment","Use","Lasso")
local n=tick()+b
while tick()<n do
task.wait(c)
if h()then return true end
end
return false
end

local function n(o)
local p=aj.GetGuidsOfItemId(o)
if not p or#p==0 then return false end
ah.Network:FireServer("QuickEquipment","Set","Lasso",p[1])
task.wait(0.3)
return true
end

local function o()
if not ao.autoEquipEnabled then return end
if ar then return end

local p=l()
local q=f()

local r=q and aj.GetGuidsOfItemId(p)
local s=false
if r then
for t,u in ipairs(r)do
if u==q then
s=true
break
end
end
end

if h()and s then return end

local t=tick()
if(t-at)<au then return end

if not s then
local u=n(p)
if not u then return end
end

ar=true
at=tick()

local u,v=pcall(function()
for u=1,d do
if m()then break end
task.wait(au*u)
end
end)

if not u then warn("equip error",v)end
ar=false
end

local function p(q,r)
local s=tick()+ao.confirmTimeout
while tick()<s do
task.wait(ao.confirmInterval)
if e(q)>r then return true end
end
return false
end

local function q(r,s)
local t=an[r]
if not t then
warn(string.format("buy material error: id=%d",r))
return 0
end

s=math.min(s,aq)
if s<=0 then return 0 end

local u=e(r)
ah.Network:FireServer("Shopping","BuyShopItem",t.shop,t.slot,s,nil)

local v=p(r,u)
if not v then
warn(string.format("buy material error: id=%d shop=%s slot=%d qty=%d",
r,t.shop,t.slot,s))
return 0
end
return e(r)-u
end

local function r(s,t)
t=math.min(t,ap)
if t<=0 then return 0 end

local u=e(s)
ah.Network:FireServer("Crafting","Craft",{
id=s,
variants={},
amt=t,
})

local v=p(s,u)
if not v then
warn(string.format("craft timed out id=%d qty=%d",s,t))
return 0
end
return e(s)-u
end

local function s(t,u)
local v=am[t]
if not v then
warn(string.format("restock error for lasso id=%d",t))
return
end

u=math.min(u,ap)

for w,x in ipairs(v)do
local y=x.qty*u
local z=e(x.id)
local A=math.max(0,y-z)
if A>0 then
local B=q(x.id,A)
if B<A then
warn(string.format("material short: id=%d needed=%d got=%d",
x.id,A,B))
end
task.wait(ao.buyCooldown)
end
end

local w=u
for x,y in ipairs(v)do
local z=e(y.id)
local A=math.floor(z/y.qty)
w=math.min(w,A)
end

w=math.min(w,ap)
if w<=0 then
warn("restock error: no materials to craft after buying")
return
end

task.wait(ao.craftCooldown)

local x=r(t,w)
if x>0 then
local y=l()
local z=al[t]or 999
local A=al[y]or 999
if z<=A then
n(t)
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
o()
end
end)

task.spawn(function()
while true do
task.wait(ao.craftPollInterval)
if not ao.autoCraftEnabled then continue end
if as then continue end

local t=ao.selectedLassoId
if e(t)<=ao.restockThreshold then
as=true
local u,v=pcall(s,t,ao.restockAmount)
if not u then warn("restock error:",v)end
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

setEnabled=function(t)
ao.autoEquipEnabled=t
if not t then
ar=false
end
end,


setCraftEnabled=function(t)
ao.autoCraftEnabled=t
if not t then as=false end
end,


setSelectedLasso=function(t)
ao.selectedLassoId=tonumber(t)or 191
end,


setRestockThreshold=function(t)
ao.restockThreshold=tonumber(t)or 50
end,


setRestockAmount=function(t)
ao.restockAmount=math.min(tonumber(t)or 100,ap)
end,


getCraftableLassos=function()
local t={}
for u,v in ipairs(ak)do
if v.craftable then
table.insert(t,{id=v.id,name=v.name,strength=v.strength})
end
end
return t
end,


getStatus=function()
local t=l()
return{
autoEquipEnabled=ao.autoEquipEnabled,
autoCraftEnabled=ao.autoCraftEnabled,
isCycleRunning=as,
bestLassoId=t,
bestLassoName=(function()
for u,v in ipairs(ak)do
if v.id==t then return v.name end
end
return"Unknown"
end)(),
selectedCraftId=ao.selectedLassoId,
selectedCraftCount=e(ao.selectedLassoId),
threshold=ao.restockThreshold,
}
end,


triggerRestock=function()
if as then return end
as=true
local t,u=pcall(s,ao.selectedLassoId,ao.restockAmount)
as=false
if not t then warn("Manual restock error:",u)end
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

local function au(b,c,d)
if not ar or aq==""then return end

local e=c and c.variants or{}
local f={}

table.insert(f,{
name="Lock Reason",
value=as[d]or d or"Unknown",
inline=true,
})

if e.colour then
local g=ad.colour[e.colour]
table.insert(f,{
name="Coat",
value=(g and g.name)or e.colour,
inline=true,
})
if g then
table.insert(f,{
name="Rarity",
value=tostring(math.floor((g.rarityFloat or 0)*100)).."%",
inline=true,
})
end
end

if e.maneColour then
local g=ad.maneAndTailColour[e.maneColour]
table.insert(f,{
name="Mane Colour",
value=(g and g.name)or e.maneColour,
inline=true,
})
end

if e.tailColour then
local g=ad.maneAndTailColour[e.tailColour]
table.insert(f,{
name="Tail Colour",
value=(g and g.name)or e.tailColour,
inline=true,
})
end

if e.maneColour and e.tailColour
and e.maneColour~=e.tailColour then
table.insert(f,{name="Mismatch",value="Yes",inline=true})
end

if e.hornStyle and e.hornStyle~=""then
table.insert(f,{name="Horn Style",value=e.hornStyle,inline=true})
end

if e.hornColour and e.hornColour~=""then
table.insert(f,{name="Horn Colour",value=e.hornColour,inline=true})
end

if c.isNatDyed then
table.insert(f,{name="Naturally Dyed",value="Yes",inline=true})
end

if e.maneStyle then
table.insert(f,{name="Mane Style",value=e.maneStyle,inline=true})
end

if e.tailStyle then
table.insert(f,{name="Tail Style",value=e.tailStyle,inline=true})
end

table.insert(f,{
name="GUID",
value="`"..tostring(b).."`",
inline=false,
})

local g=ae.getStats()
table.insert(f,{
name="Session Stats",
value=string.format("Sold: %d | Locked: %d | Coins: %d",
g.sold,g.locked,g.coins),
inline=false,
})

local h=ac:JSONEncode({
embeds={{
title="Horse Locked — "..(as[d]or d or"Unknown"),
color=0xF5A623,
fields=f,
footer={text="fantasyhaxx • "..os.date("!%Y-%m-%d %H:%M:%S UTC")},
timestamp=os.date("!%Y-%m-%dT%H:%M:%SZ"),
}}
})

task.spawn(function()
local i,j=pcall(function()
local i=(syn and syn.request)or http_request or request
if not i then warn("webhook failed: no http function available")return end
i({Url=aq,Method="POST",Headers={["Content-Type"]="application/json"},Body=h})
end)
if not i then warn("webhook failed:",j)end
end)
end

local function b(c)
if not c then return false,nil end
local d=c.variants
if not d then return false,nil end

if an["horned"]==true then
if(d.hornStyle and d.hornStyle~="")
or(d.hornColour and d.hornColour~="")then
return true,"horned"
end
end

if d.colour then
local e=ad.colour[d.colour]
if e then
local f=e.specialItemIndicator
if f and an[f]==true then
return true,f
end
if an["rareCoat"]==true
and(e.rarityFloat or 0)>=ao then
return true,"rareCoat"
end
end
end

for e,f in ipairs({"maneColour","tailColour"})do
local g=d[f]
if g then
local h=ad.maneAndTailColour[g]
if h then
local i=h.specialItemIndicator
if i and an[i]==true then
return true,i
end
end
if an["islandUniqueHairColour"]==true
and at[g]==true then
return true,"islandUniqueHairColour"
end
end
end

if an["mismatchHairColour"]==true then
local e=d.maneColour
local f=d.tailColour
if e and f and e~=f then return true,"mismatchHairColour"end
end

if an["naturallyDyedHairColour"]==true
and c.isNatDyed==true then
return true,"naturallyDyedHairColour"
end

if c.specialItemIndicator
and an[c.specialItemIndicator]==true then
return true,c.specialItemIndicator
end

return false,nil
end

local c=false
local d=nil

local function e(f)
c=(f~=nil)and f or(not c)

if c then
if not d then
d=aj.Bind("Added",function(g,h)
local i,j=pcall(function()
local i,j=b(h)
task.delay(ap,function()
if not c then return end
if i then
ai:FireServer("Inventory","Lock",g)
au(g,h,j)
ae.recordLock(j)

task.delay(ap,function()
if not c then return end
local k=al.GetFollowerInstance()
if k then
al.Interact(k,"Pickup")
else
task.delay(0.3,function()
local l=al.GetFollowerInstance()
if l then
al.Interact(l,"Pickup")
else

end
end)
end
end)
else
ai:FireServer("Shopping","QuickSellItem",g)
ae.recordSell()
end
end)
end)
if not i then warn("bind callback error:",j)end
end)
end
else
if d then
aj.Unbind(d)
d=nil
end
end
end

return{
setEnabled=function(f)e(f)end,
isEnabled=function()return c end,

getStats=ae.getStats,
resetCounters=ae.reset,
snapshotBalance=ae.snapshotBalance,

setWebhook=function(f)aq=f or""end,
setWebhookEnabled=function(f)ar=f==true end,
testWebhook=function()
au("{test-0000-0000-0000-000000000000}",{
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

setLockOption=function(f,g)
local h=an[f]~=nil
if not h then
for i,j in ipairs(am)do
if j==f then h=true break end
end
end
if not h then warn("unknown lock option:",f)return end
an[f]=g
end,
getLockOption=function(f)return an[f]==true end,
getAllLockOptions=function()
local f={}
for g,h in ipairs(am)do f[h]=an[h]==true end
return f
end,
pickupFollower=function()
local f=al.GetFollowerInstance()
if f then al.Interact(f,"Pickup")end
end,

setRareThreshold=function(f)ao=tonumber(f)or ao end,
getRareThreshold=function()return ao end,
setActionDelay=function(f)ap=tonumber(f)or ap end,
getActionDelay=function()return ap end,
checkHorse=function(f)return b(f)end,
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
local au=false
local b=false
local c=false

local d={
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

local e={
"Rock","Tin Rock","Copper Rock","Bronze Rock","Iron Rock",
"Random Crystal","Random Rock","Silver Rock","Gold Rock",
"Ruby Crystal","Frozen Crystal","Clear Quartz Crystal",
"Archaeological Deposit","Diamond Crystal","Sapphire Crystal",
"Topaz Crystal","Amethyst Crystal","Emerald Crystal",
"Obsidian Rock","Moonstone Rock","Prismatic Crystal","Erupted Deposit",
}

local f="itemName"
local g="health"

local h=Vector3.zero
local i=tick()


local j=Instance.new("Highlight")
j.FillColor=Color3.fromRGB(0,255,255)
j.OutlineColor=Color3.fromRGB(255,255,255)
j.FillTransparency=0.5
j.OutlineTransparency=0
j.Parent=game:GetService("CoreGui")
j.Enabled=false


local k=Instance.new("Attachment")
local l=Instance.new("LinearVelocity")
l.Attachment0=k
l.MaxForce=1e6
l.RelativeTo=Enum.ActuatorRelativeTo.World
l.VelocityConstraintMode=Enum.VelocityConstraintMode.Vector
l.VectorVelocity=Vector3.zero

local m=120
local n=1.5

local function o(p)
if k.Parent~=p then
k.Parent=p
l.Parent=p
end
end

local function p()
l.VectorVelocity=Vector3.zero
k.Parent=nil
l.Parent=nil
end


local q=nil
local r=false

local function s(t,u,v)
if r then return end
r=true

local w=200
local x=3
local y=12
local z=tick()
local A=t.Parent and t.Parent:FindFirstChildOfClass("Humanoid")
if A then A.PlatformStand=true end

o(t)
if q then q:Disconnect()end
q=af.Heartbeat:Connect(function()
local B=ai.Character and ai.Character:FindFirstChild("HumanoidRootPart")
if not B or not l.Parent then
if q then q:Disconnect();q=nil end
if A then A.PlatformStand=false end
p();r=false
return
end
if tick()-z>y then
q:Disconnect();q=nil
if A then A.PlatformStand=false end
p();r=false
if v then v()end
return
end
local C=u-B.Position
local D=C.Magnitude
if D<=x then
l.VectorVelocity=Vector3.zero
q:Disconnect();q=nil
if A then A.PlatformStand=false end
p();r=false
if v then v()end
else
l.VectorVelocity=C.Unit*math.min(D*15,w)
end
end)
end


local t=nil

local function u()
local v=ai.Character
if not v then return end
for w,x in ipairs(v:GetDescendants())do
if x:IsA("BasePart")then x.CanCollide=false end
end
end

local function v()
local w=ai.Character
if not w then return end
for x,y in ipairs(w:GetDescendants())do
if y:IsA("BasePart")then y.CanCollide=true end
end
end

local function w(x)
c=x
if t then t:Disconnect();t=nil end
if x then
t=af.Heartbeat:Connect(function()
local y=ai.Character
if not y then return end
for z,A in ipairs(y:GetDescendants())do
if A:IsA("BasePart")and A.CanCollide then
A.CanCollide=false
end
end
end)
else
v()
end
end

ai.CharacterAdded:Connect(function()
if c then task.wait(0.1);u()end
end)


local function x()
pcall(function()
if not at then return end
local y=al.GetLocal({"quickEquipment","Harvester"})
if not y then return end
if not au then
au=true
ak.Network:FireServer("QuickEquipment","Use","Harvester")
end
end)
end

local function y()
au=false
task.wait(1.5)
x()
end

am.ObjectChanged:Connect(function()
local z=al.GetLocal({"quickEquipment","Harvester"})
local A=al.GetLocal({"temporary","equippedEquipment"})
if A~=z then
au=false
task.wait(0.1)
x()
end
end)

if ai.Character then y()end
ai.CharacterAdded:Connect(y)


local function z()
local A=workspace:FindFirstChild("Islands")
if not A then return nil end
for B,C in ipairs(A:GetChildren())do
if C:FindFirstChild(ai.Name)then return C end
end
return nil
end


local A={}
local B=nil
local C=nil
local D=nil

local function E(F)
if not F:IsA("Model")then return false end
local G=F:GetAttribute(f)
return G~=nil and d[G]~=nil
end

local function F(G)
if C then C:Disconnect();C=nil end
if D then D:Disconnect();D=nil end

A={}
B=G

for H,I in ipairs(G:GetDescendants())do
if E(I)then A[I]=true end
end


C=G.DescendantAdded:Connect(function(H)
task.defer(function()
if E(H)then A[H]=true end
end)
end)

D=G.DescendantRemoving:Connect(function(H)
A[H]=nil
end)
end

local function G(H)
if H~=B then F(H)end

local I=ai.Character and ai.Character:FindFirstChild("HumanoidRootPart")
if not I then return nil end

local J,K=nil,math.huge

for L in pairs(A)do
if not L.Parent then A[L]=nil;continue end

local M=L:GetAttribute(f)
if d[M]~=true then continue end

local N=L:GetAttribute(g)
if not N or N<=0 then continue end



local O
if M=="Erupted Deposit"then
local P,Q=pcall(function()return L:GetBoundingBox()end)
O=P and Q and Q.Position or L:GetPivot().Position
else
local P=L.PrimaryPart or L:FindFirstChildWhichIsA("BasePart")
O=P and P.Position or L:GetPivot().Position
end

local P=(I.Position-O).Magnitude
if P<K then
K=P
J=L
end
end

return J
end





local H=cloneref(game:GetService("VirtualInputManager"))


local I=0.28

local function J(K)
task.spawn(function()
for L=1,8 do
if not ao then break end
local M=workspace.CurrentCamera.CFrame
workspace.CurrentCamera.CFrame=M:Lerp(
CFrame.new(M.Position,K),
I
)
af.Heartbeat:Wait()
end
end)
end

local function K(L)
if not L or not L.Parent or(L:GetAttribute(g)or 0)<=0 then
return false
end

local M=workspace.CurrentCamera
local N=L.PrimaryPart or L:FindFirstChildWhichIsA("BasePart")
if not N then return false end

local O=N.Position


if L:GetAttribute(f)=="Erupted Deposit"then
local P,Q=pcall(function()return L:GetBoundingBox()end)
if P and Q then O=Q.Position end
end

local P,Q=M:WorldToViewportPoint(O)
if not Q or P.Z<=0 then return false end

local R=math.floor(P.X)
local S=math.floor(P.Y)

pcall(function()
H:SendMouseMoveEvent(R,S,game,0)
H:SendMouseButtonEvent(R,S,0,true,game,0)
task.wait(0.05)
H:SendMouseButtonEvent(R,S,0,false,game,0)
end)

return true
end


task.spawn(function()
while true do
task.wait(1)
if not ao or not aq or b then
i=tick()
continue
end
local L=ai.Character
local M=L and L:FindFirstChild("HumanoidRootPart")
if not M then continue end
if(M.Position-h).Magnitude>2 then
h=M.Position
i=tick()
elseif tick()-i>as then
local N=z()
if N then
local O=(N.Name=="Volcano Island")
and an
or(ad and ad[N.Name])
if O and#O>0 then
local P=ai.Character and ai.Character:FindFirstChild("HumanoidRootPart")
if P then
local Q=O[math.random(1,#O)]
s(P,Q.Position,nil)
end
end
end
i=tick()
end
end
end)


local L=nil

local function M()
if L then L:Disconnect();L=nil end
p()
b=false
j.Enabled=false
end

task.spawn(function()
while true do
task.wait(0.3)

if not ao then M();continue end

local N=z()
if not N then continue end

local O=G(N)
if not O then M();continue end

local P=O:GetAttribute(f)=="Erupted Deposit"



if P then
local Q=tick()
repeat
task.wait(0.1)
if not O.Parent then break end
until(O:GetAttribute(g)or 0)>0 or tick()-Q>6
if not O.Parent or(O:GetAttribute(g)or 0)<=0 then continue end
end


local Q
if P then
local R,S=pcall(function()return O:GetBoundingBox()end)
Q=R and S and S.Position or O:GetPivot().Position
else
local R=O.PrimaryPart or O:FindFirstChildWhichIsA("BasePart")
Q=R and R.Position or O:GetPivot().Position
end

local R=P and Vector3.new(0,6,0)or Vector3.new(0,2,2)
local S=Q+R

if ap then
j.Adornee=O
j.Enabled=true
end

M()


J(Q)

b=true

L=af.Heartbeat:Connect(function()
local T=ai.Character and ai.Character:FindFirstChild("HumanoidRootPart")
if not T then M();return end
if not O or not O.Parent or(O:GetAttribute(g)or 0)<=0 then
M();return
end


local U
if P then
local V,W=pcall(function()return O:GetBoundingBox()end)
U=(V and W and W.Position or O:GetPivot().Position)+R
else
U=S
end

o(T)
local V=U-T.Position
local W=V.Magnitude
if W<=n then
l.VectorVelocity=Vector3.zero
else
l.VectorVelocity=V.Unit*math.min(W*10,m)
end
end)


local T=tick()
repeat
task.wait(0.05)
local U=ai.Character and ai.Character:FindFirstChild("HumanoidRootPart")
if not U or not O.Parent then break end
local V=P
and((function()
local V,W=pcall(function()return O:GetBoundingBox()end)
return(V and W and W.Position or O:GetPivot().Position)+R
end)())
or S
if(U.Position-V).Magnitude<=n+1 then break end
until tick()-T>8

local U=O:GetAttribute(g)

while ao
and O.Parent
and(O:GetAttribute(g)or 0)>0
and d[O:GetAttribute(f)]==true
do

J(Q)
K(O)

local V=tick()
while tick()-V<1 do
task.wait(0.05)
if not O.Parent or(O:GetAttribute(g)or 0)<=0 then break end
if O:GetAttribute(g)~=U then
U=O:GetAttribute(g)
break
end
end

local W=tick()-V
local X=0.55-W
if X>0 then task.wait(X)end
end

M()
end
end)


return{
setEnabled=function(N)
ao=N
if not N then M();w(false)end
end,
setPickaxeEnabled=function(N)
at=N
if N then x()end
end,
isEnabled=function()return ao end,
setHighlight=function(N)
ap=N
if not N then j.Enabled=false end
end,
setRandomTeleport=function(N)aq=N end,
setIdleThreshold=function(N)as=tonumber(N)or 5 end,
setClickCooldown=function(N)ar=tonumber(N)or 0.05 end,
setOreTarget=function(N,O)
if d[N]~=nil then d[N]=O end
end,
getOreValues=function()return e end,
setNoclip=function(N)w(N)end,
isNoclipEnabled=function()return c end,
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
local au=as:FindFirstChildOfClass("Humanoid")

if at and au and(
as:FindFirstChildWhichIsA("AlignPosition")or
as:FindFirstChildWhichIsA("AlignOrientation")
)then
local b=(al.Position-at.Position).Magnitude
if b<ao then
ao=b
an=au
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

local as,at,au,b,c,d

local function e()
if at then return true end

local f=game:GetService("ReplicatedStorage")
local g,h=pcall(require,f.References)
if not g then warn("nigger lol:",h);return false end

as=h
at=as.Utilities.Network
au=as.Utilities.Time

local i=ar.PlayerScripts:FindFirstChild("RidingHandler",true)
if not i then warn("nigger lol");return false end
b=require(i)

local j=ar.PlayerScripts:FindFirstChild("CheckpointActivityHandler",true)
if not j then warn("nigger lol");return false end
c=require(j)

local k,l=pcall(function()
return workspace.Islands["Training Island"]["Cross Country"].CheckpointActivity
end)
if not k then warn("nigger lol:",l);return false end
d=l

return true
end


local function f()
local g=workspace:FindFirstChild("Islands")
local h=g and g:FindFirstChild("Training Island")
local i=h and h:FindFirstChild("Trees")
if i then
i:Destroy()
elseif ak then
warn("nigger lol")
end
end


local function g(h)
local i=Instance.new("Attachment")
i.Parent=h
local j=Instance.new("LinearVelocity")
j.Attachment0=i
j.MaxForce=1e6
j.RelativeTo=Enum.ActuatorRelativeTo.World
j.VelocityConstraintMode=Enum.VelocityConstraintMode.Vector
j.VectorVelocity=Vector3.zero
j.Parent=h
return j,i
end






local h=nil
local i=nil
local j=nil

local function k(l)
if j then return end

h=Instance.new("Attachment")
h.Parent=l


i=Instance.new("Attachment")
i.WorldCFrame=CFrame.new(l.Position)
i.Parent=workspace.Terrain

j=Instance.new("AlignOrientation")
j.Attachment0=h
j.Attachment1=i
j.MaxTorque=1e6
j.MaxAngularVelocity=40
j.Responsiveness=50
j.RigidityEnabled=false

j.PrimaryAxisOnly=false
j.ReactionTorqueEnabled=false
j.Parent=l



end

local function l()
if j then j:Destroy();j=nil end
if h then h:Destroy();h=nil end
if i then i:Destroy();i=nil end
end


local function m()
return b and b.GetCurrentMount and b.GetCurrentMount()
end

local function n(o)
return o and o.instance and o.instance:FindFirstChild("HumanoidRootPart")
end




local o=nil

local function p(q)
local r=q and q.instance and
q.instance:FindFirstChildOfClass("Humanoid")
if not r then return end
o=r
r:ChangeState(Enum.HumanoidStateType.Physics)
end

local function q()
if o then
o:ChangeState(Enum.HumanoidStateType.Running)
o=nil
end
end


local r={}
local s=100

local function t(u)
return math.round(u.X*s)..","..
math.round(u.Y*s)..","..
math.round(u.Z*s)
end

local function u()
r={}
for v,w in d:GetDescendants()do
if w:IsA("Part")and w.Shape==Enum.PartType.Ball then
r[t(w.Position)]=w
end
end
end

local function v(w)
return r[t(w)]
end


local w,x,y,z,A,B
local C=false
local D=0

local function E()
C=false
D+=1
if y then pcall(function()y:Disconnect()end);y=nil end
if z then pcall(function()z:Disconnect()end);z=nil end
if w then
pcall(function()w.VectorVelocity=Vector3.zero;w:Destroy()end)
w=nil
end
if x then pcall(function()x:Destroy()end);x=nil end
q()
l()
r={}
B=nil
end

local function F()
at:FireServer("CheckpointActivity","TriggerInteractable",d)
task.wait(2)
u()
A=0
end






local function G(H)
if typeof(H)=="Vector3"then return H end
if typeof(H)=="CFrame"then return H.Position end
if type(H)=="table"and typeof(H.cf)=="CFrame"then
return H.cf.Position
end
return nil
end
local function H(I)
return typeof(I)=="Vector3"
and I.X==I.X and I.Y==I.Y and I.Z==I.Z
and math.abs(I.X)<math.huge
and math.abs(I.Y)<math.huge
and math.abs(I.Z)<math.huge
end

local function I(J)
pcall(function()J.AssemblyLinearVelocity=Vector3.zero end)
end

local function J(K,L)
local M=1
local N=os.clock()+ao

while C and ac and D==L do
if not K.Parent then
warn("nigger lol")
return false
end
if os.clock()>N then
warn(("nigger lol"):format(M,#al))
I(K)
return false
end

local O=G(al[M])
if not O or not H(O)then
warn(("nigger lol"):format(M))
I(K)
return false
end

local P=O-K.Position
if P.Magnitude<=an then
if M==#al then
I(K)
return true
end
M+=1
else
K.AssemblyLinearVelocity=P.Unit*am
end

ap.Heartbeat:Wait()
end

I(K)
return false
end

local function K()
if C then return end
if not e()then
warn("nigger lol")
return
end

local L=m()
if not L then warn("nigger lol");return end
local M=n(L)
if not M then warn("nigger lol");return end

D+=1
local N=D
B=L
C=true
A=0



p(L)
k(M)

if al then
if not J(M,N)then
if D==N then
warn("nigger lol")
E()
end
return
end
else
warn("nigger lol")
end

if D~=N then return end



w,x=g(M)
F()

z=c.ActivityChanged:Connect(function()
if not C then return end
task.wait(0.3)
if c.currentObject==nil then
if w then w.VectorVelocity=Vector3.zero end
r={}
task.wait(aj)
if C and ac then
local O=m()
if O then
p(O)
local P=n(O)
if P then k(P)end
end
F()
end
end
end)

y=ap.Heartbeat:Connect(function()
if not ac or not C then
if w then w.VectorVelocity=Vector3.zero end
return
end

local O=m()
if not O then if w then w.VectorVelocity=Vector3.zero end;return end
local P=n(O)
if not P then if w then w.VectorVelocity=Vector3.zero end;return end


local Q=os.clock()
if Q-A>=ai then
A=Q
O.lastTimeJumped=au.Get()
end


local R=c.currentObject
if not R then
if w then w.VectorVelocity=Vector3.zero end
return
end

local S=R.checkpointStep
local T=R.checkpoints[S]
local U=T and T.checkpoints and T.checkpoints[1]
if not U then
if w then w.VectorVelocity=Vector3.zero end
return
end

local V=U.position
local W=P.Position
local X=(V-W).Magnitude


local Y=X<=af and ae or 0
local Z=(Vector3.new(V.X,V.Y+Y,V.Z)-W).Unit
w.VectorVelocity=Z*ad


if i then
local _=Vector3.new(Z.X,0,Z.Z)
local av=_.Magnitude>0.01
and CFrame.new(P.Position,P.Position+_)
or CFrame.new(P.Position)

i.WorldCFrame=CFrame.fromMatrix(
P.Position,
av.RightVector,
Vector3.new(0,1,0),
-av.LookVector
)
end


if X<=ah then
local av=v(V)
if av then
firetouchinterest(P,av,0)
end
end
end)
end


return{
setEnabled=function(av)
ac=av
if av then
f()
if not C then
task.spawn(K)
end
elseif C then
E()
end
end,



setWaypoints=function(av)
if av==nil then
al=nil
return true
end
if type(av)~="table"or#av==0 then
warn("nigger lol")
return false
end
local L={}
for M,N in ipairs(av)do
local O=G(N)
if not O or not H(O)then
warn("nigger lol")
return false
end
L[M]=N
end
al=L
return true
end,

setTravelSpeed=function(av)am=av end,
setArriveDist=function(av)an=av end,
setTravelTimeout=function(av)ao=av end,



setNoclip=function(av)end,

setMoveSpeed=function(av)ad=av end,
setYBias=function(av)ae=av end,
setCloseDist=function(av)af=av end,
setTriggerDist=function(av)ah=av end,
setJumpInterval=function(av)ai=av end,
setRetriggerDelay=function(av)aj=av end,
setDebug=function(av)ak=av end,
stop=E,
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
