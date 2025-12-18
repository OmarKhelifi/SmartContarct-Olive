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
        // UPDATE: We pass 'msg.sender' as the 3rd argument (the owner of this lot)
        dataContract.createLotInStorage(_farmerName, _harvestDate, msg.sender);
    }

    // --- 2. Add Step (e.g., "Washing", "Grinding") ---
    function addStep(uint256 _lotId, string memory _description) public {
        // UPDATE: The tuple structure changed because 'lotOwner' was added to OliveData.
        // New Order: (id, lotOwner, farmerName, harvestDate, oilQuantity, isExtracted, extractor, extractionDate)
        
        (
            uint256 id, 
            , // lotOwner (skip)
            , // farmerName (skip)
            , // harvestDate (skip)
            , // oilQuantity (skip)
            bool isExtracted, 
            , // extractor (skip)
              // extractionDate (skip)
        ) = dataContract.lots(_lotId);
        
        require(id != 0, "Error: Lot ID does not exist.");
        require(!isExtracted, "Error: Cannot add steps after extraction.");

        // Write to storage
        dataContract.addStepInStorage(_lotId, _description, msg.sender);
    }

    // --- 3. Extract Oil (The core role of the Press) ---
    function extractOil(uint256 _lotId, uint256 _quantity) public {
        // UPDATE: Corrected tuple mapping here as well
        (
            uint256 id, 
            , // lotOwner
            , // farmerName
            , // harvestDate
            , // oilQuantity
            bool isExtracted, 
            , // extractor
              // extractionDate
        ) = dataContract.lots(_lotId);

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