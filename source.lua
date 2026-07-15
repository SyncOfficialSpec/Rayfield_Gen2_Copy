local a local aa,ab,ac,ad,ae,af,ag,ah,ai,b,c,d,e,f,g,h,i,j,k,l={function()local b,c,d=a(1)local e return(function(...)
local f,g,h,i,j,k={},d(c.utility.variables),d(c.utility.image),d(c.utility.locale),d(c.utility.constants),d(c.types)
export type WindowProps=k.WindowProps export type Window=k.Window export type Tab=k.Tab export type Group=k.Group export
type Button=k.Button export type Toggle=k.Toggle export type Slider=k.Slider export type Dropdown=k.Dropdown export type
Input=k.Input export type Keybind=k.Keybind export type Stat=k.Stat export type Section=k.Section export type Popup=k.
Popup local function l()local m=Instance.new'ScreenGui'm.Name=g.httpService:GenerateGUID(false)m.ClipToDeviceSafeArea=
false m.DisplayOrder=j.displayOrder.banner m.IgnoreGuiInset=true m.ResetOnSpawn=false m.Enabled=true m.
SafeAreaCompatibility=Enum.SafeAreaCompatibility.None m.ScreenInsets=Enum.ScreenInsets.DeviceSafeInsets m.ZIndexBehavior
=Enum.ZIndexBehavior.Sibling m.Parent=g.guiContainer local n=Instance.new'ImageLabel'n.Name='Banner'n.AnchorPoint=
Vector2.new(0.5,0.5)n.BackgroundColor3=Color3.fromRGB(255,255,255)n.BackgroundTransparency=1 n.BorderColor3=Color3.
fromRGB(0,0,0)n.BorderSizePixel=0 n.Image=h.resolve(j.icons.banner)n.Position=UDim2.fromScale(0.5,0.5)n.Size=UDim2.
fromOffset(262,60)n.Parent=m return m end function f.CreateWindow(m,n:k.WindowProps):k.Window local o,p=(l())if g.
secureMode then h.preload(function(q)if q>0 and p and not p.unloaded then p:Notify{title=i.resolve'Secure mode',content=
if q==1 then i.resolve"An asset couldn't be cached and won't appear."else i.resolve
"Some assets couldn't be cached and won't appear."}end end)end p=d(c.components.window).new(n)if g.secureMode then task.
spawn(function()local q,r=g.fontManager:loadFont(j.fontAsset,Enum.FontWeight.Medium),g.fontManager:loadFont(j.fontAsset,
Enum.FontWeight.SemiBold)if not p.unloaded and q and r and q~=g.fallbackFont and r~=g.fallbackFont then p:ChangeTheme{
Font=q,TitleFont=r}end end)end task.spawn(function()task.wait(0.5)o:Destroy()task.wait(0.5)if not p.unloaded then p:
Show()end end)return p::any end return f::k.Rayfield end)()end,[3]=function()local b,c,d=a(3)local e return(function(...
)local f={}f.__index=f f.__type='Action'local g=c.Parent.Parent.utility local h,i,j=d(g.variables),d(g.log),d(g.
HapticEngine)function f.new(k,l)l=if typeof(l)=='table'then l else{}local m=setmetatable({window=assert(k,
'Missing argument #1 (Window expected)'),name=l.name or l.Name or'Action',icon=assert(l.icon or l.Icon,
'Missing argument (Icon expected)'),callback=assert(l.callback or l.Callback,'Missing argument (Function expected)'),
linkedTab=l.linkedTab or l.LinkedTab},f)m.action=m.window:Create('Frame',{Name=m.name,BorderSizePixel=0,LayoutOrder=-(l.
order or 0),Size=UDim2.fromOffset(24,24),BackgroundTransparency=1,Parent=m.window.actionContainer})m.iconLabel=m.window:
Create('ImageLabel',{Image=m.icon,Size=UDim2.fromOffset(20,20),BorderSizePixel=0,AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),BackgroundTransparency=1,ImageTransparency=1,Parent=m.action},{ImageColor3=
'ActionColor'})m.interact=m.window:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),
BorderSizePixel=0,Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),TextTransparency=1,Parent=m.action}
)local function n()if m.linkedTab and m.window.selectedTab==m.linkedTab then return end if m.isLit and m:isLit()then
return end h.tweenService:Create(m.iconLabel,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{
ImageTransparency=0.6}):Play()end m.window:Connect(m.interact.MouseButton1Click,function()j.click()task.spawn(function()
local o,p=pcall(m.callback)if not o then i.warn(`Rayfield encountered an error, with the callback for a {m.__type} component named '{
m.name}':`)i.print(p)end n()end)end)m.window:Connect(m.interact.MouseEnter,function()if not m.window:_interactive()then
return end h.tweenService:Create(m.iconLabel,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{
ImageTransparency=0.2}):Play()end)m.window:Connect(m.interact.MouseLeave,n)return m end return f end)()end,[4]=function(
)local b,c,d=a(4)local e return(function(...)local f={}f.__index=f f.__type='Button'local g=c.Parent.Parent.utility
local h,i,j,k,l=d(g.variables),d(g.functions),d(g.moveable),d(g.locale),d(g.HapticEngine)function f.new(m,n)n=if typeof(
n)=='table'then n else{}local o=setmetatable({tab=assert(m,'Missing argument #1 (Tab expected)'),window=m.window,name=n.
name or n.Name or'Button',icon=n.icon or n.Icon,description=n.description or n.Description,compact=m.compact or false,
callback=n.callback or n.Callback or function()end},f)if o.compact then o:_buildCompact()else o:_buildFull()end if o.
description and not o.compact then o.descriptor=d(c.Parent.descriptor).new(o.tab,{description=o.description})end return
o end function f._runCallback(m)m.window:_runGuarded(m,m.callback)end function f._buildFull(m)m.main=m.window:Create(
'Frame',{Size=UDim2.new(1,-20,0,43),BorderSizePixel=0,Name=m.name,BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,Parent=m.tab.tabPage},{BackgroundTransparency='ElementTransparency'})m.stroke=m.window:
StyleElementBody(m.main)m.hoverOverlay=m.window:CreateHoverOverlay(m.main)m.container=m.window:Create('Frame',{
BorderSizePixel=0,Parent=m.main,Size=UDim2.new(0,170,0,16),Position=UDim2.new(0,20,0.5,0),AnchorPoint=Vector2.new(0,0.5)
,BackgroundTransparency=1})m.containerLayout=m.window:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.
FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.
Left,Parent=m.container})if m.icon then m.iconLabel=m.window:Create('ImageLabel',{Image=m.icon,Size=UDim2.fromOffset(16,
16),BorderSizePixel=0,BackgroundTransparency=1,ImageTransparency=1,Parent=m.container},{ImageColor3='ContentColor'})end
m.title=m.window:Create('TextLabel',{Text=k.t(m.name),Size=UDim2.fromOffset(250,16),BorderSizePixel=0,
BackgroundTransparency=1,TextSize=16,AutomaticSize=Enum.AutomaticSize.X,TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=true,LayoutOrder=1,TextTransparency=1,Parent=m.container},{TextColor3='ContentColor',FontFace='Font'})m.
interact=m.window:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),BorderSizePixel=0,Position=
UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),TextTransparency=1,Parent=m.main})m.window:_wireElementHover(m
)m.window:ConnectFor(m,m.interact.MouseButton1Click,function()l.click()h.tweenService:Create(m.stroke,TweenInfo.new(0.25
,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=1}):Play()h.tweenService:Create(m.main,TweenInfo.new(0.6
,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=UDim2.new(1,-26,0,43)}):Play()m:_runCallback()task.wait(
0.11)h.tweenService:Create(m.main,TweenInfo.new(0.25,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=UDim2.
new(1,-20,0,43)}):Play()h.tweenService:Create(m.stroke,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.
Out),{Transparency=m.window.theme.ElementStrokeTransparency}):Play()end)end function f._buildCompact(m)local n=m.window
m.main,m.stroke,m.interact=n:_buildCompactRow(m.tab,m.name)m.hoverOverlay=m.interact n:Create('UIPadding',{PaddingLeft=
UDim.new(0,16),PaddingRight=UDim.new(0,16),Parent=m.interact})n:Create('UIListLayout',{FillDirection=Enum.FillDirection.
Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Center,Padding=
UDim.new(0,6),Parent=m.interact})if m.icon then m.iconLabel=n:Create('ImageLabel',{Image=m.icon,Size=UDim2.fromOffset(16
,16),BorderSizePixel=0,BackgroundTransparency=1,LayoutOrder=0,ImageTransparency=1,Parent=m.interact},{ImageColor3=
'ContentColor'})end m.title=n:Create('TextLabel',{Text=k.t(m.name),Size=UDim2.fromOffset(0,16),AutomaticSize=Enum.
AutomaticSize.X,BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,LayoutOrder=1,TextTransparency=1,Parent=m.interact},{TextColor3='ContentColor',
FontFace='Font'})n:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Shrink,Parent=m.title})m.window:_wireElementHover(m)m.
window:ConnectFor(m,m.interact.MouseButton1Click,function()l.click()h.tweenService:Create(m.stroke,TweenInfo.new(0.25,
Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=1}):Play()m:_runCallback()task.wait(0.11)h.tweenService:
Create(m.stroke,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=m.window.theme.
ElementStrokeTransparency}):Play()end)end function f._setShown(m,n,o)if n then m.window:_revealCommon(m,o)else m.window:
_hideCommon(m,o)end end function f._minWidth(m)local n=32 if m.icon then n+=22 end n+=i.textWidth(m.window.theme.Font,16
,m.name)return n end j(f)return f end)()end,[5]=function()local b,c,d=a(5)local e return(function(...)local f=c.Parent.
Parent.utility local g,h,i,j,k,l=d(f.variables),d(f.filesystem),d(f.constants),d(f.locale),d(f.HapticEngine),{}function
l.buildCollapsedFace(m)m.collapsedIcon=m:Create('ImageLabel',{Name='CollapsedIcon',AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,16,0.5,0),Size=UDim2.fromOffset(24,24),BackgroundTransparency=1,Image=m.showIcon,ZIndex=i.zIndex.
restoreContent,ImageTransparency=1,Parent=m.main},{ImageColor3='TitlingColor'})m:Create('UICorner',{Parent=m.
collapsedIcon},{CornerRadius='PillCornerRadius'})local n=m:Create('Frame',{Name='CollapsedText',AnchorPoint=Vector2.new(
0,0.5),Position=UDim2.new(0,50,0.5,0),Size=UDim2.new(1,-60,0,32),BackgroundTransparency=1,ZIndex=i.zIndex.restoreContent
,Parent=m.main})m:Create('UIListLayout',{Padding=UDim.new(0,1),VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder
=Enum.SortOrder.LayoutOrder,Parent=n})m.collapsedTitle=m:Create('TextLabel',{Name='Title',Text=m.showName,Size=UDim2.
new(1,0,0,16),BackgroundTransparency=1,FontFace=g.brandFont(Enum.FontWeight.Medium),RichText=true,TextSize=16,
TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=1,ZIndex=i.zIndex.restoreContent,TextTransparency=1
,Parent=n},{TextColor3='TitlingColor'})m.collapsedSubtitle=m:Create('TextLabel',{Name='Subtitle',Text=j.t'Tap to show',
Size=UDim2.new(1,0,0,14),BackgroundTransparency=1,FontFace=g.brandFont(Enum.FontWeight.Medium),TextSize=14,
TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=2,ZIndex=i.zIndex.restoreContent,TextTransparency=1,Parent=n},{
TextColor3='TitlingColor'})m.collapsedInteract=m:Create('TextButton',{Name='CollapsedInteract',BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),Text='',TextTransparency=1,Visible=false,ZIndex=i.zIndex.restoreInteract,Parent=m.main})m:
Connect(m.collapsedInteract.MouseButton1Click,function()k.click()m:ToggleHide()end)end function l.isNewUser()if typeof(h
.isfile)~='function'or typeof(h.writefile)~='function'then return true end local m,n,o=g.fileSystemManager:getPath
'lastuser.txt',tostring(g.localPlayer.UserId),true pcall(function()if h.isfile(m)then o=h.readfile(m)~=n end end)pcall(
function()h.writefile(m,n)end)return o end function l.setCollapsedShown(m,n,o)local p={[m.collapsedIcon]={
ImageTransparency=if n then 0 else 1},[m.collapsedTitle]={TextTransparency=if n then 0 else 1},[m.collapsedSubtitle]={
TextTransparency=if n then 0.5 else 1}}for q,r in p do if o then g.tweenService:Create(q,o,r):Play()else for s,t in r do
q[s]=t end end end end return l end)()end,[6]=function()local b,c,d=a(6)local e return(function(...)local f={}f.__index=
f f.__type='ColorPicker'local g=c.Parent.Parent.utility local h,i,j,k,l,m,n,o,p,q,r,s,t,u,v,w,x,y=d(g.variables),d(g.
functions),d(g.moveable),d(g.constants),d(g.locale),d(g.HapticEngine),ColorSequence.new{ColorSequenceKeypoint.new(0,
Color3.fromRGB(255,0,0)),ColorSequenceKeypoint.new(0.17,Color3.fromRGB(255,255,0)),ColorSequenceKeypoint.new(0.33,Color3
.fromRGB(0,255,0)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(0,255,255)),ColorSequenceKeypoint.new(0.67,Color3.
fromRGB(0,0,255)),ColorSequenceKeypoint.new(0.83,Color3.fromRGB(255,0,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(
255,0,0))},41,52,Vector2.new(150,120),184,10,214,10,240,62,8,400 local z,A,B,C,D,E,F,G={wide={height=190,previewPos=
UDim2.new(1,-20,0,p+39),previewSize=UDim2.new(1,-(v+20),0,78),hexPos=UDim2.new(0,v,0,p+90),hexSize=UDim2.new(1,-(v+20+w+
x),0,30),alphaFieldPos=UDim2.new(1,-(20+w),0,p+90),alphaFieldSize=UDim2.new(0,w,0,30)},narrow={height=296,previewPos=
UDim2.new(1,-20,0,p+q.Y+40),previewSize=UDim2.new(1,-40,0,56),hexPos=UDim2.new(0,20,0,p+q.Y+78),hexSize=UDim2.new(1,-(40
+w+x),0,30),alphaFieldPos=UDim2.new(1,-(20+w),0,p+q.Y+78),alphaFieldSize=UDim2.new(0,w,0,30)}},UDim2.new(1,-16,0,o/2),
UDim2.fromOffset(40,22),TweenInfo.new(0.5,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.4,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out),TweenInfo.new(0.3,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),TweenInfo
.new(0.12,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection
.Out)local function H(I)return math.clamp(I,0,1)end local function I(J)return math.clamp(math.round(J),0,255)end local J
={black=Color3.fromRGB(0,0,0),white=Color3.fromRGB(255,255,255),red=Color3.fromRGB(255,0,0),green=Color3.fromRGB(0,255,0
),blue=Color3.fromRGB(0,0,255),yellow=Color3.fromRGB(255,255,0),cyan=Color3.fromRGB(0,255,255),magenta=Color3.fromRGB(
255,0,255),orange=Color3.fromRGB(255,165,0),purple=Color3.fromRGB(128,0,128),pink=Color3.fromRGB(255,105,180),brown=
Color3.fromRGB(139,69,19),gray=Color3.fromRGB(128,128,128),grey=Color3.fromRGB(128,128,128)}local function K(L,M,N)if M
<=0 then return Color3.new(N,N,N)end local function O(P,Q,R)R=R%1 if R<0.16666666666666666 then return P+(Q-P)*6*R
elseif R<0.5 then return Q elseif R<0.6666666666666666 then return P+(Q-P)*(0.6666666666666666-R)*6 end return P end
local P=if N<0.5 then N*(1+M)else N+M-N*M local Q=2*N-P return Color3.new(O(Q,P,L+0.3333333333333333),O(Q,P,L),O(Q,P,L-
0.3333333333333333))end local function L(M)local N={}for O in M:gmatch'[%d%.]+'do table.insert(N,tonumber(O))end return
N end local function M(N)if typeof(N)~='string'then return nil end local O=(N:lower():match'^%s*(.-)%s*$')or''if O==''
then return nil end if J[O]then return J[O]end local P,Q=O:match'^(%a+)',L(O)if(P=='hsv'or P=='hsb')and#Q>=3 then local
R,S,T=(Q[1]%360)/360,if Q[2]>1 then Q[2]/100 else Q[2],if Q[3]>1 then Q[3]/100 else Q[3]return Color3.fromHSV(R,H(S),H(T
))end if P=='hsl'and#Q>=3 then local R,S,T=(Q[1]%360)/360,if Q[2]>1 then Q[2]/100 else Q[2],if Q[3]>1 then Q[3]/100 else
Q[3]return K(R,H(S),H(T))end if(P=='rgb'or P=='rgba')and#Q>=3 then return Color3.fromRGB(I(Q[1]),I(Q[2]),I(Q[3]))end
local R=O:match'^#?(%x%x%x%x%x%x)$'or O:match'^#?(%x%x%x)$'or O:match'^0x(%x%x%x%x%x%x)$'if R then local S,T=pcall(
Color3.fromHex,R)if S then return T end end if#Q>=3 and not P then if Q[1]<=1 and Q[2]<=1 and Q[3]<=1 then return Color3
.new(H(Q[1]),H(Q[2]),H(Q[3]))end return Color3.fromRGB(I(Q[1]),I(Q[2]),I(Q[3]))end return nil end local function N(O,P)
if typeof(O)=='Color3'then return O end if typeof(O)=='string'then return M(O)or P end return P end function f.new(O,P)P
=if typeof(P)=='table'then P else{}local Q=setmetatable({tab=assert(O,'Missing argument #1 (Tab expected)'),window=O.
window,name=P.name or P.Name or'Color Picker',icon=P.icon or P.Icon,description=P.description or P.Description,
forgetState=P.forgetState or P.ForgetState or O.forgetState,callback=P.callback or P.Callback or function()end,_isOpen=
false},f)Q.value=N(P.color or P.Color or P.value or P.Value or P.default,Color3.fromRGB(255,255,255))Q.hue,Q.sat,Q.val=Q
.value:ToHSV()local R=P.alpha or P.Alpha or P.transparency Q.alpha=if type(R)=='number'then H(R)else 1 Q.flag=P.flag or
P.Flag or(not Q.forgetState and i.deriveFlagFromName(Q.name)or nil)Q.window:_registerControl(Q)Q.main=Q.window:Create(
'Frame',{Size=UDim2.new(1,-20,0,o),BorderSizePixel=0,Name=Q.name,BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,Parent=Q.tab.tabPage},{BackgroundTransparency='ElementTransparency'})Q.stroke=Q.window:
StyleElementBody(Q.main)Q.hoverOverlay=Q.window:CreateHoverOverlay(Q.main)Q:_buildHeader()Q:_buildPicker()Q.window:
ConnectFor(Q,Q.interact.MouseButton1Click,function()m.click()if Q._isOpen then Q:_close()else Q:_open()end end)Q.window:
ConnectFor(Q,Q.main.MouseEnter,function()if Q._isOpen or not Q.window:_interactive()then return end local S=Q.window.
theme h.tweenService:Create(Q.stroke,D,{Transparency=S.ElementStrokeHoverTransparency,Color=S.ElementStrokeHover}):Play(
)h.tweenService:Create(Q.title,D,{TextColor3=S.ElementTextHoverColor}):Play()h.tweenService:Create(Q.hoverOverlay,D,{
BackgroundTransparency=0.97}):Play()end)Q.window:ConnectFor(Q,Q.main.MouseLeave,function()local S=Q.window.theme h.
tweenService:Create(Q.stroke,D,{Transparency=S.ElementStrokeTransparency,Color=S.ElementStroke}):Play()h.tweenService:
Create(Q.title,D,{TextColor3=S.ContentColor}):Play()h.tweenService:Create(Q.hoverOverlay,D,{BackgroundTransparency=1}):
Play()end)if Q.description then Q.descriptor=d(c.Parent.descriptor).new(Q.tab,{description=Q.description})end Q:
_applyPickerVisibility(false,false)Q:_setControlsVisible(false)Q.window:ConnectFor(Q,Q.main:GetPropertyChangedSignal
'AbsoluteSize',function()if Q.window.animating or(Q.window.hidden and Q.window.hasShownOnce)then return end Q:
_applyLayout()end)Q:_applyLayout()Q:_render'instant'return Q end function f._buildHeader(O)O.container=O.window:Create(
'Frame',{Size=UDim2.new(0,170,0,16),Position=UDim2.new(0,20,0,o/2),AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency
=1,BorderSizePixel=0,ZIndex=5,Parent=O.main})O.window:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.
FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=O.
container})if O.icon then O.iconLabel=O.window:Create('ImageLabel',{Image=O.icon,Size=UDim2.fromOffset(16,16),
BorderSizePixel=0,BackgroundTransparency=1,ZIndex=5,ImageTransparency=1,Parent=O.container},{ImageColor3='ContentColor'}
)end O.title=O.window:Create('TextLabel',{Text=l.t(O.name),Size=UDim2.fromOffset(150,16),AutomaticSize=Enum.
AutomaticSize.X,BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,
LayoutOrder=1,ZIndex=5,TextTransparency=1,Parent=O.container},{TextColor3='ContentColor',FontFace='Font'})O.preview=O.
window:Create('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=A,Size=B,BackgroundColor3=O.value,BorderSizePixel=0,
ZIndex=3,BackgroundTransparency=1,Parent=O.main})O.window:Create('UICorner',{CornerRadius=UDim.new(0,8),Parent=O.preview
})O.previewShadow=O.window:CreateGlow(O.preview,O.value,20,1)O.invisibleGroup=O.window:Create('Frame',{Size=UDim2.
fromScale(1,1),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,
BorderSizePixel=0,ZIndex=5,Parent=O.preview})O.window:Create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal
,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Center,Padding=UDim.new(0,
6),SortOrder=Enum.SortOrder.LayoutOrder,Parent=O.invisibleGroup})O.invisibleIcon=O.window:Create('ImageLabel',{Image=k.
icons.colorpicker,Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,ImageTransparency=1,
Parent=O.invisibleGroup},{ImageColor3='ContentColor'})O.invisibleText=O.window:Create('TextLabel',{Text=l.t'Invisible',
Size=UDim2.fromOffset(0,16),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,BorderSizePixel=0,TextSize=15,
LayoutOrder=1,ZIndex=5,TextTransparency=1,Parent=O.invisibleGroup},{TextColor3='ContentColor',FontFace='Font'})O.
interact=O.window:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.new(1,0,0,o),Position=UDim2.fromScale(0,0),
BorderSizePixel=0,Text='',TextTransparency=1,AutoButtonColor=false,ZIndex=10,Parent=O.main})end function f._buildMap(O)O
.map=O.window:Create('Frame',{Position=UDim2.fromOffset(20,p),Size=UDim2.fromOffset(q.X,q.Y),BackgroundColor3=Color3.
fromHSV(O.hue,1,1),BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,Parent=O.main})O.window:Create('UICorner',{
CornerRadius=UDim.new(0,8),Parent=O.map})O.mapStroke=O.window:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),
Transparency=1,Parent=O.map})O.satOverlay=O.window:Create('Frame',{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.
fromRGB(255,255,255),BorderSizePixel=0,ZIndex=3,BackgroundTransparency=1,Parent=O.map})O.window:Create('UICorner',{
CornerRadius=UDim.new(0,8),Parent=O.satOverlay})O.window:Create('UIGradient',{Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(1,1)},Parent=O.satOverlay})O.valOverlay=O.window:Create(
'Frame',{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,ZIndex=4,
BackgroundTransparency=1,Parent=O.map})O.window:Create('UICorner',{CornerRadius=UDim.new(0,8),Parent=O.valOverlay})O.
window:Create('UIGradient',{Rotation=90,Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(1,0)},Parent=O.valOverlay})end function f._buildPicker(O)O:_buildMap()O.satCursor=O.window:
Create('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(12,12),BackgroundColor3=Color3.fromRGB(255,255,
255),BorderSizePixel=0,ZIndex=6,BackgroundTransparency=1,Parent=O.map})O.window:Create('UICorner',{CornerRadius=UDim.
new(1,0),Parent=O.satCursor})O.satCursorStroke=O.window:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),Thickness=2
,Transparency=1,Parent=O.satCursor})O.mapInteract=O.window:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.
fromScale(1,1),Text='',TextTransparency=1,AutoButtonColor=false,ZIndex=7,Parent=O.map})O.hueBar=O.window:Create('Frame',
{Position=UDim2.fromOffset(r,p),Size=UDim2.fromOffset(s,q.Y),BackgroundColor3=Color3.fromRGB(255,255,255),
BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,Parent=O.main})O.window:Create('UICorner',{CornerRadius=UDim.new(1,0
),Parent=O.hueBar})O.window:Create('UIGradient',{Color=n,Rotation=90,Parent=O.hueBar})O.hueHandle=O.window:Create(
'Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0,0),Size=UDim2.fromOffset(s+8,8),BackgroundColor3=
Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=4,BackgroundTransparency=1,Parent=O.hueBar})O.window:Create(
'UICorner',{CornerRadius=UDim.new(1,0),Parent=O.hueHandle})O.hueHandleStroke=O.window:Create('UIStroke',{Color=Color3.
fromRGB(255,255,255),Thickness=2,Transparency=1,Parent=O.hueHandle})O.hueInteract=O.window:Create('TextButton',{
BackgroundTransparency=1,Size=UDim2.new(1,16,1,8),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),
Text='',TextTransparency=1,AutoButtonColor=false,ZIndex=6,Parent=O.hueBar})O.alphaBar=O.window:Create('Frame',{Position=
UDim2.fromOffset(t,p),Size=UDim2.fromOffset(u,q.Y),BackgroundColor3=O.value,BorderSizePixel=0,ZIndex=2,
BackgroundTransparency=1,Parent=O.main})O.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=O.alphaBar})O.
alphaGradient=O.window:Create('UIGradient',{Rotation=90,Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(1,1)},Parent=O.alphaBar})O.alphaHandle=O.window:Create('Frame',{AnchorPoint=Vector2.new(0.5,
0.5),Position=UDim2.new(0.5,0,0,0),Size=UDim2.fromOffset(u+8,8),BackgroundColor3=Color3.fromRGB(255,255,255),
BorderSizePixel=0,ZIndex=4,BackgroundTransparency=1,Parent=O.alphaBar})O.window:Create('UICorner',{CornerRadius=UDim.
new(1,0),Parent=O.alphaHandle})O.alphaHandleStroke=O.window:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),
Thickness=2,Transparency=1,Parent=O.alphaHandle})O.alphaInteract=O.window:Create('TextButton',{BackgroundTransparency=1,
Size=UDim2.new(1,16,1,8),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),Text='',TextTransparency=1,
AutoButtonColor=false,ZIndex=6,Parent=O.alphaBar})O.hexBox=O.window:Create('Frame',{Position=UDim2.new(0,v,0,p+90),Size=
UDim2.new(1,-(v+20),0,30),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=2,BackgroundTransparency
=1,Parent=O.main})O.window:Create('UICorner',{CornerRadius=UDim.new(0,8),Parent=O.hexBox})O.hexBoxStroke=O.window:
Create('UIStroke',{Color=Color3.fromRGB(255,255,255),Transparency=1,Parent=O.hexBox})O.hexInput=O.window:Create(
'TextBox',{Text='#'..O.value:ToHex():upper(),PlaceholderText=l.t'Smart Input',Size=UDim2.new(1,-14,1,0),Position=UDim2.
fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,BorderSizePixel=0,TextSize=15,
TextXAlignment=Enum.TextXAlignment.Center,ClearTextOnFocus=false,ZIndex=3,TextTransparency=1,Parent=O.hexBox},{
TextColor3='ContentColor',FontFace='Font',PlaceholderColor3='PlaceholderColor'})O.alphaBox=O.window:Create('Frame',{
Position=UDim2.new(0,v,0,p+90),Size=UDim2.fromOffset(w,30),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=
0,ZIndex=2,BackgroundTransparency=1,Parent=O.main})O.window:Create('UICorner',{CornerRadius=UDim.new(0,8),Parent=O.
alphaBox})O.alphaBoxStroke=O.window:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),Transparency=1,Parent=O.
alphaBox})O.alphaInput=O.window:Create('TextBox',{Text=tostring(math.round(O.alpha*100))..'%',PlaceholderText='100%',
Size=UDim2.new(1,-10,1,0),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,
BorderSizePixel=0,TextSize=15,TextXAlignment=Enum.TextXAlignment.Center,ClearTextOnFocus=false,ZIndex=3,TextTransparency
=1,Parent=O.alphaBox},{TextColor3='ContentColor',FontFace='Font',PlaceholderColor3='PlaceholderColor'})O.window:
ConnectFor(O,O.mapInteract.InputBegan,function(P)if P.UserInputType==Enum.UserInputType.MouseButton1 or P.UserInputType
==Enum.UserInputType.Touch then O:_beginDrag('sat',P.UserInputType==Enum.UserInputType.MouseButton1)end end)O.window:
ConnectFor(O,O.hueInteract.InputBegan,function(P)if P.UserInputType==Enum.UserInputType.MouseButton1 or P.UserInputType
==Enum.UserInputType.Touch then O:_beginDrag('hue',P.UserInputType==Enum.UserInputType.MouseButton1)end end)O.window:
ConnectFor(O,O.alphaInteract.InputBegan,function(P)if P.UserInputType==Enum.UserInputType.MouseButton1 or P.
UserInputType==Enum.UserInputType.Touch then O:_beginDrag('alpha',P.UserInputType==Enum.UserInputType.MouseButton1)end
end)O.window:ConnectFor(O,h.userInputService.InputEnded,function(P)if(P.UserInputType==Enum.UserInputType.MouseButton1
or P.UserInputType==Enum.UserInputType.Touch)and O._drag then O:_endDrag()end end)O.window:ConnectFor(O,O.hexInput.
FocusLost,function()local P=M(O.hexInput.Text)if P then O:Set(P)else O.hexInput.Text='#'..O.value:ToHex():upper()end end
)O.window:ConnectFor(O,O.alphaInput.FocusLost,function()local P=tonumber((O.alphaInput.Text:gsub('[^%d%.]','')))if P
then O:SetAlpha(H(P/100))else O.alphaInput.Text=tostring(math.round(O.alpha*100))..'%'end end)end function f._beginDrag(
O,P,Q)if not O._isOpen then return end O._drag=P O._dragIsMouse=Q O:_setHeld(P)O:_pump()if O._dragConnection then O.
_dragConnection:Disconnect()O._dragConnection=nil end O._dragConnection=h.runService.RenderStepped:Connect(function()
local R=O._dragIsMouse and not h.userInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)if O.window.
unloaded or not O._drag or R then if R then O:_endDrag()return end if O._dragConnection then O._dragConnection:
Disconnect()O._dragConnection=nil end return end O:_pump()end)end function f._endDrag(O)O._drag=nil O:_setHeld(nil)if O.
_dragConnection then O._dragConnection:Disconnect()O._dragConnection=nil end O.window:_persist(O)end function f._setHeld
(O,P)local Q,R,S=if P=='sat'then UDim2.fromOffset(16,16)else UDim2.fromOffset(12,12),if P=='hue'then UDim2.fromOffset(s+
12,10)else UDim2.fromOffset(s+8,8),if P=='alpha'then UDim2.fromOffset(u+12,10)else UDim2.fromOffset(u+8,8)h.tweenService
:Create(O.satCursor,G,{Size=Q}):Play()h.tweenService:Create(O.hueHandle,G,{Size=R}):Play()h.tweenService:Create(O.
alphaHandle,G,{Size=S}):Play()end function f._mouseLocation(O)local P,Q=h.userInputService:GetMouseLocation(),O.window.
screenGui if Q and Q.IgnoreGuiInset then return P-h.guiService:GetGuiInset()end return P end function f._pump(O)local P=
O.alpha if O._drag=='sat'then local Q=O.map.AbsoluteSize if Q.X<=0 or Q.Y<=0 then return end local R=O:_mouseLocation()O
.sat=H((R.X-O.map.AbsolutePosition.X)/Q.X)O.val=1-H((R.Y-O.map.AbsolutePosition.Y)/Q.Y)elseif O._drag=='hue'then local Q
=O.hueBar.AbsoluteSize.Y if Q<=0 then return end local R=O:_mouseLocation()O.hue=H((R.Y-O.hueBar.AbsolutePosition.Y)/Q)
elseif O._drag=='alpha'then local Q=O.alphaBar.AbsoluteSize.Y if Q<=0 then return end local R=O:_mouseLocation()O.alpha=
1-H((R.Y-O.alphaBar.AbsolutePosition.Y)/Q)else return end local Q=Color3.fromHSV(O.hue,O.sat,O.val)if Q==O.value and O.
alpha==P then return end O.value=Q O:_render'drag'O:_fireCallback()end function f._render(O,P)local Q,R,S,T,U,V=Color3.
fromHSV(O.hue,1,1),UDim2.new(O.sat,0,1-O.val,0),UDim2.new(0.5,0,O.hue,0),UDim2.new(0.5,0,1-O.alpha,0),1-O.alpha,1-0.4*O.
alpha if P=='instant'then O.map.BackgroundColor3=Q O.satCursor.Position,O.satCursor.BackgroundColor3=R,O.value O.
hueHandle.Position,O.hueHandle.BackgroundColor3=S,Q O.alphaBar.BackgroundColor3=O.value O.alphaHandle.Position,O.
alphaHandle.BackgroundColor3=T,O.value O.preview.BackgroundColor3=O.value O.previewShadow.Color=O.value if not O.window.
hidden then O.preview.BackgroundTransparency=U O.previewShadow.Transparency=V end else local W=if P=='drag'then F else E
h.tweenService:Create(O.map,W,{BackgroundColor3=Q}):Play()h.tweenService:Create(O.satCursor,W,{Position=R,
BackgroundColor3=O.value}):Play()h.tweenService:Create(O.hueHandle,W,{Position=S,BackgroundColor3=Q}):Play()h.
tweenService:Create(O.alphaHandle,W,{Position=T,BackgroundColor3=O.value}):Play()h.tweenService:Create(O.alphaBar,E,{
BackgroundColor3=O.value}):Play()local X,Y={BackgroundColor3=O.value},{Color=O.value}if not O.window.hidden then X.
BackgroundTransparency=U Y.Transparency=V end h.tweenService:Create(O.preview,E,X):Play()h.tweenService:Create(O.
previewShadow,E,Y):Play()end if not O.hexInput:IsFocused()then O.hexInput.Text='#'..O.value:ToHex():upper()end if not O.
alphaInput:IsFocused()then O.alphaInput.Text=tostring(math.round(O.alpha*100))..'%'end O:_renderInvisible(P~='instant')
end function f._renderInvisible(O,P)local Q=0 if O._isOpen and not O.window.hidden then Q=H((0.12-O.alpha)/0.12)end
local R=1-Q if P then h.tweenService:Create(O.invisibleIcon,D,{ImageTransparency=R}):Play()h.tweenService:Create(O.
invisibleText,D,{TextTransparency=R}):Play()else O.invisibleIcon.ImageTransparency=R O.invisibleText.TextTransparency=R
end end function f._fireCallback(O)O.window:_runGuarded(O,O.callback,O.value,O.alpha)end function f._open(O)if O._isOpen
then return end O._isOpen=true O:_setControlsVisible(true)if O._outsideClickConn then O.window:Disconnect(O.
_outsideClickConn)end O._outsideClickConn=O.window:Connect(h.userInputService.InputBegan,function(P)if P.UserInputType~=
Enum.UserInputType.MouseButton1 and P.UserInputType~=Enum.UserInputType.Touch then return end local Q,R,S=P.Position,O.
main.AbsolutePosition,O.main.AbsoluteSize if Q.X<R.X or Q.X>R.X+S.X or Q.Y<R.Y or Q.Y>R.Y+S.Y then O:_close()end end)h.
tweenService:Create(O.main,C,{Size=UDim2.new(1,-20,0,O._openHeight)}):Play()h.tweenService:Create(O.preview,C,{Position=
O._previewOpenPos,Size=O._previewOpenSize}):Play()O:_applyPickerVisibility(true,true)O:_renderInvisible(true)end
function f._close(O)if not O._isOpen then return end O._isOpen=false if O._outsideClickConn then O.window:Disconnect(O.
_outsideClickConn)O._outsideClickConn=nil end if O._drag then O:_endDrag()end if O.hexInput:IsFocused()then O.hexInput:
ReleaseFocus()end O:_applyPickerVisibility(false,true)O:_renderInvisible(true)h.tweenService:Create(O.preview,C,{
Position=A,Size=B}):Play()h.tweenService:Create(O.main,C,{Size=UDim2.new(1,-20,0,o)}):Play()task.delay(D.Time,function()
if not O._isOpen then O:_setControlsVisible(false)end end)end function f._applyPickerVisibility(O,P,Q)local R={[O.map]={
BackgroundTransparency=if P then 0 else 1},[O.satOverlay]={BackgroundTransparency=if P then 0 else 1},[O.valOverlay]={
BackgroundTransparency=if P then 0 else 1},[O.mapStroke]={Transparency=if P then 0.9 else 1},[O.satCursor]={
BackgroundTransparency=if P then 0 else 1},[O.satCursorStroke]={Transparency=if P then 0 else 1},[O.hueBar]={
BackgroundTransparency=if P then 0 else 1},[O.hueHandle]={BackgroundTransparency=if P then 0 else 1},[O.hueHandleStroke]
={Transparency=if P then 0 else 1},[O.alphaBar]={BackgroundTransparency=if P then 0 else 1},[O.alphaHandle]={
BackgroundTransparency=if P then 0 else 1},[O.alphaHandleStroke]={Transparency=if P then 0 else 1},[O.hexBox]={
BackgroundTransparency=if P then 0.9 else 1},[O.hexBoxStroke]={Transparency=if P then 0.85 else 1},[O.hexInput]={
TextTransparency=if P then 0.4 else 1},[O.alphaBox]={BackgroundTransparency=if P then 0.9 else 1},[O.alphaBoxStroke]={
Transparency=if P then 0.85 else 1},[O.alphaInput]={TextTransparency=if P then 0.4 else 1}}for S,T in R do if Q then h.
tweenService:Create(S,D,T):Play()else for U,V in T do S[U]=V end end end end function f._setControlsVisible(O,P)for Q,R
in{O.map,O.hueBar,O.alphaBar,O.hexBox,O.alphaBox}do R.Visible=P end end function f._applyLayout(O)local P=O.main.
AbsoluteSize.X local Q=if P>0 and P<y then'narrow'else'wide'if Q==O._layoutMode then return end O._layoutMode=Q local R=
z[Q]O._openHeight=R.height O._previewOpenPos=R.previewPos O._previewOpenSize=R.previewSize O.hexBox.Position=R.hexPos O.
hexBox.Size=R.hexSize O.alphaBox.Position=R.alphaFieldPos O.alphaBox.Size=R.alphaFieldSize if O._isOpen then h.
tweenService:Create(O.main,C,{Size=UDim2.new(1,-20,0,O._openHeight)}):Play()h.tweenService:Create(O.preview,C,{Position=
O._previewOpenPos,Size=O._previewOpenSize}):Play()end end function f.Set(O,P,Q)O.value=N(P,O.value)O.hue,O.sat,O.val=O.
value:ToHSV()O:_render(if O._isOpen then'animate'else'instant')if not Q then O:_fireCallback()O.window:_persist(O)end
end function f.SetAlpha(O,P,Q)O.alpha=H(if type(P)=='number'then P else O.alpha)O:_render(if O._isOpen then'animate'else
'instant')if not Q then O:_fireCallback()O.window:_persist(O)end end function f._serialize(O)return O.value:ToHex()..
string.format('%02x',math.clamp(math.round((O.alpha or 1)*255),0,255))end function f._deserialize(O,P)local Q=tostring(P
)if#Q>=8 then O:SetAlpha((tonumber(Q:sub(7,8),16)or 255)/255,true)Q=Q:sub(1,6)end O:Set(Color3.fromHex(Q))end function f
._setShown(O,P,Q)local R=O.window if P then R:_revealCommon(O,Q)R:_reveal(O.preview,{BackgroundTransparency=1-O.alpha},Q
)R:_reveal(O.previewShadow,{Transparency=1-0.4*O.alpha},Q)else R:_hideCommon(O,Q)R:_reveal(O.preview,{
BackgroundTransparency=1},Q)R:_reveal(O.previewShadow,{Transparency=1},Q)if O._isOpen then O:_close()end end end j(f)
return f end)()end,[7]=function()local b,c,d=a(7)local e return(function(...)local f={}f.__index=f f.__type='Descriptor'
local g=d(c.Parent.Parent.utility.locale)function f.new(h,i)i=if typeof(i)=='table'then i else{}local j=setmetatable({
tab=assert(h,'Missing argument #1 (Tab expected)'),window=h.window,description=i.description or i.Description or''},f)j.
main=j.window:Create('Frame',{AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Size=UDim2.new(1,-30,0,0),
Parent=j.tab.tabPage})j.window:Create('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Parent=j.main})j.titleLabel=j
.window:Create('TextLabel',{AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,RichText=true,Size=UDim2.new(1,-
90,0,0),Text=g.t(j.description),TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextTransparency=1,
Parent=j.main},{TextColor3='ContentColor',FontFace='Font'})j.window:Create('Frame',{BackgroundTransparency=1,
BorderSizePixel=0,LayoutOrder=1,Size=UDim2.fromOffset(0,15),Parent=j.main})return j end return f end)()end,[8]=function(
)local b,c,d=a(8)local e return(function(...)local f={}f.__index=f f.__type='Drag'local g=c.Parent.Parent.utility local
h,i=d(g.variables),d(g.constants)function f.new(j,k)k=if typeof(k)=='table'then k else{}local l=setmetatable({window=
assert(j,'Missing argument #1 (Window expected)')},f)l.drag=l.window:Create('Frame',{BackgroundTransparency=1,Size=UDim2
.fromOffset(150,20),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,l.window.size.Y.Offset/2+15),ZIndex=i.
zIndex.drag,Visible=false,Parent=l.window.screenGui})l.dragCosmetic=l.window:Create('Frame',{BackgroundColor3=Color3.
fromRGB(255,255,255),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.3),ZIndex=i.zIndex.drag,
BackgroundTransparency=1,Size=UDim2.fromOffset(0,4),Parent=l.drag})l.window:Create('UICorner',{CornerRadius=UDim.new(0,
20),Parent=l.dragCosmetic})l.window:CreateGlow(l.dragCosmetic,Color3.fromRGB(255,255,255),10,0.5)l.dragInteract=l.window
:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),TextTransparency=1,ZIndex=i.zIndex.drag,Parent=
l.drag})local m,n,o,p=false,Vector2.zero,(l.window.screenGui)if o and o.IgnoreGuiInset then n=h.guiService:GetGuiInset()
end local function q()local r,s,t=h.userInputService and h.userInputService:GetMouseLocation()or Vector2.new(0,0),p or
Vector2.new(0,0),n or Vector2.new(0,0)return r+s+t end local function r()local s=q()local t,u=s.X,s.Y if l.window.
settings and l.window.settings.keepOnScreen then local v,w,x=l.window.main.AbsoluteSize,l.window.screenGui.AbsoluteSize,
8 local y,z=v.X/2,v.Y/2 t=math.clamp(t,y+x,math.max(y+x,w.X-y-x))u=math.clamp(u,z+x,math.max(z+x,w.Y-z-x))end local v,w=
UDim2.fromOffset(t,u),UDim2.fromOffset(t,u+(l.window.main.Size.Y.Offset/2+15))return v,w end l.window:Connect(l.drag.
MouseEnter,function()if not m and not l.window.hidden then h.tweenService:Create(l.dragCosmetic,TweenInfo.new(0.25,Enum.
EasingStyle.Back,Enum.EasingDirection.Out),{BackgroundTransparency=0.5,Size=UDim2.new(0,120,0,4)}):Play()end end)l.
window:Connect(l.drag.MouseLeave,function()if not m and not l.window.hidden then h.tweenService:Create(l.dragCosmetic,
TweenInfo.new(0.25,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{BackgroundTransparency=0.7,Size=UDim2.new(0,100,0,4)
}):Play()end end)l.window:Connect(l.dragInteract.InputBegan,function(s,t)if t then return end local u=s.UserInputType.
Name if u=='MouseButton1'or u=='Touch'then m=true if o and o.IgnoreGuiInset then n=h.guiService:GetGuiInset()end p=l.
window.main.AbsolutePosition+l.window.main.AbsoluteSize*l.window.main.AnchorPoint-h.userInputService:GetMouseLocation()
if not l.window.hidden then h.tweenService:Create(l.dragCosmetic,TweenInfo.new(0.35,Enum.EasingStyle.Back,Enum.
EasingDirection.Out),{Size=UDim2.new(0,110,0,4),BackgroundTransparency=0}):Play()end end end)l.window:Connect(h.
userInputService.InputEnded,function(s)if not m then return end local t=s.UserInputType.Name if t=='MouseButton1'or t==
'Touch'then m=false if not l.window.hidden then h.tweenService:Create(l.dragCosmetic,TweenInfo.new(0.35,Enum.EasingStyle
.Back,Enum.EasingDirection.Out),{Size=UDim2.new(0,100,0,4),BackgroundTransparency=0.7}):Play()local u,v,w=TweenInfo.new(
0.3,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),r()h.tweenService:Create(l.window.main,u,{Position=v}):Play()h.
tweenService:Create(l.drag,u,{Position=w}):Play()end end end)local s,t=1e-7,1e-60 l.window:Connect(h.runService.
RenderStepped,function(u)if m and not l.window.hidden then local v,w=r()l.window.main.Position=l.window.main.Position:
Lerp(v,1-s^u)l.drag.Position=l.drag.Position:Lerp(w,1-t^u)end end)return l end return f end)()end,[9]=function()local b,
c,d=a(9)local e return(function(...)local f={}f.__index=f f.__type='Dropdown'local g=c.Parent.Parent.utility local h,i,j
,k,l,m=d(g.variables),d(g.functions),d(g.image),d(g.constants),d(g.locale),d(g.HapticEngine)local n,o,p,q,r,s,t,u,v=k.
icons.chevron,k.icons.check,k.icons.dot,k.icons.search,UDim.new(0,12),UDim.new(0,7),30,38,TweenInfo.new(0.35,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out)local function w(x)local y,z={},{}for A,B in x do if typeof(B)==
'string'and not y[B]then y[B]=true table.insert(z,B)end end return z end local function x(y,z)if y==nil then return{}end
if typeof(y)=='string'then return{y}end if typeof(y)=='table'then local A=w(y)if not z and#A>1 then return{A[1]}end
return A end return{}end function f.new(y,z)z=if typeof(z)=='table'then z else{}local A,B=z.options or z.Options or{},z.
multiSelect or z.MultiSelect or z.MultipleOptions or false local C,D=setmetatable({tab=assert(y,
'Missing argument #1 (Tab expected)'),window=y.window,name=z.name or z.Name or'Dropdown',icon=z.icon or z.Icon,
description=z.description or z.Description,forgetState=z.forgetState or z.ForgetState or y.forgetState,flag=z.flag or z.
Flag or(not(z.forgetState or z.ForgetState or y.forgetState)and i.deriveFlagFromName(z.name or z.Name or'Dropdown')or
nil),callback=z.callback or z.Callback or function()end,options=w(A),multiSelect=B,placeholderText=l.resolve(z.
placeholder or z.Placeholder or'None'),value=x(z.value or z.Value or z.currentOption or z.CurrentOption,B),_isOpen=false
,_optionFrames={}},f),{}for E,F in C.value do if table.find(C.options,F)then table.insert(D,F)end end C.value=D C.window
:_registerControl(C)C.main=C.window:Create('Frame',{Size=UDim2.new(1,-20,0,41),BorderSizePixel=0,Name=C.name,
ClipsDescendants=true,BackgroundTransparency=1,Parent=C.tab.tabPage})C.top=C.window:Create('Frame',{Size=UDim2.new(1,0,0
,41),Position=UDim2.fromScale(0,0),BorderSizePixel=0,BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency
=1,ZIndex=1,Parent=C.main},{BackgroundTransparency='ElementTransparency'})C.stroke=C.window:StyleElementPanel(C.top)C.
hoverOverlay=C.window:CreateHoverOverlay(C.top)C.flashTarget=C.top C.container=C.window:Create('Frame',{BorderSizePixel=
0,Parent=C.top,Size=UDim2.new(0,170,0,16),Position=UDim2.new(0,20,0.5,0),AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1,ZIndex=5})C.containerLayout=C.window:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection
=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Left,Parent=C.container})if C.icon then C.iconLabel=C.window:Create('ImageLabel',{Image=C.icon,Size=
UDim2.fromOffset(16,16),BorderSizePixel=0,BackgroundTransparency=1,ImageTransparency=1,ZIndex=5,Parent=C.container},{
ImageColor3='ContentColor'})end C.title=C.window:Create('TextLabel',{Text=l.t(C.name),Size=UDim2.fromOffset(150,16),
BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,AutomaticSize=Enum.AutomaticSize.X,TextXAlignment=Enum.
TextXAlignment.Left,TextWrapped=true,LayoutOrder=1,TextTransparency=1,ZIndex=5,Parent=C.container},{TextColor3=
'ContentColor',FontFace='Font'})C.selectedLabel=C.window:Create('TextLabel',{AnchorPoint=Vector2.new(1,0.5),Position=
UDim2.new(1,-41,0.5,0),Size=UDim2.fromOffset(168,15),BorderSizePixel=0,BackgroundTransparency=1,TextSize=15,
TextXAlignment=Enum.TextXAlignment.Right,TextWrapped=true,TextTransparency=1,ZIndex=5,Parent=C.top},{TextColor3=
'ContentColor',FontFace='Font'})C.chevron=C.window:Create('ImageLabel',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.
new(1,-18,0.5,0),Size=UDim2.fromOffset(16,16),BorderSizePixel=0,BackgroundTransparency=1,Image='rbxassetid://'..
tostring(n),Rotation=180,ImageTransparency=1,ZIndex=5,Parent=C.top},{ImageColor3='ContentColor'})C.interact=C.window:
Create('TextButton',{BackgroundTransparency=1,Size=UDim2.new(1,0,0,41),Position=UDim2.fromScale(0,0),BorderSizePixel=0,
Text='',TextTransparency=1,ZIndex=10,AutoButtonColor=false,Parent=C.main})C.panel=C.window:Create('Frame',{AnchorPoint=
Vector2.new(1,1),Position=UDim2.new(1,0,1,0),Size=UDim2.new(1,0,1,-47),BorderSizePixel=0,BackgroundColor3=Color3.
fromRGB(255,255,255),ZIndex=1,BackgroundTransparency=1,Parent=C.main})C.panelStroke=C.window:StyleElementPanel(C.panel)C
.window:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.Vertical,VerticalAlignment=Enum.
VerticalAlignment.Top,HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=C.
panel})C.window:Create('UIPadding',{PaddingTop=UDim.new(0,7),PaddingBottom=UDim.new(0,6),Parent=C.panel})C:_buildSearch(
)C.list=C.window:Create('ScrollingFrame',{Active=true,Size=UDim2.new(1,0,0,0),BorderSizePixel=0,BackgroundTransparency=1
,ClipsDescendants=true,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),ScrollBarImageColor3=Color3.
fromRGB(240,240,240),ScrollBarThickness=3,ScrollBarImageTransparency=1,ScrollingDirection=Enum.ScrollingDirection.Y,
LayoutOrder=2,ZIndex=1,Parent=C.panel})C.window:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Fill,Parent=C.list})C.
listLayout=C.window:Create('UIListLayout',{Padding=UDim.new(0,5),SortOrder=Enum.SortOrder.LayoutOrder,
HorizontalAlignment=Enum.HorizontalAlignment.Center,Parent=C.list})C.window:Create('UIPadding',{PaddingBottom=UDim.new(0
,2),Parent=C.list})local function E(F)return table.find(C.value,F)~=nil end local function F(G,H)local I=E(G.name)local
J,K,L,M=if C._isOpen then(I and 0.9 or 0.95)else 1,if C._isOpen then(I and 0 or 0.3)else 1,if C._isOpen then(I and 0 or
0.7)else 1,if C._isOpen then(I and 0.85 or 0.93)else 1 j.assign(G.checkIcon,'Image',if I then o else p)if H then local N
=TweenInfo.new(0.3,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out)h.tweenService:Create(G.frame,N,{
BackgroundTransparency=J}):Play()h.tweenService:Create(G.title,N,{TextTransparency=K}):Play()h.tweenService:Create(G.
checkIcon,N,{ImageTransparency=L}):Play()h.tweenService:Create(G.stroke,N,{Transparency=M}):Play()else G.frame.
BackgroundTransparency=J G.title.TextTransparency=K G.checkIcon.ImageTransparency=L G.stroke.Transparency=M end end
local function G()if C.multiSelect then local H=#C.value if H==0 then C.selectedLabel.Text=C.placeholderText elseif H==1
then C.selectedLabel.Text=C.value[1]else C.selectedLabel.Text=l.resolve'Various'end else C.selectedLabel.Text=C.value[1]
or C.placeholderText end end C._renderOptionState=F C._updateSelectedLabel=G local function H(I)local J=C.window:Create(
'Frame',{Size=UDim2.new(1,-12,0,38),BorderSizePixel=0,BackgroundTransparency=1,Parent=C.list},{BackgroundColor3=
'DropdownHighlight'})local K,L,M,N=C.window:Create('UICorner',{CornerRadius=s,Parent=J}),C.window:Create('UIStroke',{
Color=Color3.fromRGB(255,255,255),Transparency=1,Parent=J}),C.window:Create('TextButton',{BackgroundTransparency=1,Size=
UDim2.fromScale(1,1),Text='',TextTransparency=1,ZIndex=50,Parent=J}),C.window:Create('Frame',{AnchorPoint=Vector2.new(0,
0.5),Position=UDim2.new(0,14,0.5,0),Size=UDim2.fromOffset(170,16),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=5,
Parent=J})C.window:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=N})local O,P=C.window:
Create('ImageLabel',{Image='rbxassetid://'..tostring(o),Size=UDim2.fromOffset(16,16),BorderSizePixel=0,
BackgroundTransparency=1,ImageTransparency=1,ZIndex=5,Parent=N},{ImageColor3='ContentColor'}),C.window:Create(
'TextLabel',{Text=I,Size=UDim2.fromOffset(170,16),BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,TextXAlignment=
Enum.TextXAlignment.Left,TextWrapped=true,LayoutOrder=1,TextTransparency=1,ZIndex=5,Parent=N},{TextColor3='ContentColor'
,FontFace='Font'})local Q={name=I,frame=J,interact=M,title=P,checkIcon=O,container=N,stroke=L,corner=K}C.window:
ConnectFor(C,J.MouseEnter,function()if not C._isOpen or not C.window:_interactive()then return end if E(I)then return
end h.tweenService:Create(J,TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{BackgroundTransparency=
0.9}):Play()h.tweenService:Create(P,TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{TextTransparency
=0.15}):Play()end)C.window:ConnectFor(C,J.MouseLeave,function()if not C._isOpen then return end if E(I)then return end h
.tweenService:Create(J,TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{BackgroundTransparency=0.95})
:Play()h.tweenService:Create(P,TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{TextTransparency=0.3}
):Play()end)C.window:ConnectFor(C,M.MouseButton1Click,function()if not C._isOpen then return end m.click()local R=E(I)if
not C.multiSelect then if R then C:_close()return end table.clear(C.value)table.insert(C.value,I)else if R then local S=
table.find(C.value,I)if S then table.remove(C.value,S)end else table.insert(C.value,I)end end for S,T in C._optionFrames
do F(T,true)end G()C.window:_runGuarded(C,C.callback,C:_callbackValue())C.window:_persist(C)if not C.multiSelect then
task.wait(0.1)C:_close()end end)return Q end C._buildOption=H for I,J in C.options do local K=H(J)table.insert(C.
_optionFrames,K)end G()C:_updateCorners()C.window:ConnectFor(C,C.interact.MouseButton1Click,function()m.click()if C.
_isOpen then C:_close()else C:_open()end end)C.window:ConnectFor(C,C.main.MouseEnter,function()if C._isOpen or not C.
window:_interactive()then return end h.tweenService:Create(C.title,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),{TextColor3=C.window.theme.ElementTextHoverColor}):Play()h.tweenService:Create(C.hoverOverlay,
TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{BackgroundTransparency=0.97}):Play()end)C.window:
ConnectFor(C,C.main.MouseLeave,function()h.tweenService:Create(C.title,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),{TextColor3=C.window.theme.ContentColor}):Play()h.tweenService:Create(C.hoverOverlay,TweenInfo.new(
0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{BackgroundTransparency=1}):Play()end)if C.description then C.
descriptor=d(c.Parent.descriptor).new(C.tab,{description=C.description})end return C end function f._callbackValue(y)if
y.multiSelect then return table.clone(y.value)end return y.value[1]end function f._buildSearch(y)y._searchOpen=false y.
searchbar=y.window:Create('Frame',{Name='Search',Size=UDim2.new(1,-12,0,t),BorderSizePixel=0,BackgroundColor3=Color3.
fromRGB(255,255,255),BackgroundTransparency=1,LayoutOrder=1,ClipsDescendants=false,ZIndex=1,Parent=y.panel})y.window:
Create('UICorner',{CornerRadius=UDim.new(0,12),Parent=y.searchbar})y.searchStroke=y.window:Create('UIStroke',{Color=
Color3.fromRGB(255,255,255),Transparency=1,Parent=y.searchbar})y.searchShadow=y.window:CreateGlow(y.searchbar,Color3.
fromRGB(255,255,255),20,1)y.searchToggle=y.window:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1
),Text='',TextTransparency=1,ZIndex=51,Parent=y.searchbar})y.searchInput=y.window:Create('TextBox',{Text='',
PlaceholderText=l.t'Search...',Size=UDim2.new(1,-58,0,16),Position=UDim2.new(0,44,0.5,0),AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,TextEditable=false,
Interactable=false,ZIndex=52,TextTransparency=1,Parent=y.searchbar},{TextColor3='ContentColor',FontFace='Font',
PlaceholderColor3='PlaceholderColor'})y.searchIcon=y.window:Create('ImageButton',{Image='rbxassetid://'..tostring(q),
Size=UDim2.fromOffset(20,20),Position=UDim2.new(0,24,0.5,0),AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,
ScaleType=Enum.ScaleType.Fit,AutoButtonColor=false,ZIndex=53,ImageTransparency=1,Parent=y.searchbar},{ImageColor3=
'ContentColor'})y.window:ConnectFor(y,y.searchToggle.MouseButton1Click,function()if not y._searchOpen then y:
_expandSearch()end end)y.window:ConnectFor(y,y.searchIcon.MouseButton1Click,function()if y._searchOpen then y:
_collapseSearch()else y:_expandSearch()end end)y.window:ConnectFor(y,y.searchInput:GetPropertyChangedSignal'Text',
function()y:_applyFilter(y.searchInput.Text)end)y.window:ConnectFor(y,y.searchInput.FocusLost,function()if y.searchInput
.Text==''then y:_collapseSearch()end end)end function f._expandSearch(y)if y._searchOpen then return end y._searchOpen=
true y.searchInput.TextEditable=true y.searchInput.Interactable=true h.tweenService:Create(y.searchbar,v,{Size=UDim2.
new(1,-12,0,u),BackgroundTransparency=0.92}):Play()h.tweenService:Create(y.searchStroke,v,{Transparency=0.86}):Play()h.
tweenService:Create(y.searchShadow,v,{Transparency=0.92}):Play()h.tweenService:Create(y.searchInput,v,{TextTransparency=
0.3}):Play()y.searchInput:CaptureFocus()end function f._collapseSearch(y)if not y._searchOpen then return end y.
_searchOpen=false y.searchInput.TextEditable=false y.searchInput.Interactable=false y.searchInput:ReleaseFocus()y.
searchInput.Text=''h.tweenService:Create(y.searchbar,v,{Size=UDim2.new(1,-12,0,t),BackgroundTransparency=1}):Play()h.
tweenService:Create(y.searchStroke,v,{Transparency=1}):Play()h.tweenService:Create(y.searchShadow,v,{Transparency=1}):
Play()h.tweenService:Create(y.searchInput,v,{TextTransparency=1}):Play()end function f._applyFilter(y,z)z=string.lower(z
or'')for A,B in y._optionFrames do B.frame.Visible=z==''or string.find(string.lower(B.name),z,1,true)~=nil end y:
_updateCorners()y:_resizeToOptions()end function f._resizeToOptions(y)if not y._isOpen then return end h.tweenService:
Create(y.main,v,{Size=UDim2.new(1,-20,0,y:_openHeight())}):Play()end function f._updateCorners(y)local z={}for A,B in y.
_optionFrames do if B.frame.Visible then table.insert(z,B)end end for A,B in z do local C,D=if A==1 then r else s,if A==
#z then r else s B.corner.TopLeftRadius=C B.corner.TopRightRadius=C B.corner.BottomLeftRadius=D B.corner.
BottomRightRadius=D end end function f._openHeight(y)local z=0 for A,B in y._optionFrames do if B.frame.Visible then z+=
1 end end local A=z*38+math.max(0,z-1)*5+2 return math.min(180,95+A)end function f._open(y)if y._isOpen then return end
y._isOpen=true if y._outsideClickConn then y.window:Disconnect(y._outsideClickConn)end y._outsideClickConn=y.window:
Connect(h.userInputService.InputBegan,function(z)if z.UserInputType~=Enum.UserInputType.MouseButton1 and z.UserInputType
~=Enum.UserInputType.Touch then return end local A,B,C=z.Position,y.main.AbsolutePosition,y.main.AbsoluteSize if A.X<B.X
or A.X>B.X+C.X or A.Y<B.Y or A.Y>B.Y+C.Y then y:_close()end end)h.tweenService:Create(y.main,TweenInfo.new(0.5,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=UDim2.new(1,-20,0,y:_openHeight())}):Play()h.tweenService:
Create(y.chevron,TweenInfo.new(0.7,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Rotation=0}):Play()h.
tweenService:Create(y.panel,TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{BackgroundTransparency=y
.window.theme.ElementTransparency or 0}):Play()h.tweenService:Create(y.panelStroke,TweenInfo.new(0.4,Enum.EasingStyle.
Quint,Enum.EasingDirection.Out),{Transparency=y.window.theme.ElementStrokeTransparency}):Play()h.tweenService:Create(y.
searchIcon,TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{ImageTransparency=0.5}):Play()for z,A in
y._optionFrames do y._renderOptionState(A,true)end end function f._close(y)if not y._isOpen then return end y._isOpen=
false if y._outsideClickConn then y.window:Disconnect(y._outsideClickConn)y._outsideClickConn=nil end y:_collapseSearch(
)h.tweenService:Create(y.chevron,TweenInfo.new(0.7,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Rotation=180}
):Play()h.tweenService:Create(y.panel,TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{
BackgroundTransparency=1}):Play()h.tweenService:Create(y.panelStroke,TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),{Transparency=1}):Play()h.tweenService:Create(y.searchIcon,TweenInfo.new(0.4,Enum.EasingStyle.Quint
,Enum.EasingDirection.Out),{ImageTransparency=1}):Play()for z,A in y._optionFrames do y._renderOptionState(A,true)end h.
tweenService:Create(y.main,TweenInfo.new(0.5,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=UDim2.new(1,-
20,0,41)}):Play()end function f.Refresh(y,z)y.options=w(z or{})for A,B in y._optionFrames do B.frame:Destroy()end table.
clear(y._optionFrames)local A={}for B,C in y.value do if table.find(y.options,C)then table.insert(A,C)end end local B=#A
~=#y.value y.value=A for C,D in y.options do local E=y._buildOption(D)table.insert(y._optionFrames,E)if y._isOpen then y
._renderOptionState(E,false)end end y._updateSelectedLabel()y:_applyFilter(if y._searchOpen then y.searchInput.Text else
'')if B then y.window:_runGuarded(y,y.callback,y:_callbackValue())y.window:_persist(y)end end function f.Add(y,z)if
typeof(z)~='string'or z==''then return end if table.find(y.options,z)then return end table.insert(y.options,z)local A=y.
_buildOption(z)table.insert(y._optionFrames,A)if y._isOpen then y._renderOptionState(A,true)end y:_applyFilter(if y.
_searchOpen then y.searchInput.Text else'')end function f.Remove(y,z)local A=table.find(y.options,z)if not A then return
end table.remove(y.options,A)for B,C in y._optionFrames do if C.name==z then C.frame:Destroy()table.remove(y.
_optionFrames,B)break end end local B=table.find(y.value,z)if B then table.remove(y.value,B)y._updateSelectedLabel()y.
window:_runGuarded(y,y.callback,y:_callbackValue())y.window:_persist(y)end y:_applyFilter(if y._searchOpen then y.
searchInput.Text else'')end function f.Set(y,z,A)local B,C=x(z,y.multiSelect),{}for D,E in B do if table.find(y.options,
E)then table.insert(C,E)end end y.value=C for D,E in y._optionFrames do y._renderOptionState(E,true)end y.
_updateSelectedLabel()if not A then y.window:_runGuarded(y,y.callback,y:_callbackValue())end y.window:_persist(y)end
function f._setShown(y,z,A)local B=y.window B:_reveal(y.stroke,{Transparency=if z then B.theme.ElementStrokeTransparency
else 1},A)B:_reveal(y.title,{TextTransparency=if z then 0 else 1},A)B:_reveal(y.top,{BackgroundTransparency=if z then(B.
theme.ElementTransparency or 0)else 1},A)if y.iconLabel then B:_reveal(y.iconLabel,{ImageTransparency=if z then 0 else 1
},A)end if y.descriptor then B:_reveal(y.descriptor.titleLabel,{TextTransparency=if z then 0.7 else 1},A)end B:_reveal(y
.selectedLabel,{TextTransparency=if z then 0.5 else 1},A)B:_reveal(y.chevron,{ImageTransparency=if z then 0.5 else 1},A)
end function f.MoveTo(y,z)y.tab:_moveElement(y,z)end function f.MoveToTop(y)y.tab:_moveElement(y,1)end function f.
MoveToBottom(y)y.tab:_moveElement(y,#y.tab.elements)end function f.MoveUp(y)local z=table.find(y.tab.elements,y)if z
then y.tab:_moveElement(y,z-1)end end function f.MoveDown(y)local z=table.find(y.tab.elements,y)if z then y.tab:
_moveElement(y,z+1)end end return f end)()end,[10]=function()local b,c,d=a(10)local e return(function(...)local f={}f.
__index=f f.__type='Group'local g,h,i,j,k=d(c.Parent.Parent.utility.moveable),d(c.Parent.Parent.utility.log),d(c.Parent.
Parent.utility.ordering),8,{button=true,toggle=true,stat=true,slider=true}function f.new(l,m)m=if typeof(m)=='table'then
m else{}local n=string.lower(m.direction or m.Direction or'row')local o=n=='column'or n=='vertical'local p=not o local q
=if p then Enum.FillDirection.Horizontal else Enum.FillDirection.Vertical local r,s=setmetatable({tab=assert(l,
'Missing argument #1 (Tab expected)'),window=l.window,direction=q,compact=p,forgetState=l.forgetState,elements={}},f),l.
direction==Enum.FillDirection.Horizontal r.main=r.window:Create('Frame',{Name='Group',BackgroundTransparency=1,
BorderSizePixel=0,AutomaticSize=Enum.AutomaticSize.Y,Size=if p then UDim2.new(1,-20,0,0)else UDim2.new(1,0,0,0),Parent=r
.tab.tabPage})if s then r.main.Size=UDim2.new(0,0,0,0)r.window:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Fill,Parent
=r.main})end r.tabPage=r.main r.layout=r.window:Create('UIListLayout',{FillDirection=q,SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,j),VerticalAlignment=if p then Enum.VerticalAlignment.Center else Enum.VerticalAlignment.
Top,HorizontalAlignment=if p then Enum.HorizontalAlignment.Left else Enum.HorizontalAlignment.Center,Parent=r.main})
return r end function f._add(l,m,n)if l.compact and not k[m]then h.warn(`Rayfield: a row only holds compact elements (button/toggle/stat/slider), ignoring '{
m}'. Use a column for it.`)return nil end local o=d(c.Parent[m]).new(l,n)table.insert(l.elements,o)i(o,#l.elements*10)l.
window:_restoreLate(o)if l.compact then l:_wrapChild(o)end if not l.window.hidden then o:_setShown(true,true)end return
o end function f._wrapChild(l,m)l.layout.Wraps=true l.layout.HorizontalFlex=Enum.UIFlexAlignment.Fill m._widthManaged=
true local n=if m._minWidth then m:_minWidth()else 0 if n>0 then m.main.AutomaticSize=Enum.AutomaticSize.None m.main.
Size=UDim2.new(0,n,m.main.Size.Y.Scale,m.main.Size.Y.Offset)end end function f.CreateButton(l,m)return l:_add('button',m
)end function f.CreateToggle(l,m)return l:_add('toggle',m)end function f.CreateSwitch(l,m)return l:_add('toggle',m)end
function f.CreateStat(l,m)return l:_add('stat',m)end function f.CreateSlider(l,m)return l:_add('slider',m)end function f
.CreateDropdown(l,m)return l:_add('dropdown',m)end function f.CreateSection(l,m)return l:_add('section',m)end function f
._addGroup(l,m)m=if typeof(m)=='table'then table.clone(m)else{}if l.direction==Enum.FillDirection.Horizontal then l.
layout.Padding=UDim.new(0,-10)l.layout.VerticalAlignment=Enum.VerticalAlignment.Top if l.tab.direction~=Enum.
FillDirection.Horizontal then l.main.Size=UDim2.new(1,0,0,0)end end local n=f.new(l,m)table.insert(l.elements,n)n.main.
LayoutOrder=#l.elements*10 return n end function f.CreateGroup(l,m)return l:_addGroup(m)end function f._moveElement(l,m,
n)local o=table.find(l.elements,m)if not o then return end table.remove(l.elements,o)n=math.clamp(n,1,#l.elements+1)
table.insert(l.elements,n,m)for p,q in l.elements do i(q,p*10)end end function f._setShown(l,m,n)for o,p in l.elements
do p:_setShown(m,n)end end function f._refreshTheme(l)for m,n in l.elements do if n._refreshTheme then n:_refreshTheme()
end end end g(f)return f end)()end,[11]=function()local b,c,d=a(11)local e return(function(...)local f={}f.__index=f f.
__type='Input'local g=c.Parent.Parent.utility local h,i,j,k,l,m=d(g.variables),d(g.functions),d(g.moveable),d(g.locale),
d(g.constants),d(g.HapticEngine)local n,o=l.pillResizeInfo,TweenInfo.new(0.15,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out)function f.new(p,q)q=if typeof(q)=='table'then q else{}local r=setmetatable({tab=assert(p,
'Missing argument #1 (Tab expected)'),window=p.window,name=q.name or q.Name or'Input',icon=q.icon or q.Icon,description=
q.description or q.Description,forgetState=q.forgetState or q.ForgetState or p.forgetState,placeholder=q.placeholder or
q.Placeholder or'',numeric=q.numeric or q.Numeric or false,clearOnFocus=q.clearOnFocus or q.ClearOnFocus or false,
callback=q.callback or q.Callback or function()end},f)r.value=tostring(q.value or q.Value or q.currentValue or q.
CurrentValue or'')r.flag=q.flag or q.Flag or(not r.forgetState and i.deriveFlagFromName(r.name)or nil)r.window:
_registerControl(r)r.main=r.window:Create('Frame',{Size=UDim2.new(1,-20,0,41),BorderSizePixel=0,Name=r.name,
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=r.tab.tabPage},{BackgroundTransparency=
'ElementTransparency'})r.stroke=r.window:StyleElementBody(r.main)r.hoverOverlay=r.window:CreateHoverOverlay(r.main)r.
container=r.window:Create('Frame',{Size=UDim2.new(0,170,0,16),Position=UDim2.new(0,20,0.5,0),AnchorPoint=Vector2.new(0,
0.5),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,Parent=r.main})r.window:Create('UIListLayout',{Padding=UDim.
new(0,5),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,Parent=r.container}
)if r.icon then r.iconLabel=r.window:Create('ImageLabel',{Image=r.icon,Size=UDim2.fromOffset(16,16),BorderSizePixel=0,
BackgroundTransparency=1,ZIndex=5,ImageTransparency=1,Parent=r.container},{ImageColor3='ContentColor'})end r.title=r.
window:Create('TextLabel',{Text=k.t(r.name),Size=UDim2.fromOffset(150,16),AutomaticSize=Enum.AutomaticSize.X,
BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=1,ZIndex=5,
TextTransparency=1,Parent=r.container},{TextColor3='ContentColor',FontFace='Font'})r.box=r.window:Create('Frame',{
AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-7,0,20),Size=UDim2.fromOffset(85,30),BorderSizePixel=0,
BackgroundTransparency=1,Parent=r.main},{BackgroundColor3='FieldBackground'})r.window:Create('UICorner',{CornerRadius=
UDim.new(1,0),Parent=r.box})r.boxStroke=r.window:Create('UIStroke',{Transparency=1,Parent=r.box},{Color='SurfaceStroke'}
)r.glow=r.window:CreateGlow(r.box,'FieldGlow',20,1)r._glowIdle=1 r.input=r.window:Create('TextBox',{Text=r.value,
PlaceholderText=k.t(r.placeholder),Size=UDim2.new(1,-15,0,15),Position=UDim2.new(0.5,0,0.5,0),AnchorPoint=Vector2.new(
0.5,0.5),BackgroundTransparency=1,BorderSizePixel=0,TextSize=15,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=
Enum.TextTruncate.AtEnd,ClearTextOnFocus=r.clearOnFocus,TextTransparency=1,Parent=r.box},{TextColor3='ContentColor',
FontFace='Font',PlaceholderColor3='PlaceholderColor'})r.window:ConnectFor(r,r.input:GetPropertyChangedSignal'Text',
function()if r.numeric then local s=(r.input.Text:gsub('[^%d%.%-]',''))if s~=r.input.Text then r.input.Text=s return end
end r:_sizeBox(true)end)r.window:ConnectFor(r,r.input.Focused,function()h.tweenService:Create(r.input,o,{
TextTransparency=0}):Play()end)r.window:ConnectFor(r,r.input.FocusLost,function()h.tweenService:Create(r.input,o,{
TextTransparency=0.6}):Play()if r.clearOnFocus and r.input.Text==''and r.value~=''then r.input.Text=r.value return end
if r.input.Text==r.value then return end r:_commit(r.input.Text)end)r.window:_wireElementHover(r)if r.description then r
.descriptor=d(c.Parent.descriptor).new(r.tab,{description=r.description})end r:_sizeBox(false)return r end function f.
_sizeBox(p,q)local r=p.input.Text~=''and p.input.Text or p.placeholder local s=math.clamp(i.textWidth(p.window.theme.
Font,15,r)+30,70,220)if q then h.tweenService:Create(p.box,n,{Size=UDim2.fromOffset(s,30)}):Play()else p.box.Size=UDim2.
fromOffset(s,30)end end function f._commit(p,q,r)q=tostring(q)if p.numeric then local s=tonumber(q)q=if s then tostring(
s)else''end local s=q~=p.value p.value=q if p.input.Text~=q then p.input.Text=q end if not r then p.window:_runGuarded(p
,p.callback,q)p.window:_persist(p)if s and not p.window._loading then m.click()p.window:_flashResult(p,true)end end end
function f.Set(p,q,r)p:_commit(q,r)end function f._setShown(p,q,r)local s=p.window if q then s:_revealCommon(p,r)s:
_reveal(p.box,{BackgroundTransparency=s.theme.FieldTransparency},r)s:_reveal(p.boxStroke,{Transparency=0.85},r)s:
_reveal(p.input,{TextTransparency=0.6},r)else s:_hideCommon(p,r)s:_reveal(p.box,{BackgroundTransparency=1},r)s:_reveal(p
.boxStroke,{Transparency=1},r)s:_reveal(p.input,{TextTransparency=1},r)end end function f._refreshTheme(p)h.tweenService
:Create(p.box,TweenInfo.new(0.5,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{BackgroundTransparency=p.window.theme.
FieldTransparency}):Play()end j(f)return f end)()end,[12]=function()local b,c,d=a(12)local e return(function(...)local f
={}f.__index=f f.__type='Keybind'local g=c.Parent.Parent.utility local h,i,j,k,l,m,n=d(g.variables),d(g.functions),d(g.
moveable),d(g.locale),d(g.constants),d(g.HapticEngine),d(g.enums)local o,p,q=l.pillResizeInfo,TweenInfo.new(0.25,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out),{[Enum.UserInputType.MouseButton1]='MB1',[Enum.UserInputType.MouseButton2]=
'MB2',[Enum.UserInputType.MouseButton3]='MB3'}local function r(s)if typeof(s)~='EnumItem'or s==Enum.KeyCode.Unknown then
return'None'end return q[s]or s.Name end local function s(t)if typeof(t)=='EnumItem'then return t end if type(t)==
'string'then local u,v=pcall(function()return Enum.KeyCode[t]end)if u and v then return v end local w,x=pcall(function()
return Enum.UserInputType[t]end)if w and x and q[x]then return x end end return Enum.KeyCode.Unknown end function f.new(
t,u)u=if typeof(u)=='table'then u else{}local v=setmetatable({tab=assert(t,'Missing argument #1 (Tab expected)'),window=
t.window,name=u.name or u.Name or'Keybind',icon=u.icon or u.Icon,description=u.description or u.Description,forgetState=
u.forgetState or u.ForgetState or t.forgetState,isMenuToggle=u.isMenuToggle or u.IsMenuToggle or false,callback=u.
callback or u.Callback or function()end,onChanged=u.onChanged or u.OnChanged or function()end,hold=u.hold or u.Hold or
false,holdThreshold=u.holdThreshold or u.HoldThreshold or 0.2,recording=false},f)v.value=s(u.value or u.Value or u.
default or u.Default)v.flag=u.flag or u.Flag or(not v.forgetState and i.deriveFlagFromName(v.name)or nil)v.window:
_registerControl(v)v.main=v.window:Create('Frame',{Size=UDim2.new(1,-20,0,41),BorderSizePixel=0,Name=v.name,
BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=v.tab.tabPage},{BackgroundTransparency=
'ElementTransparency'})v.stroke=v.window:StyleElementBody(v.main)v.hoverOverlay=v.window:CreateHoverOverlay(v.main)v.
container=v.window:Create('Frame',{Size=UDim2.new(0,170,0,16),Position=UDim2.new(0,20,0.5,0),AnchorPoint=Vector2.new(0,
0.5),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,Parent=v.main})v.window:Create('UIListLayout',{Padding=UDim.
new(0,5),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,Parent=v.container}
)if v.icon then v.iconLabel=v.window:Create('ImageLabel',{Image=v.icon,Size=UDim2.fromOffset(16,16),BorderSizePixel=0,
BackgroundTransparency=1,ZIndex=5,ImageTransparency=1,Parent=v.container},{ImageColor3='ContentColor'})end v.title=v.
window:Create('TextLabel',{Text=k.t(v.name),Size=UDim2.fromOffset(150,16),AutomaticSize=Enum.AutomaticSize.X,
BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=1,ZIndex=5,
TextTransparency=1,Parent=v.container},{TextColor3='ContentColor',FontFace='Font'})v.box=v.window:Create('TextButton',{
AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-7,0,20),Size=UDim2.fromOffset(40,30),AutoButtonColor=false,Text='',
BorderSizePixel=0,BackgroundTransparency=1,Parent=v.main},{BackgroundColor3='FieldBackground'})v.window:Create(
'UICorner',{CornerRadius=UDim.new(1,0),Parent=v.box})v.boxStroke=v.window:Create('UIStroke',{Transparency=1,Parent=v.box
},{Color='SurfaceStroke'})v.glow=v.window:CreateGlow(v.box,'FieldGlow',20,1)v._glowIdle=0.9 v.keyLabel=v.window:Create(
'TextLabel',{Text=r(v.value),Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,TextSize=15,
TextXAlignment=Enum.TextXAlignment.Center,ZIndex=2,TextTransparency=1,Parent=v.box},{TextColor3='ContentColor',FontFace=
'Font'})v.window:ConnectFor(v,v.box.MouseButton1Click,function()m.click()if v.recording then v:_stopRecording()else v:
_startRecording()end end)v.window:ConnectFor(v,h.userInputService.InputBegan,function(w,x)if x then return end if v.
recording then v:_capture(w)return end if v.window._recordingKeybind then return end if v:_matches(w)then if v.hold then
v:_beginHold(w)else v.window:_runGuarded(v,v.callback,v.value)end end end)v.window:_wireElementHover(v)if v.description
then v.descriptor=d(c.Parent.descriptor).new(v.tab,{description=v.description})end v:_sizeBox(false)return v end
function f._sizeBox(t,u)local v=math.clamp(i.textWidth(t.window.theme.Font,15,t.keyLabel.Text)+28,40,200)if u then h.
tweenService:Create(t.box,o,{Size=UDim2.fromOffset(v,30)}):Play()else t.box.Size=UDim2.fromOffset(v,30)end end function
f._startRecording(t)local u=t.window._recordingKeybind if u and u~=t then u:_stopRecording()end t.recording=true t.
window._recordingKeybind=t t.keyLabel.Text=k.resolve'Recording't:_sizeBox(true)h.tweenService:Create(t.glow,p,{
Transparency=0.7}):Play()h.tweenService:Create(t.keyLabel,p,{TextTransparency=0}):Play()end function f._stopRecording(t)
t.recording=false if t.window._recordingKeybind==t then local u=t.window task.defer(function()if u._recordingKeybind==t
then u._recordingKeybind=nil end end)end t.keyLabel.Text=r(t.value)t:_sizeBox(true)h.tweenService:Create(t.glow,p,{
Transparency=0.9}):Play()h.tweenService:Create(t.keyLabel,p,{TextTransparency=0.6}):Play()end function f._capture(t,u)
local v if u.UserInputType==Enum.UserInputType.Keyboard then if u.KeyCode==Enum.KeyCode.Escape then t:_stopRecording()
return end if u.KeyCode==Enum.KeyCode.Backspace then t:_bind(Enum.KeyCode.Unknown)return end v=u.KeyCode elseif u.
UserInputType==Enum.UserInputType.MouseButton2 or u.UserInputType==Enum.UserInputType.MouseButton3 then v=u.
UserInputType end if not v then return end if t.isMenuToggle then local w=t.window:_keybindUsing(v,t)if w then t.window:
Notify{title=k.resolve'Keybind unavailable',content=string.format(k.resolve'%s is bound to %s. Kept %s.',r(v),w.name,r(t
.value))}t:_stopRecording()t.window:_flashResult(t,false)return end elseif v==t.window.settings.toggleKeybind then t.
window:Notify{title=k.resolve'Keybind unavailable',content=string.format(k.resolve'%s is the menu toggle key. Kept %s.',
r(v),r(t.value))}t:_stopRecording()t.window:_flashResult(t,false)return end t:_bind(v)end function f._bind(t,u)t.value=u
t:_stopRecording()t.window:_runGuarded(t,t.onChanged,u)t.window:_persist(t)t.window:_flashResult(t,true)end function f.
_matches(t,u)local v=t.value if typeof(v)~='EnumItem'or v==Enum.KeyCode.Unknown then return false end if v.EnumType==
Enum.KeyCode then return u.KeyCode==v elseif v.EnumType==Enum.UserInputType then return u.UserInputType==v end return
false end function f._beginHold(t,u)if t._holding or t._holdPress then return end local v={}t._holdPress=v local w,x=u.
KeyCode,u.UserInputType task.delay(t.holdThreshold,function()if t._holdPress~=v then return end t._holding=true t.window
:_runGuarded(t,t.callback,true)end)local y y=t.window:Connect(h.userInputService.InputEnded,function(z)local A=if w~=
Enum.KeyCode.Unknown then z.KeyCode==w else z.UserInputType==x if not A then return end t.window:Disconnect(y)if t.
_holdPress==v then t._holdPress=nil end if t._holding then t._holding=false t.window:_runGuarded(t,t.callback,false)end
end)end function f.Set(t,u,v)t.value=s(u)if t.recording then t:_stopRecording()else t.keyLabel.Text=r(t.value)t:
_sizeBox(true)end if not v then t.window:_runGuarded(t,t.onChanged,t.value)t.window:_persist(t)end end function f.
_serialize(t)return{tostring(t.value.EnumType),t.value.Value}end function f._deserialize(t,u)local v=tostring(u[1]):
gsub('^Enum%.','')local w,x=pcall(function()return Enum[v]end)if not w or not x then return end local y=n.itemFromValue(
x,u[2])if y then t:Set(y)end end function f._setShown(t,u,v)local w=t.window if u then w:_revealCommon(t,v)w:_reveal(t.
box,{BackgroundTransparency=w.theme.FieldTransparency},v)w:_reveal(t.boxStroke,{Transparency=0.85},v)w:_reveal(t.
keyLabel,{TextTransparency=0.6},v)w:_reveal(t.glow,{Transparency=0.9},v)else w:_hideCommon(t,v)w:_reveal(t.box,{
BackgroundTransparency=1},v)w:_reveal(t.boxStroke,{Transparency=1},v)w:_reveal(t.keyLabel,{TextTransparency=1},v)w:
_reveal(t.glow,{Transparency=1},v)end end function f._refreshTheme(t)h.tweenService:Create(t.box,TweenInfo.new(0.5,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out),{BackgroundTransparency=t.window.theme.FieldTransparency}):Play()end j(f)
return f end)()end,[13]=function()local b,c,d=a(13)local e return(function(...)local f={}f.__index=f f.__type=
'Notification'local g=c.Parent.Parent.utility local h,i,j,k,l,m,n,o,p,q,r,s=d(g.variables),d(g.functions),d(g.constants)
,d(g.HapticEngine),TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.4,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.3,Enum.EasingStyle.Exponential,Enum.EasingDirection.
Out),TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.9,Enum.EasingStyle.
Exponential,Enum.EasingDirection.Out),UDim2.new(0.5,360,0.5,0),UDim2.new(0.5,0,0.5,0),8 local function t(u)return math.
clamp(#u*0.06+3,3,9)end function f.new(u,v)v=if typeof(v)=='table'then v else{}local w=setmetatable({window=assert(u,
'Missing argument #1 (Window expected)'),title=v.title or v.Title or'Notification',content=v.content or v.Content or'',
icon=v.icon or v.Icon,_hovered=false,_dismissed=false},f)w.duration=v.duration or v.Duration or t(w.content)local x=w.
icon~=nil and w.icon~=0 and w.icon~=''w.main=w.window:Create('Frame',{Name='Notification',BackgroundTransparency=1,Size=
UDim2.new(1,0,0,0),BorderSizePixel=0,ZIndex=j.zIndex.notification,Parent=w.window.notifications})w.window:Create(
'UIPadding',{PaddingTop=UDim.new(0,s),Parent=w.main})w.body=w.window:Create('Frame',{BackgroundColor3=Color3.fromRGB(255
,255,255),Size=UDim2.new(1,0,1,0),Position=q,AnchorPoint=Vector2.new(0.5,0.5),Active=true,BorderSizePixel=0,ZIndex=j.
zIndex.notification,BackgroundTransparency=1,Parent=w.main})w.window:Create('UIGradient',{Rotation=270,Offset=Vector2.
new(0,-0.1),Parent=w.body},{Color={'WindowColor',i.toColorSequence}})w.window:Create('UICorner',{Parent=w.body},{
CornerRadius='CornerRoundness'})w.stroke=w.window:Create('UIStroke',{Transparency=1,Parent=w.body},{Color=
'SurfaceStroke'})w.shadow=w.window:CreateGlow(w.body,'ShadowColor',20,1)w.window:Create('UIPadding',{PaddingLeft=UDim.
new(0,20),PaddingRight=UDim.new(0,20),Parent=w.body})w.window:Create('UIListLayout',{FillDirection=Enum.FillDirection.
Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=
Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,14),Parent=w.body})if x then w.iconLabel=w.window:Create('ImageLabel',{
Image=w.icon,Size=UDim2.fromOffset(24,24),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=1,ZIndex=j.zIndex.
notification,ImageTransparency=1,Parent=w.body},{ImageColor3='ContentColor'})end w.container=w.window:Create('Frame',{
Size=UDim2.fromOffset(x and 222 or 260,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0,
LayoutOrder=2,ZIndex=j.zIndex.notification,Parent=w.body})w.window:Create('UIListLayout',{FillDirection=Enum.
FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,4),Parent=w.container})w.titleLabel=w.
window:Create('TextLabel',{Text=w.title,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,TextSize=16,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=1,ZIndex=j.
zIndex.notification,TextTransparency=1,Parent=w.container},{TextColor3='ContentColor',FontFace='TitleFont'})if w.content
~=''then w.descriptionLabel=w.window:Create('TextLabel',{Text=w.content,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y,BackgroundTransparency=1,TextSize=15,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Top,LayoutOrder=2,ZIndex=j.zIndex.notification,TextTransparency=1,Parent=w.container}
,{TextColor3='ContentColor',FontFace='Font'})end w.window._notificationCount=(w.window._notificationCount or 0)+1 w.main
.LayoutOrder=w.window._notificationCount w._connections={w.window:Connect(w.body.MouseEnter,function()w._hovered=true
end),w.window:Connect(w.body.MouseLeave,function()w._hovered=false end),w.window:Connect(w.body.InputBegan,function(y)if
y.UserInputType==Enum.UserInputType.MouseButton1 or y.UserInputType==Enum.UserInputType.Touch then w:_dismiss()end end)}
task.spawn(function()w:_show()end)return w end function f._measure(u)local v=u.iconLabel and 222 or 260 local w=i.
textHeight(u.window.theme.TitleFont,16,u.title,v)if u.descriptionLabel then w=w+4+i.textHeight(u.window.theme.Font,15,u.
content,v)end return math.max(w,u.iconLabel and 24 or 0)+28 end function f._show(u)local v=u:_measure()+s if not u.main.
Parent then return end k.notify()h.tweenService:Create(u.main,l,{Size=UDim2.new(1,0,0,v)}):Play()h.tweenService:Create(u
.body,o,{Position=r}):Play()h.tweenService:Create(u.body,m,{BackgroundTransparency=0}):Play()h.tweenService:Create(u.
titleLabel,n,{TextTransparency=0}):Play()h.tweenService:Create(u.stroke,m,{Transparency=0.95}):Play()h.tweenService:
Create(u.shadow,n,{Transparency=0.6}):Play()task.wait(0.05)if u._dismissed or not u.main.Parent then return end if u.
iconLabel then h.tweenService:Create(u.iconLabel,n,{ImageTransparency=0}):Play()end task.wait(0.05)if u._dismissed or
not u.main.Parent then return end if u.descriptionLabel then h.tweenService:Create(u.descriptionLabel,n,{
TextTransparency=0.35}):Play()end local w=0 while w<u.duration and not u._dismissed and u.main.Parent do local x=task.
wait()if not u._hovered then w+=x end end u:_dismiss()end function f._dismiss(u)if u._dismissed then return end u.
_dismissed=true if not u.main.Parent then return end h.tweenService:Create(u.body,m,{BackgroundTransparency=1}):Play()h.
tweenService:Create(u.stroke,m,{Transparency=1}):Play()h.tweenService:Create(u.shadow,n,{Transparency=1}):Play()h.
tweenService:Create(u.titleLabel,n,{TextTransparency=1}):Play()if u.descriptionLabel then h.tweenService:Create(u.
descriptionLabel,n,{TextTransparency=1}):Play()end if u.iconLabel then h.tweenService:Create(u.iconLabel,n,{
ImageTransparency=1}):Play()end h.tweenService:Create(u.body,p,{Size=UDim2.new(1,-90,1,0)}):Play()local v=h.tweenService
:Create(u.main,p,{Size=UDim2.new(1,0,0,0)})v:Play()v.Completed:Wait()if not u.main.Parent then return end for w,x in u.
_connections do u.window:Disconnect(x)end u.window:DestroySubtree(u.main)end return f end)()end,[14]=function()local b,c
,d=a(14)local e return(function(...)local f={}f.__index=f f.__type='Popup'local g=c.Parent.Parent.utility local h,i,j,k,
l,m,n,o,p,q,r,s,t,u,v=d(g.variables),d(g.functions),d(g.constants),d(g.locale),d(g.log),d(g.HapticEngine),TweenInfo.new(
0.5,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out),TweenInfo.new(0.3,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.35,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out),400,22,24,22,16 local w,x,y,z,A,B,C,D=r-s*2,18,14,15,16,12,300,4 local
E,F,G,H,I,J,K,L,M,N,O,P,Q,R=w-D*2,16,13,20,10,15,14,8,10,40,8,UDim.new(1,0),16,0.5 function f.new(S,T)T=if typeof(T)==
'table'then T else{}local U=setmetatable({window=assert(S,'Missing argument #1 (Window expected)'),title=T.title or T.
Title or'Popup',subtitle=T.subtitle or T.Subtitle,content=T.content or T.Content,icon=T.icon or T.Icon,boxes=T.boxes or
T.Boxes,options=T.options or T.Options,dismissable=if T.dismissable~=nil then T.dismissable elseif T.Dismissable~=nil
then T.Dismissable else true,_reveal={},_connections={},_closed=false},f)if not U.options or#U.options==0 then U.options
={{text='Okay'}}end U:_build()task.spawn(function()U:_show()end)return U end function f._fade(S,T,U,V)table.insert(S.
_reveal,{instance=T,prop=U,to=V})return T end function f._build(S)local T,U=S.window,S.icon~=nil and S.icon~=0 and S.
icon~=''S.screenGui=T:Create('ScreenGui',{Name=h.httpService:GenerateGUID(false),IgnoreGuiInset=true,ResetOnSpawn=false,
Enabled=true,DisplayOrder=j.displayOrder.popup,ZIndexBehavior=Enum.ZIndexBehavior.Global,Parent=h.guiContainer})S.
backdrop=T:Create('Frame',{Name='Backdrop',BackgroundColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Size=UDim2.
fromScale(1,1),Active=true,BackgroundTransparency=1,Parent=S.screenGui})S:_fade(S.backdrop,'BackgroundTransparency',R)S.
card=T:Create('Frame',{Name='Card',BackgroundColor3=Color3.fromRGB(255,255,255),AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,14),Size=UDim2.fromOffset(r,0),AutomaticSize=Enum.AutomaticSize.Y,Active=true,
BorderSizePixel=0,BackgroundTransparency=1,Parent=S.screenGui})S:_fade(S.card,'BackgroundTransparency',0)T:Create(
'UIGradient',{Rotation=270,Offset=Vector2.new(0,-0.1),Parent=S.card},{Color={'WindowColor',i.toColorSequence}})T:Create(
'UICorner',{Parent=S.card},{CornerRadius='CornerRoundness'})S.cardStroke=T:Create('UIStroke',{Transparency=1,Parent=S.
card},{Color='SurfaceStroke'})S:_fade(S.cardStroke,'Transparency',0.95)S.cardShadow=T:CreateGlow(S.card,'ShadowColor',26
,1)S:_fade(S.cardShadow,'Transparency',0.55)T:Create('UIPadding',{PaddingLeft=UDim.new(0,s),PaddingRight=UDim.new(0,s),
PaddingTop=UDim.new(0,t),PaddingBottom=UDim.new(0,u),Parent=S.card})T:Create('UIListLayout',{FillDirection=Enum.
FillDirection.Vertical,HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=
UDim.new(0,v),Parent=S.card})local V=S:_measureHeader(U)S:_buildHeader(U,V)local W=S:_buildContent()S:_buildFooter()
local X=2+(W>0 and 1 or 0)local Y=t+V+W+N+u+v*(X-1)S.card.Size=UDim2.fromOffset(r,Y)S.card.AutomaticSize=Enum.
AutomaticSize.None if S.dismissable then table.insert(S._connections,T:Connect(S.backdrop.InputBegan,function(Z)if Z.
UserInputType==Enum.UserInputType.MouseButton1 or Z.UserInputType==Enum.UserInputType.Touch then S:Close()end end))table
.insert(S._connections,T:Connect(h.userInputService.InputBegan,function(Z,_)if not _ and Z.KeyCode==Enum.KeyCode.Escape
then S:Close()end end))end end function f._buildHeader(S,T,U)local V=S.window local W=V:Create('Frame',{Name='Header',
BackgroundTransparency=1,Size=UDim2.new(1,0,0,U),LayoutOrder=1,Parent=S.card})V:Create('UIListLayout',{FillDirection=
Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,B),Parent=W})if T then S:_fade(V:
Create('ImageLabel',{Image=S.icon,Size=UDim2.fromOffset(A,A),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=1,
ImageTransparency=1,Parent=W},{ImageColor3='TitlingColor'}),'ImageTransparency',0)end local X=V:Create('Frame',{Name=
'Text',BackgroundTransparency=1,Size=UDim2.new(1,T and-(A+B)or 0,0,S._columnH),LayoutOrder=2,Parent=W})V:Create(
'UIListLayout',{FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,3),
Parent=X})S:_fade(V:Create('TextLabel',{Text=k.t(S.title),Size=UDim2.new(1,0,0,S._titleH),BackgroundTransparency=1,
TextSize=x,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,LayoutOrder=1,TextTransparency=1,Parent=X},{
TextColor3='TitlingColor',FontFace='Font'}),'TextTransparency',0)if S.subtitle and S.subtitle~=''then S:_fade(V:Create(
'TextLabel',{Text=k.t(S.subtitle),Size=UDim2.new(1,0,0,S._subH),BackgroundTransparency=1,TextSize=y,TextXAlignment=Enum.
TextXAlignment.Left,TextWrapped=true,LayoutOrder=2,TextTransparency=1,Parent=X},{TextColor3='TitlingColor',FontFace=
'Font'}),'TextTransparency',0.55)end end function f._buildContent(S)if(not S.content or S.content=='')and(not S.boxes or
#S.boxes==0)then return 0 end local T,U=S.window,if S.boxes and#S.boxes>0 then S:_measureBoxes()else S:_measureText()
local V=math.min(U,C)+D*2 local W=T:Create('ScrollingFrame',{Name='Content',BackgroundTransparency=1,BorderSizePixel=0,
Size=UDim2.new(1,0,0,V),CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=4,
ScrollBarImageColor3=Color3.fromRGB(255,255,255),ScrollingDirection=Enum.ScrollingDirection.Y,LayoutOrder=2,
ScrollBarImageTransparency=1,Parent=S.card})S:_fade(W,'ScrollBarImageTransparency',0.8)T:Create('UIPadding',{PaddingLeft
=UDim.new(0,D),PaddingRight=UDim.new(0,D),PaddingTop=UDim.new(0,D),PaddingBottom=UDim.new(0,D),Parent=W})if S.boxes and#
S.boxes>0 then T:Create('UIListLayout',{FillDirection=Enum.FillDirection.Vertical,HorizontalAlignment=Enum.
HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,L),Parent=W})for X,Y in S.boxes do S:
_buildBox(W,Y,X)end else S:_fade(T:Create('TextLabel',{Text=k.t(S.content),Size=UDim2.new(1,0,0,U),
BackgroundTransparency=1,TextSize=z,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,
TextWrapped=true,TextTransparency=1,Parent=W},{TextColor3='ContentColor',FontFace='Font'}),'TextTransparency',0.5)end
return V end function f._buildBox(S,T,U,V)local W=S.window U=if typeof(U)=='table'then U else{title=tostring(U)}local X,
Y,Z,_,aa=U.icon~=nil and U.icon~=0 and U.icon~='',S:_measureBox(U)local ab=W:Create('Frame',{Name='Box',BackgroundColor3
=Color3.fromRGB(255,255,255),BorderSizePixel=0,Size=UDim2.new(1,-M,0,Y),LayoutOrder=V,BackgroundTransparency=1,Parent=T}
)S:_fade(ab,'BackgroundTransparency',0)local ac=W:StyleElementPanel(ab)S:_fade(ac,'Transparency',W.theme.
ElementStrokeTransparency)W:Create('UIPadding',{PaddingLeft=UDim.new(0,F),PaddingRight=UDim.new(0,F),PaddingTop=UDim.
new(0,G),PaddingBottom=UDim.new(0,G),Parent=ab})W:Create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,I),Parent=ab})if X then S:_fade(W:Create('ImageLabel',{Image=U.icon,Size=UDim2.
fromOffset(H,H),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=1,ImageTransparency=1,Parent=ab},{ImageColor3=
'ContentColor'}),'ImageTransparency',0)end local ad=W:Create('Frame',{BackgroundTransparency=1,Size=UDim2.new(1,X and-(H
+I)or 0,0,aa),LayoutOrder=2,Parent=ab})W:Create('UIListLayout',{FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum
.SortOrder.LayoutOrder,Padding=UDim.new(0,3),Parent=ad})S:_fade(W:Create('TextLabel',{Text=k.t(U.title or U.Title or''),
Size=UDim2.new(1,0,0,Z),BackgroundTransparency=1,TextSize=J,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,
LayoutOrder=1,TextTransparency=1,Parent=ad},{TextColor3='ContentColor',FontFace='TitleFont'}),'TextTransparency',0)local
ae=U.description or U.Description if ae and ae~=''then S:_fade(W:Create('TextLabel',{Text=k.t(ae),Size=UDim2.new(1,0,0,_
),BackgroundTransparency=1,TextSize=K,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,
TextWrapped=true,LayoutOrder=2,TextTransparency=1,Parent=ad},{TextColor3='ContentColor',FontFace='Font'}),
'TextTransparency',0.65)end end function f._buildFooter(aa)local ab=aa.window local ac=ab:Create('Frame',{Name='Footer',
BackgroundTransparency=1,Size=UDim2.new(1,0,0,N),LayoutOrder=3,Parent=aa.card})ab:Create('UIListLayout',{FillDirection=
Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Center,HorizontalFlex=Enum.UIFlexAlignment.Fill,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.
new(0,O),Parent=ac})for ad,ae in aa.options do aa:_buildButton(ac,ae,ad)end end function f._buildButton(aa,ab,ac,ad)
local ae=aa.window ac=if typeof(ac)=='table'then ac else{text=tostring(ac)}local S,T,U,V,W,X,Y=ac.style or ac.Style or
'neutral',ac.text or ac.Text or ac.name or ac.Name or'Okay',ac.callback or ac.Callback if S=='primary'then V,W,X,Y=ae.
theme.AccentColor,ae.theme.AccentStroke,ae.theme.AccentStroke,0.1 elseif S=='danger'then V,W,X,Y=ae.theme.ErrorColor,ae.
theme.ErrorStrokeColor,ae.theme.ErrorStrokeColor,0 else V,W,X,Y=ae.theme.NeutralButton,ae.theme.NeutralButtonHover,ae.
theme.NeutralButtonStroke,0.85 end local Z=ae:Create('Frame',{Name='Button',BackgroundColor3=V,BorderSizePixel=0,Size=
UDim2.new(0,0,0,N),LayoutOrder=ad,BackgroundTransparency=1,Parent=ab})aa:_fade(Z,'BackgroundTransparency',0)ae:Create(
'UIFlexItem',{FlexMode=Enum.UIFlexMode.Fill,Parent=Z})ae:Create('UICorner',{CornerRadius=P,Parent=Z})local _=ae:Create(
'UIStroke',{Color=X,Transparency=1,Parent=Z})aa:_fade(_,'Transparency',Y)aa:_fade(ae:Create('TextLabel',{Text=k.t(T),
Size=UDim2.fromScale(1,1),BackgroundTransparency=1,TextSize=Q,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=
Enum.TextTruncate.AtEnd,TextColor3=i.contrastText(V),TextTransparency=1,Parent=Z},{FontFace='Font'}),'TextTransparency',
0)local af,ag=ae:Create('TextButton',{Text='',BackgroundTransparency=1,Size=UDim2.fromScale(1,1),BorderSizePixel=0,
ZIndex=2,Parent=Z}),TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)table.insert(aa._connections,ae:
Connect(af.MouseEnter,function()if aa._closed then return end h.tweenService:Create(Z,ag,{BackgroundColor3=W}):Play()end
))table.insert(aa._connections,ae:Connect(af.MouseLeave,function()h.tweenService:Create(Z,ag,{BackgroundColor3=V}):Play(
)end))table.insert(aa._connections,ae:Connect(af.MouseButton1Click,function()if aa._closed then return end m.click()h.
tweenService:Create(_,ag,{Transparency=1}):Play()if U then task.spawn(function()local ah,ai=pcall(U)if not ah then l.
warn("Rayfield: popup button '"..T.."' callback errored:")l.print(ai)end end)end aa:Close()end))end function f.
_measureHeader(aa,ab)local ac=w-(if ab then A+B else 0)aa._titleH=i.textHeight(aa.window.theme.Font,x,k.resolve(aa.title
),ac)aa._subH=if aa.subtitle and aa.subtitle~=''then i.textHeight(aa.window.theme.Font,y,k.resolve(aa.subtitle),ac)else
0 aa._columnH=aa._titleH+(if aa._subH>0 then 3+aa._subH else 0)return math.max(aa._columnH,if ab then A else 0)end
function f._measureText(aa)return i.textHeight(aa.window.theme.Font,z,k.resolve(aa.content),E)end function f._measureBox
(aa,ab)ab=if typeof(ab)=='table'then ab else{title=tostring(ab)}local ac=ab.icon~=nil and ab.icon~=0 and ab.icon~=''
local ad=E-M-F*2-(if ac then H+I else 0)local ae,af,ag=i.textHeight(aa.window.theme.TitleFont,J,k.resolve(ab.title or ab
.Title or''),ad),0,ab.description or ab.Description if ag and ag~=''then af=i.textHeight(aa.window.theme.Font,K,k.
resolve(ag),ad)end local ah=ae+(if af>0 then 3+af else 0)local ai=math.max(ah,if ac then H else 0)+G*2 return ai,ae,af,
ah end function f._measureBoxes(aa)local ab=0 for ac,ad in aa.boxes do ab+=(aa:_measureBox(ad))if ac<#aa.boxes then ab+=
L end end return ab end function f._show(aa)if not aa.screenGui.Parent then return end m.notify()h.tweenService:Create(
aa.card,n,{Position=UDim2.new(0.5,0,0.5,0)}):Play()for ab,ac in aa._reveal do local ad=if ac.instance==aa.backdrop then
q else o h.tweenService:Create(ac.instance,ad,{[ac.prop]=ac.to}):Play()end end function f.Close(aa)if aa._closed then
return end aa._closed=true for ab,ac in aa._connections do aa.window:Disconnect(ac)end aa._connections={}if not aa.
screenGui.Parent then return end h.tweenService:Create(aa.card,p,{Position=UDim2.new(0.5,0,0.5,10)}):Play()for ab,ac in
aa._reveal do h.tweenService:Create(ac.instance,p,{[ac.prop]=1}):Play()end task.delay(p.Time,function()aa.window:
DestroySubtree(aa.screenGui)end)end return f end)()end,[15]=function()local aa,ab,ac=a(15)local ad return(function(...)
local ae=ab.Parent.Parent.utility local af,ag,ah,ai,b,c,d,e=ac(ae.variables),ac(ae.constants),ac(ae.locale),ac(ab.Parent
.action),{},TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),0.6,0.2 local function f(g)if g.__type==
'Group'then local h={}local function i(j)for k,l in j.elements do if l.__type=='Group'then i(l)elseif l.name then table.
insert(h,l.name)end end end i(g)return table.concat(h,'\n')end return g.name or''end local function g(h)local i={}for j,
k in h.tabs do if k.neglectSelector then continue end for l,m in k.elements do if m.__type~='Section'then table.insert(i
,m)end end end return i end local function h(i,j,k)af.tweenService:Create(i.searchPill,k,{BackgroundTransparency=if j
then 0.9 else 1}):Play()af.tweenService:Create(i.searchStroke,k,{Transparency=if j then 0.85 else 1}):Play()af.
tweenService:Create(i.searchShadow,k,{Transparency=if j then 0.92 else 1}):Play()af.tweenService:Create(i.searchIcon,k,{
ImageTransparency=if j then 0.65 else 1}):Play()af.tweenService:Create(i.searchInput,k,{TextTransparency=if j then 0.2
else 1}):Play()end local function i(j,k,l)for m,n in j.tabs do if not n.neglectSelector and n.topbarItem then n:
_applyVisual(if k then(if j.selectedTab==n then'selected'else'unselected')else'hidden',l)end end end local function j(k,
l)l=string.lower(l or'')local m=false for n,o in k._searchUnits do local p=l==''or string.find(o.text,l,1,true)~=nil o.
unit.main.Visible=p if o.unit.descriptor then o.unit.descriptor.main.Visible=p end m=m or p end k.searchEmpty.Visible=
not m and l~=''end local function k(l)l._searchUnits={}local m=0 for n,o in g(l)do m+=1 local p=o.main table.insert(l.
_searchUnits,{unit=o,text=string.lower(f(o)),homeParent=p.Parent,homeOrder=p.LayoutOrder,descOrder=o.descriptor and o.
descriptor.main.LayoutOrder})p.LayoutOrder=m*10 p.Parent=l.searchPage p.Visible=true if o.descriptor then o.descriptor.
main.LayoutOrder=m*10+1 o.descriptor.main.Parent=l.searchPage o.descriptor.main.Visible=true end end end local function
l(m)for n,o in m._searchUnits do local p=o.unit if p.main and p.main.Parent then p.main.LayoutOrder=o.homeOrder p.main.
Parent=o.homeParent p.main.Visible=true end if p.descriptor and p.descriptor.main and p.descriptor.main.Parent then p.
descriptor.main.LayoutOrder=o.descOrder p.descriptor.main.Parent=o.homeParent p.descriptor.main.Visible=true end end m.
_searchUnits={}end function b.open(m)if m._searching or not m:_interactive()then return end m._searching=true k(m)j(m,''
)m:_jumpTo(m.searchPage)i(m,false,c)task.delay(c.Time,function()if m._searching then m.tabList.Visible=false end end)m.
searchPill.Visible=true h(m,true,c)m.searchInput:CaptureFocus()af.tweenService:Create(m.searchAction.iconLabel,c,{
ImageTransparency=e}):Play()end function b.close(m,n)if not m._searching then return end n=n or{}m._searching=false m.
searchInput.Text=''m.searchInput:ReleaseFocus()m.searchEmpty.Visible=false l(m)local o=if n.jumpTo==nil then m.
selectedTab and m.selectedTab.tabPage else n.jumpTo if o then m:_jumpTo(o)end h(m,false,c)task.delay(c.Time,function()if
not m._searching then m.searchPill.Visible=false end end)if n.showTabs then m.tabList.Visible=true i(m,true,c)end af.
tweenService:Create(m.searchAction.iconLabel,c,{ImageTransparency=d}):Play()end function b.toggle(m)if m._searching then
b.close(m,{showTabs=true})else b.open(m)end end function b.build(m)m._searching=false m.searchPage=m:Create(
'ScrollingFrame',{Name='Search',Size=UDim2.new(1,-20,1,0),Position=UDim2.new(0.5,0,0,68),AnchorPoint=Vector2.new(0.5,0.5
),BorderSizePixel=0,BackgroundTransparency=1,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(0,0,0,0),
ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,LayoutOrder=2000,Parent=m.elements})m:Create(
'UIListLayout',{Padding=UDim.new(0,7),FillDirection=Enum.FillDirection.Vertical,VerticalAlignment=Enum.VerticalAlignment
.Top,HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=m.searchPage})m:
Create('UIPadding',{PaddingTop=UDim.new(0,10),PaddingBottom=UDim.new(0,33),Parent=m.searchPage})m.searchEmpty=m:Create(
'TextLabel',{Name='NoResults',Text=ah.t'No results',FontFace=af.brandFont(Enum.FontWeight.Medium),TextSize=15,
TextTransparency=0.6,BackgroundTransparency=1,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.55,0),Size=
UDim2.fromOffset(200,20),Visible=false,ZIndex=3,Parent=m.main},{TextColor3='ContentColor',FontFace='Font'})m.searchPill=
m:Create('Frame',{Name='SearchBar',AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,66),Size=UDim2.new(1,-35,0,
35),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=10,BackgroundTransparency=1,Visible=false,
Parent=m.main})m:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=m.searchPill})m.searchStroke=m:Create('UIStroke',{
Color=Color3.fromRGB(255,255,255),Thickness=1,Transparency=1,Parent=m.searchPill})m.searchShadow=m:Create('UIShadow',{
BlurRadius=UDim.new(0,20),Color=Color3.fromRGB(255,255,255),ZIndex=-1,Transparency=1,Parent=m.searchPill})m.searchIcon=m
:Create('ImageLabel',{Image='rbxassetid://'..tostring(ag.icons.search),AnchorPoint=Vector2.new(0,0.5),Position=UDim2.
new(0,15,0.5,1),Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,ZIndex=10,ImageTransparency=1,Parent=m.searchPill}
,{ImageColor3='ContentColor'})m.searchInput=m:Create('TextBox',{Text='',PlaceholderText=ah.t'Search all pages',
AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,40,0.5,0),Size=UDim2.new(1,-110,0,18),BackgroundTransparency=1,
TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,ClipsDescendants=true,ZIndex=10,
TextTransparency=1,Parent=m.searchPill},{TextColor3='ContentColor',FontFace='Font',PlaceholderColor3='PlaceholderColor'}
)m:Connect(m.searchInput:GetPropertyChangedSignal'Text',function()if m._searching then j(m,m.searchInput.Text)end end)m.
searchAction=ai.new(m,{name='Search',icon=ag.icons.search,order=4,callback=function()b.toggle(m)end})m.searchAction.
isLit=function()return m._searching end end return b end)()end,[16]=function()local aa,ab,ac=a(16)local ad return(
function(...)local ae={}ae.__index=ae ae.__type='Section'local af,ag=ac(ab.Parent.Parent.utility.moveable),ac(ab.Parent.
Parent.utility.locale)function ae.new(ah,ai)ai=if typeof(ai)=='table'then ai else{}local b=setmetatable({tab=assert(ah,
'Missing argument #1 (Tab expected)'),window=ah.window,name=ai.name or ai.Name or'Section',icon=ai.icon or ai.Icon},ae)
local c=if#b.tab.elements==0 then 0 else 13 b.main=b.window:Create('Frame',{Size=UDim2.new(1,-40,0,20+c),BorderSizePixel
=0,Name=b.name,BackgroundTransparency=1,Parent=b.tab.tabPage})if c>0 then b.window:Create('UIPadding',{PaddingTop=UDim.
new(0,c),Parent=b.main})end b.window:Create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.
new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Top,Parent=b.main})if b.icon then
b.iconLabel=b.window:Create('ImageLabel',{Image=b.icon,Size=UDim2.fromOffset(16,16),BorderSizePixel=0,
BackgroundTransparency=1,ImageTransparency=1,Parent=b.main},{ImageColor3='ContentColor'})end b.title=b.window:Create(
'TextLabel',{Text=ag.t(b.name),Size=UDim2.fromOffset(0,16),BorderSizePixel=0,BackgroundTransparency=1,TextSize=15,
AutomaticSize=Enum.AutomaticSize.X,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,LayoutOrder=1,
TextTransparency=1,Parent=b.main},{TextColor3='ContentColor',FontFace='Font'})return b end function ae._setShown(ah,ai,b
)local c=ah.window c:_reveal(ah.title,{TextTransparency=if ai then 0.6 else 1},b)if ah.iconLabel then c:_reveal(ah.
iconLabel,{ImageTransparency=if ai then 0.65 else 1},b)end end af(ae)return ae end)()end,[17]=function()local aa,ab,ac=
a(17)local ad return(function(...)local ae={}ae.__index=ae ae.__type='Slider'local af=ab.Parent.Parent.utility local ag,
ah,ai,b,c,d=ac(af.variables),ac(af.functions),ac(af.odometer),ac(af.moveable),ac(af.locale),ac(af.HapticEngine)
local function e(f)local g=0 while f%1~=0 and g<6 do f=f*10 g+=1 end return g end local function f(g,h,i)local j=g[1]+
math.round((i-g[1])/h)*h return math.clamp(j,g[1],g[2])end local g,h,i,j=TweenInfo.new(0.45,Enum.EasingStyle.Exponential
,Enum.EasingDirection.Out),TweenInfo.new(0.3,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.3,
Enum.EasingStyle.Quint,Enum.EasingDirection.Out),300 function ae.new(k,l)l=if typeof(l)=='table'then l else{}local m=
setmetatable({tab=assert(k,'Missing argument #1 (Tab expected)'),window=k.window,name=l.name or l.Name or'Slider',icon=l
.icon or l.Icon,description=l.description or l.Description,forgetState=l.forgetState or l.ForgetState or k.forgetState,
range=l.range or l.Range or{0,100},increment=l.increment or l.Increment or 1,suffix=l.suffix or l.Suffix or'',callback=l
.callback or l.Callback or function()end,dragging=false,minimal=l.minimal or l.Minimal or false},ae)if m.range[1]>m.
range[2]then m.range={m.range[2],m.range[1]}end if m.increment<=0 then m.increment=1 end m.value=if(l.value or l.Value)
~=nil then(l.value or l.Value)elseif(l.currentValue or l.CurrentValue)~=nil then(l.currentValue or l.CurrentValue)else m
.range[1]m.value=f(m.range,m.increment,m.value)m._decimals=e(m.increment)m.flag=l.flag or l.Flag or(not m.forgetState
and ah.deriveFlagFromName(m.name)or nil)m.window:_registerControl(m)m.main=m.window:Create('Frame',{Size=UDim2.new(1,-20
,0,65),BorderSizePixel=0,Name=m.name,BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=m.tab.
tabPage},{BackgroundTransparency='ElementTransparency'})m.stroke=m.window:StyleElementBody(m.main)m._lastValue=m.value
if not m.minimal then m:_buildLabel()end m.track=m.window:Create('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.
new(1,-15,0.5,0),Size=UDim2.fromOffset(222,14),BorderSizePixel=0,BackgroundTransparency=1,Parent=m.main},{
BackgroundColor3='SliderBackground'})m.window:Create('UICorner',{CornerRadius=UDim.new(0,13),Parent=m.track})m.progress=
m.window:Create('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.fromScale(0,0.5),Size=UDim2.fromScale(0,1),
BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=2,BackgroundTransparency=1,Parent=m.track})m.
window:Create('UICorner',{CornerRadius=UDim.new(0,13),Parent=m.progress})m.window:Create('UIGradient',{Offset=Vector2.
new(0,0.5),Rotation=2,Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,0.85),NumberSequenceKeypoint.new(1,0)
},Parent=m.progress},{Color={'SliderProgress',ah.toColorSequence}})m.progressGlow=m.window:CreateGlow(m.progress,
'AccentColor',20,1)m.handle=m.window:Create('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,20,0.5,0),Size=
UDim2.fromOffset(35,20),BorderSizePixel=0,ZIndex=50,BackgroundTransparency=1,Parent=m.progress},{BackgroundColor3=
'SliderHandle'})m.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=m.handle})m.handleGlow=m.window:
CreateGlow(m.handle,Color3.fromRGB(255,255,255),10,1)m.handleStroke=m.window:Create('UIStroke',{Transparency=1,Parent=m.
handle},{Color='SliderStroke'})m.interact=m.window:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.fromScale(1,
1),Text='',TextTransparency=1,ZIndex=10,Parent=m.track})m.window:ConnectFor(m,m.main.MouseEnter,function()if not m.
window:_interactive()then return end ag.tweenService:Create(m.track,g,{BackgroundColor3=m.window.theme.
SliderBackgroundHover}):Play()end)m.window:ConnectFor(m,m.main.MouseLeave,function()ag.tweenService:Create(m.track,g,{
BackgroundColor3=m.window.theme.SliderBackground}):Play()end)m.window:ConnectFor(m,m.interact.InputBegan,function(n)if n
.UserInputType==Enum.UserInputType.MouseButton1 or n.UserInputType==Enum.UserInputType.Touch then d.click()m.dragging=
true m:_setHeld(true)m:_updateFromMouse()if m._dragConnection then m._dragConnection:Disconnect()m._dragConnection=nil
end m._dragConnection=ag.runService.RenderStepped:Connect(function()if m.window.unloaded or not m.dragging then if m.
_dragConnection then m._dragConnection:Disconnect()m._dragConnection=nil end return end m:_updateFromMouse()end)end end)
m.window:ConnectFor(m,ag.userInputService.InputEnded,function(n)if(n.UserInputType==Enum.UserInputType.MouseButton1 or n
.UserInputType==Enum.UserInputType.Touch)and m.dragging then m.dragging=false m:_setHeld(false)if m._dragConnection then
m._dragConnection:Disconnect()m._dragConnection=nil end m.window:_persist(m)end end)if m.description and not m.minimal
then m.descriptor=ac(ab.Parent.descriptor).new(m.tab,{description=m.description})end m.window:ConnectFor(m,m.main:
GetPropertyChangedSignal'AbsoluteSize',function()if m.window.animating or(m.window.hidden and m.window.hasShownOnce)then
return end m:_applyLayout()end)m:_applyLayout()if m.minimal then m.main.Size=UDim2.new(1,-20,0,41)m.track.AnchorPoint=
Vector2.new(0.5,0.5)m.track.Position=UDim2.new(0.5,0,0.5,0)m.track.Size=UDim2.new(1,-30,0,14)end m:_renderProgress()
return m end function ae._buildLabel(k)k.container=k.window:Create('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=
UDim2.new(0,20,0.5,0),Size=UDim2.fromOffset(170,33),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,Parent=k.main})k
.containerLayout=k.window:Create('UIListLayout',{Padding=UDim.new(0,2),VerticalAlignment=Enum.VerticalAlignment.Center,
SortOrder=Enum.SortOrder.LayoutOrder,Parent=k.container})k.titleContainer=k.window:Create('Frame',{Size=UDim2.new(1,0,0,
16),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,Parent=k.container})k.window:Create('UIListLayout',{Padding=UDim
.new(0,5),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.
SortOrder.LayoutOrder,Parent=k.titleContainer})k.titleFlex=k.window:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.None,
Parent=k.titleContainer})if k.icon then k.iconLabel=k.window:Create('ImageLabel',{Image=k.icon,Size=UDim2.fromOffset(16,
16),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=5,ImageTransparency=1,Parent=k.titleContainer},{ImageColor3=
'ContentColor'})end k.title=k.window:Create('TextLabel',{Text=c.t(k.name),Size=UDim2.new(1,0,0,16),BorderSizePixel=0,
BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,
RichText=true,LayoutOrder=1,ZIndex=5,TextTransparency=1,Parent=k.titleContainer},{TextColor3='ContentColor',FontFace=
'Font'})k.window:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Shrink,Parent=k.title})k.valueHost=k.window:Create(
'Frame',{Size=UDim2.new(1,0,0,16),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=6,LayoutOrder=1,Parent=k.container})
k.valueOdo=ai.new(k.window,k.valueHost,{textSize=15,alignment=Enum.HorizontalAlignment.Left,transparency=1,duration=0.28
})k.valueOdo:snap(k:_format(k.value))end function ae._setMainHeight(k,l)if k._widthManaged then k.main.Size=UDim2.new(k.
main.Size.X.Scale,k.main.Size.X.Offset,0,l)else k.main.Size=UDim2.new(1,-20,0,l)end end function ae._applyLayout(k)if k.
minimal then return end local l=k.main.AbsoluteSize.X local m=if l>0 and l<j then'narrow'else'wide'if k._layoutMode==m
then return end k._layoutMode=m if m=='narrow'then k:_setMainHeight(70)k.container.AnchorPoint=Vector2.new(0,0)k.
container.Position=UDim2.new(0,20,0,14)k.container.Size=UDim2.new(1,-40,0,16)k.containerLayout.FillDirection=Enum.
FillDirection.Horizontal k.titleFlex.FlexMode=Enum.UIFlexMode.Fill k.valueHost.AutomaticSize=Enum.AutomaticSize.X k.
valueHost.Size=UDim2.new(0,0,0,16)k.track.AnchorPoint=Vector2.new(0.5,1)k.track.Position=UDim2.new(0.5,0,1,-14)k.track.
Size=UDim2.new(1,-30,0,14)else k:_setMainHeight(65)k.container.AnchorPoint=Vector2.new(0,0.5)k.container.Position=UDim2.
new(0,20,0.5,0)k.container.Size=UDim2.new(0,170,0,33)k.containerLayout.FillDirection=Enum.FillDirection.Vertical k.
titleFlex.FlexMode=Enum.UIFlexMode.None k.valueHost.AutomaticSize=Enum.AutomaticSize.None k.valueHost.Size=UDim2.new(1,0
,0,16)k.track.AnchorPoint=Vector2.new(1,0.5)k.track.Position=UDim2.new(1,-15,0.5,0)k.track.Size=UDim2.new(0,222,0,14)end
end function ae._format(k,l)local m=string.format('%.'..k._decimals..'f',l)if k.suffix~=''then return m..' '..k.suffix
end return m end function ae._renderProgress(k,l)local m=k.range[2]-k.range[1]local n=if m~=0 then math.clamp((k.value-k
.range[1])/m,0,1)else 0 local o=UDim2.fromScale(n,1)if l then ag.tweenService:Create(k.progress,l,{Size=o}):Play()else k
.progress.Size=o end end function ae._updateFromMouse(k)local l=k.track.AbsoluteSize.X if l<=0 then return end local m=
math.clamp((ag.userInputService:GetMouseLocation().X-k.track.AbsolutePosition.X)/l,0,1)local n=f(k.range,k.increment,k.
range[1]+m*(k.range[2]-k.range[1]))if n~=k.value then k.value=n if k.valueOdo then k.valueOdo:snap(k:_format(n))end k.
_lastValue=n k:_renderProgress(i)k:_fireCallback(n)end end function ae._setHeld(k,l)if l then ag.tweenService:Create(k.
handle,h,{Size=UDim2.fromOffset(41,22),BackgroundTransparency=0.7}):Play()ag.tweenService:Create(k.handleStroke,h,{
Transparency=0.6}):Play()else ag.tweenService:Create(k.handle,h,{Size=UDim2.fromOffset(35,20),BackgroundTransparency=0})
:Play()ag.tweenService:Create(k.handleStroke,h,{Transparency=1}):Play()end end function ae._fireCallback(k,l)k.window:
_runGuarded(k,k.callback,l)end function ae.Set(k,l,m)l=f(k.range,k.increment,l)k.value=l if k.valueOdo then k.valueOdo:
to(k:_format(l),l>=(k._lastValue or l))end k._lastValue=l k:_renderProgress(g)if not m then k:_fireCallback(l)k.window:
_persist(k)end end local k=TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out,0,false,0.35)function
ae._setShown(l,m,n)local o=l.window if m then o:_revealCommon(l,n)o:_reveal(l.track,{BackgroundTransparency=0},n)o:
_reveal(l.progress,{BackgroundTransparency=0},n)o:_reveal(l.handle,{BackgroundTransparency=0},n)if l.valueOdo then l.
valueOdo:reveal(0.3,n)end o:_reveal(l.progressGlow,{Transparency=math.max(0.55,o.theme.AccentGlow)},n,k)o:_reveal(l.
handleGlow,{Transparency=0.8},n,k)else o:_hideCommon(l,n)o:_reveal(l.track,{BackgroundTransparency=1},n)o:_reveal(l.
progress,{BackgroundTransparency=1},n)o:_reveal(l.handle,{BackgroundTransparency=1},n)if l.valueOdo then l.valueOdo:
reveal(1,n)end o:_reveal(l.progressGlow,{Transparency=1},n,k)o:_reveal(l.handleGlow,{Transparency=1},n,k)end end
function ae._refreshTheme(l)ag.tweenService:Create(l.progressGlow,TweenInfo.new(0.5,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),{Transparency=math.max(0.55,l.window.theme.AccentGlow)}):Play()end function ae._minWidth(l)if l.
minimal then return 100 end local m=40 if l.icon then m+=22 end m+=ah.textWidth(l.window.theme.Font,16,l.name)m+=12 m+=
ah.textWidth(l.window.theme.Font,15,l:_format(l.value))return math.max(m,160)end b(ae)return ae end)()end,[18]=function(
)local aa,ab,ac=a(18)local ad return(function(...)local ae={}ae.__index=ae ae.__type='Statistic'local af=ab.Parent.
Parent.utility local ag,ah,ai,b,c,d,e=ac(af.variables),ac(af.functions),ac(af.odometer),ac(af.moveable),ac(af.constants)
,ac(af.locale),ac(af.log)local f,g,h,i=c.statAccents,NumberSequence.new{NumberSequenceKeypoint.new(0,0.85),
NumberSequenceKeypoint.new(1,0)},41,TweenInfo.new(0.6,Enum.EasingStyle.Exponential)local function j(k)return k.fill.
Keypoints[1].Value end local function k(l)if l>0 then return string.format('+%.1f%%',l)elseif l<0 then return string.
format('%.1f%%',l)else return'0%'end end local function l(m)if typeof(m)~='number'then return tostring(m)end local n=
tostring(math.floor(math.abs(m)))local o=n:reverse():gsub('%d%d%d','%0,'):reverse()if o:sub(1,1)==','then o=o:sub(2)end
return if m<0 then'-'..o else o end local function m(n)if n>0 then return'+'..l(math.round(n))elseif n<0 then return l(
math.round(n))else return'0'end end function ae.new(n,o)o=if typeof(o)=='table'then o else{}local p=setmetatable({tab=
assert(n,'Missing argument #1 (Tab expected)'),window=n.window,name=o.name or o.Name or'Statistic',icon=o.icon or o.Icon
,description=o.description or o.Description,value=if(o.value or o.Value)~=nil then(o.value or o.Value)else 0,_hasValue=(
o.value or o.Value)~=nil,numberEasing=if(o.numberEasing~=nil)then o.numberEasing elseif o.NumberEasing~=nil then o.
NumberEasing else true,changeMode=o.changeMode or o.ChangeMode or'percentage',changeBaseline=o.changeBaseline or o.
ChangeBaseline or'previous',prefix=o.prefix or o.Prefix or'',suffix=o.suffix or o.Suffix or'',compact=o.compact or o.
Compact or n.compact or false,display=(o.display or o.Display or'value'),_initialValue=if(o.value or o.Value)~=nil then(
o.value or o.Value)else nil,_lastChange=0},ae)if p.compact then p:_buildCompact()else p:_buildFull()end if p.description
then if p.compact then e.warn(`Rayfield: a compact stat has no room for a description, ignoring it on '{p.name}'.`)else
p.descriptor=ac(ab.Parent.descriptor).new(p.tab,{description=p.description})end end return p end function ae._buildFull(
n)local o=n.window n.main=o:Create('Frame',{Size=UDim2.new(1,-20,0,90),BorderSizePixel=0,Name=n.name,ZIndex=5,
BackgroundTransparency=1,Parent=n.tab.tabPage},{BackgroundColor3='StatBackground',BackgroundTransparency=
'ElementTransparency'})o:Create('UICorner',{Parent=n.main},{CornerRadius='ElementCornerRadius'})n.stroke=o:Create(
'UIStroke',{Transparency=1,Color=Color3.fromRGB(255,255,255),Parent=n.main},{Transparency='ElementStrokeTransparency'})n
.strokeGradient=o:Create('UIGradient',{Rotation=2,Offset=Vector2.new(0,0.5),Color=f.neutral.stroke,Transparency=g,Parent
=n.stroke})n.titleContainer=o:Create('Frame',{Size=UDim2.new(1,-40,0,32),Position=UDim2.fromOffset(20,15),
BorderSizePixel=0,LayoutOrder=-1,BackgroundTransparency=1,ZIndex=5,Parent=n.main})n.gradientContainer=o:Create('Frame',{
Size=UDim2.fromScale(1,1),Position=UDim2.fromOffset(0,0),BorderSizePixel=0,BackgroundTransparency=1,BackgroundColor3=
Color3.fromRGB(255,255,255),ZIndex=5,Parent=n.main})n.glow=o:CreateGlow(n.main,j(f.neutral),13,1)n.title=o:Create(
'TextLabel',{Text=d.t(n.name),Size=UDim2.fromOffset(300,19),BorderSizePixel=0,BackgroundTransparency=1,TextSize=19,
TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,LayoutOrder=1,ZIndex=10,TextTransparency=1,Parent=n.
titleContainer},{TextColor3='ContentColor',FontFace='TitleFont'})n.mainGradient=o:Create('UIGradient',{Rotation=2,Offset
=Vector2.new(0,0.5),Color=f.neutral.fill,Transparency=g,Parent=n.gradientContainer})o:Create('UICorner',{Parent=n.
gradientContainer},{CornerRadius='ElementCornerRadius'})if n.icon then n.iconLabel=o:Create('ImageLabel',{Image=n.icon,
Size=UDim2.fromOffset(32,32),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=10,ImageTransparency=1,Parent=n.
titleContainer},{ImageColor3='ContentColor'})end n.containerLayout=o:Create('UIListLayout',{Padding=UDim.new(0,8),
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Parent=n.titleContainer})n.valueHost=o:Create('Frame',{
AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,20,1,-15),Size=UDim2.fromOffset(200,20),BackgroundTransparency=1,
BorderSizePixel=0,ZIndex=10,Parent=n.main})n.changeHost=o:Create('Frame',{AnchorPoint=Vector2.new(1,1),Position=UDim2.
new(1,-20,1,-15),Size=UDim2.fromOffset(200,15),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=10,Parent=n.main})n.
valueOdo=ai.new(o,n.valueHost,{textSize=20,alignment=Enum.HorizontalAlignment.Left,transparency=1})n.valueOdo:snap(n:
_formatValue(n.value))n.changeOdo=ai.new(o,n.changeHost,{textSize=15,alignment=Enum.HorizontalAlignment.Right,
transparency=1})n.changeOdo:snap(n:_formatChange(0))n._accentGradients={n.strokeGradient,n.mainGradient}end function ae.
_buildCompact(n)local o,p=n.window,n.tab.compact or false n.main=o:Create('Frame',{Name=n.name,Size=if p then UDim2.
fromOffset(0,h)else UDim2.new(1,-20,0,h),AutomaticSize=if p then Enum.AutomaticSize.X else Enum.AutomaticSize.None,
ClipsDescendants=true,BorderSizePixel=0,ZIndex=5,BackgroundTransparency=1,Parent=n.tab.tabPage},{BackgroundColor3=
'StatBackground',BackgroundTransparency='ElementTransparency'})o:Create('UICorner',{Parent=n.main},{CornerRadius=
'ElementCornerRadius'})n.stroke=o:Create('UIStroke',{Transparency=1,Color=Color3.fromRGB(255,255,255),Parent=n.main},{
Transparency='ElementStrokeTransparency'})n.strokeGradient=o:Create('UIGradient',{Rotation=2,Offset=Vector2.new(0,0.5),
Color=f.neutral.stroke,Transparency=g,Parent=n.stroke})if p then o:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Fill,
Parent=n.main})end o:Create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,HorizontalFlex=Enum.UIFlexAlignment.Fill,Parent=n.main})n.card=o:Create('Frame',{AutomaticSize=
Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,h),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=5,
BackgroundTransparency=1,Parent=n.main})o:Create('UICorner',{Parent=n.card},{CornerRadius='ElementCornerRadius'})n.
mainGradient=o:Create('UIGradient',{Rotation=2,Offset=Vector2.new(0,0.5),Color=f.neutral.fill,Transparency=g,Parent=n.
card})o:Create('UIPadding',{PaddingLeft=UDim.new(0,15),PaddingRight=UDim.new(0,15),Parent=n.card})o:Create(
'UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalFlex=Enum.UIFlexAlignment.SpaceBetween,Padding=UDim.new(0,10),Parent=n.card})n.titleContainer=o:Create('Frame'
,{AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,16),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=
0,ZIndex=6,Parent=n.card})o:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Shrink,Parent=n.titleContainer})o:Create(
'UIListLayout',{Padding=UDim.new(0,6),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Parent=n
.titleContainer})if n.icon then n.iconLabel=o:Create('ImageLabel',{Image=n.icon,Size=UDim2.fromOffset(20,20),
BorderSizePixel=0,BackgroundTransparency=1,LayoutOrder=0,ZIndex=6,ImageTransparency=1,Parent=n.titleContainer},{
ImageColor3='ContentColor'})end n.title=o:Create('TextLabel',{Text=d.t(n.name),Size=UDim2.fromOffset(0,16),AutomaticSize
=Enum.AutomaticSize.X,BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,LayoutOrder=1,ZIndex=6,TextTransparency=1,Parent=n.titleContainer},{TextColor3=
'ContentColor',FontFace='Font'})o:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Shrink,Parent=n.title})n.readoutHost=o:
Create('Frame',{AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,18),BackgroundTransparency=1,BorderSizePixel=
0,LayoutOrder=1,ZIndex=6,Parent=n.card})n.readoutOdo=ai.new(o,n.readoutHost,{textSize=17,alignment=Enum.
HorizontalAlignment.Right,transparency=1})n.readoutOdo:snap(n.display=='change'and n:_formatChange(0)or n:_formatValue(n
.value))n._accentGradients={n.strokeGradient,n.mainGradient}end function ae._setAccent(n,o,p)local q=f[o]n.
strokeGradient.Color=q.stroke n.mainGradient.Color=q.fill if n.glow then n.glow.Color=j(q)end local r,s=if p==1 then 14
elseif p==-1 then-10 else 2,if p==1 then Vector2.new(0.04,0.5)elseif p==-1 then Vector2.new(-4E-2,0.5)else Vector2.new(0
,0.5)for t,u in n._accentGradients do ag.tweenService:Create(u,i,{Rotation=r,Offset=s}):Play()end end function ae.
_formatValue(n,o)return n.prefix..l(o)..n.suffix end function ae._formatChange(n,o)if n.changeMode=='absolute'then
return m(o)else return k(o)end end function ae._updateFullReadouts(n,o,p,q,r,s,t)if n.numberEasing and not t then n.
valueOdo:to(n:_formatValue(o),o>=p)else n.valueOdo:snap(n:_formatValue(o))end if s then n.changeOdo:snap(s)n._lastChange
=0 elseif n.numberEasing and not r then n.changeOdo:to(n:_formatChange(q),q>=n._lastChange)n._lastChange=q else n.
changeOdo:snap(n:_formatChange(q or 0))n._lastChange=q or 0 end end function ae._updateCompactReadout(n,o,p,q,r,s,t)if n
.display=='change'then if s then n.readoutOdo:snap(s)n._lastChange=0 elseif n.numberEasing and not r then n.readoutOdo:
to(n:_formatChange(q),q>=n._lastChange)n._lastChange=q else n.readoutOdo:snap(n:_formatChange(q or 0))n._lastChange=q or
0 end else if n.numberEasing and not t then n.readoutOdo:to(n:_formatValue(o),o>=p)else n.readoutOdo:snap(n:
_formatValue(o))end end end function ae.Set(n,o)assert(typeof(o)=='number',
'Statistic:Set() - value must be a number, got '..typeof(o))local p,q=n.value,not n._hasValue n.value=o n._hasValue=true
if q then n._initialValue=o end local r=if n.changeBaseline=='initial'then n._initialValue else p local s,t,u,v,w=q or r
==o if s then t=0 v='neutral'w=0 elseif r==0 then local x,y=if o>0 then'+'else'-',if n.changeMode=='percentage'then
'\u{221e}%'else'\u{221e}'u=x..y v=if o>0 then'positive'else'negative'w=if o>0 then 1 else-1 elseif n.changeMode==
'percentage'then t=((o-r)/math.abs(r))*100 w=if t>0 then 1 elseif t<0 then-1 else 0 v=if w==1 then'positive'elseif w==-1
then'negative'else'neutral'else t=o-r w=if t>0 then 1 elseif t<0 then-1 else 0 v=if w==1 then'positive'elseif w==-1 then
'negative'else'neutral'end n:_setAccent(v,w)if n.compact then n:_updateCompactReadout(o,p,t,s,u,q)else n:
_updateFullReadouts(o,p,t,s,u,q)end end function ae.ResetBaseline(n,o)local p=if typeof(o)=='number'then o else n.value
n._initialValue=p n.value=p n._hasValue=true n._lastChange=0 if n.compact then if n.display=='change'then n.readoutOdo:
snap(n:_formatChange(0))end else n.changeOdo:snap(n:_formatChange(0))end n:_setAccent('neutral',0)end function ae.
_setShown(n,o,p)local q=n.window if n.compact then q:_reveal(n.main,{BackgroundTransparency=if o then(n.window.theme.
ElementTransparency or 0)else 1},p)q:_reveal(n.stroke,{Transparency=if o then n.window.theme.ElementStrokeTransparency
else 1},p)q:_reveal(n.card,{BackgroundTransparency=if o then 0 else 1},p)q:_reveal(n.title,{TextTransparency=if o then 0
else 1},p)if n.iconLabel then q:_reveal(n.iconLabel,{ImageTransparency=if o then 0 else 1},p)end n.readoutOdo:reveal(if
o then 0 else 1,p)return end if o then q:_revealCommon(n,p)q:_reveal(n.gradientContainer,{BackgroundTransparency=0},p)q:
_reveal(n.glow,{Transparency=0.82},p)n.valueOdo:reveal(0,p)n.changeOdo:reveal(0,p)else q:_hideCommon(n,p)q:_reveal(n.
gradientContainer,{BackgroundTransparency=1},p)q:_reveal(n.glow,{Transparency=1},p)n.valueOdo:reveal(1,p)n.changeOdo:
reveal(1,p)end end function ae._minWidth(n)local o=40 if n.icon then o+=22 end o+=ah.textWidth(n.window.theme.Font,16,n.
name)local p=if n.display=='change'then n:_formatChange(0)else n:_formatValue(n.value)o+=ah.textWidth(n.window.theme.
Font,17,p)return o end b(ae)return ae end)()end,[19]=function()local aa,ab,ac=a(19)local ad return(function(...)local ae
={}ae.__index=ae ae.__type='Tab'local af=ab.Parent.Parent.utility local ag,ah,ai,b,c,d=ac(af.variables),ac(af.functions)
,ac(af.locale),ac(af.ordering),ac(af.HapticEngine),ac(ab.Parent.search)local function e(f,g)for h,i in g do if i.__type
=='Group'then e(f,i.elements)else f:_unregisterControl(i)end if i.connections then for j,k in i.connections do f:
Disconnect(k)end i.connections=nil end if i._dragConnection then i._dragConnection:Disconnect()i._dragConnection=nil end
if i._outsideClickConn then f:Disconnect(i._outsideClickConn)i._outsideClickConn=nil end end end local f,g,h={selected={
background=0,stroke=0,content=0},hover={background=0.4,stroke=0.3,content=0.3},unselected={background=0.8,stroke=0.65,
content=0.5},hidden={background=1,stroke=1,content=1}},TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out
),TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)function ae.new(i,j)j=if typeof(j)=='table'then j
else{}local k=setmetatable({window=assert(i,'Missing argument #1 (Window expected)'),name=j.name or j.Name,icon=j.icon
or j.Icon,neglectSelector=j.neglectSelector or j.NeglectSelector or false,customOrder=j.customOrder or j.CustomOrder or
0,forgetState=j.forgetState or j.ForgetState or false,elements={},connections={}},ae)assert(k.name or k.icon,
'A tab needs a name or an icon.')if not k.neglectSelector then k.topbarItem=k.window:Create('Frame',{Name=k.name,Size=
UDim2.fromOffset(0,34),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0
,BackgroundTransparency=1,Visible=false,LayoutOrder=k.customOrder or 0,Parent=k.window.tabList})k.topbarItemInteract=k.
window:Create('TextButton',{Active=false,BackgroundTransparency=1,Size=UDim2.fromScale(1,1),BorderSizePixel=0,Text='',
TextTransparency=1,Parent=k.topbarItem})k.window:Create('UICorner',{Parent=k.topbarItem},{CornerRadius=
'PillCornerRadius'})k.topbarItemGradient=k.window:Create('UIGradient',{Rotation=90,Parent=k.topbarItem},{Color={
'TabBackground',ah.toColorSequence}})k.topbarItemStroke=k.window:Create('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode
.Border,Color=Color3.fromRGB(255,255,255),Transparency=1,Parent=k.topbarItem})k.topbarItemStrokeGradient=k.window:
Create('UIGradient',{Rotation=90,Parent=k.topbarItemStroke},{Color={'TabStroke',ah.toColorSequence}})k.
topbarItemContainer=k.window:Create('Frame',{Size=UDim2.fromOffset(0,34),AutomaticSize=Enum.AutomaticSize.X,
BackgroundTransparency=1,BorderSizePixel=0,Parent=k.topbarItem})k.window:Create('UIPadding',{PaddingLeft=UDim.new(0,13),
PaddingRight=UDim.new(0,14),Parent=k.topbarItemContainer})k.topbarItemLayout=k.window:Create('UIListLayout',{Padding=
UDim.new(0,6),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=k.topbarItemContainer})
if k.icon then k.topbarItemIcon=k.window:Create('ImageLabel',{Image=k.icon,Size=UDim2.fromOffset(16,16),BorderSizePixel=
0,BackgroundTransparency=1,ImageTransparency=1,Parent=k.topbarItemContainer},{ImageColor3='TabColor'})end if k.name then
k.topbarItemTitle=k.window:Create('TextLabel',{Text=ai.t(k.name),Size=UDim2.fromOffset(0,16),BorderSizePixel=0,
BackgroundTransparency=1,TextSize=16,AutomaticSize=Enum.AutomaticSize.XY,TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=true,LayoutOrder=1,TextTransparency=1,Parent=k.topbarItemContainer},{TextColor3='TabColor',FontFace='Font'})
end end k.tabPage=k.window:Create('ScrollingFrame',{Name=k.name,Size=UDim2.new(1,-20,1,0),Position=UDim2.new(0.5,0,0,68)
,AnchorPoint=Vector2.new(0.5,0.5),BorderSizePixel=0,BackgroundTransparency=1,AutomaticCanvasSize=Enum.AutomaticSize.Y,
CanvasSize=UDim2.new(0,0,0,0),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,LayoutOrder=k.
customOrder or 0,Parent=k.window.elements})k.tabPageLayout=k.window:Create('UIListLayout',{Padding=UDim.new(0,7),
FillDirection=Enum.FillDirection.Vertical,VerticalAlignment=Enum.VerticalAlignment.Top,HorizontalAlignment=Enum.
HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=k.tabPage})k.window:Create('UIPadding',{
PaddingTop=UDim.new(0,10),PaddingBottom=UDim.new(0,33),Parent=k.tabPage})if not k.neglectSelector then table.insert(k.
connections,k.window:Connect(k.topbarItemInteract.MouseButton1Click,function()c.click()k:Select()end))table.insert(k.
connections,k.window:Connect(k.topbarItemInteract.MouseEnter,function()if not k.window:_interactive()then return end if
k.window.selectedTab~=k then k:_applyVisual('hover',h)k:_spinGradients()end end))table.insert(k.connections,k.window:
Connect(k.topbarItemInteract.MouseLeave,function()if k.window.selectedTab~=k then k:_applyVisual('unselected',h)end end)
)end return k end function ae._applyVisual(i,j,k)if i.neglectSelector or not i.topbarItem then return end local l=f[j]if
not l then return end if k then ag.tweenService:Create(i.topbarItem,k,{BackgroundTransparency=l.background}):Play()ag.
tweenService:Create(i.topbarItemStroke,k,{Transparency=l.stroke}):Play()if i.topbarItemIcon then ag.tweenService:Create(
i.topbarItemIcon,k,{ImageTransparency=l.content}):Play()end if i.topbarItemTitle then ag.tweenService:Create(i.
topbarItemTitle,k,{TextTransparency=l.content}):Play()end else i.topbarItem.BackgroundTransparency=l.background i.
topbarItemStroke.Transparency=l.stroke if i.topbarItemIcon then i.topbarItemIcon.ImageTransparency=l.content end if i.
topbarItemTitle then i.topbarItemTitle.TextTransparency=l.content end end end function ae._spinGradients(i)if i.
neglectSelector then return end local j=TweenInfo.new(0.7,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)for k,l in{i.
topbarItemGradient,i.topbarItemStrokeGradient}do l.Rotation=-270 ag.tweenService:Create(l,j,{Rotation=90}):Play()end end
function ae.Select(i,j)if i.window._searching then d.close(i.window,{showTabs=true,jumpTo=false})end i.window.
selectedTab=i i.window:_jumpTo(i.tabPage)if not i.neglectSelector and not j then i:_applyVisual('selected',g)end for k,l
in i.window.tabs do if l~=i.window.selectedTab then l:Deselect(j)end end if i~=i.window.rfSettings and i.window.
settingsAction and not j then ag.tweenService:Create(i.window.settingsAction.iconLabel,TweenInfo.new(0.25,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out),{ImageTransparency=0.6}):Play()end end function ae.Deselect(i,j)if not i.
neglectSelector and not j then i:_applyVisual('unselected',g)end end function ae._register(i,j)table.insert(i.elements,j
)b(j,#i.elements*10)i.window:_restoreLate(j)if not i.window.hidden then j:_setShown(true,true)end return j end function
ae.CreateButton(i,j)return i:_register(ac(ab.Parent.button).new(i,j))end function ae.CreateToggle(i,j)return i:
_register(ac(ab.Parent.toggle).new(i,j))end function ae.CreateSwitch(i,j)return i:CreateToggle(j)end function ae.
CreateSection(i,j)return i:_register(ac(ab.Parent.section).new(i,j))end function ae.CreateStat(i,j)return i:_register(
ac(ab.Parent.stat).new(i,j))end function ae.CreateSlider(i,j)return i:_register(ac(ab.Parent.slider).new(i,j))end
function ae.CreateDropdown(i,j)return i:_register(ac(ab.Parent.dropdown).new(i,j))end function ae.CreateInput(i,j)return
i:_register(ac(ab.Parent.input).new(i,j))end function ae.CreateKeybind(i,j)return i:_register(ac(ab.Parent.keybind).new(
i,j))end function ae.CreateColorPicker(i,j)return i:_register(ac(ab.Parent.colorpicker).new(i,j))end function ae.
CreateGroup(i,j)return i:_register(ac(ab.Parent.group).new(i,j))end function ae._moveElement(i,j,k)local l=table.find(i.
elements,j)if not l then return end table.remove(i.elements,l)k=math.clamp(k,1,#i.elements+1)table.insert(i.elements,k,j
)for m,n in i.elements do b(n,m*10)end end function ae.Remove(i)local j=i.window if j._searching then d.close(j,{
showTabs=true,jumpTo=j.selectedTab and j.selectedTab.tabPage})end local k=table.find(j.tabs,i)if k then table.remove(j.
tabs,k)end if j.selectedTab==i then j.selectedTab=nil for l,m in ipairs(j.tabs)do if not m.neglectSelector then m:
Select()break end end end e(j,i.elements)for l,m in i.connections do j:Disconnect(m)end i.connections={}if i.topbarItem
then j:DestroySubtree(i.topbarItem)end if i.tabPage then j:DestroySubtree(i.tabPage)end i.topbarItem=nil i.tabPage=nil i
.elements={}end return ae end)()end,[20]=function()local aa,ab,ac=a(20)local ad return(function(...)local ae={}ae.
__index=ae ae.__type='Tag'local af=ab.Parent.Parent.utility local ag,ah,ai,b,c=ac(af.variables),ac(af.functions),ac(af.
image),Color3.fromRGB(255,175,15),TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)function ae.new(d,e
)e=if typeof(e)=='table'then e else{}local f=setmetatable({window=assert(d,'Missing argument #1 (Window expected)'),text
=e.text or e.Text or e.title or e.Title,icon=e.icon or e.Icon,color=e.color or e.Color or b},ae)assert(f.icon or(f.text
and f.text~=''),'A Tag requires an icon, text, or both.')f.main=f.window:Create('Frame',{Name='Tag',Size=UDim2.
fromOffset(10,24),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=f.color,BorderSizePixel=0,LayoutOrder=e.order or e
.Order or 0,BackgroundTransparency=1,Parent=f.window.tagContainer})f.window:Create('UICorner',{CornerRadius=UDim.new(1,0
),Parent=f.main})f.window:Create('UIPadding',{PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,10),Parent=f.main})f.
window:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=f.main})local g=ah.contrastColor(f.color)f.
iconLabel=f.window:Create('ImageLabel',{Name='Icon',Image=f.icon or'',ImageColor3=g,Size=UDim2.fromOffset(16,16),
BackgroundTransparency=1,Visible=f.icon~=nil,ZIndex=5,ImageTransparency=1,Parent=f.main})f.title=f.window:Create(
'TextLabel',{Name='Title',AnchorPoint=Vector2.new(0,0.5),Size=UDim2.fromOffset(10,15),AutomaticSize=Enum.AutomaticSize.X
,BackgroundTransparency=1,Text=f.text or'',TextColor3=g,TextSize=15,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=
true,RichText=true,Visible=f.text~=nil and f.text~='',LayoutOrder=1,ZIndex=5,TextTransparency=1,Parent=f.main},{FontFace
='Font'})f.window.tagContainer.Visible=true if not f.window.hidden then f:_setShown(true,c)end return f end function ae.
_setShown(d,e,f)local g,h=if e then 0 else 1,if typeof(f)=='TweenInfo'then f elseif f then c else nil if h then ag.
tweenService:Create(d.main,h,{BackgroundTransparency=g}):Play()ag.tweenService:Create(d.iconLabel,h,{ImageTransparency=g
}):Play()ag.tweenService:Create(d.title,h,{TextTransparency=g}):Play()else d.main.BackgroundTransparency=g d.iconLabel.
ImageTransparency=g d.title.TextTransparency=g end end function ae.SetColor(d,e)d.color=e local f=ah.contrastColor(e)ag.
tweenService:Create(d.main,c,{BackgroundColor3=e}):Play()ag.tweenService:Create(d.iconLabel,c,{ImageColor3=f}):Play()ag.
tweenService:Create(d.title,c,{TextColor3=f}):Play()end function ae.SetText(d,e)d.text=e d.title.Text=e or''d.title.
Visible=e~=nil and e~=''end function ae.SetIcon(d,e)d.icon=e ai.assign(d.iconLabel,'Image',e)d.iconLabel.Visible=e~=nil
end function ae.Set(d,e)if e.color or e.Color then d:SetColor(e.color or e.Color)end if e.text or e.Text or e.title or e
.Title then d:SetText(e.text or e.Text or e.title or e.Title)end if e.icon~=nil or e.Icon~=nil then d:SetIcon(e.icon or
e.Icon)end end function ae.Remove(d)d.main:Destroy()local e=table.find(d.window.tags,d)if e then table.remove(d.window.
tags,e)end if#d.window.tags==0 then d.window.tagContainer.Visible=false end end return ae end)()end,[21]=function()local
aa,ab,ac=a(21)local ad return(function(...)local ae={}ae.__index=ae ae.__type='Toast'local af=ab.Parent.Parent.utility
local ag,ah,ai,b,c,d,e,f,g,h=ac(af.variables),ac(af.functions),ac(af.constants),ac(af.image),ac(af.HapticEngine),
TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.6,Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out),TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.3,
Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out)local i,j,k,l,m,n,o,p,q,r,s,t,u=ag.brandFont(Enum.FontWeight.SemiBold),24,32,18,18,10,28,12,8,140,
320,UDim2.new(0.5,0,0.5,-180),UDim2.new(0.5,0,0.5,0)local function v(w)return math.clamp(#w*0.05+3,3,8)end
local function w(x)if type(x)=='number'then return'rbxassetid://'..tostring(x)end return x end function ae.new(x,y)y=if
typeof(y)=='table'then y else{}local z=setmetatable({window=assert(x,'Missing argument #1 (Window expected)'),title=y.
title or y.Title or'',subtitle=y.subtitle or y.Subtitle,icon=y.icon or y.Icon,avatar=y.avatar or y.Avatar,minWidth=y.
minWidth or y.MinWidth,subtitleAbove=y.subtitleAbove or y.SubtitleAbove or false,_hovered=false,_dismissed=false},ae)z.
duration=y.duration or y.Duration or v(z.title..(z.subtitle or''))local A=z.avatar~=nil and z.avatar~=0 local B=A or(z.
icon~=nil and z.icon~=0 and z.icon~='')z._iconImage=if A then b.avatar(z.avatar,function(C)if z.iconLabel then b.assign(
z.iconLabel,'Image',C)end end)elseif B then w(z.icon)else nil z._iconSize=if A then k else j z._leftPad=if A then n else
l z._rightPad=if A then o else m z._minWidth=math.max(z.minWidth or 0,r)local C=z.subtitle~=nil and z.subtitle~=''z.main
=z.window:Create('Frame',{Name='Toast',BackgroundTransparency=1,Size=UDim2.new(0,0,0,0),BorderSizePixel=0,ZIndex=ai.
zIndex.toast,Parent=z.window.toasts})z.window:Create('UIPadding',{PaddingTop=UDim.new(0,q),Parent=z.main})z.body=z.
window:Create('Frame',{BackgroundColor3=Color3.fromRGB(255,255,255),Size=UDim2.new(1,0,1,0),Position=t,AnchorPoint=
Vector2.new(0.5,0.5),Active=true,BorderSizePixel=0,ZIndex=ai.zIndex.toast,BackgroundTransparency=1,Parent=z.main})z.
window:Create('UIGradient',{Rotation=270,Offset=Vector2.new(0,-0.1),Parent=z.body},{Color={'WindowColor',ah.
toColorSequence}})z.window:Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=z.body})z.stroke=z.window:Create(
'UIStroke',{Transparency=1,Parent=z.body},{Color='SurfaceStroke'})z.shadow=z.window:CreateGlow(z.body,'ShadowColor',20,1
)z.window:Create('UIPadding',{PaddingLeft=UDim.new(0,z._leftPad),PaddingRight=UDim.new(0,z._rightPad),Parent=z.body})z.
window:Create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.
Center,HorizontalAlignment=Enum.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,p),
Parent=z.body})if B then z.iconLabel=z.window:Create('ImageLabel',{Image=z._iconImage,Size=UDim2.fromOffset(z._iconSize,
z._iconSize),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,LayoutOrder=1,ZIndex=ai.zIndex.toastContent,
BackgroundTransparency=1,ImageTransparency=1,Parent=z.body},if A then nil else{ImageColor3='ContentColor'})z.window:
Create('UICorner',{CornerRadius=UDim.new(1,0),Parent=z.iconLabel})end z.container=z.window:Create('Frame',{AutomaticSize
=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,C and 32 or 16),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=2,
ZIndex=ai.zIndex.toastContent,Parent=z.body})z.window:Create('UIListLayout',{FillDirection=Enum.FillDirection.Vertical,
VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,1),Parent=z.
container})z.titleLabel=z.window:Create('TextLabel',{Text=z.title,AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.
fromOffset(0,16),BackgroundTransparency=1,FontFace=i,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=if
z.subtitleAbove then 2 else 1,ZIndex=ai.zIndex.toastContent,TextTransparency=1,Parent=z.container},{TextColor3=
'ContentColor'})if C then z.subtitleLabel=z.window:Create('TextLabel',{Text=z.subtitle,AutomaticSize=Enum.AutomaticSize.
X,Size=UDim2.fromOffset(0,14),BackgroundTransparency=1,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=
if z.subtitleAbove then 1 else 2,ZIndex=ai.zIndex.toastContent,TextTransparency=1,Parent=z.container},{TextColor3=
'ContentColor',FontFace='Font'})end z.window._toastCount=(z.window._toastCount or 0)+1 z.main.LayoutOrder=-z.window.
_toastCount z._connections={z.window:Connect(z.body.MouseEnter,function()z._hovered=true end),z.window:Connect(z.body.
MouseLeave,function()z._hovered=false end),z.window:Connect(z.body.InputBegan,function(D)if D.UserInputType==Enum.
UserInputType.MouseButton1 or D.UserInputType==Enum.UserInputType.Touch then z:_dismiss()end end)}task.spawn(function()z
:_show()end)return z end function ae._measure(x)local y,z=ah.textWidth(i,16,x.title),if x.subtitleLabel then ah.
textWidth(x.window.theme.Font,14,x.subtitle)else 0 local A,B=math.max(y,z),if x.iconLabel then x._leftPad+x._iconSize+p
else x._leftPad local C,D=math.clamp(B+A+x._rightPad,x._minWidth,s),if x.subtitleLabel then 31 else 16 local E=math.max(
D,if x.iconLabel then x._iconSize else 0)+18 return C,E end function ae._show(x)if not x.main.Parent then return end c.
notify()local y,z=x:_measure()x.main.Size=UDim2.new(0,y,0,0)ag.tweenService:Create(x.main,e,{Size=UDim2.new(0,y,0,z+q)})
:Play()ag.tweenService:Create(x.body,d,{Position=u}):Play()ag.tweenService:Create(x.body,f,{BackgroundTransparency=0}):
Play()ag.tweenService:Create(x.stroke,f,{Transparency=0.9}):Play()ag.tweenService:Create(x.shadow,g,{Transparency=0.6}):
Play()ag.tweenService:Create(x.titleLabel,g,{TextTransparency=0}):Play()task.wait(0.05)if x._dismissed or not x.main.
Parent then return end if x.iconLabel then ag.tweenService:Create(x.iconLabel,g,{BackgroundTransparency=0.95}):Play()ag.
tweenService:Create(x.iconLabel,g,{ImageTransparency=0}):Play()end task.wait(0.05)if x._dismissed or not x.main.Parent
then return end if x.subtitleLabel then ag.tweenService:Create(x.subtitleLabel,g,{TextTransparency=0.5}):Play()end local
A=0 while A<x.duration and not x._dismissed and x.main.Parent do local B=task.wait()if not x._hovered then A+=B end end
x:_dismiss()end function ae._dismiss(x)if x._dismissed then return end x._dismissed=true if not x.main.Parent then
return end ag.tweenService:Create(x.body,f,{BackgroundTransparency=1}):Play()ag.tweenService:Create(x.stroke,f,{
Transparency=1}):Play()ag.tweenService:Create(x.shadow,g,{Transparency=1}):Play()ag.tweenService:Create(x.titleLabel,g,{
TextTransparency=1}):Play()if x.subtitleLabel then ag.tweenService:Create(x.subtitleLabel,g,{TextTransparency=1}):Play()
end if x.iconLabel then ag.tweenService:Create(x.iconLabel,g,{ImageTransparency=1,BackgroundTransparency=1}):Play()end
ag.tweenService:Create(x.body,h,{Size=UDim2.new(1,-60,1,0)}):Play()local y=ag.tweenService:Create(x.main,h,{Size=UDim2.
new(0,x.main.Size.X.Offset,0,0)})y:Play()y.Completed:Wait()if not x.main.Parent then return end for z,A in x.
_connections do x.window:Disconnect(A)end x.window:DestroySubtree(x.main)end return ae end)()end,[22]=function()local aa
,ab,ac=a(22)local ad return(function(...)local ae={}ae.__index=ae ae.__type='Toggle'local af=ab.Parent.Parent.utility
local ag,ah,ai,b,c=ac(af.variables),ac(af.functions),ac(af.moveable),ac(af.locale),ac(af.HapticEngine)function ae.new(d,
e)e=if typeof(e)=='table'then e else{}local f=setmetatable({tab=assert(d,'Missing argument #1 (Tab expected)'),window=d.
window,name=e.name or e.Name or'Switch',icon=e.icon or e.Icon,description=e.description or e.Description,forgetState=e.
forgetState or e.ForgetState or d.forgetState,compact=d.compact or false,flag=e.flag or e.Flag or(not(e.forgetState or e
.ForgetState or d.forgetState)and ah.deriveFlagFromName(e.name or e.Name or'Switch')or nil),callback=e.callback or e.
Callback or function()end,value=if(e.value or e.Value)~=nil then(e.value or e.Value)else false},ae)f.window:
_registerControl(f)if f.compact then f:_buildCompact()else f:_buildFull()end if f.description and not f.compact then f.
descriptor=ac(ab.Parent.descriptor).new(f.tab,{description=f.description})end return f end function ae._buildSwitch(d,e)
local f=d.window d.functionContainer=f:Create('Frame',{BorderSizePixel=0,Size=UDim2.fromOffset(50,21),
BackgroundTransparency=1,Parent=e},{BackgroundColor3='ToggleTrack'})f:Create('UICorner',{CornerRadius=UDim.new(0,15),
Parent=d.functionContainer})d.containerStroke=f:Create('UIStroke',{Transparency=1,Parent=d.functionContainer},{Color=
'SurfaceStroke'})d.indicator=f:Create('Frame',{BorderSizePixel=0,Size=UDim2.fromOffset(25,17),Position=d.value and UDim2
.new(1,-28,0.5,0)or UDim2.new(1,-47,0.5,0),AnchorPoint=Vector2.new(0,0.5),BackgroundColor3=d.value and d.window.theme.
AccentColor or d.window.theme.ToggleKnobOff,BackgroundTransparency=1,Parent=d.functionContainer})f:Create('UICorner',{
CornerRadius=UDim.new(1,0),Parent=d.indicator})d.indicatorStroke=f:Create('UIStroke',{Color=d.value and d.window.theme.
AccentStroke or Color3.fromRGB(255,255,255),Transparency=1,Parent=d.indicator})d.indicatorGlow=f:CreateGlow(d.indicator,
'AccentColor',20,1)d.overlay=f:Create('Frame',{BorderSizePixel=0,Size=UDim2.fromScale(1,1),Position=UDim2.fromScale(0,0)
,AnchorPoint=Vector2.new(0,0),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=d.
functionContainer},{Visible='DarkToggleOverlay'})f:Create('UICorner',{CornerRadius=UDim.new(0,15),Parent=d.overlay})d.
overlayGradient=f:Create('UIGradient',{Rotation=90,Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(30
,30,30)),ColorSequenceKeypoint.new(1,Color3.fromRGB(30,30,30))},Transparency=NumberSequence.new{NumberSequenceKeypoint.
new(0,1),NumberSequenceKeypoint.new(1,0.35)},Parent=d.overlay})return d.functionContainer end function ae._performToggle
(d)c.click()d.value=not d.value d:_animateIndicator()d.window:_runGuarded(d,d.callback,d.value)d.window:_persist(d)end
function ae._buildFull(d)local e=d.window d.main=e:Create('Frame',{Size=UDim2.new(1,-20,0,41),BorderSizePixel=0,Name=d.
name,BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Parent=d.tab.tabPage},{BackgroundTransparency
='ElementTransparency'})d.stroke=e:StyleElementBody(d.main)d.hoverOverlay=e:CreateHoverOverlay(d.main)d.container=e:
Create('Frame',{BorderSizePixel=0,Parent=d.main,Size=UDim2.new(0,170,0,16),Position=UDim2.new(0,20,0.5,0),AnchorPoint=
Vector2.new(0,0.5),BackgroundTransparency=1})d.containerLayout=e:Create('UIListLayout',{Padding=UDim.new(0,5),
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Left,Parent=d.container})if d.icon then d.iconLabel=e:Create('ImageLabel',{Image=d.icon,Size=UDim2.
fromOffset(16,16),BorderSizePixel=0,BackgroundTransparency=1,ImageTransparency=1,Parent=d.container},{ImageColor3=
'ContentColor'})end d.title=e:Create('TextLabel',{Text=b.t(d.name),Size=UDim2.fromOffset(250,16),BorderSizePixel=0,
BackgroundTransparency=1,TextSize=16,AutomaticSize=Enum.AutomaticSize.X,TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=true,LayoutOrder=1,TextTransparency=1,Parent=d.container},{TextColor3='ContentColor',FontFace='Font'})d.
interact=e:Create('TextButton',{BackgroundTransparency=1,Size=UDim2.new(1,0,1,0),BorderSizePixel=0,Position=UDim2.
fromScale(1,0.5),AnchorPoint=Vector2.new(1,0.5),TextTransparency=1,ZIndex=10,Parent=d.main})d:_buildSwitch(d.main)d.
functionContainer.Position=UDim2.new(1,-15,0,20)d.functionContainer.AnchorPoint=Vector2.new(1,0.5)d.window:
_wireElementHover(d)d.window:ConnectFor(d,d.interact.MouseButton1Click,function()ag.tweenService:Create(d.stroke,
TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=1}):Play()ag.tweenService:Create(d.
main,TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=UDim2.new(1,-26,0,41)}):Play()d:
_performToggle()task.wait(0.11)ag.tweenService:Create(d.main,TweenInfo.new(0.25,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out),{Size=UDim2.new(1,-20,0,41)}):Play()ag.tweenService:Create(d.stroke,TweenInfo.new(0.25,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=d.window.theme.ElementStrokeTransparency}):Play()end)end
function ae._buildCompact(d)local e=d.window d.main,d.stroke,d.interact=e:_buildCompactRow(d.tab,d.name,10)d.
hoverOverlay=d.interact e:Create('UIPadding',{PaddingLeft=UDim.new(0,15),PaddingRight=UDim.new(0,15),Parent=d.interact})
e:Create('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalFlex=Enum.UIFlexAlignment.SpaceBetween,Padding=UDim.new(0,10),Parent=d.interact})d.container=e:Create('Frame',
{AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,16),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=0
,Parent=d.interact})e:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Shrink,Parent=d.container})e:Create('UIListLayout',{
Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=Enum.HorizontalAlignment.Left,Parent=d.container})if d.icon then d.iconLabel=e:Create('ImageLabel',{
Image=d.icon,Size=UDim2.fromOffset(16,16),BorderSizePixel=0,BackgroundTransparency=1,LayoutOrder=0,ImageTransparency=1,
Parent=d.container},{ImageColor3='ContentColor'})end d.title=e:Create('TextLabel',{Text=b.t(d.name),Size=UDim2.
fromOffset(0,16),AutomaticSize=Enum.AutomaticSize.X,BorderSizePixel=0,BackgroundTransparency=1,TextSize=16,
TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,LayoutOrder=1,TextTransparency=1,Parent=d.
container},{TextColor3='ContentColor',FontFace='Font'})e:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Shrink,Parent=d.
title})d:_buildSwitch(d.interact)d.functionContainer.LayoutOrder=1 d.window:_wireElementHover(d)d.window:ConnectFor(d,d.
interact.MouseButton1Click,function()ag.tweenService:Create(d.stroke,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),{Transparency=1}):Play()d:_performToggle()task.wait(0.11)ag.tweenService:Create(d.stroke,TweenInfo.
new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Transparency=d.window.theme.ElementStrokeTransparency}):Play(
)end)end function ae._animateIndicator(d)local e=TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out
)if d.indicatorGlow then ag.tweenService:Create(d.indicatorGlow,e,{Transparency=d.value and d.window.theme.AccentGlow or
1}):Play()end if d.value then ag.tweenService:Create(d.indicator,e,{Position=UDim2.new(1,-28,0.5,0),BackgroundColor3=d.
window.theme.AccentColor,BackgroundTransparency=0}):Play()ag.tweenService:Create(d.indicatorStroke,e,{Color=d.window.
theme.AccentStroke,Transparency=0}):Play()else ag.tweenService:Create(d.indicator,e,{Position=UDim2.new(1,-47,0.5,0),
BackgroundColor3=d.window.theme.ToggleKnobOff,BackgroundTransparency=d.window.theme.ToggleKnobOffTransparency}):Play()ag
.tweenService:Create(d.indicatorStroke,e,{Color=Color3.fromRGB(255,255,255),Transparency=0.7}):Play()end end local d,e=
TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),TweenInfo.new(0.6,Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out,0,false,0.35)function ae._setShown(f,g,h)local i=f.window if g then i:_revealCommon(f,h)i:
_reveal(f.indicator,{BackgroundColor3=f.value and i.theme.AccentColor or i.theme.ToggleKnobOff,BackgroundTransparency=f.
value and 0 or i.theme.ToggleKnobOffTransparency},h,d)i:_reveal(f.indicatorStroke,{Color=f.value and i.theme.
AccentStroke or Color3.fromRGB(255,255,255),Transparency=f.value and 0 or 0.7},h,d)i:_reveal(f.indicatorGlow,{
Transparency=f.value and i.theme.AccentGlow or 1},h,e)i:_reveal(f.overlay,{BackgroundTransparency=0},h,d)i:_reveal(f.
containerStroke,{Transparency=0.85},h,d)i:_reveal(f.functionContainer,{BackgroundTransparency=i.theme.
ToggleTrackTransparency},h,d)else i:_hideCommon(f,h)i:_reveal(f.indicator,{BackgroundTransparency=1},h,d)i:_reveal(f.
indicatorStroke,{Transparency=1},h,d)i:_reveal(f.indicatorGlow,{Transparency=1},h,e)i:_reveal(f.overlay,{
BackgroundTransparency=1},h,d)i:_reveal(f.containerStroke,{Transparency=1},h,d)i:_reveal(f.functionContainer,{
BackgroundTransparency=1},h,d)end end function ae._refreshTheme(f)local g,h,i=f.window.theme,TweenInfo.new(0.5,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out),ag.tweenService i:Create(f.functionContainer,h,{BackgroundTransparency=g.
ToggleTrackTransparency}):Play()i:Create(f.indicator,h,{BackgroundColor3=f.value and g.AccentColor or g.ToggleKnobOff,
BackgroundTransparency=f.value and 0 or g.ToggleKnobOffTransparency}):Play()i:Create(f.indicatorStroke,h,{Color=f.value
and g.AccentStroke or Color3.fromRGB(255,255,255)}):Play()if f.indicatorGlow then i:Create(f.indicatorGlow,h,{
Transparency=f.value and g.AccentGlow or 1}):Play()end end function ae._minWidth(f)local g=90 if f.icon then g+=21 end g
+=ah.textWidth(f.window.theme.Font,16,f.name)return g end ai(ae)function ae.Set(f,g,h)local i=f.value~=g f.value=g if i
then f:_animateIndicator()end if not h then f.window:_runGuarded(f,f.callback,f.value)end f.window:_persist(f)end return
ae end)()end,[23]=function()local aa,ab,ac=a(23)local ad return(function(...)local ae=ab.Parent.Parent.utility local af,
ag,ah,ai,b,c,d,e,f,g,h,i=ac(ae.image),ac(ae.functions),ac(ae.persistence),ac(ae.constants),ac(ae.locale),ac(ae.log),ac(
ae.HapticEngine),ac(ab.Parent.chrome),ac(ab.Parent.search),ac(ae.variables),ab.Parent.Parent.themes,{}i.__index=i local
j,k,l,m,n,o,p,q=TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),UDim2.fromOffset(185,50),UDim2.
new(0.5,0,0,20),320,41,Vector2.new(475,500),Vector2.new(300,320),60 local function r()local s=g.workspace.CurrentCamera
local t=s and s.ViewportSize if not t or t.X<=0 or t.Y<=0 then return UDim2.fromOffset(o.X,o.Y)end local u,v=math.max(p.
X,math.min(o.X,t.X-q)),math.max(p.Y,math.min(o.Y,t.Y-q))return UDim2.fromOffset(u,v)end local s={WindowColor=true,
ElementGradient=true,ElementStrokeGradient=true,TabBackground=true,TabStroke=true,SliderProgress=true}local function t(u
,v)if s[u]and typeof(v)=='Color3'then return ColorSequence.new(v)end return v end local function u(v)return if typeof(v)
=='ColorSequence'then v.Keypoints[1].Value else v end local function v(w,x)local y=0.299*w.R+0.587*w.G+0.114*w.B local z
=if y>0.5 then Color3.new(0,0,0)else Color3.new(1,1,1)return w:Lerp(z,x)end local function w(x,y)if y.ElementGradient
then local z=u(x.ElementGradient)if y.ElementStroke==nil then x.ElementStroke=v(z,0.28)end if y.ElementStrokeGradient==
nil then x.ElementStrokeGradient=ColorSequence.new(v(z,0.4))end if y.ElementStrokeHover==nil then x.ElementStrokeHover=
v(z,0.52)end end if y.TabBackground and y.TabStroke==nil then x.TabStroke=ColorSequence.new(v(u(x.TabBackground),0.4))
end end local function x(y)if typeof(y)=='table'then return y elseif typeof(y)=='string'then local z=h:FindFirstChild(
string.lower(y))if z then return ac(z)end c.warn("Rayfield: unknown theme '"..y.."', using default")elseif y~=nil then c
.warn[[Rayfield: invalid theme (expected a built-in name or a theme table), using default]]end return ac(h.default)end
local function y(z)local A,B=table.clone(ac(h.default)),x(z)for C,D in B do A[C]=t(C,D)end if typeof(z)=='table'then w(A
,B)end local C=if typeof(z)=='table'then z else nil if not(C and(C.Font or C.font))then A.Font=g.brandFont(Enum.
FontWeight.Medium)end if not(C and(C.TitleFont or C.titleFont))then A.TitleFont=g.brandFont(Enum.FontWeight.SemiBold)end
return A end function i.new(z)z=if typeof(z)=='table'then z else{}if z.translations or z.Translations then b.register(z.
translations or z.Translations)end if z.translator or z.Translator then b.translator=z.translator or z.Translator end b.
setActive(z.locale or z.Locale or b.detect())local A=z.fallbackFont or z.FallbackFont if A then g.setFallbackFont(A)end
local B=setmetatable({name=z.name or z.Name or'Rayfield Window',subheading=z.subtitle or z.Subtitle,size=r(),instances={
},connections={},icon=z.icon or z.Icon,showName=z.showName or z.ShowName or'Rayfield',showIcon=z.showIcon or z.ShowIcon
or ai.icons.rayfield,themeProperties={},localeProperties={},tabs={},tags={},selectedTab=nil,theme=y(z.theme or z.Theme),
controls={},configuration=(function()local B=z.configuration or z.Configuration if not B then return{}end return{
autoSave=B.autoSave or B.AutoSave,autoLoad=B.autoLoad or B.AutoLoad,fileName=B.fileName or B.FileName,customFolder=B.
customFolder or B.CustomFolder}end)()},i)B.Flags=setmetatable({},{__index=function(C,D)local E=B.controls[D]return E and
E.value end,__newindex=function(C,D,E)local F=B.controls[D]if not F then c.warn("Rayfield: no flag '"..tostring(D)..
"' to set")return end F:Set(E)end,__iter=function()local C return function()local D C,D=next(B.controls,C)if C then
return C,D.value end return nil end end})B.screenGui=B:Create('ScreenGui',{Name=g.httpService:GenerateGUID(false),
IgnoreGuiInset=true,ResetOnSpawn=false,Enabled=true,DisplayOrder=ai.displayOrder.window,ZIndexBehavior=Enum.
ZIndexBehavior.Global,Parent=g.guiContainer})B.main=B:Create('Frame',{BackgroundColor3=Color3.fromRGB(255,255,255),Name=
B.name,ZIndex=1,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,0),Size=UDim2.fromOffset((B.size.X.Offset-
50),0),BackgroundTransparency=1,Visible=false,Parent=B.screenGui})B.drag=ac(ab.Parent.drag).new(B)B.windowCorner=B:
Create('UICorner',{Parent=B.main},{CornerRadius='CornerRoundness'})B.windowStroke=B:Create('UIStroke',{Transparency=1,
Parent=B.main},{Color='SurfaceStroke'})B.windowGradient=B:Create('UIGradient',{Rotation=270,Offset=Vector2.new(0,-0.1),
Parent=B.main},{Color={'WindowColor',ag.toColorSequence}})B.bottomFade=B:Create('Frame',{BackgroundColor3=Color3.
fromRGB(255,255,255),BorderSizePixel=0,AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.new(1,0,-
9.3E-2,100),ZIndex=ai.zIndex.bottomFade,BackgroundTransparency=1,Parent=B.main})B:Create('UICorner',{Parent=B.bottomFade
},{CornerRadius='CornerRoundness'})B.bottomFadeGradient=B:Create('UIGradient',{Rotation=270,Offset=Vector2.new(0,0.2),
Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.4414,0),
NumberSequenceKeypoint.new(0.7007,0.631),NumberSequenceKeypoint.new(1,1)},Parent=B.bottomFade},{Color={'WindowColor',
function(C)return ColorSequence.new(ag.toColorSequence(C).Keypoints[1].Value)end}})B.topbar=B:Create('Frame',{
BackgroundTransparency=1,Size=UDim2.new(1,0,0,66),Parent=B.main})B.topContainer=B:Create('Frame',{Size=UDim2.new(0,300,0
,24),Position=UDim2.new(0,25,0.5,0),AutomaticSize=Enum.AutomaticSize.Y,AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1,Parent=B.topbar})B.topContainerLayout=B:Create('UIListLayout',{Padding=UDim.new(0,8),
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Parent=B.topContainer})B.titleContainer=B:Create('Frame',{
Size=UDim2.fromOffset(50,24),Position=UDim2.new(0,25,0.5,0),AutomaticSize=Enum.AutomaticSize.XY,AnchorPoint=Vector2.new(
0,0.5),BackgroundTransparency=1,LayoutOrder=1,Parent=B.topContainer})B.titleContainerLayout=B:Create('UIListLayout',{
Padding=UDim.new(0,3),FillDirection=Enum.FillDirection.Vertical,VerticalAlignment=Enum.VerticalAlignment.Center,
SortOrder=Enum.SortOrder.LayoutOrder,Parent=B.titleContainer})if B.name then B.title=B:Create('TextLabel',{Text=b.t(B.
name),FontFace=g.brandFont(Enum.FontWeight.Medium),Size=UDim2.fromOffset(50,20),AutomaticSize=Enum.AutomaticSize.X,
BackgroundTransparency=1,TextSize=20,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,TextTransparency=1,Parent=
B.titleContainer},{FontFace='Font',TextColor3='TitlingColor'})end if B.icon then B.topbarIcon=B:Create('ImageLabel',{
Image=B.icon,BackgroundTransparency=1,Size=UDim2.fromOffset(32,32),ImageTransparency=1,Parent=B.topContainer},{
ImageColor3='TitlingColor'})end if B.subheading then B.subtitle=B:Create('TextLabel',{Text=b.t(B.subheading),Size=UDim2.
fromOffset(50,12),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,TextSize=12,TextXAlignment=Enum.
TextXAlignment.Left,TextWrapped=true,TextTransparency=1,Parent=B.titleContainer},{TextColor3='TitlingColor',FontFace=
'Font'})end B.tagContainer=B:Create('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,25,0.5,0),Size=UDim2.
fromOffset(50,24),AutomaticSize=Enum.AutomaticSize.XY,BackgroundTransparency=1,LayoutOrder=2,Visible=false,Parent=B.
topContainer})B.tagContainerLayout=B:Create('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.
Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=B.tagContainer})B
.windowShadow=B:CreateGlow(B.main,'ShadowColor',20,1)B.elements=B:Create('Frame',{Size=UDim2.new(1,0,1,-106),Position=
UDim2.fromScale(0.5,1),AnchorPoint=Vector2.new(0.5,1),BackgroundTransparency=1,ClipsDescendants=true,Parent=B.main})B.
elementsLayout=B:Create('UIPageLayout',{Padding=UDim.new(0,0),FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.
SortOrder.LayoutOrder,ScrollWheelInputEnabled=false,GamepadInputEnabled=false,TouchInputEnabled=false,EasingStyle=Enum.
EasingStyle.Exponential,TweenTime=0.4,Parent=B.elements})B.tabList=B:Create('ScrollingFrame',{Name='Tabs',Active=true,
Size=UDim2.new(1,0,0,38),Position=UDim2.new(0.5,0,0,65),AnchorPoint=Vector2.new(0.5,0),BackgroundTransparency=1,
AutomaticCanvasSize=Enum.AutomaticSize.X,CanvasSize=UDim2.new(0,0,0,0),ScrollBarThickness=0,ScrollBarImageTransparency=1
,ScrollingDirection=Enum.ScrollingDirection.X,Parent=B.main})B.tabListLayout=B:Create('UIListLayout',{Padding=UDim.new(0
,7),FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum
.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Parent=B.tabList})B:Create('UIPadding',{PaddingLeft=UDim.
new(0,22),PaddingRight=UDim.new(0,10),Parent=B.tabList})B.actionContainer=B:Create('Frame',{AnchorPoint=Vector2.new(1,
0.5),AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,24),Position=UDim2.new(1,-20,0.5,0),
BackgroundTransparency=1,Parent=B.topbar})B.actionsListLayout=B:Create('UIListLayout',{Padding=UDim.new(0,5),
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=Enum.
HorizontalAlignment.Right,SortOrder=Enum.SortOrder.LayoutOrder,Parent=B.actionContainer})B.rfSettings=B:CreateTab{name=
'Rayfield Settings',customOrder=1000,neglectSelector=true,forgetState=true}ac(ab.Parent.action).new(B,{name='Close',icon
=ai.icons.close,order=1,callback=function()B:ToggleHide()end})B.minimiseAction=ac(ab.Parent.action).new(B,{name=
'Minimise',icon=ai.icons.minimise,order=2,callback=function()B:ToggleMinimise()end})B.settingsAction=ac(ab.Parent.action
).new(B,{name='Settings',icon=ai.icons.settings,order=3,linkedTab=B.rfSettings,callback=function()B.rfSettings:Select()
end})f.build(B)B.unloaded=false B.minimised=false B.hidden=true B.animating=false B.hasShownOnce=false B.settings={
toggleKeybind=Enum.KeyCode.K,mouseOverride=true,keepOnScreen=true,welcomeToast=true,haptics=false}B:LoadSettings()d.
setEnabled(B.settings.haptics)e.buildCollapsedFace(B)B:_bindKeybind()B:_bindMouseOverride()B:_buildSettingsUI()B:
_syncLiveAnimation()return B end function i._syncLiveAnimation(z)if not z.theme.LiveAnimation then z._liveAnimating=
false return end if z._liveAnimating then return end z._liveAnimating=true task.spawn(function()local A,B=true,TweenInfo
.new(10,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)while z._liveAnimating and not z.unloaded do local C=g.
tweenService:Create(z.windowGradient,B,{Offset=Vector2.new(if A then 0.4 else-0.2,0),Rotation=(if A then 220 else 280)})
z._liveTween=C C:Play()C.Completed:Wait()A=not A end z._liveAnimating=false z._liveTween=nil end)end function i.
ChangeTheme(z,A)local B=if typeof(A)=='table'then A else y(A)for C,D in B do z.theme[C]=t(C,D)end if typeof(A)=='table'
then w(z.theme,B)end for C,D in z.themeProperties do for E,F in D do local G=if typeof(F)=='table'then F[2](z.theme[F[1]
])else z.theme[F]if typeof(G)=='Color3'or typeof(G)=='number'then g.tweenService:Create(C,TweenInfo.new(0.5,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out),{[E]=G}):Play()else C[E]=G end end end if z.hidden then z.
_themeRefreshPending=true else z:_refreshElementThemes()end z:_syncLiveAnimation()end function i._refreshElementThemes(z
)for A,B in z.tabs do for C,D in B.elements do if D._refreshTheme then D:_refreshTheme()end end end end function i.
CreateTab(z,A)local B=ac(ab.Parent.tab).new(z,A)table.insert(z.tabs,B)if not B.neglectSelector then local C=true for D,E
in z.tabs do if E~=B and not E.neglectSelector then C=false break end end if C then B:Select(true)end end return B end
function i.CreateTag(z,A)local B=ac(ab.Parent.tag).new(z,A)table.insert(z.tags,B)return B end function i.
_registerControl(z,A)if not A.flag or A.flag==''or A.forgetState then return end local B=A.flag if z.controls[B]then
local C=2 while z.controls[B..C]do C+=1 end B=B..C c.warn("Rayfield: duplicate config flag '"..A.flag..
"', saving this one as '"..B.."'. Set a unique flag to keep it stable across sessions.")end A.flag=B z.controls[B]=A
return B end function i._restoreLate(z,A)if not z._loadedConfig or not A.flag or A.forgetState then return end local B=z
._loading z._loading=true ah.applyTo(A,z._loadedConfig[A.flag])z._loading=B end function i._persist(z,A)if A.flag and
not A.forgetState and z.configuration.autoSave and not z._loading then task.spawn(z.Save,z)end end function i.
_unregisterControl(z,A)if A.flag and z.controls[A.flag]==A then z.controls[A.flag]=nil end end function i._keybindUsing(
z,A,B)if typeof(A)~='EnumItem'or A==Enum.KeyCode.Unknown then return nil end for C,D in z.tabs do for E,F in D.elements
do if F~=B and F.__type=='Keybind'and F.value==A then return F end end end return nil end function i.Notify(z,A)if not z
.notifications then z.notifications=z:Create('Frame',{Name='Notifications',Size=UDim2.new(0,300,0,800),Position=UDim2.
new(1,-20,1,-20),AnchorPoint=Vector2.new(1,1),BackgroundTransparency=1,Parent=z.screenGui})z:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Vertical,VerticalAlignment=Enum.VerticalAlignment.Bottom,HorizontalAlignment=Enum.
HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,0),Parent=z.notifications})end return
ac(ab.Parent.notification).new(z,A)end function i.Toast(z,A)if not z.toasts then z.toasts=z:Create('Frame',{Name=
'Toasts',Size=UDim2.new(0,m,1,-24),Position=UDim2.new(0.5,0,0,12),AnchorPoint=Vector2.new(0.5,0),BackgroundTransparency=
1,ZIndex=ai.zIndex.toast,Parent=z.screenGui})z:Create('UIListLayout',{FillDirection=Enum.FillDirection.Vertical,
VerticalAlignment=Enum.VerticalAlignment.Top,HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,0),Parent=z.toasts})end return ac(ab.Parent.toast).new(z,A)end function i.Popup
(z,A)return ac(ab.Parent.popup).new(z,A)end function i.Hide(z)if z.animating or z.hidden then return end if z._searching
then f.close(z,{showTabs=false,jumpTo=z.selectedTab and z.selectedTab.tabPage})end z.animating=true z.hidden=true z.
collapsedInteract.Visible=false if z.minimised then z.minimised=false af.assign(z.minimiseAction.iconLabel,'Image',ai.
icons.minimise)end z._restorePosition=z.main.Position local A,B=z:_collapsedRect()local C,D,E,F=TweenInfo.new(0.18,Enum.
EasingStyle.Quint,Enum.EasingDirection.Out),TweenInfo.new(0.35,Enum.EasingStyle.Exponential,Enum.EasingDirection.InOut),
TweenInfo.new(0.35,Enum.EasingStyle.Exponential,Enum.EasingDirection.InOut),TweenInfo.new(0.2,Enum.EasingStyle.Quint,
Enum.EasingDirection.Out)g.tweenService:Create(z.drag.dragCosmetic,C,{Size=UDim2.fromOffset(0,4),BackgroundTransparency=
1}):Play()task.delay(0.18,function()if not z.hidden then return end z.drag.drag.Visible=false end)g.tweenService:Create(
z.windowShadow,C,{Transparency=1}):Play()g.tweenService:Create(z.bottomFade,C,{BackgroundTransparency=1}):Play()if z.
title then g.tweenService:Create(z.title,C,{TextTransparency=1}):Play()end if z.subtitle then g.tweenService:Create(z.
subtitle,C,{TextTransparency=1}):Play()end if z.topbarIcon then g.tweenService:Create(z.topbarIcon,C,{ImageTransparency=
1}):Play()end for G,H in ipairs(z.actionContainer:GetChildren())do if H:IsA'Frame'then g.tweenService:Create(H.
ImageLabel,C,{ImageTransparency=1}):Play()end end for G,H in z.tags do H:_setShown(false,C)end for G,H in pairs(z.tabs)
do if not H.neglectSelector and H.topbarItem then H:_applyVisual('hidden',C)end end z:_fadeSelectedElementsOut()g.
tweenService:Create(z.main,D,{Size=B,Position=A}):Play()g.tweenService:Create(z.windowCorner,E,{CornerRadius=UDim.new(1,
0)}):Play()task.delay(0.18,function()if not z.hidden then return end z.topbar.Visible=false z.elements.Visible=false z.
tabList.Visible=false e.setCollapsedShown(z,true,F)end)task.delay(0.35,function()if not z.hidden then return end z.
collapsedInteract.Visible=true z.animating=false end)end function i.ToggleHide(z)if z.animating then return end if z.
hidden then z:Show()else z:Hide()end end function i.ToggleMinimise(z)if z.animating or z.hidden then return end if z.
_searching then f.close(z,{showTabs=true})end z.animating=true local A,B=TweenInfo.new(0.5,Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out),TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out)if z.minimised then z.
minimised=false af.assign(z.minimiseAction.iconLabel,'Image',ai.icons.minimise)g.tweenService:Create(z.main,A,{Size=z.
size}):Play()g.tweenService:Create(z.windowShadow,B,{Transparency=0.6}):Play()g.tweenService:Create(z.bottomFade,B,{
BackgroundTransparency=0}):Play()g.tweenService:Create(z.drag.drag,A,{Position=UDim2.new(z.main.Position.X.Scale,z.main.
Position.X.Offset,z.main.Position.Y.Scale,z.main.Position.Y.Offset+z.size.Y.Offset/2+15)}):Play()task.delay(0.2,function
()if z.minimised or z.hidden then return end z.elements.Visible=true z.tabList.Visible=true for C,D in pairs(z.tabs)do
if not D.neglectSelector and D.topbarItem then D.topbarItem.Visible=true D:_applyVisual(if z.selectedTab==D then
'selected'else'unselected',B)end end z:_revealElements(0.035,0.4)end)task.delay(0.5,function()z.animating=false end)else
z.minimised=true af.assign(z.minimiseAction.iconLabel,'Image',ai.icons.maximise)z:_fadeSelectedElementsOut()for C,D in
pairs(z.tabs)do if not D.neglectSelector and D.topbarItem then D:_applyVisual('hidden',B)end end task.delay(0.3,function
()if not z.minimised then return end z.elements.Visible=false z.tabList.Visible=false for C,D in pairs(z.tabs)do if not
D.neglectSelector and D.topbarItem then D.topbarItem.Visible=false end end end)g.tweenService:Create(z.windowShadow,B,{
Transparency=1}):Play()g.tweenService:Create(z.bottomFade,B,{BackgroundTransparency=1}):Play()g.tweenService:Create(z.
main,A,{Size=UDim2.fromOffset(z.size.X.Offset,66)}):Play()g.tweenService:Create(z.drag.drag,A,{Position=UDim2.new(z.main
.Position.X.Scale,z.main.Position.X.Offset,z.main.Position.Y.Scale,z.main.Position.Y.Offset+33+15)}):Play()task.delay(
0.5,function()z.animating=false end)end end function i._bindKeybind(z)z:Connect(g.userInputService.InputBegan,function(A
,B)if B or z._recordingKeybind then return end if A.KeyCode==z.settings.toggleKeybind or A.UserInputType==z.settings.
toggleKeybind then z:ToggleHide()end end)end function i._bindMouseOverride(z)local A=g.userInputService local function B
()return z.settings.mouseOverride and not z.hidden and not z.minimised end local function C()if not B()then return end
if A:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)then return end if A.MouseBehavior~=Enum.MouseBehavior.Default
then A.MouseBehavior=Enum.MouseBehavior.Default end if not A.MouseIconEnabled then A.MouseIconEnabled=true end end z:
Connect(A:GetPropertyChangedSignal'MouseBehavior',C)z:Connect(A:GetPropertyChangedSignal'MouseIconEnabled',C)z:Connect(A
.InputEnded,function(D)if D.UserInputType==Enum.UserInputType.MouseButton2 then C()end end)z._freeMouse=C end function i
._buildSettingsUI(z)z.rfSettings:CreateSection{name='General'}z.rfSettings:CreateKeybind{name='Toggle Keybind',icon=ai.
icons.search,value=z.settings.toggleKeybind,isMenuToggle=true,onChanged=function(A)z.settings.toggleKeybind=A z:
SaveSettings()end}z.rfSettings:CreateToggle{name='Unlock cursor while open',description=
[[Unlocks the cursor while the menu is open so you can configure in FPS games that lock it.]],value=z.settings.
mouseOverride,callback=function(A)z.settings.mouseOverride=A z:SaveSettings()end}z.rfSettings:CreateToggle{name=
'Welcome toast',description=[[Shows a 'Signed in as' toast the first time you open the menu on a new account.]],value=z.
settings.welcomeToast,callback=function(A)z.settings.welcomeToast=A z:SaveSettings()end}z.rfSettings:CreateToggle{name=
'Haptics',description=[[A subtle tap as you interact, on devices that support haptics.]],value=z.settings.haptics,
callback=function(A)z.settings.haptics=A d.setEnabled(A)z:SaveSettings()end}z.rfSettings:CreateSection{name='Window'}z.
rfSettings:CreateToggle{name='Keep window on screen',description=
[[Stops the window being dragged off the edge of the screen and lost.]],value=z.settings.keepOnScreen,callback=function(
A)z.settings.keepOnScreen=A z:SaveSettings()end}z.rfSettings:CreateButton{name='Reset Window Position',callback=function
()g.tweenService:Create(z.main,TweenInfo.new(0.5,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Position=UDim2.
new(0.5,0,0.5,0)}):Play()g.tweenService:Create(z.drag.drag,TweenInfo.new(0.5,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out),{Position=UDim2.new(0.5,0,0.5,z.size.Y.Offset/2+15)}):Play()end}if next(z.configuration)~=nil then
z.rfSettings:CreateSection{name='Configurations'}local A,B,C=(z:ListConfigs()[1])local function D()local E=z:
ListConfigs()B:Refresh(E)if A and not table.find(E,A)then A=E[1]end if A then B:Set(A,true)end end B=z.rfSettings:
CreateDropdown{name='Saved Configurations',icon=ai.icons.config,options=z:ListConfigs(),value=A,placeholder=
'No saved configurations',callback=function(E)A=E end}C=z.rfSettings:CreateInput{name='Configuration Name',description=
[[Name a new configuration, or leave blank to overwrite the selected one.]],placeholder='e.g. PvP Loadout',clearOnFocus=
false}local E=z.rfSettings:CreateGroup()E:CreateButton{name='Save',icon=ai.icons.config,callback=function()local F=C.
value if F==''then F=A end if not F or F==''then z:Toast{title=b.resolve'Name your configuration first'}return end if z:
Save(F)then C:Set''A=F D()z:Toast{title=b.resolve'Saved configuration',subtitle=F,icon=ai.icons.config}else z:Toast{
title=b.resolve"Couldn't save configuration",subtitle=F}end end}E:CreateButton{name='Load',callback=function()if not A
or A==''then z:Toast{title=b.resolve'Pick a configuration to load'}return end if z:Load(A)then z:Toast{title=b.resolve
'Loaded configuration',subtitle=A}else z:Toast{title=b.resolve"Couldn't load configuration",subtitle=A}end end}E:
CreateButton{name='Delete',callback=function()local F=A if not F or F==''then z:Toast{title=b.resolve
'Pick a configuration to delete'}return end if z:DeleteConfig(F)then D()z:Toast{title=b.resolve'Deleted configuration',
subtitle=F}else z:Toast{title=b.resolve"Couldn't delete configuration",subtitle=F}end end}end end function i.
SaveSettings(z)return ah.saveSettings(z)end function i.LoadSettings(z)return ah.loadSettings(z)end function i.
_fadeSelectedElementsOut(z)if z.selectedTab then for A,B in ipairs(z.selectedTab.elements)do B:_setShown(false,true)end
end end function i._revealElements(z,A,B)for C,D in pairs(z.tabs)do if D~=z.selectedTab then for E,F in ipairs(D.
elements)do F:_setShown(true,false)end end end local C=z.selectedTab if not C then return end local D=C.tabPage local E=
D.AbsolutePosition.Y local F,G,H=E+D.AbsoluteWindowSize.Y,math.floor(B/A),0 for I,J in ipairs(C.elements)do local K=J.
main.AbsolutePosition.Y local L=(K+J.main.AbsoluteSize.Y)>E and K<F if L then J:_setShown(true,true)H+=1 if H<=G then
task.wait(A)end else J:_setShown(true,false)end end end function i.Show(z)if z.animating or not z.hidden then return end
z.animating=true if z.configuration.autoLoad and not z._autoLoaded then z._autoLoaded=true z:Load()end z.hidden=false z.
minimised=false if z._themeRefreshPending then z._themeRefreshPending=false z:_refreshElementThemes()end z.
collapsedInteract.Visible=false if z._freeMouse then z._freeMouse()end if z.hasShownOnce then z:_quickRestore()else z.
hasShownOnce=true z:_firstShow()end end function i._quickRestore(z)local A,B,C,D=z._restorePosition or UDim2.new(0.5,0,
0.5,0),TweenInfo.new(0.35,Enum.EasingStyle.Exponential,Enum.EasingDirection.InOut),TweenInfo.new(0.35,Enum.EasingStyle.
Exponential,Enum.EasingDirection.InOut),TweenInfo.new(0.28,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out)e.
setCollapsedShown(z,false,TweenInfo.new(0.15,Enum.EasingStyle.Quint,Enum.EasingDirection.Out))g.tweenService:Create(z.
main,B,{Size=z.size,Position=A}):Play()g.tweenService:Create(z.windowCorner,C,{CornerRadius=z.theme.CornerRoundness}):
Play()task.delay(0.22,function()z.topbar.Visible=true z.tabList.Visible=true z.elements.Visible=true g.tweenService:
Create(z.windowShadow,D,{Transparency=0.6}):Play()g.tweenService:Create(z.bottomFade,D,{BackgroundTransparency=0}):Play(
)if z.topbarIcon then g.tweenService:Create(z.topbarIcon,D,{ImageTransparency=0}):Play()end if z.title then g.
tweenService:Create(z.title,D,{TextTransparency=0}):Play()end if z.subtitle then g.tweenService:Create(z.subtitle,D,{
TextTransparency=0.7}):Play()end for E,F in ipairs(z.actionContainer:GetChildren())do if F:IsA'Frame'then g.tweenService
:Create(F.ImageLabel,D,{ImageTransparency=0.6}):Play()end end if z.settingsAction and z.selectedTab==z.rfSettings then g
.tweenService:Create(z.settingsAction.iconLabel,D,{ImageTransparency=0.2}):Play()end for E,F in z.tags do F:_setShown(
true,D)end for E,F in pairs(z.tabs)do if not F.neglectSelector and F.topbarItem then F.topbarItem.Visible=true F:
_applyVisual(if z.selectedTab==F then'selected'else'unselected',D)end end z:_revealElements(0.035,0.4)end)task.delay(
0.22,function()z.drag.drag.Position=UDim2.new(A.X.Scale,A.X.Offset,A.Y.Scale,A.Y.Offset+z.size.Y.Offset/2+15)z.drag.
dragCosmetic.Size=UDim2.fromOffset(0,4)z.drag.dragCosmetic.BackgroundTransparency=1 z.drag.drag.Visible=true g.
tweenService:Create(z.drag.dragCosmetic,B,{Size=UDim2.fromOffset(100,4),BackgroundTransparency=0.7}):Play()end)task.
delay(0.6,function()z.animating=false end)end function i._firstShow(z)z.elements.Visible=true z.tabList.Visible=true z.
drag.drag.Visible=false z.main.Visible=true g.tweenService:Create(z.main,TweenInfo.new(1,Enum.EasingStyle.Exponential,
Enum.EasingDirection.InOut),{BackgroundTransparency=0,Size=z.size}):Play()task.wait(0.85)g.tweenService:Create(z.
windowShadow,TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Transparency=0.6}):Play()g.
tweenService:Create(z.bottomFade,TweenInfo.new(0.6,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{
BackgroundTransparency=0}):Play()task.wait(0.3)if z.icon then g.tweenService:Create(z.topbarIcon,TweenInfo.new(0.6,Enum.
EasingStyle.Exponential,Enum.EasingDirection.Out),{ImageTransparency=0}):Play()end if z.title then g.tweenService:
Create(z.title,TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{TextTransparency=0}):Play()end
task.wait(0.1)if z.subtitle then g.tweenService:Create(z.subtitle,TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out),{TextTransparency=0.7}):Play()end for A,B in ipairs(z.actionContainer:GetChildren())do if B:IsA
'Frame'then task.wait(0.02)g.tweenService:Create(B.ImageLabel,TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.
EasingDirection.Out),{ImageTransparency=0.6}):Play()end end for A,B in z.tags do B:_setShown(true,TweenInfo.new(0.4,Enum
.EasingStyle.Exponential,Enum.EasingDirection.Out))end task.wait(0.2)task.spawn(function()for A,B in pairs(z.tabs)do if
not B.neglectSelector then B.topbarItem.Visible=true B:_applyVisual(if z.selectedTab==B then'selected'else'unselected',
TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out))B:_spinGradients()task.wait(0.15)end end end)z:
_revealElements(0.03,2)task.wait(1)z.drag.drag.Visible=true g.tweenService:Create(z.drag.dragCosmetic,TweenInfo.new(0.6,
Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{BackgroundTransparency=0.7}):Play()g.tweenService:Create(z.drag.
dragCosmetic,TweenInfo.new(1,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=UDim2.fromOffset(100,4)}):
Play()z.animating=false if z.settings.welcomeToast and e.isNewUser()then z:Toast{title=g.localPlayer.DisplayName,
subtitle=b.resolve'Signed in as',subtitleAbove=true,avatar=g.localPlayer.UserId,minWidth=220}end end function i.GetPath(
z)return ah.getPath(z)end function i.Save(z,A)if A~=nil and(type(A)~='string'or A=='')then return false end return ah.
save(z,A)end function i.Load(z,A)if A~=nil and(type(A)~='string'or A=='')then return false end return ah.load(z,A)end
function i.ListConfigs(z)return ah.list(z)end function i.DeleteConfig(z,A)return ah.delete(z,A)end function i.Get(z,A)
local B=z.controls[A]return B and B.value end function i.Set(z,A,B)local C=z.controls[A]if not C then return false end C
:Set(B)return true end function i._jumpTo(z,A)if A then z.elementsLayout:JumpTo(A)end end function i.Navigate(z,A)if A==
nil then return end local B for C,D in z.tabs do if D==A or D.name==A or D.tabPage==A then B=D break end end if not B
then return end B:Select()end function i.Create(z,A,B,C)assert(typeof(A)=='string',
'Invalid argument #1 (string expected)')local D=Instance.new(A)if C and z.theme then for E,F in C do D[E]=(if typeof(F)
=='table'then F[2](z.theme[F[1] ])else z.theme[F])end z.themeProperties[D]=C end if B then for E,F in B do if b.isToken(
F)then z:_bindLocale(D,E,b.sourceOf(F))else af.assign(D,E,F)end end end table.insert(z.instances,D)return D end function
i._bindLocale(z,A,B,C)A[B]=b.resolve(C)local D=z.localeProperties[A]if not D then D={}z.localeProperties[A]=D end D[B]=C
end function i.SetLocale(z,A)b.setActive(A)for B,C in z.localeProperties do for D,E in C do B[D]=b.resolve(E)end end end
function i.SetTranslator(z,A)b.translator=A end function i.RegisterTranslations(z,A)b.register(A)z:SetLocale(b.current)
end function i.CreateGlow(z,A,B,C,D)local E={BlurRadius=UDim.new(0,C),Transparency=D,ZIndex=-1,Parent=A}if typeof(B)==
'string'then return z:Create('UIShadow',E,{Color={B,function(F)return if typeof(F)=='ColorSequence'then F.Keypoints[1].
Value else F end}})end E.Color=B return z:Create('UIShadow',E)end function i._flashResult(z,A,B)local C=A.box if not C
then return end local D,E,F,G,H,I,J=A.glow,A.boxStroke,Color3.fromRGB(255,255,255),B and ai.accent.on or z.theme.
ErrorColor,B and ai.accent.onStroke or z.theme.ErrorStrokeColor,TweenInfo.new(0.1,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),TweenInfo.new(0.45,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)g.tweenService:Create(C,I,{
BackgroundColor3=G}):Play()if E then g.tweenService:Create(E,I,{Color=H,Transparency=0.4}):Play()end if D then g.
tweenService:Create(D,I,{Color=H,Transparency=0.6}):Play()end A._flashToken=(A._flashToken or 0)+1 local K=A._flashToken
task.delay(0.22,function()if A._flashToken~=K then return end g.tweenService:Create(C,J,{BackgroundColor3=z.theme.
FieldBackground}):Play()if E then g.tweenService:Create(E,J,{Color=F,Transparency=0.85}):Play()end if D then g.
tweenService:Create(D,J,{Color=z.theme.FieldGlow,Transparency=A._glowIdle or 1}):Play()end end)end function i.
CreateHoverOverlay(z,A)local B=z:Create('Frame',{BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),BorderSizePixel=0,ZIndex=1,Parent=A})z:Create('UICorner',{Parent=B},{CornerRadius=
'ElementCornerRadius'})return B end function i._wireElementHover(z,A)local B,C=TweenInfo.new(0.25,Enum.EasingStyle.Quint
,Enum.EasingDirection.Out),z.theme z:Connect(A.main.MouseEnter,function()if not z:_interactive()then return end g.
tweenService:Create(A.stroke,B,{Transparency=C.ElementStrokeHoverTransparency,Color=C.ElementStrokeHover}):Play()g.
tweenService:Create(A.title,B,{TextColor3=C.ElementTextHoverColor}):Play()if A.hoverOverlay then g.tweenService:Create(A
.hoverOverlay,B,{BackgroundTransparency=0.97}):Play()end end)z:Connect(A.main.MouseLeave,function()g.tweenService:
Create(A.stroke,B,{Transparency=C.ElementStrokeTransparency,Color=C.ElementStroke}):Play()g.tweenService:Create(A.title,
B,{TextColor3=C.ContentColor}):Play()if A.hoverOverlay then g.tweenService:Create(A.hoverOverlay,B,{
BackgroundTransparency=1}):Play()end end)end function i._runGuarded(z,A,B,...)local C=table.pack(...)task.spawn(function
()local D,E=pcall(function()return B(table.unpack(C,1,C.n))end)if D or A._errored then return end A._errored=true local
F,G=A.flashTarget or A.main,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)g.tweenService:Create(F,G
,{BackgroundColor3=z.theme.ErrorColor}):Play()g.tweenService:Create(A.stroke,G,{Color=z.theme.ErrorStrokeColor}):Play()
if A.title then A.title.Text=b.resolve'Error, log recorded in console.'end c.warn(`Rayfield encountered an error, with the callback for a {
A.__type} component named '{A.name}':`)c.print(E)task.wait(1)if A.title then A.title.Text=b.resolve(A.name)end g.
tweenService:Create(F,TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{BackgroundColor3=Color3.
fromRGB(255,255,255)}):Play()g.tweenService:Create(A.stroke,TweenInfo.new(0.6,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),{Color=z.theme.ElementStroke}):Play()A._errored=false end)end function i.StyleElementBody(z,A)z:
Create('UIGradient',{Rotation=270,Parent=A},{Color='ElementGradient'})z:Create('UICorner',{Parent=A},{CornerRadius=
'ElementCornerRadius'})return z:Create('UIStroke',{Transparency=1,Parent=A},{Color='ElementStroke',Transparency=
'ElementStrokeTransparency'})end function i._buildCompactRow(z,A,B,C)local D=z:Create('Frame',{Name=B,Size=UDim2.
fromOffset(0,n),AutomaticSize=Enum.AutomaticSize.X,ClipsDescendants=true,BackgroundColor3=Color3.fromRGB(255,255,255),
BorderSizePixel=0,BackgroundTransparency=1,Parent=A.tabPage},{BackgroundTransparency='ElementTransparency'})local E=z:
StyleElementBody(D)z:Create('UIFlexItem',{FlexMode=Enum.UIFlexMode.Fill,Parent=D})z:Create('UIListLayout',{FillDirection
=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalFlex=Enum.UIFlexAlignment.Fill,
Parent=D})local F=z:Create('TextButton',{Text='',BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,n),BorderSizePixel=0,TextTransparency=1,ZIndex=C or 1,Parent=
D})z:Create('UICorner',{Parent=F},{CornerRadius='ElementCornerRadius'})return D,E,F end function i.StyleElementPanel(z,A
)z:Create('UIGradient',{Rotation=270,Parent=A},{Color='ElementGradient'})z:Create('UICorner',{Parent=A},{CornerRadius=
'ElementCornerRadius'})local B=z:Create('UIStroke',{Color=Color3.fromRGB(255,255,255),Transparency=1,Parent=A})z:Create(
'UIGradient',{Rotation=270,Parent=B},{Color='ElementStrokeGradient'})return B end function i._reveal(z,A,B,C,D)if not A
then return end if C then g.tweenService:Create(A,D or j,B):Play()else for E,F in B do A[E]=F end end end function i.
_revealCommon(z,A,B)z:_reveal(A.stroke,{Transparency=z.theme.ElementStrokeTransparency},B)z:_reveal(A.title,{
TextTransparency=0},B)z:_reveal(A.main,{BackgroundTransparency=z.theme.ElementTransparency or 0},B)if A.iconLabel then z
:_reveal(A.iconLabel,{ImageTransparency=0},B)end if A.descriptor then z:_reveal(A.descriptor.titleLabel,{
TextTransparency=0.7},B)end end function i._hideCommon(z,A,B)z:_reveal(A.stroke,{Transparency=1},B)z:_reveal(A.title,{
TextTransparency=1},B)z:_reveal(A.main,{BackgroundTransparency=1},B)if A.iconLabel then z:_reveal(A.iconLabel,{
ImageTransparency=1},B)end if A.descriptor then z:_reveal(A.descriptor.titleLabel,{TextTransparency=1},B)end end
function i._collapsedRect(z)local A=k local B=UDim2.new(l.X.Scale,l.X.Offset,l.Y.Scale,l.Y.Offset+A.Y.Offset/2)return B,
A end function i._interactive(z)return not z.animating and not z.hidden end function i.Connect(z,A,B)local C=A:Connect(B
)table.insert(z.connections,C)return C end function i.ConnectFor(z,A,B,C)local D=z:Connect(B,C)A.connections=A.
connections or{}table.insert(A.connections,D)return D end function i.Disconnect(z,A)if not A then return end local B=
table.find(z.connections,A)if B then table.remove(z.connections,B)end A:Disconnect()end function i.DestroySubtree(z,A)if
not A then return end local B={[A]=true}for C,D in A:GetDescendants()do B[D]=true end for C=#z.instances,1,-1 do local D
=z.instances[C]if B[D]then table.remove(z.instances,C)z.themeProperties[D]=nil z.localeProperties[D]=nil end end A:
Destroy()end function i.Unload(z)z.unloaded=true if z._liveTween then z._liveTween:Cancel()z._liveTween=nil end for A=#z
.connections,1,-1 do z.connections[A]:Disconnect()end for A=#z.instances,1,-1 do z.instances[A]:Destroy()end end return
i end)()end,[25]=function()local aa,ab,ac=a(25)local ad return(function(...)return{WindowColor=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.fromRGB(22,16,32)),ColorSequenceKeypoint.new(0.9999,Color3.fromRGB(30,22,46)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(38,28,56))},ShadowColor=Color3.fromRGB(12,6,22),ElementStroke=Color3.fromRGB(
54,42,74),ElementGradient=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(32,24,48)),ColorSequenceKeypoint.
new(0.9999,Color3.fromRGB(36,28,54)),ColorSequenceKeypoint.new(1,Color3.fromRGB(36,28,54))},ElementStrokeGradient=
ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(72,58,104)),ColorSequenceKeypoint.new(0.9999,Color3.
fromRGB(88,72,124)),ColorSequenceKeypoint.new(1,Color3.fromRGB(72,58,104))},ElementStrokeHover=Color3.fromRGB(84,68,118)
,TabBackground=ColorSequence.new(Color3.fromRGB(54,42,80),Color3.fromRGB(34,26,52)),TabStroke=ColorSequence.new(Color3.
fromRGB(88,70,128),Color3.fromRGB(54,42,80)),SliderBackground=Color3.fromRGB(46,36,68),SliderBackgroundHover=Color3.
fromRGB(60,48,90),SliderProgress=ColorSequence.new(Color3.fromRGB(170,112,248),Color3.fromRGB(138,80,224)),AccentColor=
Color3.fromRGB(168,110,246),AccentStroke=Color3.fromRGB(200,154,255),ToggleKnobOff=Color3.fromRGB(224,214,236),
StatBackground=Color3.fromRGB(24,18,38),DropdownHighlight=Color3.fromRGB(168,110,246),NeutralButton=Color3.fromRGB(46,36
,68),NeutralButtonHover=Color3.fromRGB(60,48,90),NeutralButtonStroke=Color3.fromRGB(140,116,190)}end)()end,[26]=function
()local aa,ab,ac=a(26)local ad return(function(...)return{WindowColor=ColorSequence.new{ColorSequenceKeypoint.new(0,
Color3.fromRGB(12,16,34)),ColorSequenceKeypoint.new(0.9999,Color3.fromRGB(20,26,50)),ColorSequenceKeypoint.new(1,Color3.
fromRGB(28,36,66))},ShadowColor=Color3.fromRGB(6,8,20),ElementStroke=Color3.fromRGB(44,52,82),ElementGradient=
ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(26,32,58)),ColorSequenceKeypoint.new(0.9999,Color3.fromRGB(
30,38,66)),ColorSequenceKeypoint.new(1,Color3.fromRGB(30,38,66))},ElementStrokeGradient=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.fromRGB(56,66,104)),ColorSequenceKeypoint.new(0.9999,Color3.fromRGB(70,82,124)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(56,66,104))},ElementStrokeHover=Color3.fromRGB(64,76,116),TabBackground=
ColorSequence.new(Color3.fromRGB(48,58,92),Color3.fromRGB(30,38,64)),TabStroke=ColorSequence.new(Color3.fromRGB(78,92,
140),Color3.fromRGB(48,58,92)),SliderBackground=Color3.fromRGB(40,48,78),SliderBackgroundHover=Color3.fromRGB(54,64,100)
,SliderProgress=ColorSequence.new(Color3.fromRGB(64,132,248),Color3.fromRGB(42,104,224)),AccentColor=Color3.fromRGB(48,
120,240),AccentStroke=Color3.fromRGB(96,164,255),ToggleKnobOff=Color3.fromRGB(196,206,232),StatBackground=Color3.
fromRGB(20,26,48),DropdownHighlight=Color3.fromRGB(48,120,240),NeutralButton=Color3.fromRGB(40,48,78),NeutralButtonHover
=Color3.fromRGB(54,64,100),NeutralButtonStroke=Color3.fromRGB(120,138,195)}end)()end,[27]=function()local aa,ab,ac=a(27)
local ad return(function(...)local ae=ac(ab.Parent.Parent.utility.variables)return{CornerRoundness=UDim.new(0,20),
WindowColor=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(10,10,10)),ColorSequenceKeypoint.new(0.9999,
Color3.fromRGB(25,25,25)),ColorSequenceKeypoint.new(1,Color3.fromRGB(35,35,35))},ShadowColor=Color3.fromRGB(20,20,20),
ElementStroke=Color3.fromRGB(35,35,35),ElementGradient=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(30,
30,30)),ColorSequenceKeypoint.new(0.9999,Color3.fromRGB(35,35,35)),ColorSequenceKeypoint.new(1,Color3.fromRGB(35,35,35))
},ElementStrokeGradient=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(48,48,48)),ColorSequenceKeypoint.
new(0.9999,Color3.fromRGB(58,58,58)),ColorSequenceKeypoint.new(1,Color3.fromRGB(48,48,48))},DividerColor=Color3.fromRGB(
255,255,255),TabColor=Color3.fromRGB(255,255,255),TabBackground=ColorSequence.new(Color3.fromRGB(50,50,50),Color3.
fromRGB(35,35,35)),TabStroke=ColorSequence.new(Color3.fromRGB(95,95,95),Color3.fromRGB(50,50,50)),SliderBackground=
Color3.fromRGB(47,47,47),SliderBackgroundHover=Color3.fromRGB(60,60,60),SliderProgress=ColorSequence.new(Color3.fromRGB(
0,170,127),Color3.fromRGB(0,134,98)),SliderStroke=Color3.fromRGB(255,255,255),ActionColor=Color3.fromRGB(255,255,255),
TitleFont=ae.brandFont(Enum.FontWeight.SemiBold),Font=ae.brandFont(Enum.FontWeight.Medium),ContentColor=Color3.fromRGB(
255,255,255),LiveAnimation=false,DarkToggleOverlay=true,ElementTransparency=0,ElementStrokeTransparency=0,
ElementStrokeHoverTransparency=0,ElementStrokeHover=Color3.fromRGB(50,50,50),ElementCornerRadius=UDim.new(0,12),
ElementTextHoverColor=Color3.fromRGB(255,255,255),TitlingColor=Color3.fromRGB(255,255,255),DropdownHighlight=Color3.
fromRGB(255,255,255),AccentColor=Color3.fromRGB(23,153,110),AccentStroke=Color3.fromRGB(32,201,144),AccentGlow=0.4,
StatBackground=Color3.fromRGB(25,25,25),SliderHandle=Color3.fromRGB(255,255,255),PillCornerRadius=UDim.new(1,0),
ToggleTrack=Color3.fromRGB(0,0,0),ToggleTrackTransparency=0.9,ToggleKnobOff=Color3.fromRGB(255,255,255),
ToggleKnobOffTransparency=0.8,FieldBackground=Color3.fromRGB(255,255,255),FieldTransparency=0.9,FieldGlow=Color3.
fromRGB(255,255,255),PlaceholderColor=Color3.fromRGB(178,178,178),SurfaceStroke=Color3.fromRGB(255,255,255),
NeutralButton=Color3.fromRGB(38,38,38),NeutralButtonHover=Color3.fromRGB(54,54,54),NeutralButtonStroke=Color3.fromRGB(
255,255,255),ErrorColor=Color3.fromRGB(185,50,50),ErrorStrokeColor=Color3.fromRGB(240,75,75)}end)()end,[28]=function()
local aa,ab,ac=a(28)local ad return(function(...)return{WindowColor=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3
.fromRGB(22,18,16)),ColorSequenceKeypoint.new(0.9999,Color3.fromRGB(32,27,23)),ColorSequenceKeypoint.new(1,Color3.
fromRGB(40,33,28))},ShadowColor=Color3.fromRGB(16,12,8),ElementStroke=Color3.fromRGB(54,46,40),ElementGradient=
ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(32,27,23)),ColorSequenceKeypoint.new(0.9999,Color3.fromRGB(
38,32,27)),ColorSequenceKeypoint.new(1,Color3.fromRGB(38,32,27))},ElementStrokeGradient=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.fromRGB(72,62,52)),ColorSequenceKeypoint.new(0.9999,Color3.fromRGB(88,76,64)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(72,62,52))},ElementStrokeHover=Color3.fromRGB(84,72,60),TabBackground=
ColorSequence.new(Color3.fromRGB(56,47,40),Color3.fromRGB(36,30,26)),TabStroke=ColorSequence.new(Color3.fromRGB(92,78,66
),Color3.fromRGB(56,47,40)),SliderBackground=Color3.fromRGB(48,40,34),SliderBackgroundHover=Color3.fromRGB(62,52,44),
SliderProgress=ColorSequence.new(Color3.fromRGB(244,152,44),Color3.fromRGB(220,110,24)),AccentColor=Color3.fromRGB(240,
142,40),AccentStroke=Color3.fromRGB(255,182,92),ToggleKnobOff=Color3.fromRGB(232,224,214),StatBackground=Color3.fromRGB(
26,21,18),DropdownHighlight=Color3.fromRGB(240,142,40),NeutralButton=Color3.fromRGB(48,40,34),NeutralButtonHover=Color3.
fromRGB(64,54,46),NeutralButtonStroke=Color3.fromRGB(150,128,104)}end)()end,[29]=function()local aa,ab,ac=a(29)local ad
return(function(...)local ae=ac(ab.Parent.Parent.utility.variables)return{WindowColor=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.fromRGB(246,249,251)),ColorSequenceKeypoint.new(1,Color3.fromRGB(236,241,245))},
ShadowColor=Color3.fromRGB(116,124,132),LiveAnimation=false,ElementTransparency=0,ElementStroke=Color3.fromRGB(218,224,
228),ElementGradient=ColorSequence.new(Color3.fromRGB(255,255,255)),ElementStrokeGradient=ColorSequence.new(Color3.
fromRGB(224,230,234),Color3.fromRGB(232,238,242)),ElementStrokeTransparency=0.1,ElementStrokeHoverTransparency=0,
ElementStrokeHover=Color3.fromRGB(0,176,208),DarkToggleOverlay=false,DividerColor=Color3.fromRGB(204,210,214),TabColor=
Color3.fromRGB(38,42,46),TabBackground=ColorSequence.new(Color3.fromRGB(0,176,208),Color3.fromRGB(0,150,184)),TabStroke=
ColorSequence.new(Color3.fromRGB(80,206,230),Color3.fromRGB(0,160,196)),SliderBackground=Color3.fromRGB(224,230,234),
SliderBackgroundHover=Color3.fromRGB(212,220,224),SliderProgress=ColorSequence.new(Color3.fromRGB(0,182,214),Color3.
fromRGB(0,146,182)),SliderStroke=Color3.fromRGB(200,206,210),AccentColor=Color3.fromRGB(0,176,208),AccentStroke=Color3.
fromRGB(96,210,232),AccentGlow=0.85,StatBackground=Color3.fromRGB(255,255,255),SliderHandle=Color3.fromRGB(60,66,72),
ToggleTrack=Color3.fromRGB(198,204,210),ToggleTrackTransparency=0,ToggleKnobOffTransparency=0.05,FieldBackground=Color3.
fromRGB(224,230,234),FieldTransparency=0,FieldGlow=Color3.fromRGB(148,154,160),PlaceholderColor=Color3.fromRGB(138,144,
150),SurfaceStroke=Color3.fromRGB(204,210,214),NeutralButton=Color3.fromRGB(224,230,234),NeutralButtonHover=Color3.
fromRGB(212,220,224),NeutralButtonStroke=Color3.fromRGB(242,246,248),ActionColor=Color3.fromRGB(68,74,80),TitlingColor=
Color3.fromRGB(26,30,34),TitleFont=ae.brandFont(Enum.FontWeight.SemiBold),Font=ae.brandFont(Enum.FontWeight.Medium),
ContentColor=Color3.fromRGB(42,46,52),ElementTextHoverColor=Color3.fromRGB(18,22,26),DropdownHighlight=Color3.fromRGB(0,
176,208),ErrorColor=Color3.fromRGB(200,60,55),ErrorStrokeColor=Color3.fromRGB(240,80,70)}end)()end,[30]=function()local
aa,ab,ac=a(30)local ad return(function(...)return{WindowColor=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.
fromRGB(26,18,22)),ColorSequenceKeypoint.new(0.9999,Color3.fromRGB(36,26,31)),ColorSequenceKeypoint.new(1,Color3.
fromRGB(44,32,38))},ShadowColor=Color3.fromRGB(18,10,14),ElementStroke=Color3.fromRGB(58,44,50),ElementGradient=
ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(34,25,29)),ColorSequenceKeypoint.new(0.9999,Color3.fromRGB(
40,30,34)),ColorSequenceKeypoint.new(1,Color3.fromRGB(40,30,34))},ElementStrokeGradient=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.fromRGB(76,58,66)),ColorSequenceKeypoint.new(0.9999,Color3.fromRGB(92,70,80)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(76,58,66))},ElementStrokeHover=Color3.fromRGB(88,66,74),TabBackground=
ColorSequence.new(Color3.fromRGB(62,46,53),Color3.fromRGB(38,29,33)),TabStroke=ColorSequence.new(Color3.fromRGB(102,78,
88),Color3.fromRGB(62,46,53)),SliderBackground=Color3.fromRGB(50,38,44),SliderBackgroundHover=Color3.fromRGB(64,50,56),
SliderProgress=ColorSequence.new(Color3.fromRGB(244,88,140),Color3.fromRGB(220,60,116)),AccentColor=Color3.fromRGB(240,
82,138),AccentStroke=Color3.fromRGB(255,134,178),ToggleKnobOff=Color3.fromRGB(236,220,226),StatBackground=Color3.
fromRGB(28,20,24),DropdownHighlight=Color3.fromRGB(240,82,138),NeutralButton=Color3.fromRGB(50,38,44),NeutralButtonHover
=Color3.fromRGB(64,50,56),NeutralButtonStroke=Color3.fromRGB(170,122,140)}end)()end,[31]=function()local aa,ab,ac=a(31)
local ad return(function(...)export type Theme=string|{[string]:any}export type Translator=(source:string,localeId:
string)->string?export type Translations={[string]:{[string]:string}}export type WindowConfiguration={autoSave:boolean?,
autoLoad:boolean?,fileName:string?,customFolder:string?}export type WindowProps={name:string?,subtitle:string?,theme:
Theme?,icon:(string|number)?,showName:string?,showIcon:(string|number)?,configuration:WindowConfiguration?,fallbackFont:
(Font|Enum.Font)?,locale:string?,translations:Translations?,translator:Translator?}export type TabProps={name:string?,
icon:(string|number)?}export type TagProps={text:string?,title:string?,icon:(string|number)?,color:Color3?,order:number?
}export type SectionProps={name:string?,icon:(string|number)?}export type GroupProps={direction:string?}export type
ButtonProps={name:string?,description:string?,icon:(string|number)?,callback:(()->())?}export type ToggleProps={name:
string?,description:string?,icon:(string|number)?,flag:string?,value:boolean?,forgetState:boolean?,callback:((value:
boolean)->())?}export type SliderProps={name:string?,description:string?,icon:(string|number)?,flag:string?,range:{
number}?,increment:number?,value:number?,suffix:string?,minimal:boolean?,forgetState:boolean?,callback:((value:number)->
())?}export type DropdownProps={name:string?,description:string?,icon:(string|number)?,flag:string?,options:{string}?,
value:(string|{string})?,multiSelect:boolean?,placeholder:string?,forgetState:boolean?,callback:((value:any)->())?}
export type InputProps={name:string?,description:string?,icon:(string|number)?,flag:string?,value:string?,placeholder:
string?,numeric:boolean?,clearOnFocus:boolean?,forgetState:boolean?,callback:((value:string)->())?}export type
KeybindProps={name:string?,description:string?,icon:(string|number)?,flag:string?,value:(EnumItem|string)?,forgetState:
boolean?,isMenuToggle:boolean?,hold:boolean?,holdThreshold:number?,callback:((value:EnumItem|boolean)->())?,onChanged:((
key:EnumItem)->())?}export type ColorPickerProps={name:string?,description:string?,icon:(string|number)?,flag:string?,
color:Color3?,alpha:number?,forgetState:boolean?,callback:((value:Color3,alpha:number)->())?}export type StatProps={name
:string?,description:string?,icon:(string|number)?,prefix:string?,suffix:string?,value:number?,display:string?,compact:
boolean?,changeMode:string?,changeBaseline:string?,numberEasing:boolean?}export type NotifyProps={title:string?,content:
string?,icon:(string|number)?,duration:number?}export type ToastProps={title:string?,subtitle:string?,subtitleAbove:
boolean?,icon:(string|number)?,avatar:number?,minWidth:number?,duration:number?}export type PopupBox={title:string?,
description:string?,icon:(string|number)?}export type PopupOption={text:string?,style:string?,callback:(()->())?}export
type PopupProps={title:string?,subtitle:string?,icon:(string|number)?,content:string?,boxes:{PopupBox}?,options:{
PopupOption}?,dismissable:boolean?}export type Moveable={MoveTo:(self:any,index:number)->(),MoveToTop:(self:any)->(),
MoveToBottom:(self:any)->(),MoveUp:(self:any)->(),MoveDown:(self:any)->()}export type Button=Moveable&{}export type
Toggle=Moveable&{value:boolean,Set:(self:Toggle,value:boolean,skipCallback:boolean?)->()}export type Slider=Moveable&{
value:number,Set:(self:Slider,value:number,skipCallback:boolean?)->()}export type Dropdown=Moveable&{value:string|{
string},Set:(self:Dropdown,value:string|{string},skipCallback:boolean?)->()}export type Input=Moveable&{value:string,Set
:(self:Input,value:string,skipCallback:boolean?)->()}export type Keybind=Moveable&{value:EnumItem,Set:(self:Keybind,
value:EnumItem|string,skipChanged:boolean?)->()}export type ColorPicker=Moveable&{value:Color3,alpha:number,Set:(self:
ColorPicker,value:Color3|string,skipCallback:boolean?)->(),SetAlpha:(self:ColorPicker,alpha:number,skipCallback:boolean?
)->()}export type Stat=Moveable&{value:number,Set:(self:Stat,value:number)->(),ResetBaseline:(self:Stat)->()}export type
Section=Moveable&{}export type Popup={Close:(self:Popup)->()}export type Group=Moveable&{CreateButton:(self:Group,props:
ButtonProps)->Button,CreateToggle:(self:Group,props:ToggleProps)->Toggle,CreateSwitch:(self:Group,props:ToggleProps)->
Toggle,CreateStat:(self:Group,props:StatProps)->Stat,CreateSlider:(self:Group,props:SliderProps)->Slider,CreateDropdown:
(self:Group,props:DropdownProps)->Dropdown,CreateSection:(self:Group,props:SectionProps)->Section,CreateGroup:(self:
Group,props:GroupProps?)->Group}export type Tab={CreateButton:(self:Tab,props:ButtonProps)->Button,CreateToggle:(self:
Tab,props:ToggleProps)->Toggle,CreateSwitch:(self:Tab,props:ToggleProps)->Toggle,CreateSlider:(self:Tab,props:
SliderProps)->Slider,CreateDropdown:(self:Tab,props:DropdownProps)->Dropdown,CreateInput:(self:Tab,props:InputProps)->
Input,CreateKeybind:(self:Tab,props:KeybindProps)->Keybind,CreateColorPicker:(self:Tab,props:ColorPickerProps)->
ColorPicker,CreateStat:(self:Tab,props:StatProps)->Stat,CreateSection:(self:Tab,props:SectionProps)->Section,CreateGroup
:(self:Tab,props:GroupProps?)->Group}export type Window={CreateTab:(self:Window,props:TabProps)->Tab,CreateTag:(self:
Window,props:TagProps)->any,Notify:(self:Window,props:NotifyProps)->(),Toast:(self:Window,props:ToastProps)->(),Popup:(
self:Window,props:PopupProps)->Popup,Show:(self:Window)->(),Hide:(self:Window)->(),ToggleHide:(self:Window)->(),
ToggleMinimise:(self:Window)->(),Navigate:(self:Window,tab:string|Tab)->(),ChangeTheme:(self:Window,theme:Theme)->(),
SetLocale:(self:Window,localeId:string)->(),SetTranslator:(self:Window,translator:Translator?)->(),RegisterTranslations:
(self:Window,translations:Translations)->(),Save:(self:Window,name:string?)->boolean,Load:(self:Window,name:string?)->
boolean,ListConfigs:(self:Window)->{string},DeleteConfig:(self:Window,name:string)->boolean,Unload:(self:Window)->()}
export type Rayfield={CreateWindow:(self:Rayfield,props:WindowProps)->Window}return{}end)()end,[33]=function()local aa,
ab,ac=a(33)local ad return(function(...)local ae,af=ac(ab.Parent.variables),{}af.enabled=false local ag,ah=pcall(
function()Instance.new'HapticEffect':Destroy()return{click=Enum.HapticEffectType.UIHover,notify=Enum.HapticEffectType.
UIClick}end)if not ag then ah={}end local ai={}local function b(c)local d=ai[c]if d and d.Parent then return d end local
e,f=pcall(Instance.new,'HapticEffect')if not e then return nil end f.Type=c f.Parent=ae.workspace ai[c]=f return f end
local function c(d)if not d or not af.enabled then return end local e=b(d)if e then pcall(e.Play,e)end end function af.
click()c(ah.click)end function af.notify()c(ah.notify)end function af.setEnabled(d)af.enabled=d and true or false if not
af.enabled then for e,f in ai do pcall(f.Destroy,f)ai[e]=nil end end end return af end)()end,[34]=function()local aa,ab,
ac=a(34)local ad return(function(...)local ae,af=ac(ab.Parent.network),ac(ab.Parent.log)export type AssetDownloadUrl=
string local ag={Enum={AssetDownloadUrl={RobloxDownloadUrl='https://assetdelivery.roblox.com/v1/asset/?id=%d'::
AssetDownloadUrl,RoProxyDownloadUrl='https://assetdelivery.roproxy.com/v1/asset?id=%d'::AssetDownloadUrl}}}ag.__index=ag
ag.__type='assetResolver'type assetResolver={contentCache:{[number]:string}?,contentDownloadUrl:AssetDownloadUrl?,new:(
useCache:boolean?,assetContentDownloadUrl:AssetDownloadUrl?)->assetResolver,resolve:(self:assetResolver,value:any)->
string|number|nil,getAssetContentFromUrl:(self:assetResolver,url:string,cacheKey:number|string?,forced:boolean?)->string
|nil,getAssetContentFromId:(self:assetResolver,id:number|string,forced:boolean?)->string|nil}function ag.new(ah:boolean?
,ai:AssetDownloadUrl?):assetResolver return setmetatable({contentCache=ah and{}or nil,contentDownloadUrl=ai or ag.Enum.
AssetDownloadUrl.RobloxDownloadUrl},ag)end function ag.resolve(ah,ai)if type(ai)=='number'then return ai end if type(ai)
~='string'then return nil end if string.sub(ai,1,11)=='rbxasset://'or string.sub(ai,1,11)=='rbxthumb://'then return ai
end local b=tonumber(string.match(ai,'^rbxassetid://(%d+)$'))if b then return b end return nil end local function ah(ai)
if type(ai)~='table'or type(ai.Body)~='string'or#ai.Body==0 then return false end if type(ai.StatusCode)=='number'then
return ai.StatusCode>=200 and ai.StatusCode<300 end if type(ai.Success)=='boolean'then return ai.Success end return true
end function ag.getAssetContentFromUrl(ai,b:string,c:number|string?,d:boolean?):string?if c~=nil and ai.contentCache and
not d then local e=ai.contentCache[c::any]if e then return e end end local e=ae.getRequestFn()if not e then af.warn
'No request function available to download asset content.'return nil end local f,g=pcall(e,{Url=b,Method='GET'})local h
if f and ah(g)then h=g.Body if c~=nil and ai.contentCache then ai.contentCache[c::any]=h end elseif not d then af.warn(
'Failed to download asset content for url: '..tostring(b))end return h end function ag.getAssetContentFromId(ai,b,c):
string?b=ai:resolve(b)if not b or type(b)~='number'then af.warn('Invalid asset id: '..tostring(b))return nil end local d
=string.format(ai.contentDownloadUrl,b)return ai:getAssetContentFromUrl(d,b,c)end return ag end)()end,[35]=function()
local aa,ab,ac=a(35)local ad return(function(...)local ae={}function ae.contrastColor(af)local ag=0.299*af.R+0.587*af.G+
0.114*af.B return if ag>0.5 then Color3.fromRGB(0,0,0)else Color3.fromRGB(255,255,255)end function ae.toColorSequence(af
)return if typeof(af)=='ColorSequence'then af else ColorSequence.new(af)end function ae.contrastText(af)local ag=0.299*
af.R+0.587*af.G+0.114*af.B return if ag>0.6 then Color3.fromRGB(20,20,20)else Color3.fromRGB(255,255,255)end return ae
end)()end,[36]=function()local aa,ab,ac=a(36)local ad return(function(...)local ae={}ae.fontAsset=
'rbxassetid://12187365364'ae.pillResizeInfo=TweenInfo.new(0.4,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out)ae.
icons={close=83277910885129,minimise=108115485663409,maximise=88738500661569,settings=129180860773723,search=
100604009889706,chevron=88479147175134,check=125626312718314,dot=91452555903853,colorpicker=91452555903853,banner=
111263549366178,config=125823673784681,rayfield=80387863064905}ae.accent={on=Color3.fromRGB(23,153,110),onStroke=Color3.
fromRGB(32,201,144)}ae.statAccents={positive={fill=ColorSequence.new(Color3.fromRGB(0,170,127),Color3.fromRGB(0,134,98))
,stroke=ColorSequence.new(Color3.fromRGB(0,213,156),Color3.fromRGB(0,189,135))},negative={fill=ColorSequence.new(Color3.
fromRGB(172,47,47),Color3.fromRGB(135,37,37)),stroke=ColorSequence.new(Color3.fromRGB(255,75,75),Color3.fromRGB(244,67,
67))},neutral={fill=ColorSequence.new(Color3.fromRGB(0,170,127),Color3.fromRGB(0,134,98)),stroke=ColorSequence.new(
Color3.fromRGB(0,213,156),Color3.fromRGB(0,189,135))}}ae.zIndex={bottomFade=100,notification=1500,drag=1000,toast=2000,
toastContent=2001,restoreContent=100001,restoreInteract=100002}ae.displayOrder={window=99999,banner=100000,popup=100001}
return ae end)()end,[37]=function()local aa,ab,ac=a(37)local ad return(function(...)local ae={}function ae.itemFromValue
(af,ag)local ah,ai=pcall(function()return af:FromValue(ag)end)if ah and ai then return ai end local b,c=pcall(function()
return af:GetEnumItems()end)if not b then return nil end for d,e in c do if e.Value==ag then return e end end return nil
end return ae end)()end,[38]=function()local aa,ab,ac=a(38)local ad return(function(...)local ae,af=ac(ab.Parent.
services),{}local ag=ae.getService'RunService':IsStudio()local ah=not ag and typeof(writefile)=='function'if ah then
function af.writefile(ai,b)writefile(ai,b)end function af.readfile(ai)return readfile(ai)end function af.appendfile(ai,b
)appendfile(ai,b)end function af.isfile(ai)return isfile(ai)end function af.delfile(ai)delfile(ai)end function af.
listfiles(ai)return listfiles(ai)end function af.makefolder(ai)makefolder(ai)end function af.isfolder(ai)return
isfolder(ai)end function af.delfolder(ai)delfolder(ai)end elseif ag then local ai=Instance.new'Folder'ai.Name=
'Filesystem'ai.Parent=ae.getService'ReplicatedStorage'local function b(c)local d={}for e in string.gmatch(c,'[^/]+')do
table.insert(d,e)end return d end local function c(d,e)local f=ai for g=1,#d-1 do local h=f:FindFirstChild(d[g])if not h
then if not e then return nil end h=Instance.new'Folder'h.Name=d[g]h.Parent=f end f=h end return f end local function d(
e)return e and e:IsA'StringValue'end function af.writefile(e,f)local g=b(e)assert(#g>0,'Invalid path')local h,i=c(g,true
),g[#g]local j=h:FindFirstChild(i)if j and d(j)then j.Value=f else if j then j:Destroy()end local k=Instance.new
'StringValue'k.Name=i k.Value=f k.Parent=h end end function af.readfile(e)local f=b(e)assert(#f>0,'Invalid path')local g
=c(f,false)assert(g,'File not found: '..e)local h=g:FindFirstChild(f[#f])assert(d(h),'File not found: '..e)return h.
Value end function af.appendfile(e,f)local g=b(e)assert(#g>0,'Invalid path')local h=c(g,false)assert(h,
'File not found: '..e)local i=h:FindFirstChild(g[#g])assert(d(i),'File not found: '..e)i.Value=i.Value..f end function
af.isfile(e)local f=b(e)if#f==0 then return false end local g=c(f,false)if not g then return false end return d(g:
FindFirstChild(f[#f]))end function af.listfiles(e)local f,g=b(e),ai for h,i in f do local j=g:FindFirstChild(i)if not j
or not j:IsA'Folder'then error('Folder not found: '..e)end g=j end local h={}for i,j in g:GetChildren()do table.insert(h
,e..'/'..j.Name)end return h end function af.delfile(e)local f=b(e)assert(#f>0,'Invalid path')local g=c(f,false)assert(g
,'File not found: '..e)local h=g:FindFirstChild(f[#f])assert(d(h),'File not found: '..e)h:Destroy()end function af.
makefolder(e)local f=b(e)if#f==0 then return end local g=ai for h,i in f do local j=g:FindFirstChild(i)if not j then j=
Instance.new'Folder'j.Name=i j.Parent=g end g=j end end function af.isfolder(e)local f=b(e)if#f==0 then return false end
local g=ai for h,i in f do local j=g:FindFirstChild(i)if not j or not j:IsA'Folder'then return false end g=j end return
true end function af.delfolder(e)local f=b(e)assert(#f>0,'Invalid path')local g=c(f,false)assert(g,'Folder not found: '
..e)local h=g:FindFirstChild(f[#f])assert(h and h:IsA'Folder','Folder not found: '..e)h:Destroy()end end function af.
ensureFolder(ai)if not af.isfolder(ai)then af.makefolder(ai)end end function af.ensureDir(ai)local b=''for c in string.
gmatch(ai,'[^/]+')do b=if b==''then c else b..'/'..c if not af.isfolder(b)then af.makefolder(b)end end end return af end
)()end,[39]=function()local aa,ab,ac=a(39)local ad return(function(...)local ae,af,ag,ah=ac(ab.Parent.filesystem),ac(ab.
Parent.path),'Rayfield',{}ah.__index=ah function ah.new(ai)local b=setmetatable({},ah)b.root=ai or ag b.assets=b.root..
'/Assets'pcall(ae.ensureFolder,b.root)pcall(ae.ensureFolder,b.assets)return b end function ah.getPath(ai,b)return af.
join(ai.root,b)end function ah.getAssetsFolder(ai,b)if b then local c=af.join(ai.assets,b)pcall(ae.ensureFolder,c)return
c end return ai.assets end function ah.getRootFolder(ai)return ai.root end return ah end)()end,[40]=function()local aa,
ab,ac=a(40)local ad return(function(...)local ae={}function ae.deriveFlagFromName(af)return(af:gsub('(%S+)',function(ag)
return ag:sub(1,1):upper()..ag:sub(2)end):gsub('[^%w]',''))end return ae end)()end,[41]=function()local aa,ab,ac=a(41)
local ad return(function(...)local ae=ac(ab.Parent.services)local af,ag,ah,ai,b,c=ae.getService'HttpService',ae.
getService'RunService',ac(ab.Parent.filesystem),ac(ab.Parent.assetResolver),ac(ab.Parent.log),ac(ab.Parent.path)
local function d(e)local f,g=pcall(function()return af:JSONEncode(e)end)if f then return g else b.warn(
'Failed to encode JSON:',g)return nil end end local function e(f)if type(f)~='table'or type(f.name)~='string'or type(f.
faces)~='table'then return nil end f.name=c.sanitizeFile(f.name)if#f.name==0 or#f.faces==0 then return nil end for g,h
in f.faces do if type(h)~='table'or type(h.name)~='string'or type(h.assetId)~='string'then return nil end h.name=c.
sanitizeFile(h.name)if#h.name==0 then return nil end end return f end local function f(g)local h,i=pcall(function()
return af:JSONDecode(g)end)if h then return i else b.warn('Failed to decode JSON:',i)return nil end end local g={}g.
__type='fontManager'type FontFace={name:string,family:string,weight:number,style:string,assetId:string}type FontManifest
={name:string,faces:{FontFace}}type CachedFont={customId:string,manifest:FontManifest,loadedFromDisk:boolean,variants:{[
string]:Font}}export type FontResolverOptions={fallbackFont:Font?,saveToDisk:boolean?,skipCache:boolean?}export type
fontManager={_debug:boolean,rootFolder:string,assetResolver:assetResolver,defaultOptions:FontResolverOptions,fontCache:{
[number]:CachedFont}?,new:(rootFolder:string,useDebug:boolean?,useCache:boolean?,assetContentDownloadUrl:
assetContentDownloadUrl?,defaultOptions:FontResolverOptions?)->fontManager,resolve:(self:fontManager,id:number|string)->
Font?,loadFont:(id:(number|string)?,fontWeight:Enum.FontWeight?,fontStyle:Enum.FontStyle?,saveToDisk:boolean?,skipCache:
boolean?)->Font?,getFontFromId:(self:fontManager,id:number|string)->Font?}local h=getfenv()local function i(j:Enum.
FontWeight,k:Enum.FontStyle):string return tostring(j)..'|'..tostring(k)end local function j(k:number|string):number?if
type(k)=='number'then return k end if type(k)=='string'then return tonumber(k)end return nil end function g.__index(k,l)
local m=g[l]if m~=nil then return m end local n=j(l)if not n then return nil end if k.fontCache then local o=k.fontCache
[n]if o then local p=i(Enum.FontWeight.Regular,Enum.FontStyle.Normal)local q=o.variants and o.variants[p]if q then
return q end for r,s in pairs(o.variants or{})do return s end end end return nil end function g.new(k:string,l:boolean?,
m:boolean?,n:assetContentDownloadUrl?,o:FontResolverOptions?):fontManager local p=setmetatable({},g)p.rootFolder=k
pcall(ah.ensureFolder,k)p.fontCache=m and{}or nil p.assetResolver=ai.new(m,n)p.defaultOptions=o or{saveToDisk=true,
skipCache=not m or false,fallbackFont=Font.fromEnum(Enum.Font.SourceSans)}p._debug=l or ag:IsStudio()or false return p
end function g.loadFont(k,l:(number|string)?,m:Enum.FontWeight?,n:Enum.FontStyle?,o:boolean?,p:boolean?):Font?if o==nil
then o=k.defaultOptions.saveToDisk end if p==nil then p=k.defaultOptions.skipCache end m=m or Enum.FontWeight.Regular n=
n or Enum.FontStyle.Normal local q,r=i(m,n),k.assetResolver:resolve(l)local s=j(r)if not s then b.warn(
'Invalid font id: '..tostring(l))return k.defaultOptions.fallbackFont end if k.fontCache and not p then local t=k.
fontCache[s]if t then local u=t.variants and t.variants[q]if u then if k._debug then b.print(
'Loaded font from cache for id: '..tostring(s))end return u end local v,w=pcall(Font.new,t.customId,m,n)if v and w then
t.variants=t.variants or{}t.variants[q]=w if k._debug then b.print('Loaded font variant from cache for id: '..tostring(s
))end return w else if k._debug then b.warn('Failed to load font from cache for id: '..tostring(s))end k.fontCache[s]=
nil return k.defaultOptions.fallbackFont end end end if not o then if k._debug then b.warn
[[Font loading without saving to disk can be detected by Anti-cheats.]]end return k.defaultOptions.fallbackFont end
local t,u:string?=(k.rootFolder..'/'..s..'.json')if ag:IsStudio()and k._debug then b.warn
[[Font manifest loading is not supported in Studio. Using default font manifest for testing.]]u=
[[{"name":"Inter","faces":[{"name":"Thin","weight":100,"style":"normal","assetId":"rbxassetid://12187277209"},{"name":"Extra Light","weight":200,"style":"normal","assetId":"rbxassetid://12187293441"},{"name":"Light","weight":300,"style":"normal","assetId":"rbxassetid://12187268450"},{"name":"Regular","weight":400,"style":"normal","assetId":"rbxassetid://12187266066"},{"name":"Medium","weight":500,"style":"normal","assetId":"rbxassetid://12187336822"},{"name":"Semi Bold","weight":600,"style":"normal","assetId":"rbxassetid://12187254443"},{"name":"Bold","weight":700,"style":"normal","assetId":"rbxassetid://12187275575"},{"name":"Extra Bold","weight":800,"style":"normal","assetId":"rbxassetid://12187267750"},{"name":"Black","weight":900,"style":"normal","assetId":"rbxassetid://12187359223"}]}]]
elseif ah.isfile(t)then local v,w=pcall(ah.readfile,t)u=v and w or nil else u=k.assetResolver:getAssetContentFromId(s,
false)if u then pcall(ah.writefile,t,u)end end local v:FontManifest?if u then local w,x=pcall(f,u)if w and x then v=e(x)
else if k._debug then b.warn('Failed to parse font manifest for font id: '..tostring(s)..'. Error: '..tostring(x))end
end else return k.defaultOptions.fallbackFont end if not v then if k._debug then b.warn(
'Font manifest is nil for font id: '..tostring(s))end return k.defaultOptions.fallbackFont end local w,x=k.rootFolder..
'/'..v.name,true if not pcall(ah.ensureFolder,w)then return k.defaultOptions.fallbackFont end for y,z in ipairs(v and v.
faces or{})do local A=w..'/'..z.name:gsub(' ','-')..'.ttf'if not ah.isfile(A)then local B=k.assetResolver:resolve(z.
assetId)local C=k.assetResolver:getAssetContentFromId(B,false)if C then pcall(ah.writefile,A,C)elseif k._debug then b.
warn('Font face content is nil for font id: '..tostring(s)..', face: '..z.name)end end local B,C=pcall(h.getcustomasset,
A)if B and C then v.faces[y].assetId=C if k._debug then b.print('Loaded font face for id: '..tostring(s)..', face: '..z.
name)end else x=false if k._debug then b.warn('Failed to load font face for id: '..tostring(s)..', face: '..z.name)end
end end if not x then return k.defaultOptions.fallbackFont end local y=d(v)if not y or not pcall(ah.writefile,w..
'/manifest.json',y)then return k.defaultOptions.fallbackFont end local z,A=pcall(h.getcustomasset,w..'/manifest.json')if
not z or not A then if k._debug then b.warn('Failed to load font manifest for id: '..tostring(s))end return k.
defaultOptions.fallbackFont end local B,C=pcall(Font.new,A,m,n)if not B or not C then if k._debug then b.warn(
'Failed to load font for id: '..tostring(s))end return k.defaultOptions.fallbackFont end if k.fontCache then k.fontCache
[s]={customId=A,manifest=v,loadedFromDisk=true,variants={[q]=C}}if k._debug then b.print('Cached font for id: '..
tostring(s))end end return C end function g.resolve(k,l:number|string):Font?local m=j(l)if not m then return nil end if
k.fontCache then local n=k.fontCache[m]if n then if k._debug then b.print('Resolved font for id: '..tostring(m))end for
o,p in pairs(n.variants or{})do return p end end end return nil end function g.getFontFromId(k,l:number|string):Font?
return k:resolve(l)end return g end)()end,[42]=function()local aa,ab,ac=a(42)local ad return(function(...)local ae,af,ag
,ah={},ac(ab.Parent.textMetrics),ac(ab.Parent.colors),ac(ab.Parent.flagNames)ae.textWidth=af.textWidth ae.textHeight=af.
textHeight ae.deriveFlagFromName=ah.deriveFlagFromName ae.contrastColor=ag.contrastColor ae.toColorSequence=ag.
toColorSequence ae.contrastText=ag.contrastText return ae end)()end,[43]=function()local aa,ab,ac=a(43)local ad return(
function(...)local ae,af,ag=ac(ab.Parent.imageCache),ac(ab.Parent.variables),{}ag.rewrites=ae.rewrites ag.onBlock=nil ag
.pending={}local ah={Image=true,HoverImage=true,PressedImage=true}local function ai(b)if type(b)=='number'then return b
elseif type(b)=='string'then return tonumber(string.match(b,'^rbxassetid://(%d+)$'))end return nil end local function b(
c)if ag.onBlock then ag.onBlock(c)end return''end function ag.preload(c)return ae.preload(c)end function ag.avatar(c,d)
if not af.secureMode then return`rbxthumb://type=AvatarHeadShot&id={c}&w=48&h=48`end return ae.avatar(c,d)end function
ag.assign(c,d,e)if not ah[d]then c[d]=e return end c[d]=ag.resolve(e)if af.secureMode then local f=ai(e)if f and not ag.
rewrites[f]then local g=ag.pending[f]if not g then g={}ag.pending[f]=g end table.insert(g,{instance=c,property=d})end
end end ae.onCached=function(c)local d=ag.pending[c]if not d then return end local e=ag.rewrites[c]for f,g in d do if e
and g.instance and g.instance.Parent then g.instance[g.property]=e end end ag.pending[c]=nil end function ag.resolve(c)
if c==nil or c==0 or c==''then return''end if type(c)=='string'then if string.sub(c,1,11)=='rbxasset://'then return c
end if string.sub(c,1,11)=='rbxthumb://'then return if af.secureMode then b(c)else c end end local d if type(c)==
'number'then d=c elseif type(c)=='string'then d=tonumber(string.match(c,'^rbxassetid://(%d+)$'))end if d and ag.rewrites
[d]then return ag.rewrites[d]end if af.secureMode then return b(c)end if type(c)=='number'then return'rbxassetid://'..c
end if type(c)=='string'then return c end return b(c)end return ag end)()end,[44]=function()local aa,ab,ac=a(44)local ad
return(function(...)local ae,af,ag,ah,ai=ac(ab.Parent.filesystem),ac(ab.Parent.path),ac(ab.Parent.variables),ac(ab.
Parent.constants),{}local b,c,d,e,f,g,h=ag.fileSystemManager:getRootFolder(),ag.fileSystemManager:getAssetsFolder(),ag.
assetResolver,[[https://raw.githubusercontent.com/SiriusSoftwareLtd/rayfield-gen2/main/assets/]],48,
[[https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds=%d&size=%dx%d&format=Png&isCircular=false]],{}for i,j
in ah.icons do h[j]=e..j..'.png'end local i=0 for j in h do i+=1 end ai.rewrites={}ai.onCached=nil local j=
'\137PNG\r\n\26\n'local function k(l,m)if type(getfenv().getcustomasset)~='function'then return nil end if not ae.
isfile(l)then pcall(ae.ensureFolder,b)pcall(ae.ensureFolder,c)local n=d:getAssetContentFromUrl(m,l,false)if not n or
string.sub(n,1,8)~=j then return nil end if not pcall(ae.writefile,l,n)then return nil end end local n,o=pcall(getfenv()
.getcustomasset,l)return n and o or nil end local function l(m)return af.join(c,'avatar_'..tostring(m)..'.png')end
local function m(n)local o for p=1,4 do local q=d:getAssetContentFromUrl(string.format(g,n,f,f),'avatar:'..tostring(n),p
>1)if q then local r,s=pcall(function()return ag.httpService:JSONDecode(q)end)local t=r and s and s.data and s.data[1]if
t and t.state=='Completed'and type(t.imageUrl)=='string'then o=t.imageUrl break end end task.wait(0.3)end if not o then
return nil end return k(l(n),o)end function ai.preload(n)local o=getfenv()if type(o.getcustomasset)~='function'then if n
then task.defer(n,i)end return false,i end local p=ai.rewrites table.clear(p)local function q()if not n then return end
local r=0 for s in h do if not p[s]then r+=1 end end n(r)end local r,s,t=0,0,true for u,v in h do local w,x=(af.join(c,u
..'.png'))if ae.isfile(w)then local y,z=pcall(o.getcustomasset,w)x=y and z or nil end if x then p[u]=x else s+=1 r+=1
task.spawn(function()local y=k(w,v)if y then p[u]=y if ai.onCached then ai.onCached(u)end end r-=1 if r==0 and not t
then q()end end)end end t=false if r==0 then q()end return s==0,s end function ai.avatar(n,o)if type(n)~='number'then
return''end local p=l(n)if ae.isfile(p)then local q,r=pcall(getfenv().getcustomasset,p)if q and r then return r end end
if o then task.spawn(function()local q=m(n)if q then o(q)end end)end return''end return ai end)()end,[45]=function()
local aa,ab,ac=a(45)local ad return(function(...)local ae,af=ac(ab.Parent.variables),{}af.strings={}af.current='en'af.
translator=nil local ag={}local function ah(ai)return string.match(ai,'^(%a+)')or ai end function af.t(ai)if type(ai)~=
'string'or ai==''then return ai end return{[ag]=ai}end function af.isToken(ai)return type(ai)=='table'and type(ai[ag])==
'string'end function af.sourceOf(ai)return ai[ag]end function af.resolve(ai)if type(ai)~='string'then return ai end if
af.translator then local b,c=pcall(af.translator,ai,af.current)if b and type(c)=='string'and c~=''then return c end end
local b=af.strings[af.current]if b and b[ai]then return b[ai]end local c=af.strings[ah(af.current)]if c and c[ai]then
return c[ai]end return ai end function af.register(ai)if type(ai)~='table'then return end for b,c in ai do if type(b)==
'string'and type(c)=='table'then b=string.lower(b)local d=af.strings[b]if not d then d={}af.strings[b]=d end for e,f in
c do d[e]=f end end end end function af.setActive(ai)af.current=if type(ai)=='string'and ai~=''then string.lower(ai)else
'en'return af.current end function af.detect()local ai=ae.localizationService.RobloxLocaleId if type(ai)=='string'and ai
~=''then return string.lower(ai)end return'en'end return af end)()end,[46]=function()local aa,ab,ac=a(46)local ad return
(function(...)local ae,af=ac(ab.Parent.runtime),{}local function ag()return ae.secureMode end local ah,ai=ag function af
.setSecureModeSource(b)ah=if type(b)=='function'then b else ag end function af.setSuppressPredicate(b)ai=if type(b)==
'function'then b else nil end local function b()if ai and ai()then return true end return ah()end function af.warn(...)
if b()then return end warn(...)end function af.print(...)if b()then return end print(...)end return af end)()end,[47]=
function()local aa,ab,ac=a(47)local ad return(function(...)local function ae(af)function af.MoveTo(ag,ah)ag.tab:
_moveElement(ag,ah)end function af.MoveToTop(ag)ag.tab:_moveElement(ag,1)end function af.MoveToBottom(ag)ag.tab:
_moveElement(ag,#ag.tab.elements)end function af.MoveUp(ag)local ah=table.find(ag.tab.elements,ag)if ah then ag.tab:
_moveElement(ag,ah-1)end end function af.MoveDown(ag)local ah=table.find(ag.tab.elements,ag)if ah then ag.tab:
_moveElement(ag,ah+1)end end return af end return ae end)()end,[48]=function()local aa,ab,ac=a(48)local ad return(
function(...)local ae={}ae.__index=ae function ae.getRequestFn(af)af=af or getfenv()return af.request or af.http_request
or(af.http and af.http.request)or(af.syn and af.syn.request)or(af.fluxus and af.fluxus.request)end return ae end)()end,[
49]=function()local aa,ab,ac=a(49)local ad return(function(...)local ae=ac(ab.Parent.variables)local af,ag=ae.
textService,{}ag.__index=ag local ah=20 local function ai(b,c,d)local e=Instance.new'GetTextBoundsParams'e.Text=d e.Font
=b e.Size=c e.Width=math.huge local f,g=pcall(af.GetTextBoundsAsync,af,e)return if f then g else Vector2.new(c*0.6,c)end
local b={}local function c(d,e)local f=tostring(d.Family)..'|'..tostring(d.Weight)..'|'..tostring(e)local g=b[f]if g
then return g end local h,i={},0 for j=0,9 do local k=math.ceil(ai(d,e,tostring(j)).X)h[j]=k if k>i then i=k end end g={
advance=h,maxWidth=i}b[f]=g return g end function ag.new(d,e,f)f=f or{}local g=setmetatable({window=d,container=e,
textSize=f.textSize or 16,transparency=f.transparency or 1,duration=f.duration or 0.55,slots={},length=0},ag)g.roll=
TweenInfo.new(g.duration,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)g.zIndex=math.max(e.ZIndex+1,6)g.height=math.
ceil(g.textSize)local h=c(d.theme.Font,g.textSize)g.advance=h.advance g.maxWidth=h.maxWidth d:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,HorizontalAlignment=f.
alignment or Enum.HorizontalAlignment.Left,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,0),Parent=e})return g
end function ag._reel(d,e)local f=d.slots[e]if f.reel then return f.reel end local g=d.window:Create('Frame',{Name=
'Reel',Size=UDim2.fromOffset(d.maxWidth,d.height),BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true,
ZIndex=d.zIndex,Parent=d.container})local h=d.window:Create('Frame',{Size=UDim2.fromOffset(d.maxWidth,d.height),
AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,0),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=d.zIndex,
Parent=g})for i=0,ah-1 do d.window:Create('TextLabel',{Text=tostring(i%10),Position=UDim2.fromOffset(0,i*d.height),Size=
UDim2.fromOffset(d.maxWidth,d.height),BackgroundTransparency=1,BorderSizePixel=0,TextSize=d.textSize,TextXAlignment=Enum
.TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.Center,TextTransparency=d.transparency,ZIndex=d.zIndex,Parent=
h},{TextColor3='ContentColor',FontFace='Font'})end local i={cell=g,strip=h,digit=0,target=0,stripTween=nil,sizeTween=nil
}f.reel=i return i end function ag._static(d,e)local f=d.slots[e]if f.static then return f.static end local g=d.window:
Create('TextLabel',{Name='Static',Size=UDim2.fromOffset(0,d.height),AutomaticSize=Enum.AutomaticSize.X,
BackgroundTransparency=1,BorderSizePixel=0,TextSize=d.textSize,TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=
Enum.TextYAlignment.Center,TextTransparency=d.transparency,ZIndex=d.zIndex,Parent=d.container},{TextColor3=
'ContentColor',FontFace='Font'})f.static=g return g end local function d(e)if e.stripTween then e.stripTween:Cancel()e.
stripTween=nil end if e.sizeTween then e.sizeTween:Cancel()e.sizeTween=nil end end function ag._reelSnap(e,f,g)d(f)f.
cell.Size=UDim2.fromOffset(e.advance[g],e.height)f.strip.Position=UDim2.new(0.5,0,0,-g*e.height)f.digit=g f.target=g end
function ag._reelRoll(e,f,g,h)if f.stripTween or f.sizeTween then e:_reelSnap(f,f.target)end local i=f.digit if i==g
then return end local j,k if h then j=i k=i+(g-i)%10 else j=i+10 k=j-(i-g)%10 end f.strip.Position=UDim2.new(0.5,0,0,-j*
e.height)f.target=g local l,m=ae.tweenService:Create(f.strip,e.roll,{Position=UDim2.new(0.5,0,0,-k*e.height)}),ae.
tweenService:Create(f.cell,e.roll,{Size=UDim2.fromOffset(e.advance[g],e.height)})f.stripTween=l f.sizeTween=m l.
Completed:Connect(function(n)if n==Enum.PlaybackState.Completed and f.stripTween==l then e:_reelSnap(f,g)end end)l:Play(
)m:Play()f.digit=g end function ag._putDigit(e,f,g,h,i)local j=e:_reel(f)local k=not j.cell.Visible j.cell.Visible=true
j.cell.LayoutOrder=-f if e.slots[f].static then e.slots[f].static.Visible=false end if i and not k then e:_reelRoll(j,g,
h)else e:_reelSnap(j,g)end end function ag._putStatic(e,f,g)local h=e:_static(f)h.Text=g h.Visible=true h.LayoutOrder=-f
if e.slots[f].reel then e.slots[f].reel.cell.Visible=false end end function ag._hide(e,f)local g=e.slots[f]if not g then
return end if g.reel then g.reel.cell.Visible=false end if g.static then g.static.Visible=false end end function ag.
_render(e,f,g,h)f=tostring(f)if f==e._lastText then return end e._lastText=f local i={}for j,k in utf8.codes(f)do table.
insert(i,utf8.char(k))end local j=#i for k=0,math.max(j,e.length)-1 do e.slots[k]=e.slots[k]or{}if k<j then local l=i[j-
k]if l:match'%d'then e:_putDigit(k,tonumber(l),h,g)else e:_putStatic(k,l)end else e:_hide(k)end end e.length=j end
function ag.to(e,f,g)e:_render(f,true,g)end function ag.snap(e,f)e:_render(f,false,true)end function ag.reveal(e,f,g,h)e
.transparency=f for i,j in e.slots do if j.static and j.static.Visible then e.window:_reveal(j.static,{TextTransparency=
f},g,h)end if j.reel then for k,l in j.reel.strip:GetChildren()do if l:IsA'TextLabel'then e.window:_reveal(l,{
TextTransparency=f},g,h)end end end end end return ag end)()end,[50]=function()local aa,ab,ac=a(50)local ad return(
function(...)local function ae(af,ag)af.main.LayoutOrder=ag if af.descriptor then af.descriptor.main.LayoutOrder=ag+1
end end return ae end)()end,[51]=function()local aa,ab,ac=a(51)local ad return(function(...)local ae={}function ae.join(
af,ag)if not ag or ag==''then return af end return af..'/'..ag end function ae.sanitizeFolder(af)local ag=tostring(af):
gsub('\\','/'):gsub('%.%.',''):gsub(':','')return(ag:gsub('^/+',''))end function ae.sanitizeFile(af)return(tostring(af):
gsub('[/\\]',''):gsub('%.%.',''))end function ae.basename(af)return tostring(af):match'[^/\\]+$'or tostring(af)end
function ae.stripExtension(af,ag)if ag and ag~=''then local ah=tostring(af)if ah:sub(-#ag)==ag then return ah:sub(1,-#ag
-1)end return ah end local ah=tostring(af):match'^(.+)%.%w+$'return ah or tostring(af)end return ae end)()end,[52]=
function()local aa,ab,ac=a(52)local ad return(function(...)local ae,af,ag={},ac(ab.Parent.persistenceConfig),ac(ab.
Parent.persistenceSettings)ae.getPath=af.getPath ae.save=af.save ae.load=af.load ae.applyTo=af.applyTo ae.list=af.list
ae.delete=af.delete ae.getSettingsPath=ag.getSettingsPath ae.saveSettings=ag.saveSettings ae.loadSettings=ag.
loadSettings return ae end)()end,[53]=function()local aa,ab,ac=a(53)local ad return(function(...)local ae,af,ag,ah,ai,b=
ac(ab.Parent.variables),ac(ab.Parent.filesystem),ac(ab.Parent.log),ac(ab.Parent.path),ac(ab.Parent.persistencePaths),{}
function b.getPath(c,d)return ai.getConfigPath(c,d)end function b.save(c,d)local e,f=b.getPath(c,d)local g={}for h,i in
c.controls do local j,k=pcall(function()if i._serialize then return i:_serialize()end return i.value end)if j then g[h]=
k else ag.warn("Rayfield: Failed to serialize flag '"..tostring(h).."' - "..tostring(k))end end local h,i=pcall(ae.
httpService.JSONEncode,ae.httpService,g)if not h then ag.warn('Rayfield: Failed to encode configuration - '..tostring(i)
)return false end local j,k=pcall(function()af.ensureDir(e)af.writefile(f,i)end)if not j then ag.warn(
'Rayfield: Failed to save configuration - '..tostring(k))return false end return true end function b.load(c,d)local e,f=
b.getPath(c,d)if not af.isfile(f)then return false end local g,h=pcall(af.readfile,f)if not g or not h then ag.warn
'Rayfield: Failed to read configuration file'return false end local i,j=pcall(ae.httpService.JSONDecode,ae.httpService,h
)if not i then ag.warn[[Rayfield: Configuration file has an invalid format, backing up and resetting]]local k=ah.join(e,
ah.sanitizeFile(d or c.configuration.fileName or c.name)..' (Incorrect Format).rfld')pcall(function()af.ensureDir(e)af.
writefile(k,h)af.delfile(f)end)return false end c._loading=true for k,l in c.controls do b.applyTo(l,j[k])end c._loading
=false c._loadedConfig=j return true end function b.applyTo(c,d)if d==nil and not c._canBeNil then return end local e,f=
pcall(function()if c._deserialize then c:_deserialize(d)else c:Set(d)end end)if not e then ag.warn(
"Rayfield: Failed to restore flag '"..tostring(c.flag).."' - "..tostring(f))end end function b.list(c)local d,e=b.
getPath(c),{}local f,g=pcall(af.listfiles,d)if not f or type(g)~='table'then return e end for h,i in g do local j=ah.
basename(i)if j:sub(-5)=='.rfld'then local k=ah.stripExtension(j,'.rfld')if k and k~=''and not k:find
' %(Incorrect Format%)$'then table.insert(e,k)end end end table.sort(e)return e end function b.delete(c,d)if type(d)~=
'string'or d==''then return false end local e,f=b.getPath(c,d)if not af.isfile(f)then return false end return(pcall(af.
delfile,f))end return b end)()end,[54]=function()local aa,ab,ac=a(54)local ad return(function(...)local ae,af,ag=ac(ab.
Parent.variables),ac(ab.Parent.path),{}function ag.getConfigPath(ah,ai)local b=ae.fileSystemManager:getPath
'Configurations'if ah.configuration.customFolder then b=af.join(b,af.sanitizeFolder(ah.configuration.customFolder))end
local c=ai or ah.configuration.fileName or ah.name local d=af.sanitizeFile(c)if d==''then d=af.sanitizeFile(ah.name)end
if d==''then d='Configuration'end return b,af.join(b,d..'.rfld')end function ag.getSettingsPath()local ah=ae.
fileSystemManager:getPath'Settings'return ah,af.join(ah,'rayfield.rfld')end return ag end)()end,[55]=function()local aa,
ab,ac=a(55)local ad return(function(...)local ae,af,ag,ah,ai=ac(ab.Parent.variables),ac(ab.Parent.filesystem),ac(ab.
Parent.persistencePaths),ac(ab.Parent.enums),{}function ai.getSettingsPath()return ag.getSettingsPath()end function ai.
saveSettings(b)local c,d=ai.getSettingsPath()local e={toggleKeybind={tostring(b.settings.toggleKeybind.EnumType),b.
settings.toggleKeybind.Value},mouseOverride=b.settings.mouseOverride,keepOnScreen=b.settings.keepOnScreen,welcomeToast=b
.settings.welcomeToast,haptics=b.settings.haptics}local f,g=pcall(ae.httpService.JSONEncode,ae.httpService,e)if not f
then return false end local h,i=pcall(function()af.ensureDir(c)af.writefile(d,g)end)if not h then return false end
return true end function ai.loadSettings(b)local c,d=ai.getSettingsPath()local e=false pcall(function()e=af.isfile(d)end
)if not e then return false end local f,g=pcall(af.readfile,d)if not f or not g then return false end local h,i=pcall(ae
.httpService.JSONDecode,ae.httpService,g)if not h then return false end if i.toggleKeybind then pcall(function()local j=
tostring(i.toggleKeybind[1]):gsub('^Enum%.','')local k=Enum[j]if k then local l=ah.itemFromValue(k,i.toggleKeybind[2])if
l then b.settings.toggleKeybind=l end end end)end if type(i.mouseOverride)=='boolean'then b.settings.mouseOverride=i.
mouseOverride end if type(i.keepOnScreen)=='boolean'then b.settings.keepOnScreen=i.keepOnScreen end if type(i.
welcomeToast)=='boolean'then b.settings.welcomeToast=i.welcomeToast end if type(i.haptics)=='boolean'then b.settings.
haptics=i.haptics end return true end return ai end)()end,[56]=function()local aa,ab,ac=a(56)local ad return(function(
...)local ae,af=ac(ab.Parent.services),{}af.secureMode=(function()if typeof(getgenv)~='function'then return false end
local ag,ah=pcall(function()return getgenv().RAYFIELD_SECURE end)return ag and ah==true end)()af.coreGui=ae.getService
'CoreGui'af.workspace=ae.getService'Workspace'af.runService=ae.getService'RunService'af.userInputService=ae.getService
'UserInputService'af.guiService=ae.getService'GuiService'af.localPlayer=ae.getService'Players'.LocalPlayer af.
tweenService=ae.getService'TweenService'af.httpService=ae.getService'HttpService'af.textService=ae.getService
'TextService'af.replicatedStorage=ae.getService'ReplicatedStorage'af.localizationService=ae.getService
'LocalizationService'af.guiContainer=(function()if af.runService:IsStudio()then return af.localPlayer.PlayerGui end if
typeof(gethui)=='function'then local ag,ah=pcall(gethui)if ag and ah then return ah end end return af.coreGui end)()
return af end)()end,[57]=function()local aa,ab,ac=a(57)local ad return(function(...)local ae={}function ae.getService(af
)local ag=game:GetService(af)return if cloneref then cloneref(ag)else ag end return ae end)()end,[58]=function()local aa
,ab,ac=a(58)local ad return(function(...)local ae=ac(ab.Parent.variables)local af,ag,ah,ai,b=ae.textService,{},{},0,1024
function ag.textWidth(c,d,e)e=tostring(e)local f=tostring(c.Family)..'|'..tostring(c.Weight)..'|'..tostring(c.Style)..
'|'..tostring(d)..'|'..e local g=ah[f]if g then return g end local h=Instance.new'GetTextBoundsParams'h.Text=e h.Font=c
h.Size=d h.Width=math.huge local i,j=pcall(af.GetTextBoundsAsync,af,h)if not i then local k=utf8.len(e)or#e return math.
ceil(d*0.55*k)end local k=math.ceil(j.X)if ai>=b then ah={}ai=0 end ah[f]=k ai+=1 return k end function ag.textHeight(c,
d,e,f)local g=Instance.new'GetTextBoundsParams'g.Text=tostring(e)g.Font=c g.Size=d g.Width=f local h,i=pcall(af.
GetTextBoundsAsync,af,g)return if h then math.ceil(i.Y)else d end return ag end)()end,[59]=function()local aa,ab,ac=a(59
)local ad return(function(...)local ae,af,ag,ah,ai,b=ac(ab.Parent.runtime),ac(ab.Parent.constants),ac(ab.Parent.log),ac(
ab.Parent.filesystemManager),ac(ab.Parent.assetResolver),ac(ab.Parent.fontManager)local c=table.clone(ae)ag.
setSecureModeSource(function()return c.secureMode end)c.fallbackFont=Font.fromEnum(Enum.Font.BuilderSans)c.
fileSystemManager=ah.new()c.assetResolver=ai.new(true,ai.Enum.AssetDownloadUrl.RoProxyDownloadUrl)c.fontManager=b.new(c.
fileSystemManager:getAssetsFolder'fonts',false,true,ai.Enum.AssetDownloadUrl.RoProxyDownloadUrl,{saveToDisk=true,
skipCache=false,fallbackFont=c.fallbackFont})function c.setFallbackFont(d)if typeof(d)=='EnumItem'then d=Font.fromEnum(d
)end if typeof(d)=='Font'then c.fallbackFont=d c.fontManager.defaultOptions.fallbackFont=d end end function c.brandFont(
d)if c.secureMode then return Font.new(c.fallbackFont.Family,d)end return Font.new(af.fontAsset,d)end return c end)()end
},{{1,2,{'Rayfield'},{{32,1,{'utility'},{{35,2,{'colors'}},{50,2,{'ordering'}},{37,2,{'enums'}},{45,2,{'locale'}},{41,2,
{'fontManager'}},{34,2,{'assetResolver'}},{55,2,{'persistenceSettings'}},{42,2,{'functions'}},{47,2,{'moveable'}},{59,2,
{'variables'}},{58,2,{'textMetrics'}},{53,2,{'persistenceConfig'}},{52,2,{'persistence'}},{57,2,{'services'}},{40,2,{
'flagNames'}},{56,2,{'runtime'}},{54,2,{'persistencePaths'}},{51,2,{'path'}},{48,2,{'network'}},{39,2,{
'filesystemManager'}},{36,2,{'constants'}},{49,2,{'odometer'}},{43,2,{'image'}},{33,2,{'HapticEngine'}},{46,2,{'log'}},{
44,2,{'imageCache'}},{38,2,{'filesystem'}}}},{31,2,{'types'}},{24,1,{'themes'},{{28,2,{'ember'}},{25,2,{'amethyst'}},{29
,2,{'frost'}},{27,2,{'default'}},{30,2,{'rose'}},{26,2,{'cobalt'}}}},{2,1,{'components'},{{9,2,{'dropdown'}},{14,2,{
'popup'}},{6,2,{'colorpicker'}},{4,2,{'button'}},{12,2,{'keybind'}},{3,2,{'action'}},{23,2,{'window'}},{11,2,{'input'}},
{8,2,{'drag'}},{17,2,{'slider'}},{13,2,{'notification'}},{22,2,{'toggle'}},{7,2,{'descriptor'}},{21,2,{'toast'}},{20,2,{
'tag'}},{19,2,{'tab'}},{18,2,{'stat'}},{5,2,{'chrome'}},{16,2,{'section'}},{15,2,{'search'}},{10,2,{'group'}}}}}}},
'0.4.1','rf2-e5bbe1',string,task,setmetatable,error,next,table,unpack,coroutine,script,type,require,pcall,tostring,
tonumber,_VERSION local m,n,o,p,q,r,s=b.insert,b.remove,b.freeze or function(m)return m end,d.wrap,ae.sub,ae.match,ae.
gmatch if k and q(k,1,4)=='Lune'then local t,u=h(g,'@lune/task')if t and u then af=u end end local t=af and af.defer
local u,v,w,x,y,z,A,B,C=t or function(u,...)p(u)(...)end,{[1]='Folder',[2]='ModuleScript',[3]='Script',[4]='LocalScript'
,[5]='StringValue'},{},{},{},{},{},{},{}local D,E={GetFullName={{},function(D)local E,F=D.Name,D.Parent while F do E=F.
Name..'.'..E F=F.Parent end return E end},GetChildren={{},function(D)local E={}for F in ai,C[D]do m(E,F)end return E end
},GetDescendants={{},function(D)local E={}for F in ai,C[D]do m(E,F)for G,H in ai,F:GetDescendants()do m(E,H)end end
return E end},FindFirstChild={{'string','boolean?'},function(D,E,F)local G=C[D]for H in ai,G do if H.Name==E then return
H end end if F then for H in ai,G do return H:FindFirstChild(E,true)end end end},FindFirstAncestor={{'string'},function(
D,E)local F=D.Parent while F do if F.Name==E then return F end F=F.Parent end end},WaitForChild={{'string','number?'},
function(D,E)return D:FindFirstChild(E)end}},{}for F,G in ai,D do local H,I,J=G[1],G[2],{}for K,L in ai,H do local M,N=
r(L,'^([^%?]+)(%??)')J[K]={M,N}end E[F]=function(K,...)if not C[K]then ah(
"Expected ':' not '.' calling member function "..F,2)end local L={...}for M,N in ai,J do local O=L[M]local P,Q,R=f(O),N[
1],N[2]if O==nil and not R then ah('Argument '..O..' missing or nil',3)end if Q~='any'and P~=Q and not(P=='nil'and R)
then ah('Argument '..M..' expects type "'..Q..'", got "'..P..'"',2)end end return I(K,...)end end local function F(G,H,I
)local J,K=(ag({},{__mode='k'}))local function L(M)ah(M..' is not a valid (virtual) member of '..G..' "'..H..'"',3)end
local function M(N)ah('Unable to assign (virtual) property '..N..'. Property is read only',3)end local N,O={},{}O.
__metatable=false O.__index=function(P,Q)if Q=='ClassName'then return G elseif Q=='Name'then return H elseif Q=='Parent'
then return I elseif G=='StringValue'and Q=='Value'then return K else local R=E[Q]if R then return R end end for R in ai
,J do if R.Name==Q then return R end end L(Q)end O.__newindex=function(P,Q,R)if Q=='ClassName'then M(Q)elseif Q=='Name'
then H=R elseif Q=='Parent'then if R==N then return end if I~=nil then C[I][N]=nil end I=R if R~=nil then C[R][N]=true
end elseif G=='StringValue'and Q=='Value'then K=R else L(Q)end end O.__tostring=function()return H end ag(N,O)C[N]=J if
I~=nil then C[I][N]=true end return N end local function G(H,I)local J,K,L,M=H[1],H[2],H[3],H[4]local N=v[K]local O=L
and n(L,1)or N local P=F(N,O,I)w[J]=P if L then for Q,R in ai,L do P[Q]=R end end if M then for Q,R in ai,M do G(R,P)end
end return P end local H=F('Folder','['..ad..']')for I,J in ai,ab do G(J,H)end for I,J in ai,aa do local K=w[I]x[K]=J y[
K]=I local L=K.ClassName if L=='LocalScript'or L=='Script'then m(A,K)end end local function I(J)local K,L=J.ClassName,z[
J]if L and K=='ModuleScript'then return c(L)end local M=x[J]local function N(O)O=i(O)local P,Q,R=J:GetFullName(),r(O,
'[^:]+:(%d+): (.+)')if not Q or not l then return P..':*: '..(R or O)end Q=j(Q)local S=y[J]local T=l[S]local U=Q-T+1 if
U<0 then U='?'end return P..':'..U..': '..R end if K=='LocalScript'or K=='Script'then local O,P=h(M)if not O then ah(N(P
),0)end else local O={h(M)}local P=n(O,1)if not P then local Q=n(O,1)ah(N(Q),0)end z[J]=O return c(O)end end function a(
J)local K=w[J]local function L(M,...)local N={h(M,...)}local O=n(N,1)if not O then ah(N[1],3)end return c(N)end local M=
o(ag({},{__index=B,__newindex=function(M,N,O)B[N]=O end,__len=function()return#B end,__iter=function()return ai,B end}))
local N,O=o{version=ac,envname=ad,shared=M,script=e,require=g},K local function P(Q,...)local R,S,T=f(Q),
'Attempted to call require with a non-ModuleScript','Attempted to call require with self'if R=='table'and C[Q]then if Q.
ClassName~='ModuleScript'then ah(S,2)elseif Q==K then ah(T,2)end return I(Q)elseif R=='string'and q(Q,1,1)~='@'then if#Q
==0 then ah('Attempted to call require with empty string',2)end local U=K if q(Q,1,1)=='/'then U=H elseif q(Q,1,2)=='./'
then Q=q(Q,3)end local V for W in s(Q,'([^/]*)/?')do local X=W if W=='..'then X='Parent'end if X~=''then local Y=U:
FindFirstChild(X)if not Y then local Z=U.Parent if Z then Y=Z:FindFirstChild(X)end end if Y then U=Y elseif W~=V and W~=
'init'and W~='init.server'and W~='init.client'then ah('Virtual script path "'..Q..'" not found',2)end end V=W end if U.
ClassName~='ModuleScript'then ah(S,2)elseif U==K then ah(T,2)end return I(U)end return L(g,Q,...)end return N,O,P end
for J,K in ai,A do u(I,K)end return I(H:GetChildren()[1])