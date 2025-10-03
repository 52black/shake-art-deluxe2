if (live_call()) return live_result;

// 直接跳转到绘画房间，不需要等待点击
room_goto_next();

// 保留原有的计时器代码以防其他地方需要
checker_timer+=1/2;
spin_timer++;
if (checker_timer == 128) {
	checker_timer = 0;
}