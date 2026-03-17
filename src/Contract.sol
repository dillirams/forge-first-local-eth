// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract Mytoken is ERC20 {

    uint public num;
    constructor(uint _num)ERC20("dilli","Dil"){
        num=_num;
    }

    function increment()public{
        num++;
    }

    function decrement() public{
        num--;
    }

 }
