{ config, pkgs, lib, ... }:

let
  # Use nixos-unstable for newer glibc, Neovim, etc.
  unstableTarball = fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz";
  unstable = import unstableTarball { config.allowUnfree = true; };


in
{
  # Use unstable nixpkgs globally so Home Manager doesn’t mix channels
  nixpkgs = {
    overlays = [
      (final: prev: {
        inherit (unstable) neovim vimPlugins tree-sitter;
      })
    ];
    config.allowUnfree = true;
  };

  home.username = "fep";
  home.homeDirectory = "/home/fep";
  home.stateVersion = "25.05";

  home.packages = with unstable; [
    fzf
		jq
		opencode
    ripgrep
		fd
		curl
		lazygit
		rsync
		lua-language-server
		pyright
		gopls
		rust-analyzer
		clang-tools
		bash-language-server
		nodejs_22
		gdb
		docker
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
		SHELL = "${pkgs.zsh}/bin/zsh";
		PATH   = "${config.home.homeDirectory}/.local/bin:${config.home.homeDirectory}/.nvm/versions/node/v16.13.2/bin:$PATH";


  };

  programs.neovim = {
    enable = true;
    # Ensure all plugins and runtime use the same derivation
    package = unstable.neovim-unwrapped;
		viAlias = true;
    vimAlias = true;
    withNodeJs = true;
    withPython3 = false;
    withRuby = false;

    extraPackages = with unstable; [ 
		tree-sitter
		];
    plugins = with unstable.vimPlugins; [
      lazy-nvim
      nvim-treesitter
    ];
  };

  programs.git = {
    enable = true;
	settings = {
		user = {
	    name = "marco.ybanez";
	    email = "marco.ybanez@tp-link.com";
		};
	};
  };

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    enableCompletion = true;
    shellAliases = {
      vim = "nvim";
      v = "nvim";
      vi = "nvim";
      update = "home-manager switch --impure";
    };



    oh-my-zsh = {
      enable = true;
      theme = "agnoster";
      plugins = [ "git" ];
    };

		initContent = ''
		PATH=$(print -lr -- $path | grep -v '^/nix/store/.*/python3.*/bin$' | paste -sd:)
		export PATH
		# --- Continue your existing setup ---
		if [[ ! -o interactive ]]; then
				return
		fi

		prompt_context() {
				local user=$(whoami)
				local host=$(hostname | cut -d'.' -f1)
				prompt_segment black default "%{%B%F{green}%}$user%{%f%b%}"
		}
		'';

    loginExtra = ''
      if [[ ! -o interactive ]]; then
        return
      fi
    '';
  };

  programs.tmux = {
    enable = true;
    mouse = true;
    keyMode = "vi";
    terminal = "xterm-256color";
		
  package = pkgs.tmux.overrideAttrs (old: {
    configureFlags = (old.configureFlags or []) ++ [ "--enable-passthrough" ];
  });
    extraConfig = ''

      ##### Truecolor + WezTerm integration #####
      set -g default-terminal "xterm-256color"

      # ✅ Required for OSC52 clipboard passthrough
      set -g allow-passthrough on
		  set -ga terminal-overrides ',*:Ms=\E]52;%p1%s;%p2%s\a'

      set -ga terminal-features 'xterm-256color:RGB'

      # === Titles & General ===
      set -g set-titles on
      set -g set-titles-string '#S:#I.#P #W'

      # === Basic Options ===
      set-window-option -g mode-keys vi
      unbind '"'
      unbind %

      ## Reload config
      bind r source-file ~/.tmux.conf

      # Start window numbering at 1
      set -g base-index 1
      setw -g pane-base-index 1

      # Prefix key and splits
      set -g prefix C-a
      bind | split-window -h -c "#{pane_current_path}"
      bind - split-window -v -c "#{pane_current_path}"
      bind N break-pane

      # Mouse support
      set -g mouse on

      # Notifications
      setw -g monitor-activity on
      set -g visual-activity on

      # Prevent renaming windows automatically
      set-option -g allow-rename off
			set-option -g set-clipboard on

      # === Smart pane switching with Vim awareness ===
      is_vim="ps -o state= -o comm= -t '#{pane_tty}' | grep -iqE '^[^TXZ ]+ +(\\S+\\/)?g?(view|n?vim?x?)(diff)?$'"
      bind-key -n 'C-h' if-shell "$is_vim" 'send-keys C-h'  'select-pane -L'
      bind-key -n 'C-j' if-shell "$is_vim" 'send-keys C-j'  'select-pane -D'
      bind-key -n 'C-k' if-shell "$is_vim" 'send-keys C-k'  'select-pane -U'
      bind-key -n 'C-l' if-shell "$is_vim" 'send-keys C-l'  'select-pane -R'
      if-shell '[ $(echo "$(tmux -V | cut -d" " -f2 | tr -d "[:alpha:]") < 3.0" | bc) -eq 1  ]' \
          "bind-key -n 'C-\\' if-shell \"$is_vim\" 'send-keys C-\\'  'select-pane -l'"
      if-shell '[ $(echo "$(tmux -V | cut -d" " -f2 | tr -d "[:alpha:]") >= 3.0" | bc) -eq 1  ]' \
          "bind-key -n 'C-\\' if-shell \"$is_vim\" 'send-keys C-\\\\' 'select-pane -l'"

      # Copy mode pane navigation
      bind-key -T copy-mode-vi 'C-h' select-pane -L
      bind-key -T copy-mode-vi 'C-j' select-pane -D
      bind-key -T copy-mode-vi 'C-k' select-pane -U
      bind-key -T copy-mode-vi 'C-l' select-pane -R
      bind-key -T copy-mode-vi 'C-\' select-pane -l

      # === Status bar ===
      set-option -g status-style bg=colour0
      set-option -g status-left " #{session_group} "
      set-option -g status-left-style bg=colour0,fg=colour0
      set-option -wg window-status-current-format " #{window_index} #{window_name} "
      set-option -wg window-status-current-style bg=colour202,fg=colour0
      set-option -wg window-status-format " #{window_index} #{window_name} "
      set-option -g pane-active-border-style fg=colour202
      set-option -g pane-border-style fg=colour0

      # === Resizing ===
      bind-key -n M-Up              resize-pane -U 2
      bind-key -n M-Down            resize-pane -D 2
      bind-key -n M-Left            resize-pane -L 2
      bind-key -n M-Right           resize-pane -R 2
      set -g repeat-time 1000

      # === Clock and performance ===
      set -g status-right "%a %d %b %I:%M %p"
      set -s escape-time 0
    '';
  };

  programs.home-manager.enable = true;
}

