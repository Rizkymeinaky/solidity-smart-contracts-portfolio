// SPDX-License-Identifier: MIT
pragma solidity ^0.8.29;

import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

contract VaultAman is ReentrancyGuard {
    mapping(address => uint256) public saldoETH;
    error SaldoTidakCukup();
    error TransferGagal();

    function setorETH() public payable {
        saldoETH[msg.sender] += msg.value;
    }

    function tarikETH(uint256 _jumlah) public nonReentrant {
        if (saldoETH[msg.sender] < _jumlah) {revert SaldoTidakCukup();}
        saldoETH[msg.sender] -= _jumlah;
        (bool sukses, ) = payable(msg.sender).call{value: _jumlah}("");
        if (!sukses) {revert TransferGagal();}
    }
}
