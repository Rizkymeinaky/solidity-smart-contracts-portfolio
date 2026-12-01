// SPDX-License-Identifier: MIT
pragma solidity ^0.8.29;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";

contract KoleksiNFT is ERC721URIStorage, Ownable {
    uint256 public tokenCounter;

    // Inisialisasi ERC721 dan Ownable dilakukan di header constructor
    constructor() 
        ERC721("Sertifikat WEB3", "SW3") 
        Ownable(msg.sender) 
    {}
        // tokenCounter otomatis bernilai 0
    

    // Tempelkan 'onlyOwner' langsung dari library OpenZeppelin
    function cetakNFT(address _penerima, string memory _tokenURI) public onlyOwner {
        _safeMint(_penerima, tokenCounter);
        _setTokenURI(tokenCounter, _tokenURI);
        tokenCounter++;
    }
}
