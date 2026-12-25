-- Lua 5.3+. A minimal Fusion host for local regression checks.
-- Run only on sources you trust. This is a test harness, not a sandbox.
local names = {"EmberHorizon", "EmberStar", "EmberPlanet", "EmberLeader"}
local registry, tools = {}, {}
local out = arg[1] == "--controls" and assert(io.open("docs/controls.md", "w"))
local function write(s)
    if out then out:write(s.."\n") end
end
write("# Справочник Inspector\n")
write("[Главная](../README.md) · [Руководство](guide.md) · [Галерея](gallery.md)\n")
write("Параметры новых нод в порядке Inspector. В сценах значения могут отличаться. Указаны разрешённые пределы ввода, которые иногда шире шкалы ползунка. У цвета каналы идут в порядке RGB. В списках первый вариант имеет индекс 0.\n")
write("[Horizon](#emberhorizon) · [Star](#emberstar) · [Planet](#emberplanet) · [Leader](#emberleader)")
local function newHost(class)
    local h=setmetatable({Width=1280,Height=720,Scale=1,XAspect=1,YAspect=1, CT_SourceTool=1}, {__index=_G})
    h.self={Comp={}}
    h.inputs,h.values={},{}
    local group="Основные"
    function h.FuRegisterClass(id,kind,metadata)
        assert(id==class and kind==1)
        h.title=metadata.REGS_Name
        write("\n## "..id.."\n\n[Исходник](../Fuses/"..id..".fuse)\n")
        write("| Раздел | Параметр | ID | По умолчанию | Диапазон или варианты |\n|---|---|---|---|---|")
    end
    function h.self:BeginControlNest(title) group=title end
    function h.self:EndControlNest() group="Основные" end
    function h.self:AddInput(name,id,m)
        assert(not h.inputs[id],id)
        h.inputs[id]=m
        local default=m.INP_Default or m.INPS_Default
        local range={}
        if m.LINKID_DataType=="Point" then
            default=m.INP_DefaultX..", "..m.INP_DefaultY
            range={"X, Y"}
        elseif m[1] and m[1].CCS_AddString then
            for i,v in ipairs(m) do range[i]=v.CCS_AddString end
            default=range[m.INP_Default+1]
        elseif m.INPID_InputControl=="CheckboxControl" then range={"0 / 1"}
        elseif m.INP_MinAllowed then range={m.INP_MinAllowed.." … "..m.INP_MaxAllowed}
        elseif m.LINKID_DataType=="Text" then range={"Текст"} end
        if m.ICS_Name then name=m.ICS_Name.." · "..name end
        write(("| %s | %s | `%s` | %s | %s |"):format(group,name,id,tostring(default),table.concat(range," / ")))
        return {GetValue=function()
            local v=h.values[id]
            if m.LINKID_DataType=="Point" then
                return {X=v and v[1] or m.INP_DefaultX,Y=v and v[2] or m.INP_DefaultY}
            end
            return {Value=v or m.INP_Default or m.INPS_Default}
        end}
    end
    function h.self:AddOutput(_,id)
        assert(id=="Output")
        return {Set=function(_,_,image) h.result=assert(image) end}
    end
    h.Pixel=function(p) return p end
    function h.Image(attrs)
        local w,ht=attrs.IMG_Width,attrs.IMG_Height
        return {
            DataWindow={Width=function()return w end,Height=function()return ht end},
            Clear=function()h.pixels=0 end,
            SetPixel=function(_,x,y,p)
                assert(x>=0 and x<w and y>=0 and y<ht and p.A>=0 and p.A<=1)
                h.pixels=h.pixels+1
            end
        }
    end
    function h.DVIPComputeNode(_,id,src,tag,params)
        assert(src:find(id,1,true) and src:find(tag,1,true))
        return {
            GetParamBlock=function()return {} end,
            SetParamBlock=function(_,block)
                for key in params:gmatch("%w+%s+(%w+);") do
                    local v=block[key]
                    assert(type(v)=="number" and math.abs(v)<math.huge,key)
                end
                h.block=block
            end,
            AddOutput=function() end,RunSession=function()return true end
        }
    end
    assert(loadfile("Fuses/"..class..".fuse","t",h))()
    h.Create()
    function h.run(values,t)
        h.values,h.result,h.pixels,h.block=values,nil,0,nil
        h.Process({Time=t or 0,IsQuick=function()return false end,IsNoMotionBlur=function()return true end,IsStampOnly=function()return false end})
        assert(h.result)
        return h.block or h.pixels
    end
    return h
end
for _,class in ipairs(names) do
    tools[class]=newHost(class)
    tools[class].run({})
end
if out then out:close() end
local caption=tools.EmberLeader.run
assert(caption({})>caption({StyledText=""}))
assert(caption({DrawAmount=0})==0)
assert(caption({Opacity=0,StyledText="Ёж 28 км\nAurora",Typeface=1})>200)
assert(caption({Opacity=0,StyledText="СОЛНЦЕ",LabelPos={-2,0.5}})==0)
for _,class in ipairs({"EmberStar","EmberPlanet","EmberHorizon"}) do
    local run=tools[class].run
    local cycle=class=="EmberHorizon" and {CamMove=2,CycleFrames=240,FlowSpeed=1} or {Cycle=240,Spin=1,Rate=1}
    local first,last=run(cycle,0),run(cycle,240)
    for k,v in pairs(first) do assert(math.abs(v-last[k])<1e-5,k) end
    for mode=0,5 do run({Environment=mode},37) end
end
local function keep(x) return x end
registry.ordered=function()return keep end
for _,kind in ipairs({"OperatorInfo","Input","GroupInfo","InstanceInput","InstanceOutput"}) do registry[kind]=keep end
for _,kind in ipairs({"TextPlus","MacroOperator","Merge",table.unpack(names)}) do
    registry[kind]=function(x) x.kind=kind return x end
end
local function check(g)
    if g.ActiveTool then assert(g.Tools[g.ActiveTool],g.ActiveTool) end
    for name,op in pairs(g.Tools) do
        if op.Tools then check(op) end
        local host=tools[op.kind]
        local data={}
        for id,input in pairs(op.Inputs or {}) do
            if input.SourceOp then
                local link=assert((op.Tools or g.Tools)[input.SourceOp],input.SourceOp)
                if tools[link.kind] and input.Source~="Output" then assert(tools[link.kind].inputs[input.Source],input.Source) end
            end
            if host then
                local m=assert(host.inputs[id],name.."."..id)
                local v=input.Value
                if m.INP_MinAllowed then assert(v>=m.INP_MinAllowed and v<=m.INP_MaxAllowed,id) end
                if m[1] and m[1].CCS_AddString then assert(m[v+1],id) end
                data[id]=v
            end
        end
        for _,o in pairs(op.Outputs or {}) do assert(op.Tools[o.SourceOp]) end
        if host then host.run(data,12) end
    end
end
local count=0
for path in io.lines("tests/presets.txt") do
    local f=assert(io.open(path))
    local src=f:read("*a")
    f:close()
    local graph=assert(load("return "..src,path,"t",registry))()
    assert(graph.ActiveTool and graph.Tools)
    check(graph)
    count=count+1
end
assert(count==43,count)
print("OK: four Fuses, six environments, loop endpoints, text raster and "..count.." settings")
