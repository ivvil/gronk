;;;; gronk.lisp

(in-package #:dev.shft.gronk)


(define-application (:name gronk
					 :id "dev.shft.gronk")
  (define-main-window (window (make-application-window :application *application*))
	(setf (window-title window) "Gronk test"
		  (widget-size-request window) '(400 600))
	(widget-add-css-class window "devel")
	(let ((box (make-box :orientation +orientation-vertical+
						 :spacing 8)))
	  (let ((label (make-label :str "0")))
		(setf (widget-hexpand-p label) t
			  (widget-vexpand-p label) t)
		(box-append box label)
		(let ((increment (make-button :label "Increment"))
			  (decrement (make-button :label "Decrement"))
			  (count 0))
		  (connect increment "clicked" (lambda (b)
										 (declare (ignore b))
										 (setf (label-text label) (format nil "~A" (incf count)))))
		  (connect decrement "clicked" (lambda (b)
										 (declare (ignore b))
										 (setf (label-text label) (format nil "~A" (decf count)))))
		  (box-append box increment)
		  (box-append box decrement))
		(let ((button (make-button :label "Exit")))
		  (connect button "clicked" (lambda (b)
									  (declare (ignore b))
									  (window-destroy window)))
		  (box-append box button)))
	  (setf (window-child window) box))
	(unless (widget-visible-p window)
	  (window-present window))))
