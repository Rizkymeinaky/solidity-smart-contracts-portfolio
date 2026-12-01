// SPDX-License-Identifier: MIT
pragma solidity ^0.8.29;


import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

contract GalangDana is Ownable, ReentrancyGuard{
    
    uint256 public targetDana;
    uint256 public batasWaktu;
    uint256 public totalDanaTerkumpul;

    error PenggalanganSelesai();
    error PenggalanganBelumSelesai();
    error TargetTidakTercapai();
    error TargetSudahTercapai();
    error TidakAdaKontribusi();
    error TransferGagal();

    mapping(address => uint256) public kontribusi;
    event DonasiMasuk(address indexed penyumbang, uint256 jumlah);
    event DanaCair(address indexed owner, uint256 jumlah);
    event RefundBerhasil(address indexed penyumbang, uint256 jumlah);

    constructor(uint256 _targetDana, uint256 _durasiDalamDetik) Ownable(msg.sender)
    {
        targetDana = _targetDana;
        batasWaktu = block.timestamp + _durasiDalamDetik;
    }

    function donasi() public payable{
        if (block.timestamp >= batasWaktu) {revert PenggalanganSelesai();}
        totalDanaTerkumpul += msg.value;
        kontribusi[msg.sender] += msg.value;
        emit DonasiMasuk(msg.sender, msg.value);
    }

    function cairkanDana() public onlyOwner nonReentrant{
        if (block.timestamp < batasWaktu) {revert PenggalanganBelumSelesai();}
        if (totalDanaTerkumpul < targetDana) {revert TargetTidakTercapai();}
        uint256 jumlahCair = address(this).balance;
        (bool sukses, ) = payable(msg.sender).call{value: jumlahCair}("");
        if (!sukses) {revert TransferGagal();}
        emit DanaCair(msg.sender, jumlahCair);
    }

    function refund() public nonReentrant {
        if (block.timestamp < batasWaktu) {revert PenggalanganBelumSelesai();}
        if (totalDanaTerkumpul >= targetDana) {revert TargetSudahTercapai();}
        uint256 jumlahRefund = kontribusi[msg.sender];
        if (jumlahRefund == 0) {revert TidakAdaKontribusi();}
        kontribusi[msg.sender] == 0;
        (bool sukses,) = payable(msg.sender).call{value: jumlahRefund}("");
        if (!sukses) {revert TransferGagal();}
        emit RefundBerhasil(msg.sender, jumlahRefund);
    }


}
