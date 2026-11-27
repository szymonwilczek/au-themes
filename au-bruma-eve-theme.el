;;; au-bruma-eve-theme.el --- Dark theme of a snowy Christmas Eve -*- lexical-binding:t -*-

;; Copyright (C) 2026  Szymon Wilczek

;; Author: Szymon Wilczek <swilczek.lx@gmail.com>
;; URL: https://github.com/szymonwilczek/au-themes
;; Keywords: faces, themes, accessibility, autism, neurodivergence

;; This file is not part of GNU Emacs.

;; This file is free software: you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.
;;
;; This file is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.
;;
;; You should have received a copy of the GNU General Public License
;; along with this file.  If not, see <https://www.gnu.org/licenses/>.

;;; Commentary:
;;
;; Dark theme of Christmas Eve, the festive night of the Bruma family.
;; The canvas is the navy sky after dusk and the text is snow. The
;; evening keeps its Christmas syntax: keywords are spruce, types a
;; red glass bauble and constants cocoa, the triad the winter-hearth
;; gate looks for. Numbers are gilding on the ornaments and the cursor
;; is the first star, the one that opens the supper. Function
;; definitions are windows in the blue hour and calls the same windows
;; in shadow. Strings are hoarfrost, properties ice, builtins dusk and
;; preprocessor directives smoke; variables are ash from the hearth.
;; Operators are chimney smoke, brackets soot, comments fog and errors
;; a bullfinch. The region is mulled wine. Part of the `au-themes'
;; collection.

;;; Code:

(require 'modus-themes)
(require 'au-themes)

(defconst au-themes-bruma-eve-palette-partial
  '(;; Canvas & Chrome
    (cursor "#d1a836")                    ; Point / cursor indicator
    (bg-main "#080d15")                   ; Primary canvas background
    (bg-dim "#0e131b")                    ; Inactive windows, dim canvas
    (bg-alt "#181d25")                    ; Subtle borders, alternating stripes
    (fg-main "#999aa5")                   ; Default buffer text
    (fg-dim "#555862")                    ; Comments, metadata
    (fg-alt "#d16f72")                    ; Section headings
    (fg-prop "#6a8a8d")                   ; Struct properties
    (fg-var "#a3ad9f")                    ; Variable definitions
    (bg-active "#171c24")                 ; Active modeline frame, focused bars
    (bg-inactive "#0e131b")               ; Inactive modeline
    (border "#2d333c")                    ; Window dividers

    ;; Basic Chromatic Scale
    (red "#bc593e")                       ; Errors, critical warnings
    (red-warmer "#62a099")                ; String literals
    (red-cooler "#d8706f")                ; Diff deletions, removal markers
    (red-faint "#686d76")                 ; Structural brackets

    (green "#d16f72")                     ; Primitive types
    (green-warmer "#b87342")              ; Constant values and macros
    (green-cooler "#2d8b57")              ; Control keywords
    (green-faint "#555862")               ; Documentation strings, inline comments

    (yellow "#2d8b57")                    ; Keyword alias
    (yellow-warmer "#c09940")             ; Numeric literals
    (yellow-cooler "#90667c")             ; Preprocessor directives
    (yellow-faint "#817a5d")              ; Informational tooltips, fringe markers

    (blue "#5996c1")                      ; Function definitions
    (blue-warmer "#8e876b")               ; Function calls
    (blue-cooler "#6c747f")               ; Binary and unary operators
    (blue-faint "#8b8395")                ; Built-in functions

    (magenta "#d16f72")                   ; Composite types: struct, union, enum
    (magenta-warmer "#9a7d65")            ; Extended library types
    (magenta-cooler "#90667c")            ; Rare syntax nodes, special escapes
    (magenta-faint "#696f78")             ; Inactive conditional blocks

    (cyan "#2d8b57")                      ; Keyword fallback
    (cyan-warmer "#90667c")               ; Preprocessor alias
    (cyan-cooler "#747d88")               ; Operator alias
    (cyan-faint "#686d76")                ; Punctuation delimiters

    ;; Panels, Diffs and Structural Highlights
    (bg-red-intense "#60292b")            ; Blocking errors, fatal assertion panel
    (bg-green-intense "#1c4732")          ; Success banner
    (bg-yellow-intense "#503c17")         ; Warning banner, review request
    (bg-blue-intense "#234155")           ; Info banner, active selections
    (bg-magenta-intense "#53323c")        ; Special prompt background
    (bg-cyan-intense "#164547")           ; Incsearch current match target

    (bg-red-subtle "#311b1b")             ; Diff context deletion background
    (bg-green-subtle "#14261d")           ; Diff context addition background
    (bg-yellow-subtle "#292010")          ; Diff whitespace/context change
    (bg-blue-subtle "#14242f")            ; Mode-line subtle indicators
    (bg-magenta-subtle "#2e1c21")         ; Matching paren context background
    (bg-cyan-subtle "#122526")            ; Structural block highlight

    (bg-added "#0b2e1e")                  ; Diff added line baseline
    (bg-added-faint "#0c2217")            ; Diff added unchanged context
    (bg-added-refine "#074029")           ; Diff added word-level highlight
    (fg-added "#66b68d")                  ; Diff added foreground text

    (bg-changed "#362607")                ; Diff changed line baseline
    (bg-changed-faint "#261b08")          ; Diff changed unchanged context
    (bg-changed-refine "#4b3301")         ; Diff changed word-level highlight
    (fg-changed "#c9a05b")                ; Diff changed foreground text

    (bg-removed "#3f191a")                ; Diff removed line baseline
    (bg-removed-faint "#2d1515")          ; Diff removed unchanged context
    (bg-removed-refine "#572124")         ; Diff removed word-level highlight
    (fg-removed "#e88d8d")                ; Diff removed foreground text

    (bg-mode-line-active "#191e27")       ; Active modeline surface
    (fg-mode-line-active "#999aa5")       ; Active modeline primary text
    (bg-completion "#242a33")             ; Minibuffer completion selected row
    (bg-popup "#11161e")                  ; Autocomplete tooltip surface
    (bg-hover "#1f293a")                  ; Mouse hover overlay
    (bg-hover-secondary "#2d2118")        ; Secondary hover overlay
    (bg-hl-line "#0e141e")                ; Current line indicator
    (bg-paren-match "#38300f")            ; Matching delimiter highlight
    (bg-err "#361715")                    ; Flymake error inline box
    (bg-warning "#2d1f0a")                ; Flymake warning inline box
    (bg-info "#0e2627")                   ; Flymake info inline box
    (bg-region "#3d262e")                 ; Marked region
    (fg-line-number-inactive "#525962"))) ; Inactive line numbers margin

(defconst au-themes-bruma-eve-palette-mappings-partial
  '((err red)
    (warning yellow)
    (info yellow-faint)

    (fg-link blue-warmer)
    (fg-link-visited blue)
    (name blue)
    (keybind red)
    (identifier blue-warmer)
    (fg-prompt yellow-warmer)

    ;; Syntax Mappings:
    (keyword green-cooler)
    (builtin blue-faint)
    (type green)
    (preprocessor yellow-cooler)
    (constant green-warmer)
    (number yellow-warmer)
    (fnname blue)
    (fnname-call blue-warmer)
    (string red-warmer)
    (property fg-prop)
    (variable fg-var)
    (variable-use fg-main)
    (operator blue-cooler)
    (bracket red-faint)
    (delimiter cyan-faint)
    (comment green-faint)
    (docstring green-faint)
    (rx-backslash yellow-cooler)
    (rx-construct red)

    (accent-0 yellow)
    (accent-1 yellow-cooler)
    (accent-2 blue-faint)
    (accent-3 green-warmer)))

(defconst au-themes-bruma-eve-palette
  (modus-themes-generate-palette
   au-themes-bruma-eve-palette-partial
   nil
   nil
   (append au-themes-bruma-eve-palette-mappings-partial au-themes-palette-common)))

;;;###theme-autoload
(modus-themes-theme
 'au-bruma-eve
 'au-themes
 "Dark theme of a snowy Christmas Eve, the festive night of the Bruma family."
 'dark
 'au-themes-bruma-eve-palette
 nil
 nil)

(provide 'au-bruma-eve-theme)
;;; au-bruma-eve-theme.el ends here
