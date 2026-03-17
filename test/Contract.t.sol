// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "forge-std/Test.sol";

import "src/Contract.sol";

contract TestContract is Test {
    Mytoken c;

    function setUp() public {
        c = new Mytoken(3);
    }

    function testInc()public{
        c.increment();
        c.increment();
        assertEq(c.num(), uint256(5), "ok");
    }

    function testDec()public{
        c.decrement();
        c.decrement();
        assertTrue(c.num()==uint256(1));
    }

    function testDecRevert()public{
        c.decrement();
        c.decrement();
        c.decrement();
        vm.expectRevert();
        c.decrement();
    }

    
}
