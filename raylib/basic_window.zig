const rl = @cImport({
    @cInclude("raylib.h");
});

pub fn main() void {
    const screenWidth: i16 = 800;
    const screenHeight: i16 = 450;

    rl.InitWindow(screenWidth, screenHeight, "raylib [core] example - basic window");
    defer rl.CloseWindow();
    rl.SetTargetFPS(60);

    while (!rl.WindowShouldClose()) {
        rl.BeginDrawing();
        rl.ClearBackground(rl.RAYWHITE);
        rl.DrawText("Congrast!, You created your first window", 190, 200, 20, rl.LIGHTGRAY);
        rl.EndDrawing();
    }
}
