;;;; gronk.asd

(asdf:defsystem #:gronk
  :description "Describe gronk here"
  :author "Your Name <your.name@example.com>"
  :license  "Specify license here"
  :version "0.0.1"
  :serial t
  :depends-on (:cl-gtk4 :iterate :symbol-munger :alexandria :cl-interpol :cl-csv)
  :components ((:module "src"
				:serial t
				:components ((:file "package")
							 (:file "gronk")
							 (:module "data"
							  :serial t
							  :components ((:file "package")
										   (:file "utils")
										   (:file "data-table")))
							 (:module "io"
							  :serial t
							  :components ((:file "package")
										   (:file "base")
										   (:module "csv"
											:serial t
											:components ((:file "package")))))))))
