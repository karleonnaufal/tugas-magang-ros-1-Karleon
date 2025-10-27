; Auto-generated. Do not edit!


(cl:in-package tutor-srv)


;//! \htmlinclude EmployeeService-request.msg.html

(cl:defclass <EmployeeService-request> (roslisp-msg-protocol:ros-message)
  ((command
    :reader command
    :initarg :command
    :type cl:string
    :initform "")
   (empId
    :reader empId
    :initarg :empId
    :type cl:integer
    :initform 0)
   (name
    :reader name
    :initarg :name
    :type cl:string
    :initform "")
   (department
    :reader department
    :initarg :department
    :type cl:string
    :initform "")
   (salary
    :reader salary
    :initarg :salary
    :type cl:float
    :initform 0.0))
)

(cl:defclass EmployeeService-request (<EmployeeService-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <EmployeeService-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'EmployeeService-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tutor-srv:<EmployeeService-request> is deprecated: use tutor-srv:EmployeeService-request instead.")))

(cl:ensure-generic-function 'command-val :lambda-list '(m))
(cl:defmethod command-val ((m <EmployeeService-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tutor-srv:command-val is deprecated.  Use tutor-srv:command instead.")
  (command m))

(cl:ensure-generic-function 'empId-val :lambda-list '(m))
(cl:defmethod empId-val ((m <EmployeeService-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tutor-srv:empId-val is deprecated.  Use tutor-srv:empId instead.")
  (empId m))

(cl:ensure-generic-function 'name-val :lambda-list '(m))
(cl:defmethod name-val ((m <EmployeeService-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tutor-srv:name-val is deprecated.  Use tutor-srv:name instead.")
  (name m))

(cl:ensure-generic-function 'department-val :lambda-list '(m))
(cl:defmethod department-val ((m <EmployeeService-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tutor-srv:department-val is deprecated.  Use tutor-srv:department instead.")
  (department m))

(cl:ensure-generic-function 'salary-val :lambda-list '(m))
(cl:defmethod salary-val ((m <EmployeeService-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tutor-srv:salary-val is deprecated.  Use tutor-srv:salary instead.")
  (salary m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <EmployeeService-request>) ostream)
  "Serializes a message object of type '<EmployeeService-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'command))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'command))
  (cl:let* ((signed (cl:slot-value msg 'empId)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'name))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'name))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'department))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'department))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'salary))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <EmployeeService-request>) istream)
  "Deserializes a message object of type '<EmployeeService-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'command) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'command) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'empId) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'name) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'name) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'department) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'department) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'salary) (roslisp-utils:decode-double-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<EmployeeService-request>)))
  "Returns string type for a service object of type '<EmployeeService-request>"
  "tutor/EmployeeServiceRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'EmployeeService-request)))
  "Returns string type for a service object of type 'EmployeeService-request"
  "tutor/EmployeeServiceRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<EmployeeService-request>)))
  "Returns md5sum for a message object of type '<EmployeeService-request>"
  "7abf213b708d3309c6dc199d5bc85733")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'EmployeeService-request)))
  "Returns md5sum for a message object of type 'EmployeeService-request"
  "7abf213b708d3309c6dc199d5bc85733")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<EmployeeService-request>)))
  "Returns full string definition for message of type '<EmployeeService-request>"
  (cl:format cl:nil "string command      ~%int32 empId~%string name~%string department~%float64 salary~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'EmployeeService-request)))
  "Returns full string definition for message of type 'EmployeeService-request"
  (cl:format cl:nil "string command      ~%int32 empId~%string name~%string department~%float64 salary~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <EmployeeService-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'command))
     4
     4 (cl:length (cl:slot-value msg 'name))
     4 (cl:length (cl:slot-value msg 'department))
     8
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <EmployeeService-request>))
  "Converts a ROS message object to a list"
  (cl:list 'EmployeeService-request
    (cl:cons ':command (command msg))
    (cl:cons ':empId (empId msg))
    (cl:cons ':name (name msg))
    (cl:cons ':department (department msg))
    (cl:cons ':salary (salary msg))
))
;//! \htmlinclude EmployeeService-response.msg.html

(cl:defclass <EmployeeService-response> (roslisp-msg-protocol:ros-message)
  ((response
    :reader response
    :initarg :response
    :type cl:string
    :initform ""))
)

(cl:defclass EmployeeService-response (<EmployeeService-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <EmployeeService-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'EmployeeService-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name tutor-srv:<EmployeeService-response> is deprecated: use tutor-srv:EmployeeService-response instead.")))

(cl:ensure-generic-function 'response-val :lambda-list '(m))
(cl:defmethod response-val ((m <EmployeeService-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader tutor-srv:response-val is deprecated.  Use tutor-srv:response instead.")
  (response m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <EmployeeService-response>) ostream)
  "Serializes a message object of type '<EmployeeService-response>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'response))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'response))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <EmployeeService-response>) istream)
  "Deserializes a message object of type '<EmployeeService-response>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'response) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'response) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<EmployeeService-response>)))
  "Returns string type for a service object of type '<EmployeeService-response>"
  "tutor/EmployeeServiceResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'EmployeeService-response)))
  "Returns string type for a service object of type 'EmployeeService-response"
  "tutor/EmployeeServiceResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<EmployeeService-response>)))
  "Returns md5sum for a message object of type '<EmployeeService-response>"
  "7abf213b708d3309c6dc199d5bc85733")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'EmployeeService-response)))
  "Returns md5sum for a message object of type 'EmployeeService-response"
  "7abf213b708d3309c6dc199d5bc85733")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<EmployeeService-response>)))
  "Returns full string definition for message of type '<EmployeeService-response>"
  (cl:format cl:nil "string response       ~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'EmployeeService-response)))
  "Returns full string definition for message of type 'EmployeeService-response"
  (cl:format cl:nil "string response       ~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <EmployeeService-response>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'response))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <EmployeeService-response>))
  "Converts a ROS message object to a list"
  (cl:list 'EmployeeService-response
    (cl:cons ':response (response msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'EmployeeService)))
  'EmployeeService-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'EmployeeService)))
  'EmployeeService-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'EmployeeService)))
  "Returns string type for a service object of type '<EmployeeService>"
  "tutor/EmployeeService")