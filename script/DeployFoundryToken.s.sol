// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/FoundryToken.sol";

/**
 * @title DeployFoundryToken
 * @notice Deployment script for FoundryToken contract
 * @dev Reads PRIVATE_KEY from .env file for deployment
 */
contract DeployFoundryToken is Script {
    function run() external returns (FoundryToken token) {
        // Read the PRIVATE_KEY from .env file
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(deployerPrivateKey);

        // Deploy the contract
        token = new FoundryToken();

        vm.stopBroadcast();

        console2.log("FoundryToken deployed at:", address(token));
        console2.log("Deployer address:", vm.addr(deployerPrivateKey));
        console2.log("Initial supply:", token.totalSupply());
    }
}
