if (live_call()) return live_result;

// 注释掉启动界面显示，直接跳过
/*
draw_set_font(munro);
draw_set_color(c_orange);
draw_set_halign(fa_center);
draw_text_ext_transformed(1366/2, 768/2-200, "点击开始!!", 1, 500, 3, 3, sin(spin_timer/45)*10);
draw_text_ext_transformed(1366/2, 768/2, "由 nokoi 用心制作", 1, 500, 3, 3, -sin(spin_timer/45)*10);
*/
