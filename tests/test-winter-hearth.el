;;; test-winter-hearth.el --- Candle and sunlit snow of the bruma family -*- lexical-binding: t -*-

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
;; Night.  The cursor is a candle flame.  A flame shines by the thermal
;; glow of soot, close to a black body; candle flames measure about
;; 1800-2000 K (IES Lighting Handbook, DiLaura et al. 2011).  The cursor
;; must lie on the Planckian locus (|Duv| <= 0.010, Ohno 2014) with its
;; CCT in that range.
;;
;; Day.  The canvas is snow in a low winter sun.  Fresh snow reflects
;; the visible spectrum almost uniformly (Wiscombe & Warren 1980), so it
;; takes the colour of the light falling on it, and direct sunlight at
;; low solar elevation lies near the Planckian locus at 4500-5300 K
;; (Hernandez-Andres et al. 2001).  The canvas must lie on the locus
;; (|Duv| <= 0.003) with its CCT in that range.  Paper canvases of the
;; other light families sit above the locus (Duv +0.004 to +0.008) at
;; 5500 K or more, so this is also what keeps the snow from reading as
;; paper.  The canvas must further have a lower blue-light-hazard
;; efficacy K_B,v (ICNIRP 2013) than the canvas of every other light
;; theme in the collection: it is the warm light theme.
;;
;; Basis: Planck's law, the colour-matching functions and the CCT/Duv
;; definitions are CIE 015:2018 (shared with `test-stellar-locus');
;; flame temperature, snow albedo and low-sun CCT are the published
;; measurements above; K_B,v is ICNIRP (2013).  The 0.010 and 0.003
;; Duv tolerances and the CCT ranges are au-themes heuristics.
;;
;; Ref:
;; CIE 015:2018 Colorimetry, 4th ed., DOI: 10.25039/TR.015.2018.
;; Ohno (2014) LEUKOS 10(1):47-55, DOI: 10.1080/15502724.2014.839020.
;; DiLaura, Houser, Mistrick & Steffy (2011) The Lighting Handbook,
;;   10th ed., Illuminating Engineering Society (flame CCT).
;; Wiscombe & Warren (1980) J. Atmos. Sci. 37:2712,
;;   DOI: 10.1175/1520-0469(1980)037<2712:AMFTSA>2.0.CO;2 (snow albedo).
;; Hernandez-Andres, Romero, Nieves & Lee (2001) JOSA A 18(6):1325,
;;   DOI: 10.1364/JOSAA.18.001325 (daylight CCT at low sun).
;; ICNIRP (2013) Health Phys. 105(1):74-96,
;;   DOI: 10.1097/HP.0b013e318289a611 (blue-light hazard).

;;; Code:

(require 'seq)
(require 'test-palette-extractor)

(defvar rf-running-all-tests)
(let ((rf-running-all-tests t))
  (require 'test-stellar-locus))

(defconst rf-hearth-flame-cct '(1800.0 . 2000.0)
  "CCT range of a candle flame in kelvin.")

(defconst rf-hearth-flame-duv 0.010
  "Largest |Duv| of the candle cursor; au-themes heuristic.")

(defconst rf-hearth-snow-cct '(4500.0 . 5300.0)
  "CCT range of snow lit by a low winter sun in kelvin.")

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
  "Evaluate the candle and snow roles of the bruma family.
Applies exclusively to the winter family (currently `bruma')."
  (let* ((pal (au-extract-active-palette))
         (theme (plist-get pal :theme))
         (variant (rf-hearth-variant theme))
         (passes 0)
         (fails 0))
    (princ (format "\n.~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~.\n"))
    (princ (format "| Winter Hearth Suite: Candle Flame, Sunlit Snow\n"))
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
         (princ "\nCandle-flame cursor:\n")
         (let ((r (rf-hearth-check-locus "Cursor" (plist-get pal :cursor)
                                         rf-hearth-flame-cct rf-hearth-flame-duv)))
           (setq passes (+ passes (car r)) fails (+ fails (cdr r)))))

        ('day
         (princ "\nSnow canvas in a low winter sun:\n")
         (let* ((bg (plist-get pal :bg-main))
                (r (rf-hearth-check-locus "Canvas" bg
                                          rf-hearth-snow-cct rf-hearth-snow-duv))
                (kb (rf-blue-light-hazard-efficacy bg))
                (others (seq-filter
                         (lambda (th)
                           (and (not (eq (au-theme-family th) 'bruma))
                                (eq (rf-theme-polarity th) 'light)))
                         (au-test-discover-themes)))
                (warmest nil))
           (setq passes (+ passes (car r)) fails (+ fails (cdr r)))
           (dolist (th others)
             (let* ((o-bg (plist-get (au-extract-active-palette th) :bg-main))
                    (o-kb (rf-blue-light-hazard-efficacy o-bg)))
               (when (or (null warmest) (< o-kb (nth 2 warmest)))
                 (setq warmest (list th o-bg o-kb)))))
           (if (null warmest)
               (princ "[SKIP]  No other light theme to compare the canvas with.\n")
             (let ((ok (< kb (nth 2 warmest))))
               (if ok (setq passes (1+ passes)) (setq fails (1+ fails)))
               (princ (format "[%s]  Canvas K_B,v %.4f mW/lm < warmest other light canvas %.4f (%s %s)\n"
                              (if ok "PASS" "FAIL") (* 1000.0 kb)
                              (* 1000.0 (nth 2 warmest)) (nth 0 warmest) (nth 1 warmest)))))))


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
