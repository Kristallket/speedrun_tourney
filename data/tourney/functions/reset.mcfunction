# Остановка и сброс таймера
scoreboard players set #Game State 0
scoreboard players set #Game Timer 0
scoreboard players set #Game Seconds 0
scoreboard players set #Game Minutes 0

# Обнуление очков и статистики всех игроков
scoreboard players set @a Points 0
scoreboard players set @a AdvCount 0
scoreboard players set @a Kills 0
scoreboard players set @a Deaths 0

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

# Полная очистка таблиц (включая оффлайн-игроков)
scoreboard players reset * Points
scoreboard players reset * AdvCount
scoreboard players reset * Kills
scoreboard players reset * Deaths
scoreboard players reset * TabTeam

scoreboard players reset * TopAdv
scoreboard players reset * TopKills
scoreboard players reset * TopDeaths

# Возвращаем нули тем, кто сейчас онлайн
scoreboard players set @a Points 0
scoreboard players set @a AdvCount 0
scoreboard players set @a Kills 0
scoreboard players set @a Deaths 0

# Увеличиваем счетчик сбросов (чтобы оффлайн-игроки сбросились при заходе)
scoreboard players add #ResetCount State 1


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



# Очистка инвентаря, опыта и восстановление здоровья/голода
clear @a[gamemode=survival]
experience set @a 0 levels
experience set @a 0 points
effect clear @a
effect give @a minecraft:instant_health 1 10 true
effect give @a minecraft:saturation 1 10 true

# Восстановление здоровья и голода
effect clear @a
effect give @a minecraft:instant_health 1 10 true
effect give @a minecraft:saturation 1 20 true

execute as @a run scoreboard players operation @s PlayerReset = #ResetCount State

tellraw @a {"text":"[Турнир] Статистика, очки и достижения полностью сброшены.","color":"yellow"}
