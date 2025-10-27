;; Auto-generated. Do not edit!


(when (boundp 'tutor::EmployeeService)
  (if (not (find-package "TUTOR"))
    (make-package "TUTOR"))
  (shadow 'EmployeeService (find-package "TUTOR")))
(unless (find-package "TUTOR::EMPLOYEESERVICE")
  (make-package "TUTOR::EMPLOYEESERVICE"))
(unless (find-package "TUTOR::EMPLOYEESERVICEREQUEST")
  (make-package "TUTOR::EMPLOYEESERVICEREQUEST"))
(unless (find-package "TUTOR::EMPLOYEESERVICERESPONSE")
  (make-package "TUTOR::EMPLOYEESERVICERESPONSE"))

(in-package "ROS")





(defclass tutor::EmployeeServiceRequest
  :super ros::object
  :slots (_command _empId _name _department _salary ))

(defmethod tutor::EmployeeServiceRequest
  (:init
   (&key
    ((:command __command) "")
    ((:empId __empId) 0)
    ((:name __name) "")
    ((:department __department) "")
    ((:salary __salary) 0.0)
    )
   (send-super :init)
   (setq _command (string __command))
   (setq _empId (round __empId))
   (setq _name (string __name))
   (setq _department (string __department))
   (setq _salary (float __salary))
   self)
  (:command
   (&optional __command)
   (if __command (setq _command __command)) _command)
  (:empId
   (&optional __empId)
   (if __empId (setq _empId __empId)) _empId)
  (:name
   (&optional __name)
   (if __name (setq _name __name)) _name)
  (:department
   (&optional __department)
   (if __department (setq _department __department)) _department)
  (:salary
   (&optional __salary)
   (if __salary (setq _salary __salary)) _salary)
  (:serialization-length
   ()
   (+
    ;; string _command
    4 (length _command)
    ;; int32 _empId
    4
    ;; string _name
    4 (length _name)
    ;; string _department
    4 (length _department)
    ;; float64 _salary
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _command
       (write-long (length _command) s) (princ _command s)
     ;; int32 _empId
       (write-long _empId s)
     ;; string _name
       (write-long (length _name) s) (princ _name s)
     ;; string _department
       (write-long (length _department) s) (princ _department s)
     ;; float64 _salary
       (sys::poke _salary (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _command
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _command (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; int32 _empId
     (setq _empId (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; string _name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _department
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _department (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; float64 _salary
     (setq _salary (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(defclass tutor::EmployeeServiceResponse
  :super ros::object
  :slots (_response ))

(defmethod tutor::EmployeeServiceResponse
  (:init
   (&key
    ((:response __response) "")
    )
   (send-super :init)
   (setq _response (string __response))
   self)
  (:response
   (&optional __response)
   (if __response (setq _response __response)) _response)
  (:serialization-length
   ()
   (+
    ;; string _response
    4 (length _response)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _response
       (write-long (length _response) s) (princ _response s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _response
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _response (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass tutor::EmployeeService
  :super ros::object
  :slots ())

(setf (get tutor::EmployeeService :md5sum-) "7abf213b708d3309c6dc199d5bc85733")
(setf (get tutor::EmployeeService :datatype-) "tutor/EmployeeService")
(setf (get tutor::EmployeeService :request) tutor::EmployeeServiceRequest)
(setf (get tutor::EmployeeService :response) tutor::EmployeeServiceResponse)

(defmethod tutor::EmployeeServiceRequest
  (:response () (instance tutor::EmployeeServiceResponse :init)))

(setf (get tutor::EmployeeServiceRequest :md5sum-) "7abf213b708d3309c6dc199d5bc85733")
(setf (get tutor::EmployeeServiceRequest :datatype-) "tutor/EmployeeServiceRequest")
(setf (get tutor::EmployeeServiceRequest :definition-)
      "string command      
int32 empId
string name
string department
float64 salary
---
string response       

")

(setf (get tutor::EmployeeServiceResponse :md5sum-) "7abf213b708d3309c6dc199d5bc85733")
(setf (get tutor::EmployeeServiceResponse :datatype-) "tutor/EmployeeServiceResponse")
(setf (get tutor::EmployeeServiceResponse :definition-)
      "string command      
int32 empId
string name
string department
float64 salary
---
string response       

")



(provide :tutor/EmployeeService "7abf213b708d3309c6dc199d5bc85733")


