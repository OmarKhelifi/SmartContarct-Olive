// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./OliveData.sol";

contract FarmerActions {
    OliveData public dataContract;

    constructor(address _dataContractAddress) {
        dataContract = OliveData(_dataContractAddress);
    }

    function createLot(string memory _farmerName, string memory _harvestDate) public {
        // You can add logic here: e.g., require(msg.sender == registeredFarmer)
        dataContract.createLotInStorage(_farmerName, _harvestDate);
    }

    // Farmers might also add steps like "Transporting to Press"
    // function addStep(...) public { ... }
}