(in-package :dev.shft.gronk.data)
(cl-interpol:enable-interpol-syntax)

(defparameter +common-white-space-trimbag+
  `(#\space #\newline #\return #\tab
			,(code-char #xa0) ;; no break space
			))

(defun trim-whitespace (s)
  (string-trim +common-white-space-trimbag+ s))

(defun trim-and-nullify (s)
  "trims the whitespace from a string returning nil
   if trimming produces an empty string or the string 'nil' "
  (typecase s
    (string (let ((s (trim-whitespace s)))
              (cond ((zerop (length s)) nil)
                    ((string-equal s "nil") nil)
                    (T s))))
    (t s)))

(defun plist-keys (pl) (iter (for (k v) on pl by #'cddr) (collect k)))
(defun plist-values (pl &optional keys)
  (iter (for k in keys) (collect (getf pl k))))
(defun alist-keys (al) (iter (for (k . v) in al) (collect k)))
(defun alist-values (al &optional keys (test #'equalp))
  (unless keys (setf keys (alist-keys al)))
  (iter
    (for key in keys)
    (collect (cdr (assoc key al :test test)))))

(defun transpose-lists (list-of-lists)
  "Transpose a matrix represented as a list of lists.
  Example: (transpose '((a b c) (d e f))) => ((a d) (b e) (c f))."
  (when list-of-lists
    (apply #'mapcar #'list list-of-lists)))

(defmethod relaxed-parse-float (str &key (type 'double-float))
  "trys to read a value we hope to be a floating point number returns nil on failure

   The goal is to allow reading strings with spaces commas and dollar signs in them correctly
  "
  (etypecase str
    (null nil)
    (float str)
    (number (float str (ecase type
                         (single-float 0.0)
                         ((float double-float) 0.0d0))))
    ((or string symbol)
     (let* ((str (cl-ppcre:regex-replace-all #?r"\s|\$|\,|\%" (string str) ""))
            (*read-eval* nil)
            (*read-default-float-format* type))
       (ignore-errors
        (coerce (read-from-string str) type))))))
