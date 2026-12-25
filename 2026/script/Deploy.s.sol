// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "../src/Orbit.sol";
import "forge-std/Script.sol";

contract Deploy is Script {
    function run() external {
        address actor = msg.sender;
        vm.startBroadcast(actor);
        Orbit nft = new Orbit();
        vm.stopBroadcast();
    }
}

contract LocalDemo is Script {
    function run() external {
        address actor = msg.sender;
        vm.startBroadcast(actor);
        Orbit nft = new Orbit();
        uint256 id = nft.mint(actor);
        nft.rotate(id);
        vm.stopBroadcast();
    }
}
