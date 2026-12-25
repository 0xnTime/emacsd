;; -*- lexical-binding: t; -*-


(deftheme 4coder "Port of a 4coder color theme.")

(let ((back          "#0C0C0C")
      (margin        "#181818")
      (margin-hover  "#252525")
      (margin-active "#323232")
      (cursor        "#00EE00")
      (cursor-line   "#1E1E1E")
      (highlight     "#DDEE00")
      (at-highlight  "#FF44DD")
      (mark          "#494949")
      (text          "#90B080")
      (comment       "#2090F0")
      (keyword       "#D08F20")
      (constant      "#50FF30")
      (special       "#FF0000")
      (ghost         "#4E5E46")
      (undo          "#00DDEE")
      (junk          "#3A0000")
      (white         "#003A3A")
      (bar           "#888888")
      (bar-inactive  "#666666")
      (base          "#000000")
      (pop1          "#3C57DC")
      (pop2          "#FF0000")
      (cycle1        "#A00000")
      (cycle2        "#00A000")
      (cycle3        "#0030B0")
      (cycle4        "#A0A000")
      (ln-back       "#101010")
      (ln-text       "#404040"))
  (custom-theme-set-faces
   '4coder

   ;; Basics
   `(default ((t (:background ,back :foreground ,text))))
   `(cursor ((t (:background ,cursor))))
   `(region ((t (:background ,mark :extend t))))
   `(hl-line ((t (:background ,cursor-line :extend t))))
   `(highlight ((t (:background ,margin-hover))))
   `(shadow ((t (:foreground ,ghost))))
   `(fringe ((t (:background ,back))))
   `(vertical-border ((t (:foreground ,margin))))
   `(window-divider ((t (:foreground ,margin))))
   `(window-divider-first-pixel ((t (:foreground ,margin))))
   `(window-divider-last-pixel ((t (:foreground ,margin))))
   `(minibuffer-prompt ((t (:foreground ,pop1 :weight bold))))
   `(link ((t (:foreground ,pop1 :underline t))))
   `(error ((t (:foreground ,pop2))))
   `(warning ((t (:foreground ,keyword))))
   `(success ((t (:foreground ,constant))))
   `(tooltip ((t (:background ,margin :foreground ,text))))

   ;; Line numbers
   `(line-number ((t (:inherit default :background ,ln-back :foreground ,ln-text))))
   `(line-number-current-line ((t (:inherit line-number :background ,cursor-line :foreground ,text))))

   ;; Mode line
   `(mode-line ((t (:background ,bar :foreground ,base :box nil))))
   `(mode-line-active ((t (:inherit mode-line))))
   `(mode-line-inactive ((t (:background ,bar-inactive :foreground ,base :box nil))))
   `(mode-line-buffer-id ((t (:foreground ,base :weight bold))))
   `(header-line ((t (:background ,margin :foreground ,text))))

   ;; Search and matching
   `(isearch ((t (:background ,highlight :foreground ,at-highlight))))
   `(lazy-highlight ((t (:background ,mark :foreground ,highlight))))
   `(match ((t (:background ,highlight :foreground ,at-highlight))))
   `(isearch-fail ((t (:background ,junk))))
   `(show-paren-match ((t (:background ,margin-active :weight bold))))
   `(show-paren-mismatch ((t (:background ,special :foreground ,base))))

   ;; Syntax
   `(font-lock-comment-face ((t (:foreground ,comment))))
   `(font-lock-comment-delimiter-face ((t (:foreground ,comment))))
   `(font-lock-doc-face ((t (:foreground ,comment))))
   `(font-lock-keyword-face ((t (:foreground ,keyword))))
   `(font-lock-type-face ((t (:foreground ,keyword))))
   `(font-lock-builtin-face ((t (:foreground ,text))))
   `(font-lock-function-name-face ((t (:foreground ,text))))
   `(font-lock-function-call-face ((t (:foreground ,text))))
   `(font-lock-variable-name-face ((t (:foreground ,text))))
   `(font-lock-variable-use-face ((t (:foreground ,text))))
   `(font-lock-property-name-face ((t (:foreground ,text))))
   `(font-lock-property-use-face ((t (:foreground ,text))))
   `(font-lock-preprocessor-face ((t (:foreground ,text))))
   `(font-lock-string-face ((t (:foreground ,constant))))
   `(font-lock-constant-face ((t (:foreground ,constant))))
   `(font-lock-number-face ((t (:foreground ,constant))))
   `(font-lock-escape-face ((t (:foreground ,special))))
   `(font-lock-warning-face ((t (:foreground ,special))))

   ;; Whitespace
   `(trailing-whitespace ((t (:background ,junk))))
   `(whitespace-trailing ((t (:background ,junk))))
   `(whitespace-space ((t (:foreground ,white))))
   `(whitespace-tab ((t (:foreground ,white))))
   `(whitespace-newline ((t (:foreground ,white))))

   ;; Completion (built-in, Vertico, Corfu, Company)
   `(completions-highlight ((t (:background ,margin-active))))
   `(completions-common-part ((t (:foreground ,highlight))))
   `(completion-preview ((t (:foreground ,ghost))))
   `(vertico-current ((t (:background ,margin-active :extend t))))
   `(corfu-default ((t (:background ,margin :foreground ,text))))
   `(corfu-current ((t (:background ,margin-active))))
   `(company-tooltip ((t (:background ,margin :foreground ,text))))
   `(company-tooltip-selection ((t (:background ,margin-active))))
   `(company-tooltip-common ((t (:foreground ,highlight))))
   `(company-preview ((t (:foreground ,ghost))))

   ;; Edit flashes (pulse, volatile-highlights, goggles)
   `(pulse-highlight-start-face ((t (:background ,mark))))
   `(vhl/default-face ((t (:background ,highlight :foreground ,base))))
   `(goggles-added ((t (:background ,highlight :foreground ,base))))
   `(goggles-changed ((t (:background ,undo :foreground ,base))))
   `(goggles-removed ((t (:background ,undo :foreground ,base))))

   ;; rainbow-delimiters, using 4coder's text_cycle
   `(rainbow-delimiters-depth-1-face ((t (:foreground ,cycle1))))
   `(rainbow-delimiters-depth-2-face ((t (:foreground ,cycle2))))
   `(rainbow-delimiters-depth-3-face ((t (:foreground ,cycle3))))
   `(rainbow-delimiters-depth-4-face ((t (:foreground ,cycle4))))
   `(rainbow-delimiters-depth-5-face ((t (:foreground ,cycle1))))
   `(rainbow-delimiters-depth-6-face ((t (:foreground ,cycle2))))
   `(rainbow-delimiters-depth-7-face ((t (:foreground ,cycle3))))
   `(rainbow-delimiters-depth-8-face ((t (:foreground ,cycle4))))
   `(rainbow-delimiters-depth-9-face ((t (:foreground ,cycle1))))))

;;; Optional extras

(defface 4coder-note '((t (:foreground "#00A000")))
  "Face for NOTE in comments.")

(defface 4coder-todo '((t (:foreground "#A00000")))
  "Face for TODO in comments.")

(defun 4coder--search-comment (regexp limit)
  "Find the next match for REGEXP before LIMIT that is inside a comment."
  (let (found)
    (while (and (not found) (re-search-forward regexp limit t))
      (setq found (save-match-data (nth 4 (syntax-ppss)))))
    found))

(defvar 4coder--keywords
  `((,(lambda (limit) (4coder--search-comment "\\_<NOTE\\_>" limit))
     0 '4coder-note prepend)
    (,(lambda (limit) (4coder--search-comment "\\_<TODO\\_>" limit))
     0 '4coder-todo prepend)
    ("\\_<[0-9]+\\(?:\\.[0-9]*\\)?[[:alnum:]_]*" 0 'font-lock-constant-face)))

(defun 4coder--update-cursor ()
  "Use an orange cursor while a keyboard macro is being recorded."
  (when (display-graphic-p)
    (let ((color (cond ((not (custom-theme-enabled-p '4coder)) nil)
                       (defining-kbd-macro "#EE7700")
                       (t "#00EE00"))))
      (when (and color (not (equal color (frame-parameter nil 'cursor-color))))
        (set-cursor-color color)))))

(define-minor-mode 4coder-extras-mode
  "4coder-style NOTE/TODO, number and macro cursor highlighting."
  :lighter nil
  (if 4coder-extras-mode
      (progn
        (font-lock-add-keywords nil 4coder--keywords 'append)
        (add-hook 'post-command-hook #'4coder--update-cursor))
    (font-lock-remove-keywords nil 4coder--keywords))
  (font-lock-flush))

(defun 4coder--maybe-extras ()
  "Enable `4coder-extras-mode' in programming buffers."
  (when (derived-mode-p 'prog-mode)
    (4coder-extras-mode 1)))

(define-globalized-minor-mode 4coder-global-extras-mode
  4coder-extras-mode
  4coder--maybe-extras
  :group 'faces)

;;;###autoload
(when load-file-name
  (add-to-list 'custom-theme-load-path
               (file-name-as-directory (file-name-directory load-file-name))))

(provide-theme '4coder)
