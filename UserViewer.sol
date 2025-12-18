// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./OliveData.sol";

contract UserViewer {
    OliveData public dataContract;

    constructor(address _dataContractAddress) {
        dataContract = OliveData(_dataContractAddress);
    }

    // Updated function to return Farmer Name and Steps History
    function getFullLotDetails(uint256 _lotId) public view returns (
        string memory farmerName, 
        OliveData.Step[] memory steps
    ) {
        // 1. Get the Farmer Name from the 'lots' mapping
        // Structure: (id, lotOwner, farmerName, harvestDate, oilQuantity, isExtracted, extractor, extractionDate)
        // We only care about the 3rd item: farmerName
        
        (
            ,             // 1. id (skip)
            ,             // 2. lotOwner (skip)
            farmerName,   // 3. farmerName <--- KEEP THIS
            ,             // 4. harvestDate (skip)
            ,             // 5. oilQuantity (skip)
            ,             // 6. isExtracted (skip)
            ,             // 7. extractor (skip)
                          // 8. extractionDate (skip)
        ) = dataContract.lots(_lotId);
        
        // 2. Get the History Array using the helper function
        steps = dataContract.getLotHistory(_lotId);

        return (farmerName, steps);
    }
}