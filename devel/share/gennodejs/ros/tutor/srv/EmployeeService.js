// Auto-generated. Do not edit!

// (in-package tutor.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------


//-----------------------------------------------------------

class EmployeeServiceRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.command = null;
      this.empId = null;
      this.name = null;
      this.department = null;
      this.salary = null;
    }
    else {
      if (initObj.hasOwnProperty('command')) {
        this.command = initObj.command
      }
      else {
        this.command = '';
      }
      if (initObj.hasOwnProperty('empId')) {
        this.empId = initObj.empId
      }
      else {
        this.empId = 0;
      }
      if (initObj.hasOwnProperty('name')) {
        this.name = initObj.name
      }
      else {
        this.name = '';
      }
      if (initObj.hasOwnProperty('department')) {
        this.department = initObj.department
      }
      else {
        this.department = '';
      }
      if (initObj.hasOwnProperty('salary')) {
        this.salary = initObj.salary
      }
      else {
        this.salary = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type EmployeeServiceRequest
    // Serialize message field [command]
    bufferOffset = _serializer.string(obj.command, buffer, bufferOffset);
    // Serialize message field [empId]
    bufferOffset = _serializer.int32(obj.empId, buffer, bufferOffset);
    // Serialize message field [name]
    bufferOffset = _serializer.string(obj.name, buffer, bufferOffset);
    // Serialize message field [department]
    bufferOffset = _serializer.string(obj.department, buffer, bufferOffset);
    // Serialize message field [salary]
    bufferOffset = _serializer.float64(obj.salary, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type EmployeeServiceRequest
    let len;
    let data = new EmployeeServiceRequest(null);
    // Deserialize message field [command]
    data.command = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [empId]
    data.empId = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [name]
    data.name = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [department]
    data.department = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [salary]
    data.salary = _deserializer.float64(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.command);
    length += _getByteLength(object.name);
    length += _getByteLength(object.department);
    return length + 24;
  }

  static datatype() {
    // Returns string type for a service object
    return 'tutor/EmployeeServiceRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'f8d2f787323800ac288284f646b24d60';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string command      
    int32 empId
    string name
    string department
    float64 salary
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new EmployeeServiceRequest(null);
    if (msg.command !== undefined) {
      resolved.command = msg.command;
    }
    else {
      resolved.command = ''
    }

    if (msg.empId !== undefined) {
      resolved.empId = msg.empId;
    }
    else {
      resolved.empId = 0
    }

    if (msg.name !== undefined) {
      resolved.name = msg.name;
    }
    else {
      resolved.name = ''
    }

    if (msg.department !== undefined) {
      resolved.department = msg.department;
    }
    else {
      resolved.department = ''
    }

    if (msg.salary !== undefined) {
      resolved.salary = msg.salary;
    }
    else {
      resolved.salary = 0.0
    }

    return resolved;
    }
};

class EmployeeServiceResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.response = null;
    }
    else {
      if (initObj.hasOwnProperty('response')) {
        this.response = initObj.response
      }
      else {
        this.response = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type EmployeeServiceResponse
    // Serialize message field [response]
    bufferOffset = _serializer.string(obj.response, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type EmployeeServiceResponse
    let len;
    let data = new EmployeeServiceResponse(null);
    // Deserialize message field [response]
    data.response = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.response);
    return length + 4;
  }

  static datatype() {
    // Returns string type for a service object
    return 'tutor/EmployeeServiceResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '6de314e2dc76fbff2b6244a6ad70b68d';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string response       
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new EmployeeServiceResponse(null);
    if (msg.response !== undefined) {
      resolved.response = msg.response;
    }
    else {
      resolved.response = ''
    }

    return resolved;
    }
};

module.exports = {
  Request: EmployeeServiceRequest,
  Response: EmployeeServiceResponse,
  md5sum() { return '7abf213b708d3309c6dc199d5bc85733'; },
  datatype() { return 'tutor/EmployeeService'; }
};
