(in-package :dev.shft.gronk.data)

(defclass database ()
  ((tables
	:accessor tables
	:initarg :tables
	:initform '())))
