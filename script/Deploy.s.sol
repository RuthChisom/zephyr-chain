// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/RecordRegistry.sol";
import "../src/ConsentManager.sol";

contract Deploy is Script {
    function run() external {
        vm.startBroadcast();

        RecordRegistry registry = new RecordRegistry();
        ConsentManager consent = new ConsentManager();

        console.log("RecordRegistry:", address(registry));
        console.log("ConsentManager:", address(consent));

        vm.stopBroadcast();
    }
}
