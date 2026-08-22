;;;; gronk.asd

(asdf:defsystem #:gronk
  :description "Describe gronk here"
  :author "Your Name <your.name@example.com>"
  :license  "Specify license here"
  :version "0.0.1"
  :serial t
  :depends-on (:cl-gtk4)
  :components ((:module "src"
				:serial t
				:components ((:file "package")
							 (:file "gronk")
							 (:module "data"
							  :serial t
							  :depends-on (:iterate :symbol-munger :alexandria :cl-interpol)
							  :components ((:file "package")
										   (:file "data-table")))))))
