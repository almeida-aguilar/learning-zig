const rl = @cImport({
    @cInclude("raylib.h");
});

pub fn main() void {
    const screenWidth: i16 = 800;
    const screenHeight: i16 = 450;

    rl.InitWindow(screenWidth, screenHeight, "reylib [core] example - delta time");
    defer rl.CloseWindow();

    var currentFps: i32 = 60;

    var deltaCircle: rl.Vector2 = .{ .x = 0, .y = @as(f32, @floatFromInt(screenHeight)) / 3.0 };
    var frameCircle: rl.Vector2 = .{ .x = 0, .y = @as(f32, @floatFromInt(screenHeight)) * (2.0 / 3.0) };

    const speed: f32 = 10.0;
    const circleRadius: f32 = 32.0;

    rl.SetTargetFPS(currentFps);

    while (!rl.WindowShouldClose()) {
        const mouseWheel: f32 = rl.GetMouseWheelMove();
        if (mouseWheel != 0) {
            currentFps += @as(i32, @intFromFloat(mouseWheel));
            if (currentFps < 0) {
                currentFps = 0;
            }
            if (currentFps >= 255) {
                currentFps = 255;
            }

            rl.SetTargetFPS(currentFps);
        }

        deltaCircle.x += rl.GetFrameTime() * 6.0 * speed;
        frameCircle.x += 0.1 * speed;

        if (deltaCircle.x > screenWidth) {
            deltaCircle.x = 0;
        }
        if (frameCircle.x > screenWidth) {
            frameCircle.x = 0;
        }

        if (rl.IsKeyPressed(rl.KEY_R)) {
            deltaCircle.x = 0;
            frameCircle.x = 0;
        }

        rl.BeginDrawing();

        rl.ClearBackground(rl.RAYWHITE);

        rl.DrawCircleV(deltaCircle, circleRadius, rl.RED);
        rl.DrawCircleV(frameCircle, circleRadius, rl.BLUE);

        var fpsText: [*:0]const u8 = "";

        if (currentFps <= 0) {
            fpsText = rl.TextFormat("FPS: unlimited (%i)", rl.GetFPS());
        } else {
            fpsText = rl.TextFormat("FPS: %i (target: %i)", rl.GetFPS(), currentFps);
        }

        rl.DrawText(fpsText, 10, 10, 20, rl.DARKGRAY);
        rl.DrawText(rl.TextFormat("Frame time: %02.02f ms", rl.GetFrameTime()), 10, 30, 20, rl.DARKGRAY);
        rl.DrawText("Use the scroll wheel to change the fps limit, r to reset", 10, 50, 20, rl.DARKGRAY);

        rl.DrawText("FUNC: x += GetFrameTime()*speed", 10, 90, 20, rl.RED);
        rl.DrawText("FUNC: x += speed", 10, 240, 20, rl.BLUE);

        rl.EndDrawing();
    }
}
