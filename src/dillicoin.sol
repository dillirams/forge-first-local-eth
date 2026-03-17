// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract DilliToken is ERC20{

    
    mapping(address=>uint) public balances;

    constructor() ERC20("dilli", "DIL"){
        
    }

    function mintTo(address to, uint _value) public{
        _mint(to, _value);
    }

    function test() public payable{

    }

    function getBalance() public view returns(uint){
        return address(this).balance;
    }
}