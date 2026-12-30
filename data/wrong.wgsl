// Far out, the world is not as it should be. `w.own.x` says how much of it is wrong.

// It is not where it should be. No piece goes farther than 6.4: `loose` in looks.json.
fn own_place(p: vec3<f32>, is_ground: bool) -> vec3<f32> {
    let g = w.own.x;
    if (g < 0.02 || !is_ground) { return p; }
    let far = smoothstep(24.0, 90.0, distance(p, w.eye.xyz));
    let slab = floor(p.y * 0.25);
    let beat = floor(w.eye.w * 3.0);
    let h = hash3(vec3<f32>(slab, beat, floor(p.x / 48.0) + floor(p.z / 48.0) * 7.0));
    return p + vec3<f32>(h - 0.5, 0.0, fract(h * 7.3) - 0.5) * step(1.0 - g * 0.32, h) * g * far * 9.0;
}

// What the world has forgotten is only a pattern.
fn own_color(color: vec3<f32>, cell: vec3<f32>, at: vec3<f32>, is_ground: bool) -> vec3<f32> {
    let g = w.own.x;
    if (g <= 0.05 || !is_ground || hash3(floor(cell * 0.25) + 3.0) >= g * g * 0.028) { return color; }
    let check = (i32(cell.x) + i32(cell.y) + i32(cell.z)) & 1;
    return select(vec3<f32>(0.012, 0.010, 0.016), vec3<f32>(0.55, 0.02, 0.45), check == 0);
}

// Holes in the sky, and stars that are not stars.
fn own_sky(way: vec3<f32>, is_mirrored: bool) -> vec3<f32> {
    let color = usual_sky(way, is_mirrored);
    let g = w.own.x;
    if (g <= 0.02) { return color; }
    let cell = floor(way / max(max(abs(way.x), abs(way.y)), abs(way.z)) * 35.99);
    let h = hash3(cell + floor(w.eye.w * 0.7) * step(0.93, hash3(cell * 1.7)));
    return mix(color, vec3<f32>(0.0), step(1.0 - g * g * 0.03, h)) + vec3<f32>(0.9, 0.2, 0.7) * step(0.9988, h) * g * 1.5;
}

// Blocks of the picture jump, and its lines tremble.
fn own_uv(uv: vec2<f32>) -> vec2<f32> {
    // `w.own.y` tears it in broad strips, for a moment.
    let torn = w.own.y;
    if (torn > 0.02) {
        let strip = hash3(vec3<f32>(floor(uv.y * 26.0), floor(w.eye.w * 24.0), 5.0));
        return vec2<f32>(uv.x + (fract(strip * 9.7) - 0.5) * step(1.0 - torn * 0.55, strip) * 0.14 * torn, uv.y);
    }
    let g = w.own.x;
    if (g <= 0.02) { return uv; }
    let beat = floor(w.eye.w * 9.0);
    let h = hash3(vec3<f32>(floor(uv * vec2<f32>(18.0, 34.0)), beat));
    let quake = step(0.86, hash3(vec3<f32>(beat, 3.0, 1.0)));
    let x = uv.x + (h - 0.5) * step(1.0 - g * 0.10, h) * quake * 0.10;
    return vec2<f32>(x + (hash3(vec3<f32>(floor(uv.y * 220.0), beat, 9.0)) - 0.5) * 0.004 * g * g, uv.y);
}

fn own_picture(color: vec3<f32>, uv: vec2<f32>, pixel: vec2<i32>) -> vec3<f32> {
    if (w.own.x <= 0.02) { return color; }
    return color * (1.0 - 0.10 * w.own.x * f32(pixel.y & 1));
}
