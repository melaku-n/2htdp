;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-beginner-reader.ss" "lang")((modname |Exercise 35|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; String -> String
; extracts the last character from a non-empty str
; given: "hello", expect: "o"
; given:    "21", expect: "1"
; given:  "_Yo!", expect: "!"
(define (string-last str)
  (string-ith str (- (string-length str) 1)))