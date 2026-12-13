;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-beginner-reader.ss" "lang")((modname |Exercise 34|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; String -> String
; extracts the first character from a non-empty str
; given: "hello", expect: "h"
; given:    "21", expect: "2"
; given:  "_Yo!", expect: "_"
(define (string-first str)
  (string-ith str 0))