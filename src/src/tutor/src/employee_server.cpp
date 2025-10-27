#include "ros/ros.h"
#include "tutor/EmployeeService.h"
#include <iostream>
#include <vector>
#include <string>
#include <sstream>
#include <algorithm>
using namespace std;

struct Employee {
    int id;
    string name;
    string dept;
    double salary;
};

vector<Employee> employees;

bool handleService(tutor::EmployeeService::Request &req,
                   tutor::EmployeeService::Response &res)
{
    stringstream ss;

    if (req.command == "hire") {
        employees.push_back({req.empId, req.name, req.department, req.salary});
        res.response = "Employee hired successfully!";
    }
    else if (req.command == "update") {
        for (auto &e : employees) {
            if (e.id == req.empId) {
                e.dept = req.department;
                e.salary = req.salary;
                res.response = "Employee updated successfully!";
                return true;
            }
        }
        res.response = "Employee not found!";
    }
    else if (req.command == "fire") {
        auto it = remove_if(employees.begin(), employees.end(),
                            [&](const Employee &e){ return e.id == req.empId; });
        if (it != employees.end()) {
            employees.erase(it, employees.end());
            res.response = "Employee fired successfully!";
        } else {
            res.response = "Employee not found!";
        }
    }
    else if (req.command == "display") {
        if (employees.empty()) {
            res.response = "No employees found.";
        } else {
            for (auto &e : employees)
                ss << "ID: " << e.id << ", Name: " << e.name
                   << ", Department: " << e.dept << ", Salary: $" << e.salary << "\n";
            res.response = ss.str();
        }
    }
    else {
        res.response = "Invalid command!";
    }

    ROS_INFO("Handled command: %s", req.command.c_str());
    return true;
}

int main(int argc, char **argv)
{
    ros::init(argc, argv, "employee_server");
    ros::NodeHandle nh;

    ros::ServiceServer service = nh.advertiseService("employee_service", handleService);
    ROS_INFO("Employee Service Server is ready.");
    ros::spin();

    return 0;
}
