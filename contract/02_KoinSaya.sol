// SPDX-License-Identifier: MIT
pragma solidity ^0.8.29;

contract Koin{ 
    string public name = "Koin Saya";
    string public symbol = "KSAY";
    uint8 public decimals = 18;
    uint256 public totalSupply;
    error SaldoTidakCukup();
    error IzinTidakCukup();

    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;
    event Transfer(address indexed from, address indexed to, uint256 jumlah);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    constructor(){
        totalSupply = 1000000 * (10 ** 18);
        balanceOf[msg.sender] = totalSupply;
    }

    function transfer(address _to, uint256 _value) public returns (bool){
        if (balanceOf[msg.sender] < _value) {revert SaldoTidakCukup();}
        balanceOf[msg.sender] -= _value;
        balanceOf[_to] += _value;
        emit Transfer(msg.sender, _to, _value);
        return true;
    }

    function approve(address _spender, uint256 _value) public returns (bool){
        allowance[msg.sender][_spender] = _value;
        emit Approval(msg.sender, _spender, _value);
        return true;
    }

    function transferFrom(address _from, address _to, uint256 _value) public returns (bool){
        if (balanceOf[_from] < _value) {revert SaldoTidakCukup();}
        if (allowance[_from][msg.sender] < _value) {revert IzinTidakCukup();}
        allowance[_from][msg.sender] -= _value;
        balanceOf[_from] -= _value;
        balanceOf[_to] += _value;
        emit Transfer(_from, _to, _value);
        return true;
    }
}
