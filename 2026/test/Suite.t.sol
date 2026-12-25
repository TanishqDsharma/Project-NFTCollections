// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "../src/Orbit.sol";
import "forge-std/Test.sol";

contract Suite is Test {
    address actor = address(0xA11CE);
    Orbit nft;

    function setUp() public {
        vm.startPrank(actor);
        nft = new Orbit();
        vm.stopPrank();
    }

    function testWorkflow() public {
        vm.startPrank(actor);
        uint256 id = nft.mint(actor);
        nft.rotate(id);
        assertEq(nft.phase(id), 1);
        assertGt(bytes(nft.tokenURI(id)).length, 200);
        nft.setOpen(false);
        vm.expectRevert();
        nft.mint(actor);
        vm.stopPrank();
    }

    function testFuzzCycle(uint8 n) public {
        vm.startPrank(actor);
        uint256 id = nft.mint(actor);
        for (uint256 i; i < n % 9; i++) {
            nft.rotate(id);
        }
        assertEq(nft.phase(id), n % 9 % 3);
    }

    function invariantAccounting() public view {
        assertTrue(nft.minted() <= 4096);
    }
}
