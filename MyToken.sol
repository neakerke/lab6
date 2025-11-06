// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/contracts/token/ERC20/ERC20.sol";

contract MyTestToken is ERC20 {
    constructor(uint256 initialSupply) ERC20("Akerke", "MTT") {
        _mint(msg.sender, initialSupply); // initialSupply указывать в wei-единицах токена (decimals = 18)
    }
}
