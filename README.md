# Asset Transfer System - Blockchain Mini Project

A complete implementation of an asset transfer system demonstrating both **public** (Ethereum) and **permissioned** (Hyperledger Fabric) blockchain architectures.

---

## 📁 Project Structure

```
cbt/
├── ethereum/
│   └── AssetTransfer.sol       # Solidity smart contract
├── fabric/
│   ├── chaincode/
│   │   ├── assetTransfer.js    # JavaScript chaincode
│   │   └── package.json        # Node.js dependencies
│   ├── setup-fabric.ps1        # Windows setup script
│   └── FABRIC_COMMANDS.md      # CLI command reference
├── SCREENSHOTS_CHECKLIST.md    # Viva preparation guide
└── README.md                   # This file
```

---

## 🔷 Part 1: Ethereum Implementation

### Prerequisites
- Web browser (Chrome/Firefox)
- MetaMask browser extension

### Steps to Test

1. **Open Remix IDE**: https://remix.ethereum.org

2. **Create Contract File**:
   - Click "+" in File Explorer
   - Name: `AssetTransfer.sol`
   - Paste code from `ethereum/AssetTransfer.sol`

3. **Compile**:
   - Go to "Solidity Compiler" tab
   - Select version `0.8.0` or higher
   - Click "Compile AssetTransfer.sol"

4. **Deploy**:
   - Go to "Deploy & Run" tab
   - Environment: "Remix VM (Shanghai)"
   - Click "Deploy"

5. **Test Functions**:
   ```
   createAsset("ASSET001", "Laptop", 1000)
   getAsset("ASSET001")
   transferAsset("ASSET001", "0x...")  // Enter another address
   getAsset("ASSET001")  // Verify new owner
   ```

---

## 🔶 Part 2: Hyperledger Fabric Implementation

### Prerequisites
- Windows 10/11 with WSL2
- Docker Desktop
- Git
- Node.js (LTS version)

### Quick Setup

1. **Install Docker Desktop**: 
   - Download from https://docker.com
   - Enable WSL2 integration

2. **Run Setup Script** (PowerShell as Admin):
   ```powershell
   cd c:\Users\ipick\cbt\fabric
   .\setup-fabric.ps1
   ```

3. **Start Network** (in WSL/Git Bash):
   ```bash
   cd ~/fabric-samples/test-network
   ./network.sh up createChannel -c mychannel
   ```

4. **Deploy Chaincode**:
   ```bash
   ./network.sh deployCC -ccn assetTransfer -ccp ../asset-transfer-custom -ccl javascript
   ```

5. **Test** - See `FABRIC_COMMANDS.md` for full command reference

---

## 📊 Comparison Table

| Feature | Ethereum | Hyperledger Fabric |
|---------|----------|-------------------|
| Network Type | Public | Permissioned |
| Consensus | PoS | Raft/PBFT |
| Smart Contract | Solidity | JavaScript/Go |
| Identity | Wallet Address | X.509 Certificates |
| Transaction Cost | Gas fees | No cryptocurrency |
| Ledger Visibility | Public | Private |

---

## 🧪 Functions Implemented

| Function | Ethereum | Fabric |
|----------|----------|--------|
| Create Asset | `createAsset()` | `CreateAsset()` |
| Transfer Ownership | `transferAsset()` | `TransferAsset()` |
| Query Asset | `getAsset()` | `ReadAsset()` |
| List All Assets | `getAllAssetIds()` | `GetAllAssets()` |
| Check Existence | `assetExistsCheck()` | `AssetExists()` |

---

## 📝 License

MIT License - Educational Use
