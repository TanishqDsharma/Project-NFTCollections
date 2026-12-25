// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "../src/Orbit.sol";
import "forge-std/Test.sol";

contract Boundaries is Test {
    address actor = address(0xA11CE);
    Orbit nft;

    function setUp() public {
        vm.startPrank(actor);
        nft = new Orbit();
        vm.stopPrank();
    }

    function testMetadataCycleAndRoyalty() public {
        uint256 id = nft.mint(actor);
        string memory beforeURI = nft.tokenURI(id);
        vm.expectRevert();
        nft.rotate(id);
        vm.startPrank(actor);
        for (uint256 i; i < 3; i++) {
            nft.rotate(id);
        }
        assertEq(beforeURI, nft.tokenURI(id));
        (address payee, uint256 fee) = nft.royaltyInfo(id, 100);
        assertEq(payee, actor);
        assertEq(fee, 5);
    }
}
