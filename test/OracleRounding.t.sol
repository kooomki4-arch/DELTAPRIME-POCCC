// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.17;

import "forge-std/Test.sol";

interface IOracle {
    function getPrice(address token) external view returns (uint256);
}

contract DeltaPrimeOraclePoC is Test {
    address constant ORACLE = 0x62Cf82FB0484aF382714cD09296260edc1DC0c6c;
    
    // مثال token (بدّله باللي استعملتوه في التقرير)
    address constant TOKEN = 0x4200000000000000000000000000000000000006; // WETH on Base

    function setUp() public {
        vm.createSelectFork(vm.envString("BASE_RPC_URL"));
    }

    function testDustPriceInflation() public {
        uint256 price = IOracle(ORACLE).getPrice(TOKEN);

        console.log("Oracle price:", price);

        // السعر لازم يكون > 0 حتى مع rounding
        assertGt(price, 0);
    }
}