;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-beginner-reader.ss" "lang")((modname |Exercise 38|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; String -> String
; produces a string like str with the last character removed
; given: "hello", expect: "hell"
; given:    "21", expect: "2"
; given:  "_Yo!", expect: "_Yo"
(define (string-remove-last str)
  (substring str 0 (- (string-length str) 1)))