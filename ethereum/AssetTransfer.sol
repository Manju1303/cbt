// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title AssetTransfer
 * @dev Smart contract for creating and transferring digital assets on Ethereum
 * @notice This contract demonstrates asset ownership management on a public blockchain
 */
contract AssetTransfer {
    
    // Asset structure
    struct Asset {
        string assetId;
        string description;
        uint256 value;
        address owner;
        bool exists;
    }
    
    // Mapping from asset ID to Asset
    mapping(string => Asset) private assets;
    
    // Array to keep track of all asset IDs
    string[] private assetIds;
    
    // Events
    event AssetCreated(string indexed assetId, string description, uint256 value, address owner);
    event AssetTransferred(string indexed assetId, address indexed previousOwner, address indexed newOwner);
    event AssetValueUpdated(string indexed assetId, uint256 oldValue, uint256 newValue);
    
    // Modifiers
    modifier assetExists(string memory _assetId) {
        require(assets[_assetId].exists, "Asset does not exist");
        _;
    }
    
    modifier onlyOwner(string memory _assetId) {
        require(assets[_assetId].owner == msg.sender, "Only asset owner can perform this action");
        _;
    }
    
    /**
     * @dev Create a new asset
     * @param _assetId Unique identifier for the asset
     * @param _description Description of the asset
     * @param _value Value of the asset
     */
    function createAsset(
        string memory _assetId,
        string memory _description,
        uint256 _value
    ) public {
        require(!assets[_assetId].exists, "Asset already exists");
        require(bytes(_assetId).length > 0, "Asset ID cannot be empty");
        
        assets[_assetId] = Asset({
            assetId: _assetId,
            description: _description,
            value: _value,
            owner: msg.sender,
            exists: true
        });
        
        assetIds.push(_assetId);
        
        emit AssetCreated(_assetId, _description, _value, msg.sender);
    }
    
    /**
     * @dev Transfer asset ownership to a new owner
     * @param _assetId The ID of the asset to transfer
     * @param _newOwner The address of the new owner
     */
    function transferAsset(string memory _assetId, address _newOwner) 
        public 
        assetExists(_assetId) 
        onlyOwner(_assetId) 
    {
        require(_newOwner != address(0), "New owner cannot be zero address");
        require(_newOwner != msg.sender, "Cannot transfer to yourself");
        
        address previousOwner = assets[_assetId].owner;
        assets[_assetId].owner = _newOwner;
        
        emit AssetTransferred(_assetId, previousOwner, _newOwner);
    }
    
    /**
     * @dev Update the value of an asset
     * @param _assetId The ID of the asset
     * @param _newValue The new value
     */
    function updateAssetValue(string memory _assetId, uint256 _newValue)
        public
        assetExists(_assetId)
        onlyOwner(_assetId)
    {
        uint256 oldValue = assets[_assetId].value;
        assets[_assetId].value = _newValue;
        
        emit AssetValueUpdated(_assetId, oldValue, _newValue);
    }
    
    /**
     * @dev Get asset details by ID
     * @param _assetId The ID of the asset to query
     * @return assetId The asset ID
     * @return description The asset description
     * @return value The asset value
     * @return owner The current owner address
     */
    function getAsset(string memory _assetId) 
        public 
        view 
        assetExists(_assetId) 
        returns (
            string memory assetId,
            string memory description,
            uint256 value,
            address owner
        ) 
    {
        Asset memory asset = assets[_assetId];
        return (asset.assetId, asset.description, asset.value, asset.owner);
    }
    
    /**
     * @dev Check if an asset exists
     * @param _assetId The ID of the asset
     * @return bool True if asset exists
     */
    function assetExistsCheck(string memory _assetId) public view returns (bool) {
        return assets[_assetId].exists;
    }
    
    /**
     * @dev Get the owner of an asset
     * @param _assetId The ID of the asset
     * @return address The owner's address
     */
    function getAssetOwner(string memory _assetId) 
        public 
        view 
        assetExists(_assetId) 
        returns (address) 
    {
        return assets[_assetId].owner;
    }
    
    /**
     * @dev Get total number of assets created
     * @return uint256 Total asset count
     */
    function getTotalAssets() public view returns (uint256) {
        return assetIds.length;
    }
    
    /**
     * @dev Get all asset IDs
     * @return string[] Array of all asset IDs
     */
    function getAllAssetIds() public view returns (string[] memory) {
        return assetIds;
    }
}
