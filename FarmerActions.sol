// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./OliveData.sol";

contract FarmerActions {
    OliveData public dataContract;

    constructor(address _dataContractAddress) {
        dataContract = OliveData(_dataContractAddress);
    }

    // --- Write ---
    function createLot(string memory _farmerName, string memory _harvestDate) public {
        // We now pass 'msg.sender' so OliveData knows YOU created this lot
        dataContract.createLotInStorage(_farmerName, _harvestDate, msg.sender);
    }

    // --- Read ---
    function getLotOilDetails(uint256 _lotId) public view returns (uint256 quantity, bool isExtracted) {
        // The mapping structure in OliveData has changed due to the new struct field.
        // Order: (id, lotOwner, farmerName, harvestDate, oilQuantity, isExtracted, extractor, extractionDate)
        
        (
            , // id
            address owner, // <--- Retrieve the owner
            , // farmerName
            , // harvestDate
            uint256 lotQuantity, 
            bool lotIsExtracted, 
            , // extractor
              // extractionDate
        ) = dataContract.lots(_lotId);

        // CHECK: Is the person calling this function the same person who created the lot?
        require(owner == msg.sender, "Access Denied: You did not create this lot.");

        return (lotQuantity, lotIsExtracted);
    }
}