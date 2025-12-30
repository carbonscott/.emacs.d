;; -*- lexical-binding: t; -*-

;; Bootstrap straight.el
(defvar bootstrap-version)
(let ((bootstrap-file
       (expand-file-name "straight/repos/straight.el/bootstrap.el" user-emacs-directory))
      (bootstrap-version 6))
  (unless (file-exists-p bootstrap-file)
    (with-current-buffer
        (url-retrieve-synchronously
         "https://raw.githubusercontent.com/radian-software/straight.el/develop/install.el"
         'silent 'inhibit-cookies)
      (goto-char (point-max))
      (eval-print-last-sexp)))
  (load bootstrap-file nil 'nomessage))

;; Install org-mode (fixes native-compiler warnings)
(straight-use-package 'org)

;; Install nano-emacs
(straight-use-package
 '(nano :type git :host github :repo "rougier/nano-emacs"))

;; Load nano configuration
(require 'nano)

;; Install evil-mode (vim keybindings)
(straight-use-package 'evil)
(evil-mode 1)

;; Bash-style shortcuts in evil insert mode
(define-key evil-insert-state-map (kbd "C-u")
  (lambda () (interactive) (kill-line 0)))  ; kill to beginning of line
(define-key evil-insert-state-map (kbd "C-k") 'kill-line)  ; kill to end of line

;; ============================================
;; Vim keybinding migration (from ~/.vimrc)
;; ============================================

;; Set leader key to [
(evil-set-leader 'normal (kbd "["))

;; Insert mode - Emacs-style navigation
(define-key evil-insert-state-map (kbd "C-a") 'beginning-of-line)
(define-key evil-insert-state-map (kbd "C-e") 'end-of-line)
(define-key evil-insert-state-map (kbd "C-f") 'forward-char)
(define-key evil-insert-state-map (kbd "C-b") 'backward-char)
(define-key evil-insert-state-map (kbd "C-n") 'next-line)
(define-key evil-insert-state-map (kbd "C-p") 'previous-line)

;; Function keys - buffer switching (normal mode)
(define-key evil-normal-state-map (kbd "<f2>") 'previous-buffer)
(define-key evil-normal-state-map (kbd "<f3>") 'next-buffer)
(define-key evil-normal-state-map (kbd "<f4>") 'list-buffers)

;; Leader-based buffer switching
(evil-define-key 'normal 'global (kbd "<leader>bn") 'next-buffer)
(evil-define-key 'normal 'global (kbd "<leader>bp") 'previous-buffer)
(evil-define-key 'normal 'global (kbd "<leader>bd") 'kill-buffer)

;; Leader-based tab switching
(evil-define-key 'normal 'global (kbd "<leader>n") 'tab-next)
(evil-define-key 'normal 'global (kbd "<leader>p") 'tab-previous)

;; Enable built-in auto-pairing
(electric-pair-mode 1)
