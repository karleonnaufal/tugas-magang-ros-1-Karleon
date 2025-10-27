
(cl:in-package :asdf)

(defsystem "tutor-srv"
  :depends-on (:roslisp-msg-protocol :roslisp-utils )
  :components ((:file "_package")
    (:file "EmployeeService" :depends-on ("_package_EmployeeService"))
    (:file "_package_EmployeeService" :depends-on ("_package"))
  ))