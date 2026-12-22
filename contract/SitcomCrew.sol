// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SitcomCrew {
    string public name = "Sitcom Crew";
    string public symbol = "CREW";
    address public owner;
    string public baseURI;
    uint256 public totalSupply;
    uint256 public constant MAX = 18;
    mapping(uint256 => address) public ownerOf;
    mapping(address => uint256) public balanceOf;
    mapping(uint256 => address) public getApproved;
    mapping(address => mapping(address => bool)) public isApprovedForAll;
    event Transfer(address indexed from, address indexed to, uint256 indexed tokenId);
    event Approval(address indexed owner_, address indexed approved, uint256 indexed tokenId);
    event ApprovalForAll(address indexed owner_, address indexed operator, bool approved);
    constructor(string memory baseURI_) { owner = msg.sender; baseURI = baseURI_; }
    function supportsInterface(bytes4 id) external pure returns (bool) {
        return id == 0x01ffc9a7 || id == 0x80ac58cd || id == 0x5b5e139f;
    }
    function tokenURI(uint256 id) external view returns (string memory) {
        require(ownerOf[id] != address(0), "nonexistent");
        return string(abi.encodePacked(baseURI, _toString(id), ".json"));
    }
    function setBaseURI(string memory u) external { require(msg.sender == owner, "not owner"); baseURI = u; }
    function mintCrew() external {
        require(msg.sender == owner, "not owner");
        require(totalSupply == 0, "already minted");
        for (uint256 i = 1; i <= MAX; i++) {
            ownerOf[i] = msg.sender;
            emit Transfer(address(0), msg.sender, i);
        }
        balanceOf[msg.sender] = MAX;
        totalSupply = MAX;
    }
    function approve(address to, uint256 id) external {
        require(msg.sender == ownerOf[id] || isApprovedForAll[ownerOf[id]][msg.sender], "not authorized");
        getApproved[id] = to; emit Approval(ownerOf[id], to, id);
    }
    function setApprovalForAll(address op, bool ok) external {
        isApprovedForAll[msg.sender][op] = ok; emit ApprovalForAll(msg.sender, op, ok);
    }
    function transferFrom(address from, address to, uint256 id) public {
        require(ownerOf[id] == from && to != address(0), "bad transfer");
        require(msg.sender == from || getApproved[id] == msg.sender || isApprovedForAll[from][msg.sender], "not authorized");
        getApproved[id] = address(0);
        balanceOf[from]--; balanceOf[to]++; ownerOf[id] = to;
        emit Transfer(from, to, id);
    }
    function safeTransferFrom(address from, address to, uint256 id) external { transferFrom(from, to, id); }
    function safeTransferFrom(address from, address to, uint256 id, bytes calldata) external { transferFrom(from, to, id); }
    function _toString(uint256 v) internal pure returns (string memory) {
        if (v == 0) return "0";
        uint256 t = v; uint256 d;
        while (t != 0) { d++; t /= 10; }
        bytes memory b = new bytes(d);
        while (v != 0) { d--; b[d] = bytes1(uint8(48 + v % 10)); v /= 10; }
        return string(b);
    }
}
