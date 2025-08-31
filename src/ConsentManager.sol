// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ConsentManager {
    struct Grant { bool allowed; uint64 expiry; bytes32 scope; }

    mapping(address => mapping(address => mapping(bytes32 => Grant))) public consents;

    event ConsentGranted(address indexed patient, address indexed viewer, bytes32 scope, uint64 expiry);
    event ConsentRevoked(address indexed patient, address indexed viewer, bytes32 scope);

    function grant(address viewer, bytes32 scope, uint64 expiry) external {
        require(expiry > block.timestamp, "bad expiry");
        consents[msg.sender][viewer][scope] = Grant(true, expiry, scope);
        emit ConsentGranted(msg.sender, viewer, scope, expiry);
    }

    function revoke(address viewer, bytes32 scope) external {
        delete consents[msg.sender][viewer][scope];
        emit ConsentRevoked(msg.sender, viewer, scope);
    }

    function isAllowed(address patient, address viewer, bytes32 scope) external view returns (bool) {
        Grant memory g = consents[patient][viewer][scope];
        return g.allowed && block.timestamp < g.expiry;
    }
}
