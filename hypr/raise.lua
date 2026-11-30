-- omext core: a floating window that gets the focus comes to the front.
--
-- Hyprland gives the focus to a window that asks for it (misc.focus_on_activate),
-- such as the browser when a link is clicked in another app, but leaves it where
-- it is in the stack: on a floating workspace it stays hidden behind the window
-- that was on top. A click raises a window already; this does the same for every
-- other way one gets the focus. (A window's dialogs still go over it after:
-- hypr/dialogs.lua puts them there a moment later.)
hl.on("window.active", function(window)
  if window and window.floating then
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top", window = window }))
  end
end)
