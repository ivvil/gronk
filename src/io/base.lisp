(in-package #:dev.shft.gronk.io)


(defclass data-source () ())

(defclass file-data-source (data-source)
  ((source-file
	:accessor source-file
	:initarg :source-file
	:initform (error "A source file is required"))))

(defclass connection-data-source (data-source)
  ((connection
	:accessor connection
	:initform nil)))


(defgeneric connect (ds))

(defgeneric get-database (ds))
