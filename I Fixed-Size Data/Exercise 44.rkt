;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-beginner-reader.ss" "lang")((modname |Exercise 44|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
(require 2htdp/image)
(require 2htdp/universe)

; physical constants
(define WHEEL-RADIUS 5)
(define WHEEL-DISTANCE (* WHEEL-RADIUS 5))
(define SCENE-WIDTH 200)
(define SCENE-HEIGHT 100)
(define Y-CAR (/ SCENE-HEIGHT 2))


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

(define CAR
  (underlay/xy ROOF
               (- (* WHEEL-RADIUS 2.35)) (* WHEEL-RADIUS 2)
               (underlay/xy BODY
                            (* WHEEL-RADIUS 1.55)
                            (* WHEEL-RADIUS 1.5)
                            WHEELS)))

(define BACKGROUND (empty-scene SCENE-WIDTH SCENE-HEIGHT))

(define TREE
  (underlay/xy (circle 10 "solid" "green")
               9 15
               (rectangle 2 20 "solid" "brown")))

(define BACKGROUND+TREE
  (place-image TREE (/ SCENE-WIDTH 1.4) Y-CAR BACKGROUND))


; A WorldState is a Number.
; interpretation x-coordinate of the right-most edge of
; the car and the left border of the scene in pixels


; WorldState -> WorldState 
; moves the car by 3 pixels for every clock tick

(check-expect (tock 20) 23)
(check-expect (tock 78) 81)

(define (tock cw)
  (+ cw 3))


; WorldState -> Image
; places the car into the BACKGROUND scene,
; according to the given world state

(check-expect (render 200)
              (place-image (flip-horizontal CAR)
                           (- 200 (/ (image-width CAR) 2))
                           Y-CAR
                           BACKGROUND+TREE))
(check-expect (render 42)
              (place-image (flip-horizontal CAR)
                           (- 42 (/ (image-width CAR) 2))
                           Y-CAR
                           BACKGROUND+TREE))

(define (render cw)
  (place-image (flip-horizontal CAR)
               (- cw (/ (image-width CAR) 2))
               Y-CAR
               BACKGROUND+TREE))


; WorldState -> Boolean
; stops the animation when the car disappear on the right

(check-expect (end? 200) #false)
(check-expect (end? 42) #false)
(check-expect (end? 300) #true)

(define (end? cw)
  (> cw (+ SCENE-WIDTH (image-width CAR))))


; WorldState Number Number String -> WorldState
; places the car at x-mouse
; if the given me is "button-down"

(check-expect (hyper 21 10 20 "enter") 21)
(check-expect (hyper 42 10 20 "button-down") 10)
(check-expect (hyper 42 10 20 "move") 42)

(define (hyper cw x-mouse y-mouse me)
  (cond
    [(string=? "button-down" me) x-mouse]
    [else cw]))


; WorldState -> WorldState
; launches the program from some initial state 
(define (main ws)
  (big-bang ws
    [on-tick tock]
    [on-mouse hyper]
    [to-draw render]
    [stop-when end?]))