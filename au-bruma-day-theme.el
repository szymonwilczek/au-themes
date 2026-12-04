;;; au-bruma-day-theme.el --- Light theme of a snowy day under an overcast sky -*- lexical-binding:t -*-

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
;; Light theme of a snowy winter day under an overcast sky. The canvas
;; is snow in diffuse daylight, white greyed a little by the cloud
;; cover, and the text is dark chocolate. A struct declaration builds
;; a snowman: keywords are its stones, types the carrot nose and
;; variables the coal eyes. Functions are spruces, dark at the
;; definition and snow-covered at the call. Strings are cocoa, numbers
;; the red plaid blanket, constants the winter sky, builtins rowan
;; berries, preprocessor directives the cookies baked for Santa and
;; properties rime in the shade. Operators and brackets are chimney
;; smoke, comments fog, errors a bullfinch, the cursor a red mitten
;; and the selection the blush of cold cheeks.
;; Part of the `au-themes' collection.

;;; Code:

(require 'modus-themes)
(require 'au-themes)

(defconst au-themes-bruma-day-palette-partial
  '(;; Canvas & Chrome
    (cursor "#a44843")                    ; Point / cursor indicator
    (bg-main "#dbdce0")                   ; Primary canvas background
    (bg-dim "#d0d1d5")                    ; Inactive windows, dim canvas
    (bg-alt "#c1c3c8")                    ; Subtle borders, alternating stripes
    (fg-main "#3d2c24")                   ; Default buffer text
    (fg-dim "#6b7178")                    ; Comments, metadata
    (fg-alt "#604304")                    ; Section headings
    (fg-prop "#1e5568")                   ; Struct properties
    (fg-var "#313944")                    ; Variable definitions
    (bg-active "#c3c4cb")                 ; Active modeline frame, focused bars
    (bg-inactive "#d0d1d5")               ; Inactive modeline
    (border "#a5a6ad")                    ; Window dividers

    ;; Basic Chromatic Scale
    (red "#ae4b5a")                       ; Errors, critical warnings
    (red-warmer "#5d2806")                ; String literals
    (red-cooler "#7f292c")                ; Diff deletions, removal markers
    (red-faint "#565b61")                 ; Structural brackets

    (green "#875529")                     ; Primitive types
    (green-warmer "#3d5279")              ; Constant values and macros
    (green-cooler "#4b4742")              ; Control keywords
    (green-faint "#6b7178")               ; Documentation strings, inline comments

    (yellow "#7c4d01")                    ; Keyword alias
    (yellow-warmer "#7e241f")             ; Numeric literals
    (yellow-cooler "#664610")             ; Preprocessor directives
    (yellow-faint "#4d482f")              ; Informational tooltips, fringe markers

    (blue "#10441c")                      ; Function definitions
    (blue-warmer "#336f5a")               ; Function calls
    (blue-cooler "#5e6468")               ; Binary and unary operators
    (blue-faint "#90422f")                ; Built-in functions

    (magenta "#875529")                   ; Composite types: struct, union, enum
    (magenta-warmer "#694d37")            ; Extended library types
    (magenta-cooler "#664610")            ; Rare syntax nodes, special escapes
    (magenta-faint "#7d7974")             ; Inactive conditional blocks

    (cyan "#504d47")                      ; Keyword fallback
    (cyan-warmer "#664610")               ; Preprocessor alias
    (cyan-cooler "#5e6468")               ; Operator alias
    (cyan-faint "#565b61")                ; Punctuation delimiters

    ;; Panels, Diffs and Structural Highlights
    (bg-red-intense "#dea39e")            ; Blocking errors, fatal assertion panel
    (bg-green-intense "#9abca0")          ; Success banner
    (bg-yellow-intense "#cdb782")         ; Warning banner, review request
    (bg-blue-intense "#a4b0d8")           ; Info banner, active selections
    (bg-magenta-intense "#d1ab95")        ; Special prompt background
    (bg-cyan-intense "#87bfbd")           ; Incsearch current match target

    (bg-red-subtle "#dbc5c1")             ; Diff context deletion background
    (bg-green-subtle "#bed3c0")           ; Diff context addition background
    (bg-yellow-subtle "#d7cbaf")          ; Diff whitespace/context change
    (bg-blue-subtle "#c6ccdf")            ; Mode-line subtle indicators
    (bg-magenta-subtle "#d9c9c0")         ; Matching paren context background
    (bg-cyan-subtle "#b7d3d1")            ; Structural block highlight

    (bg-added "#c2e6c6")                  ; Diff added line baseline
    (bg-added-faint "#d6efd9")            ; Diff added unchanged context
    (bg-added-refine "#afdeb4")           ; Diff added word-level highlight
    (fg-added "#04501d")                  ; Diff added foreground text

    (bg-changed "#ede0ae")                ; Diff changed line baseline
    (bg-changed-faint "#f8efcd")          ; Diff changed unchanged context
    (bg-changed-refine "#e1d299")         ; Diff changed word-level highlight
    (fg-changed "#583f03")                ; Diff changed foreground text

    (bg-removed "#edcac8")                ; Diff removed line baseline
    (bg-removed-faint "#f7dedc")          ; Diff removed unchanged context
    (bg-removed-refine "#e6bbb9")         ; Diff removed word-level highlight
    (fg-removed "#73171b")                ; Diff removed foreground text

    (bg-mode-line-active "#c0c1c8")       ; Active modeline surface
    (fg-mode-line-active "#14171d")       ; Active modeline primary text
    (bg-completion "#c1c5d3")             ; Minibuffer completion selected row
    (bg-popup "#d4d7da")                  ; Autocomplete tooltip surface
    (bg-hover "#b7bfd7")                  ; Mouse hover overlay
    (bg-hover-secondary "#ccbdca")        ; Secondary hover overlay
    (bg-hl-line "#d0d2d9")                ; Current line indicator
    (bg-paren-match "#cdbb9e")            ; Matching delimiter highlight
    (bg-err "#eac4c0")                    ; Flymake error inline box
    (bg-warning "#edddb3")                ; Flymake warning inline box
    (bg-info "#bcdcc6")                   ; Flymake info inline box
    (bg-region "#dfb9be")                 ; Marked region
    (fg-line-number-inactive "#75787e"))) ; Inactive line numbers margin

(defconst au-themes-bruma-day-palette-mappings-partial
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

(defconst au-themes-bruma-day-palette
  (modus-themes-generate-palette
   au-themes-bruma-day-palette-partial
   nil
   nil
   (append au-themes-bruma-day-palette-mappings-partial au-themes-palette-common)))

;;;###theme-autoload
(modus-themes-theme
 'au-bruma-day
 'au-themes
 "Light theme of a snowy day under an overcast sky, with snowman and spruce syntax."
 'light
 'au-themes-bruma-day-palette
 nil
 nil)

(provide 'au-bruma-day-theme)
;;; au-bruma-day-theme.el ends here
