scoreboard players set @s Points 0
scoreboard players set @s AdvCount 0
scoreboard players set @s Kills 0
scoreboard players set @s Deaths 0
advancement revoke @s everything
clear @s
experience set @s 0 levels
experience set @s 0 points

# Снятие старых тегов достижений у зашедшего игрока
tag @s remove a1
tag @s remove a2
tag @s remove a3
tag @s remove a4
tag @s remove a5
tag @s remove a6
tag @s remove a7
tag @s remove a8
tag @s remove a9
tag @s remove a10
tag @s remove a11
tag @s remove a12
tag @s remove a13
tag @s remove a14
tag @s remove a15
tag @s remove a16
tag @s remove a17
tag @s remove a18
tag @s remove a19
tag @s remove a20
tag @s remove a21
tag @s remove a22
tag @s remove a23
tag @s remove a24

# Записываем игроку актуальный номер сброса
scoreboard players operation @s PlayerReset = #ResetCount State
