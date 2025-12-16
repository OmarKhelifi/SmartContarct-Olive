// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./OliveData.sol";

contract PressActions {
    
    OliveData public dataContract;

    constructor(address _dataContractAddress) {
        dataContract = OliveData(_dataContractAddress);
    }

    // --- 1. Create Lot (The Press can now create lots too) ---
    function createLot(string memory _farmerName, string memory _harvestDate) public {
        // You can add "Press specific" logic here if needed
        dataContract.createLotInStorage(_farmerName, _harvestDate);
    }

    // --- 2. Add Step (e.g., "Washing", "Grinding") ---
    function addStep(uint256 _lotId, string memory _description) public {
        // Validation: Check if lot exists
        (uint256 id, , , , bool isExtracted, , ) = dataContract.lots(_lotId);
        
        require(id != 0, "Error: Lot ID does not exist.");
        require(!isExtracted, "Error: Cannot add steps after extraction.");

        // Write to storage
        dataContract.addStepInStorage(_lotId, _description, msg.sender);
    }

    // --- 3. Extract Oil (The core role of the Press) ---
    function extractOil(uint256 _lotId, uint256 _quantity) public {
        // Validation
        (uint256 id, , , , bool isExtracted, , ) = dataContract.lots(_lotId);

        require(id != 0, "Error: Lot ID does not exist.");
        require(!isExtracted, "Error: Oil already extracted.");
        require(_quantity > 0, "Error: Quantity must be positive.");

        // Write to storage
        dataContract.setExtractionData(_lotId, _quantity, msg.sender);
    }

    // --- 4. See History (Read the steps) ---
    function getLotHistory(uint256 _lotId) public view returns (OliveData.Step[] memory) {
        // We forward the call to OliveData's helper function
        return dataContract.getLotHistory(_lotId);
    }
}