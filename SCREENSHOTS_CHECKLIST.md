# Screenshots Checklist for Viva

Use this checklist to capture all necessary screenshots for your project demonstration.

---

## 📸 Ethereum Screenshots

### Setup
- [ ] Remix IDE interface opened
- [ ] MetaMask extension installed (optional)

### Contract Compilation
- [ ] Solidity code in Remix editor
- [ ] Successful compilation (green checkmark)
- [ ] No compilation errors

### Contract Deployment
- [ ] Deploy & Run tab open
- [ ] Environment set to "Remix VM"
- [ ] Deployed contract visible in sidebar

### Create Asset
- [ ] `createAsset` function expanded
- [ ] Parameters filled: ID, Description, Value
- [ ] Transaction successful (green checkmark in console)
- [ ] AssetCreated event in logs

### Query Asset
- [ ] `getAsset` function with asset ID
- [ ] Return values showing: ID, Description, Value, Owner

### Transfer Asset
- [ ] `transferAsset` parameters filled
- [ ] Transaction successful
- [ ] AssetTransferred event in logs

### Verify Transfer
- [ ] `getAsset` showing new owner address
- [ ] Before/after owner comparison

---

## 📸 Hyperledger Fabric Screenshots

### Setup
- [ ] Docker Desktop running
- [ ] Docker containers visible
- [ ] Terminal with fabric-samples directory

### Network Startup
- [ ] `./network.sh up createChannel` command
- [ ] Success message showing channel created
- [ ] Docker containers for peers/orderer

### Chaincode Deployment
- [ ] `deployCC` command execution
- [ ] Chaincode installed message
- [ ] Chaincode committed message

### Create Asset (Invoke)
- [ ] CreateAsset invoke command
- [ ] Success response
- [ ] Transaction ID visible

### Query Asset (Read)
- [ ] ReadAsset query command
- [ ] JSON output with asset details

### Transfer Asset
- [ ] TransferAsset invoke command
- [ ] Success response

### Verify Transfer
- [ ] ReadAsset after transfer
- [ ] New owner visible in response

### Get All Assets
- [ ] GetAllAssets query
- [ ] JSON array with all assets

### Network Shutdown
- [ ] `./network.sh down` command
- [ ] Cleanup confirmation

---

## 📸 Comparison Screenshots

- [ ] Side-by-side: Ethereum vs Fabric asset creation
- [ ] Side-by-side: Ethereum vs Fabric asset query
- [ ] Docker containers list (Fabric)
- [ ] Remix transaction logs (Ethereum)

---

## 💡 Tips for Screenshots

1. **Clear visible text**: Zoom in if needed
2. **Highlight important parts**: Use arrows/boxes
3. **Include timestamps**: Shows sequence of operations
4. **Show success messages**: Proves operations worked
5. **Include your input**: Shows what parameters you used

---

## 📋 Viva Questions to Prepare

1. What is the difference between public and permissioned blockchain?
2. Explain the asset transfer algorithm
3. How does Ethereum validate transactions vs Hyperledger Fabric?
4. What are endorsement policies in Fabric?
5. Why does Ethereum require gas fees?
6. What is the role of chaincode vs smart contract?
7. How is identity managed in both platforms?
8. What are the use cases for each blockchain type?
