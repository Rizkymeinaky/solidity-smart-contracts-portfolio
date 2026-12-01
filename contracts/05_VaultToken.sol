// SPDX-License-Identifier: MIT
pragma solidity ^0.8.29;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract VaultToken {

    IERC20 public tokenAturan;
    mapping(address => uint256) public saldoToken;
    error SaldoTidakCukup();

    constructor(address _alamatToken)
        {tokenAturan = IERC20(_alamatToken);}
        


    function setorToken(uint256 _jumlah) public {
        tokenAturan.transferFrom(msg.sender, address(this), _jumlah);
        saldoToken[msg.sender] += _jumlah;

    }

    function tarikToken(uint256 _jumlah) public {
        if (saldoToken[msg.sender] < _jumlah) {revert SaldoTidakCukup();}
        saldoToken[msg.sender] -= _jumlah;
        tokenAturan.transfer(msg.sender, _jumlah);
    }


}   
