;;; test-winter-hearth.el --- Street lamp and overcast snow of the bruma family -*- lexical-binding: t -*-

;; Copyright (C) 2026  Szymon Wilczek

;; Author: Szymon Wilczek <swilczek.lx@gmail.com>
;; URL: https://github.com/szymonwilczek/au-themes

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
;; Evaluate the winter roles of the bruma family against the light of
;; the things they are named after.
;;
;; Scope:
;; Applies exclusively to the winter family (currently `bruma').  Other
;; themes are skipped, since their roles do not stand for these objects.
;;
;; Night.  The cursor is a low-pressure sodium street lamp.  Nearly all
;; of its light is the sodium D doublet, 589.00 and 589.59 nm, with the
;; D2 line about twice as strong as D1 (DiLaura et al. 2011).  That
;; chromaticity lies on the spectral locus, outside the sRGB gamut,
;; so the cursor must carry its hue: its hue angle about D65 in the CIE
;; 1960 UCS must lie within `rf-hue-arc-tolerance' of the doublet's, as
;; for the emission roles of `test-stellar-locus'.  In sRGB this is an
;; orange, not the yellow the lamp is remembered as.
;;
;; Day.  The canvas is snow under an overcast winter sky.  Fresh snow
;; reflects the visible spectrum almost uniformly (Wiscombe & Warren
;; 1980), so it takes the colour of the light falling on it.  Daylight
;; beneath overcasts has a mean CCT of 6358 K with a standard deviation
;; of 336 K over 4278 measured spectra (Lee & Hernandez-Andres 2005).
;; The canvas must lie on the locus (|Duv| <= 0.003) with its CCT
;; within three standard deviations of that mean, 5350-7370 K.
;; Paper canvases of the other light families sit above the locus
;; (Duv +0.004 to +0.008), so the locus check is also what keeps the
;; snow from reading as paper.  The blue-light limits of the canvas
;; are those of every light theme; snow is not required to be the
;; warmest canvas.
;;
;; Basis: Planck's law, the colour-matching functions and the CCT/Duv
;; definitions are CIE 015:2018 (shared with `test-stellar-locus');
;; the sodium lines, snow albedo and overcast CCT are the published
;; measurements above.  The hue tolerance, the 0.003 Duv tolerance
;; and the three-sigma CCT range are au-themes heuristics.
;;
;; Ref:
;; CIE 015:2018 Colorimetry, 4th ed., DOI: 10.25039/TR.015.2018.
;; Ohno (2014) LEUKOS 10(1):47-55, DOI: 10.1080/15502724.2014.839020.
;; DiLaura, Houser, Mistrick & Steffy (2011) The Lighting Handbook,
;;   10th ed., Illuminating Engineering Society (sodium lamp spectrum).
;; Wiscombe & Warren (1980) J. Atmos. Sci. 37:2712,
;;   DOI: 10.1175/1520-0469(1980)037<2712:AMFTSA>2.0.CO;2 (snow albedo).
;; Lee & Hernandez-Andres (2005) Appl. Opt. 44(27):5712-5722,
;;   DOI: 10.1364/AO.44.005712 (overcast daylight CCT).

;;; Code:

(require 'test-palette-extractor)

(defvar rf-running-all-tests)
(let ((rf-running-all-tests t))
  (require 'test-stellar-locus))

(defconst rf-hearth-sodium-lines '((589.00 . 2.0) (589.59 . 1.0))
  "Sodium D doublet as (WAVELENGTH-NM . RELATIVE-ENERGY) pairs.")

(defconst rf-hearth-snow-cct '(5350.0 . 7370.0)
  "CCT range of snow under an overcast sky in kelvin.
Mean 6358 K plus or minus three standard deviations of 336 K
\(Lee & Hernandez-Andres 2005).")

(defconst rf-hearth-snow-duv 0.003
  "Largest |Duv| of the snow canvas; au-themes heuristic.")

(defun rf-hearth-variant (theme)
  "Return the variant of THEME as a symbol, e.g. `night'."
  (let ((name (symbol-name theme)))
    (when (string-match "-\\([a-z]+\\)\\'" name)
      (intern (match-string 1 name)))))

(defun rf-hearth-check-locus (label hex range duv-max)
  "Print and return the locus check of HEX for LABEL.
RANGE is (CCT-MIN . CCT-MAX); DUV-MAX the largest |Duv|.  Return a
pair (PASSES . FAILS)."
  (let* ((cd (rf-hex-cct-duv hex))
         (cct (car cd))
         (duv (cadr cd))
         (locus-ok (<= (abs duv) duv-max))
         (cct-ok (and (>= cct (car range)) (<= cct (cdr range)))))
    (princ (format "[%s]  %s %s on the locus: |Duv| %.4f <= %.3f\n"
                   (if locus-ok "PASS" "FAIL") label hex (abs duv) duv-max))
    (princ (format "[%s]  %s %s CCT %.0f K in %.0f-%.0f K\n"
                   (if cct-ok "PASS" "FAIL") label hex cct (car range) (cdr range)))
    (cons (+ (if locus-ok 1 0) (if cct-ok 1 0))
          (+ (if locus-ok 0 1) (if cct-ok 0 1)))))

(defun test-winter-hearth-run ()
  "Evaluate the street lamp and snow roles of the bruma family.
Applies exclusively to the winter family (currently `bruma')."
  (let* ((pal (au-extract-active-palette))
         (theme (plist-get pal :theme))
         (variant (rf-hearth-variant theme))
         (passes 0)
         (fails 0))
    (princ (format "\n.~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~.\n"))
    (princ (format "| Winter Hearth Suite: Sodium Lamp, Overcast Snow\n"))
    (princ (format "| Theme: %s\n" theme))
    (princ (format "| Scope: Winter themes only (currently bruma family)\n"))
    (princ (format "'~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~'\n"))
    (if (not (eq (au-theme-family theme) 'bruma))
        (progn
          (princ "\n[SKIP]  The winter hearth applies exclusively to winter\n\tthemes (bruma family).\n")
          (princ (format "\n======================================================================================\n"))
          (princ "Winter Hearth Summary: skipped (not a winter theme).\n\n")
          'skip)
      (rf-planck-self-check)
      (pcase variant
        ('night
         (princ "\nSodium street-lamp cursor:\n")
         (let* ((hex (plist-get pal :cursor))
                (white-uv (rf-xyz-to-uv1960 (rf-hex-to-xyz "#ffffff")))
                (na (rf-hue-angle-uv (rf-xyz-to-uv1960 (rf-line-xyz rf-hearth-sodium-lines))
                                     white-uv))
                (h (rf-hue-angle-uv (rf-xyz-to-uv1960 (rf-hex-to-xyz hex)) white-uv))
                (d (rf-angle-diff na h))
                (ok (<= (abs d) rf-hue-arc-tolerance)))
           (if ok (setq passes (1+ passes)) (setq fails (1+ fails)))
           (princ (format "[%s]  Cursor %s hue %.1f deg, Na D %.1f deg: |diff| %.1f <= %.1f\n"
                          (if ok "PASS" "FAIL") hex h na (abs d) rf-hue-arc-tolerance))))

        ('day
         (princ "\nSnow canvas under an overcast sky:\n")
         (let ((r (rf-hearth-check-locus "Canvas" (plist-get pal :bg-main)
                                         rf-hearth-snow-cct rf-hearth-snow-duv)))
           (setq passes (+ passes (car r)) fails (+ fails (cdr r)))))


        (_
         (princ (format "[FAIL]  No winter hearth checks defined for the %s variant.\n" variant))
         (setq fails (1+ fails))))

      (princ (format "\n======================================================================================\n"))
      (princ (format "Winter Hearth Summary: %d Passed, %d Failed.\n\n" passes fails))
      (zerop fails))))

(when (and noninteractive (not (bound-and-true-p rf-running-all-tests)))
  (unless (test-winter-hearth-run)
    (kill-emacs 1)))

(provide 'test-winter-hearth)
;;; test-winter-hearth.el ends here
