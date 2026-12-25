// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721Royalty.sol";
import "@openzeppelin/contracts/utils/Base64.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/Strings.sol";
/// @notice A limited collection of on-chain SVGs. Owners rotate through three color phases. The creator controls the public mint window and receives a 5% royalty where marketplaces honor ERC-2981.

contract Orbit is ERC721Royalty, Ownable {
    uint256 public minted;
    bool public open = true;
    mapping(uint256 => uint8) public phase;

    event MetadataUpdate(uint256 tokenId);

    constructor() ERC721("Orbit", "ORB") Ownable(msg.sender) {
        _setDefaultRoyalty(msg.sender, 500);
    }
    /// @notice Enable or suspend free public minting.

    function setOpen(bool active) external onlyOwner {
        open = active;
    }
    /// @notice Mint the next sequential identifier. The cap applies across all accounts.

    function mint(address to) external returns (uint256 id) {
        require(open && minted < 4096);
        id = ++minted;
        _safeMint(to, id);
    }
    /// @notice Advance the owner's palette and notify metadata indexers.

    function rotate(uint256 id) external {
        require(msg.sender == ownerOf(id));
        phase[id] = (phase[id] + 1) % 3;
        emit MetadataUpdate(id);
    }
    /// @notice Return self-contained JSON containing a base64 SVG.

    function tokenURI(uint256 id) public view override returns (string memory) {
        _requireOwned(id);
        string[3] memory colors = ["#ffc857", "#11b5ae", "#af79ff"];
        bytes memory svg = abi.encodePacked(
            '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><rect width="100" height="100" fill="#111827"/><circle cx="50" cy="50" r="32" fill="',
            colors[phase[id]],
            '"/></svg>'
        );
        return string.concat(
            "data:application/json;base64,",
            Base64.encode(
                abi.encodePacked(
                    '{"name":"Orbit #',
                    Strings.toString(id),
                    '","image":"data:image/svg+xml;base64,',
                    Base64.encode(svg),
                    '"}'
                )
            )
        );
    }
}
