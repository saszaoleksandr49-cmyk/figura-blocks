local SwingingPhysics = require("swinging_physics")
local swingPirate = require("swingpirate")
local swingOnHead = SwingingPhysics.swingOnHead
local swingOnBody = SwingingPhysics.swingOnBody

swingOnHead(models.model.root.torso.Head.HF.hff, 0, {-1,15,0,0,-7,7})
swingOnHead(models.model.root.torso.Head.HF.hfr, -45, {-1,8,0,0,-1,8})
swingOnHead(models.model.root.torso.Head.HF.hfl, 45, {-1,8,0,0,-8,1})
swingOnHead(models.model.root.torso.Head.lokR, 0, {-6,6,0,0,-1,10})
swingOnHead(models.model.root.torso.Head.lokL, 0, {-6,6,0,0,-10,1})
swingOnHead(models.model.root.torso.Head.puch, 0, {-3,3,-3,3,-3,3})

swingOnBody(models.model.root.RightLeg.chainR, 0, {-1,1,-3,3,-1,10})
swingOnBody(models.model.root.LeftLeg.chainL, 0, {-1,1,-3,3,-10,1})
