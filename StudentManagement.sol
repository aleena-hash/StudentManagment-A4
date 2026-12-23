// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract StudentManagement {
    struct Student {
        uint id;
        string name;
        uint age;
        string department;
    }

    mapping(uint => Student) private students;
    mapping(uint => bool) private studentExists;

    event StudentAdded(uint id, string name);
    event StudentUpdated(uint id, string name);

    modifier onlyExisting(uint _id) {
        require(studentExists[_id], "Student does not exist");
        _;
    }

    // Add a new student
    function addStudent(uint _id, string memory _name, uint _age, string memory _department) public {
        require(!studentExists[_id], "Student already exists");
        students[_id] = Student(_id, _name, _age, _department);
        studentExists[_id] = true;
        emit StudentAdded(_id, _name);
    }

    // Update an existing student
    function updateStudent(uint _id, string memory _name, uint _age, string memory _department)
        public
        onlyExisting(_id)
    {
        students[_id] = Student(_id, _name, _age, _department);
        emit StudentUpdated(_id, _name);
    }

    // Retrieve a student's data
    function getStudent(uint _id) public view onlyExisting(_id) returns (Student memory) {
        return students[_id];
    }
}
