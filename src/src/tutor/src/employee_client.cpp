#include "ros/ros.h"
#include "tutor/EmployeeService.h"
#include <iostream>
#include <string>
using namespace std;

int main(int argc, char **argv) {
    ros::init(argc, argv, "employee_client");
    ros::NodeHandle n;
    ros::ServiceClient client = n.serviceClient<tutor::EmployeeService>("employee_service");
    tutor::EmployeeService srv;

    while (ros::ok()) {
        cout << "\nEnter employee details (or type 'exit' to quit)\n";
        cout << "ID: ";
        cin >> srv.request.id;

        cout << "Name: ";
        cin >> srv.request.name;

        cout << "Department: ";
        cin >> srv.request.department;

        cout << "Salary: ";
        cin >> srv.request.salary;

        if (client.call(srv)) {
            cout << srv.response.message << endl;
        } else {
            ROS_ERROR("Failed to call service employee_service");
        }

        // tanya apakah mau lanjut
        cout << "Add another employee? (y/n): ";
        char ans;
        cin >> ans;
        if (ans == 'n' || ans == 'N') {
            break;
        }
    }

    return 0;
}
