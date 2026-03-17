pragma solidity ^0.8.13;

import "forge-std/Test.sol";

import "src/dillicoin.sol";
import "forge-std/console.sol";

contract TestToken is Test{
    DilliToken c;
    event Transfer(address indexed from, address indexed to, uint256 value);
     event Approval(address indexed owner, address indexed spender, uint256 value);

    function setUp()public{
        c=new DilliToken();
    }

    function testMintTo()public{
        c.mintTo(address(this), 100);
        assertEq(c.balanceOf(address(this)), 100, "ok");
        assertEq(c.balanceOf(0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502), 0, "ok");

        c.mintTo(0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502, 100);
        assertEq(c.balanceOf(0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502), 100);
    }

    function testName() public{
        assertEq(c.name(), "dilli", "ok");
    }

    function testTransfer() public{
        c.mintTo(address(this), 100);
        c.transfer(0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502, 50);
        assertEq(c.balanceOf(address(this)), 50, "ok");
        assertEq(c.balanceOf(0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502), 50, "ok");

        vm.prank(0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502);
        c.transfer(address(this), 50);
        assertEq(c.balanceOf(address(this)), 100,"ok");
          assertEq(c.balanceOf(0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502), 0, "ok");
    }


    function testApprovals() public{
        c.mintTo(address(this), 100);

        c.approve(0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502, 30);

         assertEq(c.allowance(address(this), 0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502), 30);
        
        vm.prank(0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502);
        c.transferFrom(address(this), 0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502, 25);
        assertEq(c.balanceOf(address(this)), 75, "ok");
          assertEq(c.balanceOf( 0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502), 25, "ok");
        assertEq(c.allowance(address(this), 0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502), 5);
    }

    function testApprovalsRevert() public {
        c.mintTo(address(this),100);
        c.approve(0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502, 50);
        vm.expectRevert();
        vm.prank(0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502);
        c.transferFrom(address(this), 0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502, 60);
    }

    function testTransferRevert() public{
        c.mintTo(address(this), 50);
        console.log("my name is dilliram");
        vm.expectRevert();
        c.transfer(0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502, 100);
        
    }


    function testEmitEvent()public{
        c.mintTo(address(this), 100);

        vm.expectEmit(true, true, false, true);
        emit Transfer(address(this),0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502, 50);
        c.transfer(0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502, 50);
    }

    function testApprovalsEvent() public{
        c.mintTo(address(this), 100);

        vm.expectEmit(true, true, false, true);
        emit Approval(address(this),0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502, 50);
        c.approve(0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502, 50);

    }


    function testPrank() public{
        c.mintTo(address(this), 100);

        c.approve(0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502, 70);
        vm.startPrank(0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502);
        c.transferFrom(address(this), 0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502, 50);
        c.transferFrom(address(this), 0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502, 10);
        c.transferFrom(address(this), 0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502, 10);
        console.log("this is prank calling");
        vm.stopPrank();
        assertEq(c.balanceOf(0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502), 70);
    }


    function testDeal() public{
        address account= 0x7Ae9A7932A8D9D78fDB17C32B577cF08a344D502;
        vm.deal(account, 10 ether);

        assertEq(address(account).balance, 10 ether);
    }

    function testHoak() public{
        vm.
    }
}