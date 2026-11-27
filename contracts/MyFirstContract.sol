//SPDX-License-Identifier: MIT
pragma solidity 0.8.34;
contract studenntRegistration {
    uint256 public studentCount;
    address public admin;
    constructor() {
        admin=msg.sender;
    }
    modifier onlyAdmin() {
        require(msg.sender== admin, "Not authorized: admin only");
        _;
    }
    struct Student{
        string name;
        string matricNumber;
        string department;
        string level;
        string sex;
        uint256 age;
    }
    Student[] public students;
    mapping(uint256=>bool) internal isOneOfTheClassExecutives;
    function registerStudents(string memory _name, string memory _matricNumber, string memory _department, string memory _level, string memory _sex, uint256 _age) external onlyAdmin {
        students.push(Student(_name, _matricNumber, _department, _level, _sex, _age));
    }
    function updateSTudentStatus (uint256 _digit, bool _status) external onlyAdmin{
        isOneOfTheClassExecutives[_digit] = _status;
    }
    function retrieveStudentStatus (uint256 _digit) public view returns (bool) {
        return isOneOfTheClassExecutives[_digit];
    }

}