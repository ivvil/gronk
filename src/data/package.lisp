(cl:defpackage :dev.shft.gronk.data
  (:use :cl :cl-user :iterate)
  (:shadowing-import-from #:alexandria #:when-let)
  (:export
   #:data-table
   #:column-names #:column-name #:column-types #:column-type #:column-index
   #:rows
   #:number-of-columns #:number-of-rows
   #:symbolize-column-names #:data-table-value #:overlay-region
   #:fill-in-missing-cells #:symbolize-column-names #:symbolize-column-names!
   #:coerce-data-table-of-strings-to-types
   #:coerce-value-for-output
   #:coerce-data-table-values-for-output!
   #:coerce-data-table-values-for-output
   #:add-column
   #:sql-escape-column-names! #:sql-escape-column-names #:english->mssql
   #:english->postgres #:ensure-mssql-table-for-data-table #:ensure-postgres-table-for-data-table
   #:ensure-table-for-data-table
   #:alists-to-data-table #:plists-to-data-table
   #:data-table-to-alists #:data-table-to-plists
   #:make-sub-table #:data-table-data-compare
   #:get-data-table
   #:*guessing-types-sample-size*
   #:assume-column-is-string
   #:bad-type-guess
   ;;duplicate column conditions/restarts
   #:duplicate-column-name
   #:add-numeric-suffix #:add-numeric-suffix-to-all

   ;; clsql
   #:ensure-table-for-data-table
   #:import-data-table
   #:get-data-table
   #:select-columns

   #:database
   #:tables))
