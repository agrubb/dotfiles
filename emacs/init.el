(add-to-list 'load-path "~/.emacs.d/lisp")

(setq custom-file (locate-user-emacs-file "custom.el"))
(load custom-file :no-error-if-file-is-missing)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; Set up the package manager
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(require 'package)
(package-initialize)

(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/"))

(when (< emacs-major-version 29)
  (unless (package-installed-p 'use-package)
    (unless package-archive-contents
      (package-refresh-contents))
    (package-install 'use-package)))

(add-to-list 'display-buffer-alist
             '("\\`\\*\\(Warnings\\|Compile-Log\\)\\*\\'"
               (display-buffer-no-window)
               (allow-no-window . t)))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; Theming
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(setq-default frame-background-mode 'dark)
(setq-default terminal-background-mode `dark)

(add-to-list 'custom-theme-load-path "~/dotfiles/emacs-color-theme-solarized")

(defvar using-solarized-theme-p t "A variable to track whether we are using the solarized theme or a default 16 color one")

(defun use-solarized-theme ()
  (interactive) ; Make the function available as a command
  (progn
    (load-theme 'solarized t)
    (setq using-solarized-theme-p t)
    (message "Setting theme to solarized")))

(defun use-base16-theme ()
  (interactive) ; Make the function available as a command
  (progn
    (use-package base16-theme
      :ensure t
      :config
      (load-theme 'base16-gruvbox-dark-medium t))
    (setq using-solarized-theme-p nil)
    (message "Setting theme to ANSI-compatible base16-gruvbox-dark-medium")))

(defun toggle-my-theme ()
  (interactive)
  (if using-solarized-theme-p
      (use-base16-theme)
    (use-solarized-theme)))

(use-solarized-theme)

;; Those three belong in the early-init.el, but I am putting them here
;; for convenience.  If the early-init.el exists in the same directory
;; as the init.el, then Emacs will read+evaluate it before moving to
;; the init.el.
(menu-bar-mode 1)
(scroll-bar-mode 1)
(tool-bar-mode -1)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Generic settings
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(setq-default tab-width 2)
(setq-default indent-tabs-mode nil)
(setq-default column-number-mode t)
(setq-default show-trailing-whitespace t)
