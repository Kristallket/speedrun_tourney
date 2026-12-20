# 1. Таймер игры (работает только когда State = 1)
execute if score #Game State matches 1 run scoreboard players add #Game Timer 1
execute if score #Game Timer matches 20.. run scoreboard players add #Game Seconds 1
execute if score #Game Timer matches 20.. run scoreboard players set #Game Timer 0
execute if score #Game Seconds matches 60.. run scoreboard players add #Game Minutes 1
execute if score #Game Seconds matches 60.. run scoreboard players set #Game Seconds 0

# Запуск тяжёлых проверок строго 1 раз в секунду (при Timer = 0 и запущенной игре)
execute if score #Game State matches 1 if score #Game Timer matches 0 run function tourney:second_loop

# 2. Автоматическое переключение сайдбара каждые 7 секунд (140 тиков)
scoreboard players add #Game SidebarTimer 1

# Показ очков команд
execute if score #Game SidebarTimer matches 1 run scoreboard objectives setdisplay sidebar TeamPoints

# --- ТОП-3 ПО ДОСТИЖЕНИЯМ ---
execute if score #Game SidebarTimer matches 141 run scoreboard players reset * TopAdv
execute if score #Game SidebarTimer matches 141 run scoreboard players set #Max State 0
execute if score #Game SidebarTimer matches 141 as @a[scores={AdvCount=1..}] run scoreboard players operation #Max State > @s AdvCount
execute if score #Game SidebarTimer matches 141 as @a[scores={AdvCount=1..}] if score @s AdvCount = #Max State run scoreboard players operation @s TopAdv = @s AdvCount
execute if score #Game SidebarTimer matches 141 run scoreboard players set #Max State 0
execute if score #Game SidebarTimer matches 141 as @a[scores={AdvCount=1..}] unless score @s TopAdv matches 1.. run scoreboard players operation #Max State > @s AdvCount
execute if score #Game SidebarTimer matches 141 as @a[scores={AdvCount=1..}] unless score @s TopAdv matches 1.. if score @s AdvCount = #Max State run scoreboard players operation @s TopAdv = @s AdvCount
execute if score #Game SidebarTimer matches 141 run scoreboard players set #Max State 0
execute if score #Game SidebarTimer matches 141 as @a[scores={AdvCount=1..}] unless score @s TopAdv matches 1.. run scoreboard players operation #Max State > @s AdvCount
execute if score #Game SidebarTimer matches 141 as @a[scores={AdvCount=1..}] unless score @s TopAdv matches 1.. if score @s AdvCount = #Max State run scoreboard players operation @s TopAdv = @s AdvCount
execute if score #Game SidebarTimer matches 141 unless entity @a[scores={TopAdv=1..}] run scoreboard players set §7Пусто TopAdv 0
execute if score #Game SidebarTimer matches 141 run scoreboard objectives setdisplay sidebar TopAdv

# --- ТОП-3 ПО УБИЙСТВАМ ---
execute if score #Game SidebarTimer matches 281 run scoreboard players reset * TopKills
execute if score #Game SidebarTimer matches 281 run scoreboard players set #Max State 0
execute if score #Game SidebarTimer matches 281 as @a[scores={Kills=1..}] run scoreboard players operation #Max State > @s Kills
execute if score #Game SidebarTimer matches 281 as @a[scores={Kills=1..}] if score @s Kills = #Max State run scoreboard players operation @s TopKills = @s Kills
execute if score #Game SidebarTimer matches 281 run scoreboard players set #Max State 0
execute if score #Game SidebarTimer matches 281 as @a[scores={Kills=1..}] unless score @s TopKills matches 1.. run scoreboard players operation #Max State > @s Kills
execute if score #Game SidebarTimer matches 281 as @a[scores={Kills=1..}] unless score @s TopKills matches 1.. if score @s Kills = #Max State run scoreboard players operation @s TopKills = @s Kills
execute if score #Game SidebarTimer matches 281 run scoreboard players set #Max State 0
execute if score #Game SidebarTimer matches 281 as @a[scores={Kills=1..}] unless score @s TopKills matches 1.. run scoreboard players operation #Max State > @s Kills
execute if score #Game SidebarTimer matches 281 as @a[scores={Kills=1..}] unless score @s TopKills matches 1.. if score @s Kills = #Max State run scoreboard players operation @s TopKills = @s Kills
execute if score #Game SidebarTimer matches 281 unless entity @a[scores={TopKills=1..}] run scoreboard players set §7Пусто TopKills 0
execute if score #Game SidebarTimer matches 281 run scoreboard objectives setdisplay sidebar TopKills

# --- АНТИТОП-3 ПО СМЕРТЯМ ---
execute if score #Game SidebarTimer matches 421 run scoreboard players reset * TopDeaths
execute if score #Game SidebarTimer matches 421 run scoreboard players set #Max State 0
execute if score #Game SidebarTimer matches 421 as @a[scores={Deaths=1..}] run scoreboard players operation #Max State > @s Deaths
execute if score #Game SidebarTimer matches 421 as @a[scores={Deaths=1..}] if score @s Deaths = #Max State run scoreboard players operation @s TopDeaths = @s Deaths
execute if score #Game SidebarTimer matches 421 run scoreboard players set #Max State 0
execute if score #Game SidebarTimer matches 421 as @a[scores={Deaths=1..}] unless score @s TopDeaths matches 1.. run scoreboard players operation #Max State > @s Deaths
execute if score #Game SidebarTimer matches 421 as @a[scores={Deaths=1..}] unless score @s TopDeaths matches 1.. if score @s Deaths = #Max State run scoreboard players operation @s TopDeaths = @s Deaths
execute if score #Game SidebarTimer matches 421 run scoreboard players set #Max State 0
execute if score #Game SidebarTimer matches 421 as @a[scores={Deaths=1..}] unless score @s TopDeaths matches 1.. run scoreboard players operation #Max State > @s Deaths
execute if score #Game SidebarTimer matches 421 as @a[scores={Deaths=1..}] unless score @s TopDeaths matches 1.. if score @s Deaths = #Max State run scoreboard players operation @s TopDeaths = @s Deaths
execute if score #Game SidebarTimer matches 421 unless entity @a[scores={TopDeaths=1..}] run scoreboard players set §7Пусто TopDeaths 0
execute if score #Game SidebarTimer matches 421 run scoreboard objectives setdisplay sidebar TopDeaths

execute if score #Game SidebarTimer matches 560.. run scoreboard players set #Game SidebarTimer 0

# 3. Начисление за убийства (+30) и штраф за смерти (-10)
execute as @a[scores={TempKills=1..}] run scoreboard players add @s Points 30
scoreboard players set @a[scores={TempKills=1..}] TempKills 0

execute as @a[scores={TempDeaths=1..}] run scoreboard players remove @s Points 10
execute as @a[scores={Points=..-1}] run scoreboard players set @s Points 0
scoreboard players set @a[scores={TempDeaths=1..}] TempDeaths 0

# 4. Проверка опоздавших игроков (вызывает подфункцию только если есть кто-то для сброса)
execute as @a unless score @s PlayerReset = #ResetCount State run function tourney:reset_late_player
