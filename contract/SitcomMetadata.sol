// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
contract SitcomMetadata {
    address public owner;
    mapping(uint256 => mapping(string => bytes)) private _m;
    event MetadataSet(uint256 indexed tokenId, string indexed indexedKey, string key, bytes value);
    constructor() { owner = msg.sender; }
    function metadata(uint256 tokenId, string calldata key) external view returns (bytes memory) { return _m[tokenId][key]; }
    function setMetadata(uint256 tokenId, string calldata key, bytes calldata value) external {
        require(msg.sender == owner, "not owner");
        _m[tokenId][key] = value;
        emit MetadataSet(tokenId, key, key, value);
    }
    function supportsInterface(bytes4 id) external pure returns (bool) { return id == 0xdf670be1 || id == 0x01ffc9a7; }
}
