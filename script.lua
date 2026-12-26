vanilla_model.ARMOR:setVisible(false)
vanilla_model.OUTER_LAYER:setVisible(false)
vanilla_model.HEAD:setVisible(false)
vanilla_model.PLAYER:setVisible(false)
vanilla_model.HAT:setVisible(false)
vanilla_model.CAPE:setVisible(false)

local squapi = require("SquAPI")

squapi.randimation:new(
    animations.model.blink,    --animation
    nil,    --(200) chanceRange
    nil     --(false) isBlink
)

---eyes

squapi.eye:new( --left eye
    models.model.root.torso.Head.eyes.left_eye, --element
    0.03, --(.25)leftdistance
    0.75, --(1.25)rightdistance
    0.2, --(.5)updistance
    0, --(.5)downdistance
    nil  --(false)switchvalues
)
squapi.eye:new( --right eye
models.model.root.torso.Head.eyes.right_eye, --element
    0.75, --(.25)leftdistance
    0.03, --(1.25)rightdistance
    0.2, --(.5)updistance
    0, --(.5)downdistance
    nil  --(false)switchvalues
)





-------------------- ACTION WHEEL --------------------

-- TOGGLES --

local toggle = action_wheel:newPage()
local squint, surprise = true, false


function pings.toggling(state)
    vanilla_model.ARMOR:setVisible(state)
end

local toggleaction = toggle:newAction()
    :title("Показать броню")
    :toggleTitle("Скрыть броню")
    :item("leather_chestplate")
    :toggleItem("barrier")
    :setOnToggle(pings.toggling)

function pings.presur(state)
    squint = state
    animations.model.presur1:setPlaying(state)
end

local presurAnim = toggle:newAction()
:title("Включить прищуривание")
:item("ender_eye")
:toggleTitle("Отключить прищуривание")
:toggleItem("ender_pearl")
:toggled(true)
:setOnToggle(pings.presur)


function pings.presurrr(state)
    surprise = state
    animations.model.presur3:setPlaying(state)
end

local presurAnim2 = toggle:newAction()
:title("Включить удивление")
:item("ender_eye")
:toggleTitle("Отключить удивление")
:toggleItem("ender_pearl")
:toggled(false)
:setOnToggle(pings.presurrr)


action_wheel:setPage(toggle)

----------------------------------------------------------

function events.render()
    vanilla_model.HEAD:setVisible(false)
end

-- Одна клавиша C управляет прищуром и удивлением.
function pings.cDown()
    if squint then animations.model.presur1:play() end
    if surprise then animations.model.presur3:play() end
end

function pings.cUp()
    if squint then
        animations.model.presur1:stop()
        animations.model.presur2:play()
    end
    if surprise then
        animations.model.presur3:stop()
        animations.model.presur4:play()
    end
end

local KeyC = keybinds:newKeybind("presur", "key.keyboard.c")
KeyC.press = function() pings.cDown() end
KeyC.release = function() pings.cUp() end

squapi.smoothHead:new(
    {
         --element(you can have multiple elements in a table)
        models.model.root.torso
    },
		0.25,    --(1) strength(you can make this a table too)
    0.5,    --(0.1) tilt
    2,    --(1) speed
    false     --(true) keepOriginalHeadPos
)

squapi.bounceWalk:new(
    models.model.root,    --model
    0.1     --(1) bounceMultiplier
)

squapi.bounceWalk:new(
    models.model.root.RightLeg.chainR,    --model
    0.5     --(1) bounceMultiplier
)

squapi.bounceWalk:new(
    models.model.root.LeftLeg.chainL,    --model
    0.5     --(1) bounceMultiplier
)

squapi.bounceWalk:new(
    models.model.root.torso.Body.br,    --model
    0.15     --(1) bounceMultiplier
)

squapi.bounceWalk:new(
    models.model.root.torso.Head.puch,    --model
    0.1     --(1) bounceMultiplier
)