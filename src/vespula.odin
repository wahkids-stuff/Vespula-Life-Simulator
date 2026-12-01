package main

import rl "vendor:raylib"

Bee :: struct {
    pos:    rl.Vector2,
    speed:  f32,
    health: int,
    color:  rl.Color,
}
movecheck :: proc(bee:^Bee) {
    if rl.IsKeyDown(.W) {
        bee.pos.y -= bee.speed
    }
    if rl.IsKeyDown(.S) {
        bee.pos.y += bee.speed
    }
    if rl.IsKeyDown(.A) {
        bee.pos.x -= bee.speed
    }
    if rl.IsKeyDown(.D) {
        bee.pos.x += bee.speed
    }
}
draw_bee :: proc(b: Bee) {
    // Draws a circle centered at b.pos with a radius of 20
    rl.DrawCircleV(b.pos, 20, b.color)
}
main :: proc() {
    rl.SetConfigFlags({.WINDOW_RESIZABLE, .FULLSCREEN_MODE})

    rl.InitWindow(800, 600, "Vespula Life Simulator")
    defer rl.CloseWindow()

    rl.SetTargetFPS(60)
    //create player bee

    playerBee := Bee{
        pos    = {400, 300},
        speed  = 5,
        health = 100,
        color  = rl.YELLOW,
    }
    
    // Main loop
    for !rl.WindowShouldClose() {
        rl.BeginDrawing()
        rl.ClearBackground(rl.RAYWHITE)
        draw_bee(playerBee)
        movecheck(&playerBee)
        rl.DrawText("Hello from Odin!", 20, 20, 20, rl.DARKGRAY)
        
        rl.EndDrawing()
    }
}
