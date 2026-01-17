// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/FoundryToken.sol";

/**
 * @title MintFoundryToken
 * @notice Script to mint additional FoundryToken tokens
 * @dev Requires PRIVATE_KEY and TOKEN_ADDRESS in .env file
 */
contract MintFoundryToken is Script {
    function run() external {
        // Read environment variables from .env
        uint256 pk = vm.envUint("PRIVATE_KEY");
        
        // Read the deployed token address from environment
        // Set TOKEN_ADDRESS in your .env file with the deployed contract address
        address tokenAddr = vm.envAddress("TOKEN_ADDRESS");
        FoundryToken token = FoundryToken(tokenAddr);

        // Recipient address (defaults to the owner/deployer)
        address to = vm.addr(pk);

        // Amount to mint (example: 500 tokens with 18 decimals)
        // Modify this value as needed
        uint256 amount = 500 * 10 ** token.decimals();

        // Execute the mint transaction
        vm.startBroadcast(pk);
        token.mint(to, amount);
        vm.stopBroadcast();

        // Log the results
        console2.log("=== Mint Transaction Successful ===");
        console2.log("Token Address:", tokenAddr);
        console2.log("Recipient:", to);
        console2.log("Amount Minted:", amount);
        console2.log("New Balance:", token.balanceOf(to));
        console2.log("Total Supply:", token.totalSupply());
    }
}
