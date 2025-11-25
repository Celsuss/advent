;;; advent.el --- Advent of Code helper inside Emacs -*- lexical-binding: t; -*-

;; Author: Jens Lordén <jenslorden@proton.me>
;; Version: 0.1.0
;; Keywords: games, tools
;; URL: https://github.com/celsuss/advent

;;; Commentary:
;; This package helps download inputs and view problems for Advent of Code.

;;; Code:
(require 'url)
(require 'url-http)

;; -- Group Configuration --
(defgroup advent nil
  "Advent of Code helper."
  :group 'tools)

(defcustom advent-session-token nil
  "Your Advent of Code session cookie string.
You can find this in your browser developer tools under Application -> Cookies.
Value should be the long string inside the 'session' cookie."
  :type 'string
  :group 'advent)

(defcustom advent-data-dir (expand-file-name "~/advent-of-code/data/")
  "Directory where puzzle inputs will be saved."
  :type 'directory
  :group 'advent)

;; -- Internal Variables --
(defvar advent-base-url "https://adventofcode.com"
  "The base URL for Advent of Code.")

;; -- Helper Functions --
(defun advent--get-cookie-header ()
  "Construct the cookie header for requests."
  (unless advent-session-token
    (user-error "Please set `advent-session-token` in your customization"))
  (cons "Cookie" (format "session=%s" advent-session-token)))

;; -- Interactive Commands --

;;;###autoload
;; (defun advent-download-input (year day)
;;   "Download the Advent of Code input for YEAR and DAY.
;; Downloads are saved to `advent-data-dir`."
;;   (interactive

;;;###autoload
(defun advent-view-problem (year day)
  "View the Advent of Code problem for YEAR and DAY inside Emacs (EWW)."
  (interactive
   (list (read-number "Year: " (string-to-number (format-time-string "%Y")))
         (read-number "Day: " (string-to-number (format-time-string "%d")))))
  (eww (advent--get-problem-url year day)))

(provide 'advent)
