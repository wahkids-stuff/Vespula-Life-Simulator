package main

import rl "vendor:raylib"

main :: proc() {
    rl.SetConfigFlags({.WINDOW_RESIZABLE})
    rl.InitWindow(800, 600, "Vespula Life Simulator")
    defer rl.CloseWindow()

    rl.SetTargetFPS(60)

    // Main loop
    for !rl.WindowShouldClose() {
        rl.BeginDrawing()
        rl.ClearBackground(rl.RAYWHITE)
        
        rl.DrawText("Hello from Odin!", 20, 20, 20, rl.DARKGRAY)
        
        rl.EndDrawing()
    }
}
