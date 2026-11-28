#> zz.pl_impulse:cal/replace
# プレイヤーのモーションをセット
# @within
#   function zz.pl_impulse:**

## モーションを設定
    # 向きを取得する
    execute positioned 0.0 0.0 0.0 run tp 4fe002bb-0-0-0-1 ^ ^ ^1 ~ ~
    execute store result score @s pliS.rot_x run data get entity 4fe002bb-0-0-0-1 Rotation[0] 1000
    execute store result score @s pliS.rot_y run data get entity 4fe002bb-0-0-0-1 Rotation[1] 1000
    # ベクトルを取得する
    data modify storage pl_impulse:zz _.pos set from entity 4fe002bb-0-0-0-1 Pos
    execute store result score @s pliS.vec_x run data get storage pl_impulse:zz _.pos[0] 100
    execute store result score @s pliS.vec_y run data get storage pl_impulse:zz _.pos[1] 100
    execute store result score @s pliS.vec_z run data get storage pl_impulse:zz _.pos[2] 100
    # 強さを設定する
    execute store result score @s pliS.velocity run data get storage pl_impulse:zz in.velocity 1000
    scoreboard players add @s pliS.velocity 5
    scoreboard players operation @s pliS.velocity /= #c10 _
    execute if score @s pliS.velocity matches 1..255 store result storage pl_impulse:zz _.components."minecraft:enchantments"."zz.pl_impulse:impulse_001" int 1 run scoreboard players get @s pliS.velocity
    execute if score @s pliS.velocity matches 256..2550 store result storage pl_impulse:zz _.components."minecraft:enchantments"."zz.pl_impulse:impulse_01" int 0.1 run scoreboard players get @s pliS.velocity
    execute if score @s pliS.velocity matches 2551..25500 store result storage pl_impulse:zz _.components."minecraft:enchantments"."zz.pl_impulse:impulse_1" int 0.01 run scoreboard players get @s pliS.velocity