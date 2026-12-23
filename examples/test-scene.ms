-- Small deterministic smoke-test scene for the OBJ preview.
-- Run in a disposable 3ds Max scene; this script resets the open scene.

resetMaxFile #noPrompt

local floor = box name:"Preview_Floor" length:500 width:500 height:20 pos:[0,0,-10]
floor.material = standardMaterial name:"Floor_Warm" diffuse:(color 170 150 125)

local wall = box name:"Preview_Wall" length:500 width:20 height:250 pos:[0,240,125]
wall.material = standardMaterial name:"Wall_Light" diffuse:(color 210 205 190)

local sphereObj = sphere name:"Preview_Sphere" radius:55 segments:24 smooth:on pos:[-100,0,55]
sphereObj.material = standardMaterial name:"Sphere_Terracotta" diffuse:(color 180 90 60)

local boxObj = box name:"Preview_Box" length:90 width:90 height:110 pos:[100,0,55]
boxObj.material = standardMaterial name:"Box_Green" diffuse:(color 90 145 105)

format "Created the Max Live Preview smoke-test scene.\n"
