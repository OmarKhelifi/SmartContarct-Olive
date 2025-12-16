// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./OliveData.sol";

contract UserViewer {
    OliveData public dataContract;

    constructor(address _dataContractAddress) {
        dataContract = OliveData(_dataContractAddress);
    }

function getFullLotDetails(uint256 _lotId) public view returns (
        string memory farmerName,
        uint256 quantity,
        bool isReady
    ) {
        // Corrected Mapping:
        // 1. (skip id)
        // 2. farmerName
        // 3. (skip harvestDate)
        // 4. quantity  <-- This comes immediately after harvestDate (history is skipped)
        // 5. isReady
        // 6. (skip extractor)
        // 7. (skip extractionDate)
        
        ( , farmerName, , quantity, isReady, , ) = dataContract.lots(_lotId);
        
        return (farmerName, quantity, isReady);
    }
}