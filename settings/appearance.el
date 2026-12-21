;; -*- lexical-binding: t; -*-
;; Turn off mouse interface early in startup to avoid momentary display
(if (fboundp 'menu-bar-mode) (menu-bar-mode 1))
(if (fboundp 'tool-bar-mode) (tool-bar-mode -1))
(if (fboundp 'scroll-bar-mode) (scroll-bar-mode -1))

;; Color all language features
(setq font-lock-maximum-decoration t)

;; Highlight current line
(global-hl-line-mode 0)

;; Include entire file path in title
(setq frame-title-format '(buffer-file-name "%f" ("%b")))

;; Since we are using org and ghostel remove the line numbers
;; In everything besides programming mode
(global-display-line-numbers-mode 0)
(add-hook 'prog-mode-hook 'display-line-numbers-mode)

;; Be less obnoxious
(blink-cursor-mode -1)
(tooltip-mode -1)

;; (split-window-horizontally)
;; trying the default theme
;; (load-theme 'default-black)

; Smooth scroll
(setq scroll-step 3)

;; Good font
(set-face-attribute 'default nil :font "Liberation Mono 14")

;; Don't beep. Just blink the modeline on errors.
(setq ring-bell-function (lambda ()
                           (invert-face 'mode-line)
                           (run-with-timer 0.05 nil 'invert-face 'mode-line)))

(provide 'appearance)
