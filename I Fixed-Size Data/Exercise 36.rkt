;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-beginner-reader.ss" "lang")((modname |Exercise 36|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
(require 2htdp/image)

; Image -> Number
; counts the number of pixels in img
; given: (circle 21 "outline" "red"), expect: 1764
; given: (rectangle 21 42 "solid" "blue"), expect: 882
; given: (empty-scene 0 21 "green"), expect: 0
(define (image-area img)
  (* (image-width img) (image-height img)))