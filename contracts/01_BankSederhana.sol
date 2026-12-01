// SPDX-License-Identifier: MIT
pragma solidity ^0.8.29;

contract BankSederhana{
    mapping(address => uint256) public saldo;
    address public owner;
    error BukanOwner();
    error SaldoTidakCukup();
    error TransferGagal();

    event SetorSukses(address nasabah, uint256 jumlah);
    event TarikSukses(address nasabah, uint256 jumlah);

    constructor(){
        owner = msg.sender;
    }

    modifier onlyOwner(){
        if (msg.sender != owner){
            revert BukanOwner();
        }
        _;
    }

    function nabung() public payable{
        saldo[msg.sender] += msg.value;
        emit SetorSukses(msg.sender, msg.value);
    }

    function tarik(uint256 _jumlah) public{
        if (saldo[msg.sender] < _jumlah) {revert SaldoTidakCukup();}
        saldo[msg.sender] -= _jumlah;
        (bool sukses,) = payable(msg.sender).call{value: _jumlah}("");
        if (!sukses) {revert TransferGagal();}
        emit TarikSukses(msg.sender, _jumlah);
    }

    function cekTotalUangBank() public view onlyOwner returns(uint256){
        return address(this).balance;
    }
}
