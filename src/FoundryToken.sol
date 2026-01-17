// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title FoundryToken
 * @author Your Name
 * @notice ERC-20 token with minting capabilities restricted to the contract owner
 * @dev Extends OpenZeppelin's ERC20 and Ownable contracts
 */
contract FoundryToken is ERC20, Ownable {
    /// @notice Emitted when new tokens are minted
    event TokensMinted(address indexed to, uint256 amount);

    /**
     * @notice Initializes the FoundryToken contract
     * @dev Mints initial supply of 1,000,000 tokens to the deployer
     */
    constructor() ERC20("Foundry Token", "FDY") Ownable(msg.sender) {
        _mint(msg.sender, 1_000_000 * 10 ** decimals());
    }

    /**
     * @notice Mints new tokens to a specified address
     * @dev Only callable by the contract owner
     * @param to The address that will receive the minted tokens
     * @param amount The amount of tokens to mint (in wei units)
     */
    function mint(address to, uint256 amount) external onlyOwner {
        require(to != address(0), "FoundryToken: mint to zero address");
        _mint(to, amount);
        emit TokensMinted(to, amount);
    }
}
