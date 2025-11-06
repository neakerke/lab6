// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract MyToken is ERC20, Ownable {
    uint256 public constant MAX_SUPPLY = 1000000 * 10**8;
    uint256 public totalMinted = 0;

    constructor() ERC20("AkerkeToken", "AAA") Ownable(msg.sender) {
    
    }

    function mint(address to, uint256 amount) public onlyOwner {
        require(totalMinted + amount <= MAX_SUPPLY, "MyToken: Exceeds maximum supply");
        totalMinted += amount;
        _mint(to, amount);
    }

    function decimals() public view virtual override returns (uint8) {
        return 8; 
    }

    function remainingMintable() public view returns (uint256) {
        return MAX_SUPPLY - totalMinted;
    }
}