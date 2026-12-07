{ config, pkgs, pkgsUnstable, ... }:

{
  home.username = "lachlan";
  home.homeDirectory = "/home/lachlan";
  home.sessionPath = [
    "${config.home.homeDirectory}/.local/bin"
  ];

  # GIT
  programs.git.enable = true;
  programs.git.settings.user.name = "lachlan";
  programs.git.settings.user.email = "lacjamram@gmail.com";

  # HYPRLAND RICE
  xdg.configFile."hypr/hyprland.lua".text = ''
    -- MONITOR
    hl.monitor({
      output = "DP-1",
      mode = "preferred",
      position = "0x0",
      scale = 2,
      bitdepth = 10,
      vrr = 2,
      cm = "srgb",
      sdr_eotf = "srgb",
      supports_wide_color = 1,
      supports_hdr = 1,
      sdrbrightness = 1.0,
      sdrsaturation = 1.0,
      sdr_min_luminance = 0.0,
      sdr_max_luminance = 595,
      min_luminance = 0.0,
      max_luminance = 595,
      max_avg_luminance = 595,
    })
    local function configure_monitor_scale()
    local monitor = hl.get_monitor("DP-1")
    if not monitor then
      return
    end
    local width = monitor.width
    local height = monitor.height
    local scale = monitor.scale
    local target_scale = nil
    if width == 3840 and height == 2160 then
      target_scale = 2
    elseif width == 1920 and height == 1080 then
      target_scale = 1
    end
    if target_scale and scale ~= target_scale then
      hl.monitor({
        output = "DP-1",
        scale = target_scale,
      })
    end
    end
    hl.on("hyprland.start", configure_monitor_scale)
    hl.on("monitor.layout_changed", configure_monitor_scale)
    hl.on("monitor.added", configure_monitor_scale)

    -- ENVIRONMENT VARIABLES
    hl.env("XCURSOR_SIZE", "32")
    hl.env("HYPRCURSOR_SIZE", "32")
    hl.env("DXVK_HDR", "1")
    hl.env("QT_QPA_PLATFORMTHEME", "qt5ct")
    hl.env("QT_STYLE_OVERRIDE", "Fusion")

    -- CONFIGURATION
    hl.config({
      -- RENDER
      render = {
        direct_scanout = 2,
        keep_unmodified_copy = 1,
        use_fp16 = 2,
        send_content_type = true
      },
      cursor = {
        no_hardware_cursors = false,
      },
      -- DESIGN
      general = {
        gaps_in = 0,
        gaps_out = 0,
        border_size = 0,
        col = {
          active_border = { colors = { "rgba(ffffffff)", "rgba(ffffffff)" }, angle = 45 },
          inactive_border = "rgba(ffffffff)",
        },
        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",
      },
      decoration = {
        rounding = 0,
        rounding_power = 1,
        active_opacity = 1,
        inactive_opacity = 1,
        fullscreen_opacity = 1,
        shadow = {
          enabled = false,
          range = 0,
          render_power = 1,
          color = "rgba(00000000)",
        },
        blur = {
          enabled = false,
          size = 0,
          passes = 0,
          new_optimizations = true,
          xray = false,
          vibrancy = 0,
        },
      },
      dwindle = {
        preserve_split = true,
      },
      master = {
        new_status = "master",
      },
      animations = {
        enabled = true,
      },
      -- INPUTS
      input = {
        kb_layout = "us",
        repeat_delay = 130,
        repeat_rate = 100,
        follow_mouse = 1,
        sensitivity = 0,
        accel_profile = "flat",
        emulate_discrete_scroll = 0,
        scroll_factor = 1.0,
      },
      -- MISC
      misc = {
        disable_hyprland_logo = true,
        force_default_wallpaper = 0,
        background_color = "rgb(000000)",
        disable_splash_rendering = true,
        session_lock_xray = true,
        session_lock_blur = false,
      },
      xwayland = {
        force_zero_scaling = true,
      },
    })

    -- ANIMATIONS
    hl.curve("easeOutQuint", {
      type = "bezier",
      points = {
        { 0.3, 0 },
        { 0.8, 0.15 },
      }
    })
    hl.curve("easeInQuint", {
      type = "bezier",
      points = {
        { 0.05, 0.7 },
        { 0.1, 1 },
      }
    })
    hl.curve("easeInOutCubic", {
      type = "bezier",
      points = {
        { 0.2, 0 },
        { 0.0, 1 },
      }
    })
    hl.animation({
      leaf = "global",
      enabled = true,
      speed = 2,
      bezier = "easeOutQuint"
    })
    hl.animation({
      leaf = "windows",
      enabled = true,
      speed = 2,
      bezier = "easeInOutCubic",
      style = "slide"
    })
    hl.animation({
      leaf = "windowsIn",
      enabled = true,
      speed = 2,
      bezier = "easeInOutCubic",
      style = "slide"
    })
    hl.animation({
      leaf = "windowsOut",
      enabled = true,
      speed = 2,
      bezier = "easeInOutCubic",
      style = "slide"
    })
    hl.animation({
      leaf = "windowsMove",
      enabled = true,
      speed = 2,
      bezier = "easeInOutCubic"
    })
    hl.animation({
      leaf = "fade",
      enabled = true,
      speed = 2,
      bezier = "easeOutQuint"
    })
    hl.animation({
      leaf = "fadeIn",
      enabled = true,
      speed = 2,
      bezier = "easeOutQuint"
    })
    hl.animation({
      leaf = "fadeOut",
      enabled = true,
      speed = 2,
      bezier = "easeInQuint"
    })
    hl.animation({
      leaf = "fadeSwitch",
      enabled = true,
      speed = 2,
      bezier = "easeOutQuint"
    })
    hl.animation({
      leaf = "workspaces",
      enabled = true,
      speed = 3,
      bezier = "easeInOutCubic",
      style = "slide"
    })
    hl.animation({
      leaf = "workspacesIn",
      enabled = true,
      speed = 3,
      bezier = "easeInOutCubic",
      style = "slide"
    })
    hl.animation({
      leaf = "workspacesOut",
      enabled = true,
      speed = 3,
      bezier = "easeInOutCubic",
      style = "slide"
    })
    hl.animation({
      leaf = "specialWorkspace",
      enabled = true,
      speed = 3,
      bezier = "easeOutQuint",
      style = "slidefadevert"
    })
    hl.animation({
      leaf = "specialWorkspaceIn",
      enabled = true,
      speed = 3,
      bezier = "easeOutQuint",
      style = "slidefadevert"
    })
    hl.animation({
      leaf = "specialWorkspaceOut",
      enabled = true,
      speed = 3,
      bezier = "easeInQuint",
      style = "slidefadevert"
    })
    hl.animation({
      leaf = "layers",
      enabled = true,
      speed = 3,
      bezier = "easeOutQuint"
    })
    hl.animation({
      leaf = "layersIn",
      enabled = true,
      speed = 3,
      bezier = "easeOutQuint",
      style = "slide"
    })
    hl.animation({
      leaf = "layersOut",
      enabled = true,
      speed = 3,
      bezier = "easeInQuint",
      style = "slide"
    })
    hl.animation({
      leaf = "fadeLayersIn",
      enabled = true,
      speed = 2,
      bezier = "easeOutQuint"
    })
    hl.animation({
      leaf = "fadeLayersOut",
      enabled = true,
      speed = 2,
      bezier = "easeInQuint"
    })
    hl.animation({
      leaf = "border",
      enabled = true,
      speed = 2,
      bezier = "easeOutQuint"
    })
    hl.animation({
      leaf = "zoomFactor",
      enabled = true,
      speed = 2,
      bezier = "easeOutQuint"
    })

    -- KEYBINDS
    local mainMod = "SUPER"
    hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd("ghostty"))
    hl.bind(mainMod .. " + Q", hl.dsp.window.close())
    hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("spotify --enable-smooth-scrolling"))
    hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("ghostty --class=' .. ghosttyClass .. ' -e yazi"))
    hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
    hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))
    hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("librewolf"))
    hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = 0 }))
    hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("discord"))
    hl.bind(mainMod .. " + SHIFT + O", hl.dsp.exec_cmd("libreoffice"))
    hl.bind(mainMod .. " + G", hl.dsp.exec_cmd("gimp"))
    hl.bind(mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("QT_QPA_PLATFORM=xcb davinci-resolve-studio"))
    hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("obs"))
    hl.bind(mainMod .. " + SHIFT + L", hl.dsp.exec_cmd("lact"))
    hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("ghostty --class=com.lachlan.floating_mixer -e pulsemixer"))
    hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd("easyeffects"))
    hl.bind(mainMod .. " + O", hl.dsp.exec_cmd("obsidian --enable-smooth-scrolling"))
    hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("keepassxc"))
    hl.bind(mainMod .. " + INSERT", hl.dsp.exec_cmd("hyprshot -m window"))
    hl.bind(mainMod .. " + CTRL + X", hl.dsp.exec_cmd("hyprctl kill"))
    hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("ghostty --class=com.lachlan.floating_mixer -e tty-clock"))
    hl.bind(mainMod .. " + SHIFT + F", hl.dsp.exec_cmd("filelight"))
    hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("exodus"))
    hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("lunarclient"))
    hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("steam"))
    hl.bind(mainMod .. " + CONTROL + ALT + SHIFT + L", hl.dsp.exec_cmd([[bash -c 'ghostty --fullscreen=true -e unimatrix -ans 98 -c red & pid=$!; cleanup(){ kill "$pid" 2>/dev/null || true; wait "$pid" 2>/dev/null || true; }; trap cleanup EXIT; sleep 0.1; hyprlock --no-fade-in']]))
    hl.bind(mainMod .. " + CONTROL + O", hl.dsp.exec_cmd("osu!"))
    hl.bind(mainMod .. " + CONTROL + P", hl.dsp.exec_cmd("prismlauncher"))
    hl.bind(mainMod .. " + CONTROL + L", hl.dsp.exec_cmd("lutris"))
    hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
    hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
    hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
    hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))
    for i = 1, 9 do
        hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
        hl.bind(mainMod .. " + ALT + " .. i, hl.dsp.window.move({ workspace = i }))
    end
    hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = 10 }))
    hl.bind(mainMod .. " + ALT + 0", hl.dsp.window.move({ workspace = 10 }))
    hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
    hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
    hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
    hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
    hl.bind(mainMod .. " + Page_Up", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 2%+"), { locked = true, repeating = true })
    hl.bind(mainMod .. " + Page_Down", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%-"), { locked = true, repeating = true })
    hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })
    hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })
    hl.bind(mainMod .. " + SHIFT + Page_Up", hl.dsp.exec_cmd("ddcutil -b 10 setvcp 10 + 20"), { locked = true, repeating = true })
    hl.bind(mainMod .. " + SHIFT + Page_Down", hl.dsp.exec_cmd("ddcutil -b 10 setvcp 10 - 20"), { locked = true, repeating = true })
    hl.bind(mainMod .. " + F12", hl.dsp.exec_cmd("playerctl next"), { locked = true })
    hl.bind(mainMod .. " + F11", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
    hl.bind(mainMod .. " + F10", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
    hl.bind(mainMod .. " + SHIFT + UP", hl.dsp.window.swap({ direction = "up" }))
    hl.bind(mainMod .. " + SHIFT + DOWN", hl.dsp.window.swap({ direction = "down" }))
    hl.bind(mainMod .. " + SHIFT + LEFT", hl.dsp.window.swap({ direction = "left" }))
    hl.bind(mainMod .. " + SHIFT + RIGHT", hl.dsp.window.swap({ direction = "right" }))

    -- EXEC-ONCE
    hl.on("hyprland.start", function()
        hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")
        hl.exec_cmd("otd-daemon")
    end)
  '';
  programs.hyprlock = {
    enable = true;
    package = pkgsUnstable.hyprlock;
    settings = {
      general = {
        hide_cursor = true;
        ignore_empty_input = true;
      };
      animations = {
        enabled = false;
      };
    };
  };

  # THEMES
  dconf.enable = true;
  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      gtk-theme = "Adwaita-dark";
      icon-theme = "Adwaita";
      cursor-theme = "Adwaita";
      cursor-size = 32;
    };
  };

  # GTK
  gtk = {
    enable = true;
    colorScheme = "dark";
    gtk3 = {
      extraConfig = {
        gtk-application-prefer-dark-theme = true;
      };
      extraCss = ''
        @define-color theme_bg_color #000000;
        @define-color theme_fg_color #ffffff;
        @define-color theme_base_color #000000;
        @define-color theme_text_color #ffffff;
        @define-color theme_selected_bg_color #2d3f76;
        @define-color theme_selected_fg_color #ffffff;
        @define-color theme_unfocused_bg_color #000000;
        @define-color theme_unfocused_fg_color #ffffff;
        @define-color accent_color #82aaff;
        @define-color destructive_color #ff757f;
        @define-color success_color #c3e88d;
        @define-color warning_color #ffc777;
        window,
        .background {
          background-color: #000000;
          color: #ffffff;
        }
        headerbar,
        .titlebar,
        toolbar {
          background-color: #000000;
          background-image: none;
          color: #ffffff;
        }
        entry,
        textview,
        treeview.view,
        .view {
          background-color: #000000;
          color: #ffffff;
          caret-color: #ffffff;
        }
        button {
          background-color: #0b0d18;
          background-image: none;
          color: #ffffff;
          border-color: #444a73;
        }
        button:hover {
          background-color: #151a2e;
        }
        *:selected {
          background-color: #2d3f76;
          color: #ffffff;
        }
        placessidebar,
        placessidebar.sidebar,
        placessidebar .view {
          background-color: #000000;
          color: #ffffff;
        }
        placessidebar row {
          background-color: #000000;
          color: #ffffff;
        }
        placessidebar row:hover {
          background-color: #151a2e;
          color: #ffffff;
        }
        placessidebar row:selected {
          background-color: #2d3f76;
          color: #ffffff;
        }
        placessidebar row:selected label {
          color: #ffffff;
        }
        .lutris-sidebar,
        .lutris-sidebar row,
        .lutris-sidebar row > box,
        .lutris-sidebar header {
          background-color: #080a14;
          background-image: none;
          color: #ffffff;
        }
        .lutris-sidebar label,
        .lutris-sidebar image {
          color: #ffffff;
        }
        .lutris-sidebar row:hover,
        .lutris-sidebar row:hover > box {
          background-color: #151a2e;
          background-image: none;
        }
        .lutris-sidebar row:selected,
        .lutris-sidebar row:selected > box {
          background-color: #2d3f76;
          background-image: none;
          color: #ffffff;
        }
        .lutris-sidebar row:selected label {
          color: #ffffff;
        }
        .lutris-sidebar header label {
          color: #828bb8;
        }
      '';
    };
    gtk4 = {
      extraCss = ''
        @define-color window_bg_color #000000;
        @define-color window_fg_color #ffffff;
        @define-color view_bg_color #000000;
        @define-color view_fg_color #ffffff;
        @define-color headerbar_bg_color #000000;
        @define-color headerbar_fg_color #ffffff;
        @define-color sidebar_bg_color #080a14;
        @define-color sidebar_fg_color #ffffff;
        @define-color card_bg_color #0b0d18;
        @define-color card_fg_color #ffffff;
        @define-color popover_bg_color #0b0d18;
        @define-color popover_fg_color #ffffff;
        @define-color dialog_bg_color #000000;
        @define-color dialog_fg_color #ffffff;
        @define-color accent_bg_color #82aaff;
        @define-color accent_fg_color #000000;
        @define-color accent_color #82aaff;
        @define-color destructive_color #ff757f;
        @define-color success_color #c3e88d;
        @define-color warning_color #ffc777;
        @define-color error_color #ff757f;
        @define-color borders #444a73;
        window,
        .background {
          background-color: #000000;
          color: #ffffff;
        }
        headerbar,
        .titlebar {
          background-color: #000000;
          color: #ffffff;
        }
        entry,
        textview,
        .view,
        listview,
        gridview {
          background-color: #000000;
          color: #ffffff;
        }
        button {
          background-color: #0b0d18;
          background-image: none;
          color: #ffffff;
          border-color: #444a73;
        }
        button:hover {
          background-color: #151a2e;
        }
        *:selected {
          background-color: #2d3f76;
          color: #ffffff;
        }
        placessidebar.sidebar,
        placessidebar.sidebar > viewport,
        placessidebar.sidebar list,
        placessidebar.sidebar row {
          background-color: #000000;
          color: #ffffff;
        }
        placessidebar.sidebar label,
        placessidebar.sidebar image {
          color: #ffffff;
        }
        placessidebar.sidebar row:hover {
          background-color: #151a2e;
          color: #ffffff;
        }
        placessidebar.sidebar row:selected {
          background-color: #2d3f76;
          color: #ffffff;
        }
        placessidebar.sidebar row:selected label {
          color: #ffffff;
        }
        .lutris-sidebar,
        .lutris-sidebar row,
        .lutris-sidebar row > box,
        .lutris-sidebar header {
          background-color: #080a14;
          background-image: none;
          color: #ffffff;
        }
        .lutris-sidebar label,
        .lutris-sidebar image {
          color: #ffffff;
        }
        .lutris-sidebar row:hover,
        .lutris-sidebar row:hover > box {
          background-color: #151a2e;
          background-image: none;
        }
        .lutris-sidebar row:selected,
        .lutris-sidebar row:selected > box {
          background-color: #2d3f76;
          background-image: none;
          color: #ffffff;
        }
        .lutris-sidebar row:selected label {
          color: #ffffff;
        }
        .lutris-sidebar header label {
          color: #828bb8;
        }
    '';
    };
  };
  xdg.configFile."gtk-3.0/gtk.css".force = true;
  xdg.configFile."gtk-4.0/gtk.css".force = true;
  xdg.configFile."qtct/tokyo-night-oled.conf".text = ''
    [ColorScheme]
    active_colors=#ffffffff, #ff000000, #ff444a73, #ff2f334d, #ff000000, #ff1b1d2b, #ffffffff, #ffffffff, #ffffffff, #ff000000, #ff000000, #ff000000, #ff2d3f76, #ffffffff, #ff82aaff, #ffc099ff, #ff080a14, #ffffffff, #ff0b0d18, #ffffffff, #ff828bb8, #ff82aaff
    inactive_colors=#ffffffff, #ff000000, #ff444a73, #ff2f334d, #ff000000, #ff1b1d2b, #ffffffff, #ffffffff, #ffffffff, #ff000000, #ff000000, #ff000000, #ff2d3f76, #ffffffff, #ff82aaff, #ffc099ff, #ff080a14, #ffffffff, #ff0b0d18, #ffffffff, #ff828bb8, #ff82aaff
    disabled_colors=#ff666b86, #ff000000, #ff2f334d, #ff1b1d2b, #ff000000, #ff080a14, #ff666b86, #ffffffff, #ff666b86, #ff000000, #ff000000, #ff000000, #ff1b2749, #ffffffff, #ff6577a8, #ff8570a6, #ff080a14, #ff666b86, #ff0b0d18, #ff828bb8, #ff666b86, #ff6577a8
  '';
  xdg.dataFile."color-schemes/TokyoNightMoonOLED.colors".text = ''
    [General]
    Name=Tokyo Night Moon OLED
    ColorScheme=TokyoNightMoonOLED
    [Colors:Window]
    BackgroundNormal=0,0,0
    BackgroundAlternate=11,13,24
    ForegroundNormal=255,255,255
    ForegroundInactive=130,139,184
    ForegroundActive=255,255,255
    ForegroundLink=134,225,252
    ForegroundVisited=192,153,255
    ForegroundNegative=255,117,127
    ForegroundNeutral=255,199,119
    ForegroundPositive=195,232,141
    DecorationFocus=130,170,255
    DecorationHover=130,170,255
    [Colors:View]
    BackgroundNormal=0,0,0
    BackgroundAlternate=11,13,24
    ForegroundNormal=255,255,255
    ForegroundInactive=130,139,184
    ForegroundActive=255,255,255
    ForegroundLink=134,225,252
    ForegroundVisited=192,153,255
    ForegroundNegative=255,117,127
    ForegroundNeutral=255,199,119
    ForegroundPositive=195,232,141
    DecorationFocus=130,170,255
    DecorationHover=130,170,255
    [Colors:Button]
    BackgroundNormal=11,13,24
    BackgroundAlternate=21,26,46
    ForegroundNormal=255,255,255
    ForegroundInactive=130,139,184
    ForegroundActive=255,255,255
    ForegroundLink=134,225,252
    ForegroundVisited=192,153,255
    DecorationFocus=130,170,255
    DecorationHover=130,170,255
    [Colors:Selection]
    BackgroundNormal=45,63,118
    BackgroundAlternate=45,63,118
    ForegroundNormal=255,255,255
    ForegroundInactive=255,255,255
    ForegroundActive=255,255,255
    ForegroundLink=134,225,252
    ForegroundVisited=192,153,255
    DecorationFocus=130,170,255
    DecorationHover=130,170,255
    [Colors:Tooltip]
    BackgroundNormal=11,13,24
    BackgroundAlternate=0,0,0
    ForegroundNormal=255,255,255
    ForegroundInactive=130,139,184 
    ForegroundActive=255,255,255
    ForegroundLink=134,225,252
    ForegroundVisited=192,153,255
    DecorationFocus=130,170,255
    DecorationHover=130,170,255
  '';

  # QT
  qt = {
    enable = true;
    platformTheme.name = "qtct";
    style.name = "Fusion";
    kde.settings.kdeglobals.General.ColorScheme = "TokyoNightMoonOLED";
    qt5ctSettings = {
      Appearance = {
        custom_palette = true;
        color_scheme_path =
          "${config.xdg.configHome}/qtct/tokyo-night-oled.conf";
        style = "Fusion";
      };
    };
    qt6ctSettings = {
      Appearance = {
        custom_palette = true;
        color_scheme_path =
          "${config.xdg.configHome}/qtct/tokyo-night-oled.conf";
        style = "Fusion";
      };
    };
  };

  # CURSOR
  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;
    name = "Adwaita";
    package = pkgs.adwaita-icon-theme;
    size = 32;
  };
  home.sessionVariables = {
    ANI_CLI_QUALITY = "best";
  };

  # HOME PACKAGES
  home.packages = with pkgs; [
    gnome-themes-extra
    adwaita-qt
    adwaita-icon-theme
    dconf
    qt6Packages.qt6ct
    papirus-icon-theme
  ];

  # TERMINAL
  programs.ghostty = {
    enable = true;
    package = pkgsUnstable.ghostty;
    settings = {
      confirm-close-surface = false;
      background = "#000000";
      foreground = "#ffffff";
      cursor-color = "#ffffff";
      selection-background = "#2d3f76";
      selection-foreground = "#ffffff";
      palette = [
        "0=#000000"
        "1=#ff757f"
        "2=#c3e88d"
        "3=#ffc777"
        "4=#82aaff"
        "5=#c099ff"
        "6=#86e1fc"
        "7=#ffffff"
        "8=#444a73"
        "9=#ff757f"
        "10=#c3e88d"
        "11=#ffc777"
        "12=#82aaff"
        "13=#c099ff"
        "14=#86e1fc"
        "15=#ffffff"
      ];
      window-theme = "ghostty";
      window-titlebar-background = "#000000";
      window-titlebar-foreground = "#ffffff";
      gtk-custom-css = "${config.xdg.configHome}/ghostty/gtk.css";
      working-directory = "home";
      window-inherit-working-directory = false;
      tab-inherit-working-directory = false;
      split-inherit-working-directory = false;
    };
  };

  # MPV
  programs.mpv = {
    enable = true;
    config = {
      vo = "gpu-next";
      target-colorspace-hint = "yes";
      target-colorspace-hint-mode = "target";
      target-prim = "bt.709";
      target-gamut = "bt.709";
      target-trc = "srgb";
    };
  };

  # FASTFETCH
  programs.fastfetch = {
    enable = true;
    package = pkgsUnstable.fastfetch;
    settings = {
      logo = {
        source = "NixOS2";
        padding = {
          top = 0;
          right = 2;
        };
    };
    display = {
      separator = " > ";
      color = {
        keys = "cyan";
        title = "blue";
      };
    };
      modules = [
        "title"
        "separator"
        {
          type = "os";
          key = "Distro";
          format = "{name} {version}";
        }
        "kernel"
        {
          type = "display";
          key = "Monitor";
          format = "{width}x{height} {refresh-rate}Hz OLED";
        }
        "board"
        "cpu"
        {
          type = "custom";
          key = "GPU";
          format = "Sapphire Nitro+ RX 9070 XT OC";
        }
        {
          type = "custom";
          key = "Codecs";
          format = "MJPEG, H.264, H.265, VP9, AV1";
        }
        {
          type = "custom";
          key = "Drivers";
          format = "ROCm ${pkgs.rocmPackages.clr.version} | Mesa ${pkgs.mesa.version}";
        }
        "memory"
        "disk"
        "break"
        "colors"
      ];
    };
  };
  
  # YAZI
  programs.yazi = {
    enable = true;
    package = pkgsUnstable.yazi;
    theme = {
      tabs = {
        sep_inner = {
          open = "▐";
          close = "▐";
        };
        sep_outer = {
          open = "▐";
          close = "▐";
        };
      };
      indicator = {
        padding = {
          open = "▐";
          close = "▌";
        };
      };
      status = {
        sep_left = {
          open = "";
          close = "";
        };
        sep_right = {
          open = "";
          close = "";
        };
      };
      which.border_set = { as = "plain"; };
      confirm.border_set = { as = "plain"; };
      spot.border_set = { as = "plain"; };
      notify.border_set = { as = "plain"; };
      pick.border_set = { as = "plain"; };
      input.border_set = { as = "plain"; };
      cmp.border_set = { as = "plain"; };
      tasks.border_set = { as = "plain"; };
      help.border_set = { as = "plain"; };
    };
  };

  programs.btop = {
    enable = true;
    settings = {
      color_theme = "TTY";
      update_ms = 150;
      rounded_corners = false;
    };
  };
  xdg.configFile."btop/btop.conf".force = true;

  # HOME VERSION
  home.stateVersion = "26.11";
}
