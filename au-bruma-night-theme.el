;;; au-bruma-night-theme.el --- Warm dark theme of a winter night at home -*- lexical-binding:t -*-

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
;; Dark theme of a winter night in a childhood home: snow outside under
;; the street lamps, warmth inside.  The canvas is the cocoa-brown dark
;; of a room lit by a single candle, and the text the snow in lamplight.
;; Keywords take the green of the spruce, types the red of cranberries
;; and beetroot soup, strings the brown of gingerbread, constants the
;; orange of tangerines and numbers the gold of a glass bauble, which
;; also marks the matching bracket.  A candle flame, held on the
;; Planckian locus, marks the cursor, and the selection is mulled wine.
;; Part of the `au-themes' collection.

;;; Code:

(require 'modus-themes)
(require 'au-themes)

(defconst au-themes-bruma-night-palette-partial
  '(;; Canvas & Chrome
    (cursor "#fb8200")                    ; Point / cursor indicator
    (bg-main "#1a1311")                   ; Primary canvas background
    (bg-dim "#211a18")                    ; Inactive windows, dim canvas
    (bg-alt "#28211e")                    ; Subtle borders, alternating stripes
    (fg-main "#a09991")                   ; Default buffer text
    (fg-dim "#6a6560")                    ; Comments, metadata
    (fg-alt "#a68853")                    ; Section headings
    (fg-prop "#be947c")                   ; Struct properties
    (fg-var "#6c725c")                    ; Variable definitions
    (bg-active "#3a302d")                 ; Active modeline frame, focused bars
    (bg-inactive "#28211e")               ; Inactive modeline
    (border "#3b3331")                    ; Window dividers

    ;; Basic Chromatic Scale
    (red "#ce6c52")                       ; Errors, critical warnings
    (red-warmer "#8f6646")                ; String literals
    (red-cooler "#c97a80")                ; Diff deletions, removal markers
    (red-faint "#716b67")                 ; Structural brackets

    (green "#d0626b")                     ; Primitive types
    (green-warmer "#a44f34")              ; Constant values and macros
    (green-cooler "#479477")              ; Control keywords
    (green-faint "#55524c")               ; Documentation strings, inline comments

    (yellow "#a9883e")                    ; Keyword alias
    (yellow-warmer "#b18645")             ; Numeric literals
    (yellow-cooler "#786370")             ; Preprocessor directives
    (yellow-faint "#897a61")              ; Informational tooltips, fringe markers

    (blue "#b07e8d")                      ; Function definitions
    (blue-warmer "#93779a")               ; Function calls
    (blue-cooler "#7a736e")               ; Binary and unary operators
    (blue-faint "#89919a")                ; Built-in functions

    (magenta "#d0626b")                   ; Composite types: struct, union, enum
    (magenta-warmer "#8a6e57")            ; Extended library types
    (magenta-cooler "#786370")            ; Rare syntax nodes, special escapes
    (magenta-faint "#56514c")             ; Inactive conditional blocks

    (cyan "#479477")                      ; Keyword fallback
    (cyan-warmer "#786370")               ; Preprocessor alias
    (cyan-cooler "#7a736e")               ; Operator alias
    (cyan-faint "#5b5752")                ; Punctuation delimiters

    ;; Panels, Diffs and Structural Highlights
    (bg-red-intense "#60292b")            ; Blocking errors, fatal assertion panel
    (bg-green-intense "#20462f")          ; Success banner
    (bg-yellow-intense "#4e3d16")         ; Warning banner, review request
    (bg-blue-intense "#303d58")           ; Info banner, active selections
    (bg-magenta-intense "#523047")        ; Special prompt background
    (bg-cyan-intense "#174543")           ; Incsearch current match target

    (bg-red-subtle "#331d1d")             ; Diff context deletion background
    (bg-green-subtle "#18281e")           ; Diff context addition background
    (bg-yellow-subtle "#2b2313")          ; Diff whitespace/context change
    (bg-blue-subtle "#1d2433")            ; Mode-line subtle indicators
    (bg-magenta-subtle "#2e1e29")         ; Matching paren context background
    (bg-cyan-subtle "#152827")            ; Structural block highlight

    (bg-added "#143320")                  ; Diff added line baseline
    (bg-added-faint "#13271a")            ; Diff added unchanged context
    (bg-added-refine "#124227")           ; Diff added word-level highlight
    (fg-added "#67b78e")                  ; Diff added foreground text

    (bg-changed "#392c0c")                ; Diff changed line baseline
    (bg-changed-faint "#29200d")          ; Diff changed unchanged context
    (bg-changed-refine "#4b3702")         ; Diff changed word-level highlight
    (fg-changed "#cfa254")                ; Diff changed foreground text

    (bg-removed "#441d22")                ; Diff removed line baseline
    (bg-removed-faint "#32191b")          ; Diff removed unchanged context
    (bg-removed-refine "#5a242a")         ; Diff removed word-level highlight
    (fg-removed "#e39197")                ; Diff removed foreground text

    (bg-mode-line-active "#2d2421")       ; Active modeline surface
    (fg-mode-line-active "#a59f99")       ; Active modeline primary text
    (bg-completion "#3b282a")             ; Minibuffer completion selected row
    (bg-popup "#201916")                  ; Autocomplete tooltip surface
    (bg-hover "#4a2f33")                  ; Mouse hover overlay
    (bg-hover-secondary "#41361f")        ; Secondary hover overlay
    (bg-hl-line "#241c19")                ; Current line indicator
    (bg-paren-match "#533f0d")            ; Matching delimiter highlight
    (bg-err "#391917")                    ; Flymake error inline box
    (bg-warning "#2f210c")                ; Flymake warning inline box
    (bg-info "#18281e")                   ; Flymake info inline box
    (bg-region "#492c2f")                 ; Marked region
    (fg-line-number-inactive "#605b58"))) ; Inactive line numbers margin

(defconst au-themes-bruma-night-palette-mappings-partial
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

(defconst au-themes-bruma-night-palette
  (modus-themes-generate-palette
   au-themes-bruma-night-palette-partial
   nil
   nil
   (append au-themes-bruma-night-palette-mappings-partial au-themes-palette-common)))

;;;###theme-autoload
(modus-themes-theme
 'au-bruma-night
 'au-themes
 "Warm dark theme of a winter night at home, with star-coloured syntax."
 'dark
 'au-themes-bruma-night-palette
 nil
 nil)

(provide 'au-bruma-night-theme)
;;; au-bruma-night-theme.el ends here
