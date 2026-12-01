# 🚀 Solidity & Web3 Smart Contracts Portfolio

A comprehensive showcase of production-ready Smart Contracts built with **Solidity**, leveraging **OpenZeppelin** security standards, and tested using **Remix IDE**. 

This repository demonstrates practical implementations ranging from core state management to advanced security patterns and decentralized app (DApp) financial logic.

---

## 🛠️ Tech Stack & Standards

* **Language:** Solidity `^0.8.29`
* **Development Environment:** Remix IDE
* **Libraries & Frameworks:** OpenZeppelin Contracts (v5.x)
* **Standards Implemented:** ERC-20, ERC-721 (NFT), IERC20 Interface
* **Design Patterns & Security:** Checks-Effects-Interactions, Access Control (`Ownable`), Gas Optimization (`Custom Errors`), Anti-Reentrancy (`ReentrancyGuard`)

---

## 📚 Portfolio Projects Summary

| # | Contract File | Standards / Modules | Key Features & Architecture |
|---|---------------|---------------------|-----------------------------|
| 1 | `01_BankSederhana.sol` | Native ETH | Deposit/Withdraw logic, Custom Errors, Gas optimization, Events. |
| 2 | `02_KoinSaya.sol` | Manual ERC-20 | Low-level token implementation (`balanceOf`, `allowance`, `approve`, `transferFrom`). |
| 3 | `03_TokenProfesional.sol` | OpenZeppelin `ERC20` | Production-grade ERC-20 token using inheritance and initial minting. |
| 4 | `04_KoleksiNFT.sol` | `ERC721URIStorage`, `Ownable` | Web3 NFT Certificate collection linked with IPFS metadata URI and access control. |
| 5 | `05_VaultToken.sol` | `IERC20` Interface | Multi-contract interaction for escrowing external ERC-20 tokens safely. |
| 6 | `06_VaultAman.sol` | OpenZeppelin `ReentrancyGuard` | Defense-in-depth vault protected against Reentrancy Attacks using `nonReentrant`. |
| 7 | `07_GalangDana.sol` | `Ownable`, `ReentrancyGuard` | **Capstone Project:** Decentralized Crowdfunding DApp featuring time bounds, target limits, & automated refund logic. |

---

## 🧪 How to Test via Remix IDE

1. Open [Remix IDE](https://remix.ethereum.org).
2. Create a new workspace and copy any contract file from the `contracts/` directory into Remix.
3. Select the Solidity Compiler version `0.8.29` (or compatible `^0.8.0`) and click **Compile**.
4. Navigate to the **Deploy & Run Transactions** tab:
   - Select **Remix VM (Cancun/Paris)** environment.
   - For contracts requiring constructor arguments (e.g., `GalangDana.sol` or `VaultToken.sol`), input the target parameters before clicking **Deploy**.

---

## 🛡️ Security Best Practices Applied

- **Checks-Effects-Interactions Pattern:** All state changes occur before external call execution (`.call`).
- **Custom Errors:** Replaced verbose string error messages with Solidity `error` types to minimize gas execution cost.
- **Strict Access Control:** Owner-only administrative functions guarded by `onlyOwner`.
- **Reentrancy Protection:** Financial withdrawal mechanisms protected by OpenZeppelin's `ReentrancyGuard`.

---

## 📄 License

Distributed under the **MIT License**. See `LICENSE` for more information.
