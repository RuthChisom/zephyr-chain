// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RecordRegistry {
    struct RecordRef { address owner; bytes32 hash; string cid; }
    mapping(bytes32 => RecordRef) public records;

    event RecordRegistered(bytes32 indexed recordId, address indexed owner, bytes32 hash, string cid);

    function register(bytes32 recordId, bytes32 hash, string calldata cid) external {
        require(records[recordId].owner == address(0), "exists");
        records[recordId] = RecordRef(msg.sender, hash, cid);
        emit RecordRegistered(recordId, msg.sender, hash, cid);
    }
}
