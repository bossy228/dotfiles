(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(load custom-file 'noerror)

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
;;(package-initialize)
;;(package-refresh-contents)
(require 'use-package)
(setq
 use-package-always-ensure t
 use-package-verbose t)

(tool-bar-mode -1)
(menu-bar-mode -1)

(scroll-bar-mode -1)

(setq display-line-numbers-type 'relative)

(electric-indent-mode -1)

(setq ring-bell-function 'ignore)

(setq make-backup-files nil)   ; Stop creating ~ backup files
(setq auto-save-default nil)   ; Stop creating #autosave# files

(global-display-line-numbers-mode 1)

(setq inhibit-startup-screen t)   ; Disable startup screen
(setq initial-scratch-message "") ; Empty scratch buffer

;; Tabs
(setq-default indent-tabs-mode nil)
(setq-default tab-width 4)

;; (setq c-basic-offset 4)
(setq c-basic-offset 2)

;; Whitespaces

;;(require 'whitespace)
;; (global-whitespace-mode 1)

;; (setq whitespace-style
;;       '(face spaces tabs trailing space-mark tab-mark))

(custom-set-faces
 '(whitespace-space ((t (:foreground "#666666"))))
 '(whitespace-tab ((t (:foreground "#666666"))))
 '(whitespace-trailing ((t (:background "#444444")))))

;; Font
;;(set-face-attribute 'default nil :font "IosevkaTerm Nerd Font-14.1" :weight 'regular)

;; Evil Mode
(use-package evil
  :init
  (setq evil-want-C-u-scroll t)
  (setq evil-want-keybinding nil)

  (evil-mode))

(use-package evil-collection
  :after evil
  :init
  (evil-set-undo-system 'undo-redo)
  (evil-collection-init))

(with-eval-after-load 'evil-maps
  (define-key evil-motion-state-map (kbd "SPC") nil))

(ido-mode 1)
    (ido-everywhere 1)
    (use-package smex
      :init
      (smex-initialize)
      :bind ("M-x" . smex))

(with-eval-after-load 'evil-maps
  (define-key evil-motion-state-map (kbd "SPC") nil))

(define-key minibuffer-local-map [escape] 'keyboard-escape-quit)

(use-package glsl-mode)
(use-package rust-mode)

;; Odin mode
;;(add-to-list 'load-path "~/.emacs.local/")
;;(require 'odin-mode)

(put 'upcase-region 'disabled nil)
