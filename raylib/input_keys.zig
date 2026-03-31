const rl = @cImport({
    @cInclude("raylib.h");
});

pub fn main() void {
    const screenWidth: i16 = 800;
    const screenHeight: i16 = 450;

    rl.InitWindow(screenWidth, screenHeight, "raylib [core] example - input keys");
    defer rl.CloseWindow();

    var ballPosition: rl.Vector2 = .{ .x = @as(f32, @floatFromInt(screenWidth / 2)), .y = @as(f32, @floatFromInt(screenHeight / 2)) };

    rl.SetTargetFPS(60);

    while (!rl.WindowShouldClose()) {
        const deltaTime: f32 = rl.GetFrameTime();

        if (rl.IsKeyDown(rl.KEY_D)) {
            ballPosition.x += deltaTime * 120.0;
        }
        if (rl.IsKeyDown(rl.KEY_A)) {
            ballPosition.x -= deltaTime * 120.0;
        }
        if (rl.IsKeyDown(rl.KEY_W)) {
            ballPosition.y -= deltaTime * 120.0;
        }
        if (rl.IsKeyDown(rl.KEY_S)) {
            ballPosition.y += deltaTime * 120.0;
        }

        rl.BeginDrawing();

        rl.ClearBackground(rl.RAYWHITE);
        rl.DrawText("move the ball with arrow keys", 10, 10, 20, rl.DARKGRAY);
        rl.DrawCircleV(ballPosition, 50, rl.MAROON);

        rl.EndDrawing();
    }
}
