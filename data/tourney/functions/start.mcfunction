# Сброс времени и запуск таймера
scoreboard players set #Game Timer 0
scoreboard players set #Game Seconds 0
scoreboard players set #Game Minutes 0
scoreboard players set #Game State 1

# Обнуление очков и статистики всех игроков
scoreboard players set @a Points 0
scoreboard players set @a AdvCount 0
scoreboard players set @a Kills 0
scoreboard players set @a Deaths 0

scoreboard players reset * TopAdv
scoreboard players reset * TopKills
scoreboard players reset * TopDeaths


# Сброс статусов финиша и времени команд
scoreboard players set #Red_Dragon State 0
scoreboard players set #Red_Done State 0
scoreboard players set #Red FinishMin 0
scoreboard players set #Red FinishSec 0

scoreboard players set #Blue_Dragon State 0
scoreboard players set #Blue_Done State 0
scoreboard players set #Blue FinishMin 0
scoreboard players set #Blue FinishSec 0

scoreboard players set #Green_Dragon State 0
scoreboard players set #Green_Done State 0
scoreboard players set #Green FinishMin 0
scoreboard players set #Green FinishSec 0

scoreboard players set #Yellow_Dragon State 0
scoreboard players set #Yellow_Done State 0
scoreboard players set #Yellow FinishMin 0
scoreboard players set #Yellow FinishSec 0

scoreboard players set #Aqua_Dragon State 0
scoreboard players set #Aqua_Done State 0
scoreboard players set #Aqua FinishMin 0
scoreboard players set #Aqua FinishSec 0

scoreboard players set #Purple_Dragon State 0
scoreboard players set #Purple_Done State 0
scoreboard players set #Purple FinishMin 0
scoreboard players set #Purple FinishSec 0

# Сброс тегов достижений
tag @a remove a1
tag @a remove a2
tag @a remove a3
tag @a remove a4
tag @a remove a5
tag @a remove a6
tag @a remove a7
tag @a remove a8
tag @a remove a9
tag @a remove a10
tag @a remove a11
tag @a remove a12
tag @a remove a13
tag @a remove a14
tag @a remove a15
tag @a remove a16
tag @a remove a17
tag @a remove a18
tag @a remove a19
tag @a remove a20
tag @a remove a21
tag @a remove a22
tag @a remove a23
tag @a remove a24

# Сброс всех достижений у игроков
advancement revoke @a everything

# Объявление о старте
title @a title {"text":"СТАРТ!","color":"green","bold":true}
tellraw @a {"text":"[Турнир] Гонка началась! Удачи всем командам!","color":"gold","bold":true}
