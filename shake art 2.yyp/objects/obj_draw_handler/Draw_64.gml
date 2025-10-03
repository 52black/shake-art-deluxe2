if (live_call()) return live_result;

if (surface_exists(guiSurface)) {
	draw_surface_ext(guiSurface, 0, 0, 1, 1, 0, c_white, 1);
	surface_set_target(guiSurface);
	
	draw_clear_alpha(0,0);
	draw_set_color(make_color_hsv(255 - hue, 255 - sat, 255 - val));
	draw_rectangle(43, 372, 298, 432, false); // 向下移动20像素
	for (i = 0; i < array_length(settings_line.x_draw)-1; i++) {
		draw_line_width_color(settings_line.x_draw[i], settings_line.y_draw[i], settings_line.x_draw[i+1], settings_line.y_draw[i+1], line_thickness, color, color);
		draw_circle_color(settings_line.x_draw[i], settings_line.y_draw[i], line_thickness/2, color, color, false);
		draw_circle_color(settings_line.x_draw[i+1], settings_line.y_draw[i+1], line_thickness/2, color, color, false);
	}
	draw_set_color(c_gray);
	draw_rectangle(0, 0, 342, 372, false); // 向下移动20像素
	draw_rectangle(0, 372, 43, 432, false); // 向下移动20像素
	draw_rectangle(298, 372, 342, 432, false); // 向下移动20像素
	draw_rectangle(0, 432, 342, 768, false); // 向下移动20像素
	
	// AGPL License compliance - 源代码链接
	draw_set_font(munro);
	draw_set_color(c_black);
	draw_text(6, 6, "源代码");
	draw_set_color(c_white);
	draw_text(5, 5, "源代码");
	
	// 检查鼠标是否悬停在"Source"文本上
	if (mouse_x >= 5 && mouse_x <= 5 + string_width("源代码") && mouse_y >= 5 && mouse_y <= 5 + string_height("Source")) {
		// 悬停时显示下划线效果
		draw_set_color(c_white);
		draw_line(5, 18, 5 + string_width("源代码"), 18);
		
		// 点击时打开GitHub链接
		if (mouse_check_button_pressed(mb_left)) {
			url_open("https://github.com/52black/shake-art-deluxe2");
		}
	}
	
	surface_reset_target();
} else {
	guiSurface = surface_create(900, 768);
}