// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/FoundryToken.sol";

/**
 * @title FoundryTokenTest
 * @notice Comprehensive test suite for FoundryToken contract
 * @dev Includes unit tests and fuzz tests for all core functionality
 */
contract FoundryTokenTest is Test {
    FoundryToken token;

    address owner;
    address alice;
    address bob;

    // Event declaration for testing
    event TokensMinted(address indexed to, uint256 amount);

    function setUp() public {
        owner = address(this);
        alice = address(0xA11CE);
        bob = address(0xB0B);

        token = new FoundryToken();
    }

    // ========================================
    // Initial Supply & Deployment Tests
    // ========================================

    function test_InitialSupplyIsOneMillion() public view {
        uint256 expected = 1_000_000 * 10 ** token.decimals();
        assertEq(token.totalSupply(), expected);
    }

    function test_DeployerReceivesAllInitialSupply() public view {
        uint256 expected = 1_000_000 * 10 ** token.decimals();
        assertEq(token.balanceOf(owner), expected);
    }

    function test_TokenMetadata() public view {
        assertEq(token.name(), "Foundry Token");
        assertEq(token.symbol(), "FDY");
        assertEq(token.decimals(), 18);
    }

    // ========================================
    // Transfer Tests
    // ========================================

    function test_TransferUpdatesBalances() public {
        uint256 amount = 100 * 10 ** token.decimals();

        token.transfer(alice, amount);

        assertEq(token.balanceOf(alice), amount);
        assertEq(
            token.balanceOf(owner),
            token.totalSupply() - amount
        );
    }

    function test_TransferMoreThanBalanceReverts() public {
        uint256 ownerBalance = token.balanceOf(owner);
        uint256 tooMuch = ownerBalance + 1;

        vm.expectRevert();
        token.transfer(alice, tooMuch);
    }

    function test_TransferToZeroAddressReverts() public {
        uint256 amount = 100 * 10 ** token.decimals();
        
        vm.expectRevert();
        token.transfer(address(0), amount);
    }

    // ========================================
    // Approve & TransferFrom Tests
    // ========================================

    function test_ApproveAndTransferFromFlow() public {
        uint256 amount = 250 * 10 ** token.decimals();

        // Owner approves bob to spend 'amount'
        token.approve(bob, amount);
        assertEq(token.allowance(owner, bob), amount);

        // Bob executes transferFrom from owner to alice
        vm.prank(bob);
        token.transferFrom(owner, alice, amount);

        assertEq(token.balanceOf(alice), amount);
        assertEq(token.allowance(owner, bob), 0);
    }

    function test_TransferFromMoreThanAllowanceReverts() public {
        uint256 approved = 10 * 10 ** token.decimals();
        uint256 spendMore = approved + 1;

        token.approve(bob, approved);

        vm.prank(bob);
        vm.expectRevert();
        token.transferFrom(owner, alice, spendMore);
    }

    function test_TransferFromMoreThanBalanceReverts() public {
        uint256 ownerBalance = token.balanceOf(owner);
        token.approve(bob, type(uint256).max);

        vm.prank(bob);
        vm.expectRevert();
        token.transferFrom(owner, alice, ownerBalance + 1);
    }

    // ========================================
    // Mint Tests (Owner Access Control)
    // ========================================

    function test_OwnerCanMint() public {
        uint256 mintAmount = 500 * 10 ** token.decimals();
        uint256 initialSupply = token.totalSupply();

        token.mint(alice, mintAmount);

        assertEq(token.balanceOf(alice), mintAmount);
        assertEq(token.totalSupply(), initialSupply + mintAmount);
    }

    function test_NonOwnerCannotMint() public {
        uint256 mintAmount = 1 * 10 ** token.decimals();

        vm.prank(alice);
        vm.expectRevert();
        token.mint(alice, mintAmount);
    }

    function test_MintEmitsEvent() public {
        uint256 mintAmount = 100 * 10 ** token.decimals();

        vm.expectEmit(true, false, false, true);
        emit TokensMinted(alice, mintAmount);
        
        token.mint(alice, mintAmount);
    }

    function test_MintToZeroAddressReverts() public {
        uint256 mintAmount = 100 * 10 ** token.decimals();
        
        vm.expectRevert("FoundryToken: mint to zero address");
        token.mint(address(0), mintAmount);
    }

    // ========================================
    // Ownership Tests
    // ========================================

    function test_OwnerIsDeployer() public view {
        assertEq(token.owner(), owner);
    }

    function test_OwnershipCanBeTransferred() public {
        token.transferOwnership(alice);
        assertEq(token.owner(), alice);
    }

    // ========================================
    // Fuzz Tests
    // ========================================

    function testFuzz_Transfer(uint256 amount) public {
        uint256 bal = token.balanceOf(owner);
        vm.assume(amount <= bal);

        token.transfer(alice, amount);

        assertEq(token.balanceOf(alice), amount);
        assertEq(token.balanceOf(owner), bal - amount);
    }

    function testFuzz_ApproveTransferFrom(uint256 amount) public {
        uint256 bal = token.balanceOf(owner);
        vm.assume(amount <= bal);

        token.approve(bob, amount);

        vm.prank(bob);
        token.transferFrom(owner, alice, amount);

        assertEq(token.balanceOf(alice), amount);
    }

    function testFuzz_Mint(uint256 amount) public {
        // Limit amount to avoid overflow
        vm.assume(amount <= type(uint256).max - token.totalSupply());
        
        uint256 initialSupply = token.totalSupply();
        
        token.mint(alice, amount);
        
        assertEq(token.balanceOf(alice), amount);
        assertEq(token.totalSupply(), initialSupply + amount);
    }
}
