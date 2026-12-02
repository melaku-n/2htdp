;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-beginner-reader.ss" "lang")((modname |Exercise 29|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
(define AVERAGE-ATTENDEES 120)
(define AVERAGE-TICKET-PRICE 5)
(define TICKET-PRICE-CHANGE 0.1)
(define ATTENDANCE-CHANGE 15)
(define PER-ATTENDEE-COST 1.5)

(define (attendees ticket-price)
  (- AVERAGE-ATTENDEES (* (- ticket-price AVERAGE-TICKET-PRICE)
                          (/ ATTENDANCE-CHANGE TICKET-PRICE-CHANGE))))

(define (revenue ticket-price)
  (* ticket-price (attendees ticket-price)))

(define (cost ticket-price)
  (* PER-ATTENDEE-COST (attendees ticket-price)))

(define (profit ticket-price)
  (- (revenue ticket-price)
     (cost ticket-price)))

(profit 3)  ; 630
(profit 4)  ; 675
(profit 5)  ; 420

(define (profit.v2 price)
  (- (* (+ 120
           (* (/ 15 0.1)
              (- 5.0 price)))
        price)
     (* 1.5
        (+ 120
           (* (/ 15 0.1)
              (- 5.0 price))))))

(profit.v2 3)  ; 630
(profit.v2 4)  ; 675
(profit.v2 5)  ; 420