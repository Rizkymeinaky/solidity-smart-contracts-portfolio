// SPDX-License-Identifier: MIT
pragma solidity ^0.8.29;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract TokenProfesional is ERC20 {
    constructor() ERC20("Token Profesional", "PRO") {
    // Cetak 1 juta token ke akun pembuat
    _mint(msg.sender, 1000000 * (10 ** decimals()));
    }
}
