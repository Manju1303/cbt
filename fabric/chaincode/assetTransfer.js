/*
 * Asset Transfer Chaincode for Hyperledger Fabric
 * Implements asset creation and ownership transfer on a permissioned blockchain
 */

'use strict';

const { Contract } = require('fabric-contract-api');

class AssetTransfer extends Contract {

    /**
     * Initialize the ledger with sample assets (optional)
     * @param {Context} ctx - Transaction context
     */
    async InitLedger(ctx) {
        const assets = [
            {
                ID: 'ASSET001',
                Description: 'Sample Laptop',
                Value: 1000,
                Owner: 'Org1User',
                CreatedAt: new Date().toISOString()
            },
            {
                ID: 'ASSET002',
                Description: 'Office Printer',
                Value: 500,
                Owner: 'Org2User',
                CreatedAt: new Date().toISOString()
            }
        ];

        for (const asset of assets) {
            await ctx.stub.putState(asset.ID, Buffer.from(JSON.stringify(asset)));
            console.log(`Asset ${asset.ID} initialized`);
        }
    }

    /**
     * Create a new asset on the ledger
     * @param {Context} ctx - Transaction context
     * @param {String} id - Unique asset ID
     * @param {String} description - Asset description
     * @param {Number} value - Asset value
     * @param {String} owner - Initial owner
     */
    async CreateAsset(ctx, id, description, value, owner) {
        // Check if asset already exists
        const exists = await this.AssetExists(ctx, id);
        if (exists) {
            throw new Error(`Asset ${id} already exists`);
        }

        const asset = {
            ID: id,
            Description: description,
            Value: parseInt(value),
            Owner: owner,
            CreatedAt: new Date().toISOString()
        };

        await ctx.stub.putState(id, Buffer.from(JSON.stringify(asset)));
        
        // Emit event
        ctx.stub.setEvent('AssetCreated', Buffer.from(JSON.stringify(asset)));
        
        return JSON.stringify(asset);
    }

    /**
     * Read an asset from the ledger
     * @param {Context} ctx - Transaction context
     * @param {String} id - Asset ID to read
     */
    async ReadAsset(ctx, id) {
        const assetJSON = await ctx.stub.getState(id);
        if (!assetJSON || assetJSON.length === 0) {
            throw new Error(`Asset ${id} does not exist`);
        }
        return assetJSON.toString();
    }

    /**
     * Update an existing asset
     * @param {Context} ctx - Transaction context
     * @param {String} id - Asset ID
     * @param {String} description - New description
     * @param {Number} value - New value
     * @param {String} owner - Current owner
     */
    async UpdateAsset(ctx, id, description, value, owner) {
        const exists = await this.AssetExists(ctx, id);
        if (!exists) {
            throw new Error(`Asset ${id} does not exist`);
        }

        const updatedAsset = {
            ID: id,
            Description: description,
            Value: parseInt(value),
            Owner: owner,
            UpdatedAt: new Date().toISOString()
        };

        await ctx.stub.putState(id, Buffer.from(JSON.stringify(updatedAsset)));
        return JSON.stringify(updatedAsset);
    }

    /**
     * Delete an asset from the ledger
     * @param {Context} ctx - Transaction context
     * @param {String} id - Asset ID to delete
     */
    async DeleteAsset(ctx, id) {
        const exists = await this.AssetExists(ctx, id);
        if (!exists) {
            throw new Error(`Asset ${id} does not exist`);
        }
        await ctx.stub.deleteState(id);
        return `Asset ${id} deleted successfully`;
    }

    /**
     * Transfer asset ownership to a new owner
     * @param {Context} ctx - Transaction context
     * @param {String} id - Asset ID
     * @param {String} newOwner - New owner name
     */
    async TransferAsset(ctx, id, newOwner) {
        const assetString = await this.ReadAsset(ctx, id);
        const asset = JSON.parse(assetString);
        
        const previousOwner = asset.Owner;
        asset.Owner = newOwner;
        asset.TransferredAt = new Date().toISOString();

        await ctx.stub.putState(id, Buffer.from(JSON.stringify(asset)));

        // Emit transfer event
        const transferEvent = {
            AssetID: id,
            PreviousOwner: previousOwner,
            NewOwner: newOwner,
            Timestamp: asset.TransferredAt
        };
        ctx.stub.setEvent('AssetTransferred', Buffer.from(JSON.stringify(transferEvent)));

        return JSON.stringify(asset);
    }

    /**
     * Check if an asset exists
     * @param {Context} ctx - Transaction context
     * @param {String} id - Asset ID
     */
    async AssetExists(ctx, id) {
        const assetJSON = await ctx.stub.getState(id);
        return assetJSON && assetJSON.length > 0;
    }

    /**
     * Get all assets from the ledger
     * @param {Context} ctx - Transaction context
     */
    async GetAllAssets(ctx) {
        const allResults = [];
        
        // Range query with empty start and end keys returns all assets
        const iterator = await ctx.stub.getStateByRange('', '');
        
        let result = await iterator.next();
        while (!result.done) {
            const strValue = Buffer.from(result.value.value.toString()).toString('utf8');
            let record;
            try {
                record = JSON.parse(strValue);
            } catch (err) {
                console.log(err);
                record = strValue;
            }
            allResults.push(record);
            result = await iterator.next();
        }
        
        return JSON.stringify(allResults);
    }

    /**
     * Get asset history (all transactions for an asset)
     * @param {Context} ctx - Transaction context
     * @param {String} id - Asset ID
     */
    async GetAssetHistory(ctx, id) {
        const exists = await this.AssetExists(ctx, id);
        if (!exists) {
            throw new Error(`Asset ${id} does not exist`);
        }

        const history = [];
        const iterator = await ctx.stub.getHistoryForKey(id);
        
        let result = await iterator.next();
        while (!result.done) {
            const record = {
                txId: result.value.txId,
                timestamp: result.value.timestamp,
                isDelete: result.value.isDelete
            };
            
            if (!result.value.isDelete) {
                record.value = JSON.parse(result.value.value.toString('utf8'));
            }
            
            history.push(record);
            result = await iterator.next();
        }
        
        await iterator.close();
        return JSON.stringify(history);
    }
}

module.exports = AssetTransfer;
