;; -*- lexical-binding: t; -*-

(use-package smex
  :ensure t
  :bind (("M-x" . smex)
         ("C-c C-c M-x" . execute-extended-command)))

(use-package ido-completing-read+
  :ensure t
  :init
  (ido-mode 1)
  (ido-everywhere 1)
  :config
  (ido-ubiquitous-mode 1))

;; Persist minibuffer history across sessions
(use-package savehist
  :ensure nil
  :init (savehist-mode 1))

(global-set-key (kbd "C-c p f") 'project-find-file)

(setq xref-search-program 'ripgrep)
