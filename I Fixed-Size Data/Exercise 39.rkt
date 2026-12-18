;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-beginner-reader.ss" "lang")((modname |Exercise 39|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
(require 2htdp/image)

; physical constants
(define WHEEL-RADIUS 5)  ; single point of control
(define WHEEL-DISTANCE (* WHEEL-RADIUS 5))

; graphical constants
(define WHEEL
  (overlay (radial-star 8
                        (/ WHEEL-RADIUS 1.2)
                        (/ WHEEL-RADIUS 1.5)
                        "solid"
                        "white")
           (circle WHEEL-RADIUS "solid" "black")))

(define WHEELS
  (beside WHEEL
          (rectangle WHEEL-DISTANCE 0 "solid" "mediumgray")
          WHEEL))

(define ROOF
  (beside (flip-horizontal (right-triangle (* WHEEL-RADIUS 2.5)
                                           (* WHEEL-RADIUS 2)
                                           "outline"
                                           "mediumgray"))
          (rectangle (* WHEEL-RADIUS 4.5)
                     (* WHEEL-RADIUS 2)
                     "outline"
                     "mediumgray")
          (right-triangle (* WHEEL-RADIUS 1.45)
                          (* WHEEL-RADIUS 2)
                          "outline"
                          "mediumgray")))

(define BODY (rectangle (* (image-width WHEELS) 1.4)
                        (* WHEEL-RADIUS 2.35)
                        "solid"
                        "mediumgray"))

(define AUTOMOBILE
  (underlay/xy ROOF
               (- (* WHEEL-RADIUS 2.35)) (* WHEEL-RADIUS 2)
               (underlay/xy BODY
                            (* WHEEL-RADIUS 1.55)
                            (* WHEEL-RADIUS 1.5)
                            WHEELS)))

AUTOMOBILE