// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract HelloWorld {
    string public message = "Hallo Dunia Blockchain";

    string public nama;
    string public age;


    function variableLocal() public view returns (string memory) {
        string memory a;
    }

    function getMessage() public view returns (string memory) {
        return message;
    }

    function getHelloWorld() public view returns (string memory){
        return message;
    }

    function store(string memory _nama, string memory _age) public returns (string memory) {
        nama = _nama;
        age = _age;
    }

    function getName() public view returns (string memory){
        return nama;
    }
}