;;; au-bruma-night-theme.el --- Dark theme of a snowy night seen from a warm cabin -*- lexical-binding:t -*-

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
;; Dark theme of a snowy night seen from a warm mountain cabin.
;; The canvas is the night sky over the snow, a very dark navy that
;; reaches the frame edge, and the text is the grey of snow at night.
;; Outside the glass, keywords are the dark spruces, function names
;; the frost on the pane, calls snow in shadow, strings snow under
;; a street lamp, properties fresh snow and variables the ice on the
;; pond. Inside, by the hearth, types are cocoa, constants firewood,
;; builtins the red plaid blanket, preprocessor directives the
;; fireplace stone and numbers the fire, which also lights the
;; matching bracket. The cursor is a low-pressure sodium street lamp,
;; held on the hue of the sodium D lines, and the selection is mulled
;; wine.
;; Part of the `au-themes' collection.

;;; Code:

(require 'modus-themes)
(require 'au-themes)

(defconst au-themes-bruma-night-palette-partial
  '(;; Canvas & Chrome
    (cursor "#f6892d")                    ; Point / cursor indicator
    (bg-main "#080d16")                   ; Primary canvas background
    (bg-dim "#0c121b")                    ; Inactive windows, dim canvas
    (bg-alt "#111720")                    ; Subtle borders, alternating stripes
    (fg-main "#959aa0")                   ; Default buffer text
    (fg-dim "#575b60")                    ; Comments, metadata
    (fg-alt "#a88b5e")                    ; Section headings
    (fg-prop "#85a9c1")                   ; Struct properties
    (fg-var "#45918d")                    ; Variable definitions
    (bg-active "#202731")                 ; Active modeline frame, focused bars
    (bg-inactive "#111720")               ; Inactive modeline
    (border "#1b222c")                    ; Window dividers

    ;; Basic Chromatic Scale
    (red "#d1684b")                       ; Errors, critical warnings
    (red-warmer "#af9d72")                ; String literals
    (red-cooler "#d8706f")                ; Diff deletions, removal markers
    (red-faint "#706b64")                 ; Structural brackets

    (green "#a6725e")                     ; Primitive types
    (green-warmer "#ab8357")              ; Constant values and macros
    (green-cooler "#4f9c7e")              ; Control keywords
    (green-faint "#4a4c51")               ; Documentation strings, inline comments

    (yellow "#b7872a")                    ; Keyword alias
    (yellow-warmer "#df8b48")             ; Numeric literals
    (yellow-cooler "#656873")             ; Preprocessor directives
    (yellow-faint "#5a8690")              ; Informational tooltips, fringe markers

    (blue "#5198aa")                      ; Function definitions
    (blue-warmer "#688296")               ; Function calls
    (blue-cooler "#847e78")               ; Binary and unary operators
    (blue-faint "#b45955")                ; Built-in functions

    (magenta "#a6725e")                   ; Composite types: struct, union, enum
    (magenta-warmer "#bb7e3e")            ; Extended library types
    (magenta-cooler "#656873")            ; Rare syntax nodes, special escapes
    (magenta-faint "#4d5156")             ; Inactive conditional blocks

    (cyan "#4f9c7e")                      ; Keyword fallback
    (cyan-warmer "#656873")               ; Preprocessor alias
    (cyan-cooler "#847e78")               ; Operator alias
    (cyan-faint "#514e48")                ; Punctuation delimiters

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

    (bg-mode-line-active "#141b25")       ; Active modeline surface
    (fg-mode-line-active "#9ba0a6")       ; Active modeline primary text
    (bg-completion "#392028")             ; Minibuffer completion selected row
    (bg-popup "#0c111a")                  ; Autocomplete tooltip surface
    (bg-hover "#462932")                  ; Mouse hover overlay
    (bg-hover-secondary "#422e1e")        ; Secondary hover overlay
    (bg-hl-line "#0d131c")                ; Current line indicator
    (bg-paren-match "#5b3108")            ; Matching delimiter highlight
    (bg-err "#361715")                    ; Flymake error inline box
    (bg-warning "#2d1f0a")                ; Flymake warning inline box
    (bg-info "#0e2627")                   ; Flymake info inline box
    (bg-region "#3f2627")                 ; Marked region
    (fg-line-number-inactive "#565b62"))) ; Inactive line numbers margin

(defconst au-themes-bruma-night-palette-mappings-partial
  '((err red)
    (warning yellow)
    (info yellow-faint)

    (bg-tab-bar bg-main)
    (bg-tab-current bg-alt)
    (bg-tab-other bg-main)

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
 "Dark theme of a snowy night seen from a warm cabin, with hearth and snow syntax."
 'dark
 'au-themes-bruma-night-palette
 nil
 nil)

(provide 'au-bruma-night-theme)
;;; au-bruma-night-theme.el ends here
