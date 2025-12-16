// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract OliveData {
    // --- Structures ---
    struct Step {
        string description;
        uint256 timestamp;
        address responsible;
    }

    struct Lot {
        uint256 id;
        string farmerName;
        string harvestDate;
        Step[] history;
        uint256 oilQuantity;
        bool isExtracted;
        address extractor;
        uint256 extractionDate;
    }

    // --- State Variables ---
    mapping(uint256 => Lot) public lots;
    uint256 public lotCounter;

    // Mapping to store multiple authorized contracts (Farmer, Press, etc.)
    mapping(address => bool) public authorizedControllers;
    address public owner;

    // --- Events (These must be defined here!) ---
    event LotCreated(uint256 indexed lotId, string farmerName, string harvestDate);
    event StepAdded(uint256 indexed lotId, string description, address responsible); // <--- This was missing
    event OilExtracted(uint256 indexed lotId, uint256 quantity, address responsible);

    constructor() {
        owner = msg.sender;
    }

    // --- Access Control ---
    modifier onlyController() {
        require(authorizedControllers[msg.sender], "Access Denied: Not an authorized contract");
        _;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner");
        _;
    }

    // Function to authorize a new role contract (Farmer, Press, etc.)
    function addController(address _contractAddress) external onlyOwner {
        authorizedControllers[_contractAddress] = true;
    }

    // --- Storage Setters (Callable by FarmerActions or PressActions) ---
    
    function createLotInStorage(string memory _farmerName, string memory _harvestDate) external onlyController returns (uint256) {
        lotCounter++;
        uint256 newLotId = lotCounter;
        Lot storage newLot = lots[newLotId];
        newLot.id = newLotId;
        newLot.farmerName = _farmerName;
        newLot.harvestDate = _harvestDate;
        newLot.isExtracted = false;

        emit LotCreated(newLotId, _farmerName, _harvestDate);
        return newLotId;
    }

    function addStepInStorage(uint256 _lotId, string memory _description, address _responsible) external onlyController {
        Step memory newStep = Step({
            description: _description,
            timestamp: block.timestamp,
            responsible: _responsible
        });
        lots[_lotId].history.push(newStep);
        
        emit StepAdded(_lotId, _description, _responsible);
    }

    function setExtractionData(uint256 _lotId, uint256 _quantity, address _extractor) external onlyController {
        Lot storage lot = lots[_lotId];
        lot.oilQuantity = _quantity;
        lot.isExtracted = true;
        lot.extractor = _extractor;
        lot.extractionDate = block.timestamp;
        
        emit OilExtracted(_lotId, _quantity, _extractor);
    }

    // --- View Helpers ---
    function getLotHistory(uint256 _lotId) external view returns (Step[] memory) {
        return lots[_lotId].history;
    }
}