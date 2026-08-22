(in-package :dev.shft.gronk.io.csv)

(defclass csv-data-source (file-data-source)
  ((has-column-names
	:accessor column-names-p
	:initarg :has-column-names
	:initform t)))

(defmethod get-database ((ds csv-data-source))
  (let* ((csv (read-csv (source-file ds)))
		 (data-table (make-instance 'data-table)))
	(when (column-names-p ds)
		(setf (column-names data-table) (first csv)))
	(setf (rows data-table) (cdr csv))
	(coerce-data-table-of-strings-to-types data-table)
	(dev.shft.gronk.data::ensure-column-data-types data-table)
	(make-instance 'database :tables (list data-table))))
