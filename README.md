# FoundryToken (FDY)

Token ERC-20 con capacidad de acuñación controlada por el propietario, construido con Solidity y Foundry.

## Información del Token

- **Nombre:** Foundry Token
- **Símbolo:** FDY
- **Suministro Inicial:** 1,000,000 FDY
- **Solidity:** ^0.8.20
- **Red:** Sepolia Testnet

## Contrato Desplegado

| Red | Dirección | Explorador |
|-----|-----------|------------|
| Sepolia | `0x4cc1092c829c9b1cD89b3b0A184ca4585b366B61` | [Ver en Etherscan](https://sepolia.etherscan.io/address/0x4cc1092c829c9b1cD89b3b0A184ca4585b366B61) |

**Owner:** `0x8a42b1181fcEd4e6090bDbba8a6a4BE9F80b3B8E`

## Instalación

```bash
git clone https://github.com/garciadervin/foundry-2.git
cd foundry-2
forge install
```

**Si hay errores de dependencias:**
```bash
git init
rm -rf lib/openzeppelin-contracts lib/forge-std
forge install OpenZeppelin/openzeppelin-contracts
forge install foundry-rs/forge-std
```

## Configuración

Crea un archivo `.env` basado en `.env.example`:

```bash
cp .env.example .env
```

Edita `.env` con tus credenciales:
- `PRIVATE_KEY`: Tu clave privada (con prefijo 0x)
- `SEPOLIA_RPC_URL`: URL de Infura o Alchemy
- `ETHERSCAN_API_KEY`: API key de Etherscan
- `TOKEN_ADDRESS`: Dirección del contrato desplegado

## Uso

### Compilar y Testear

```bash
forge build
forge test -vvv
forge test --fuzz-runs 5000
forge coverage
```

### Desplegar en Sepolia

```bash
forge script script/DeployFoundryToken.s.sol:DeployFoundryToken \
  --rpc-url $SEPOLIA_RPC_URL \
  --broadcast \
  --verify \
  -vvvv
```

### Acuñar Tokens Adicionales

```bash
forge script script/MintFoundryToken.s.sol:MintFoundryToken \
  --rpc-url $SEPOLIA_RPC_URL \
  --broadcast \
  -vvvv
```

Edita la cantidad en `script/MintFoundryToken.s.sol` línea 27.

### Interactuar con el Contrato

```bash
# Ver balance
cast call $TOKEN_ADDRESS "balanceOf(address)(uint256)" TU_DIRECCION --rpc-url $SEPOLIA_RPC_URL

# Ver suministro total
cast call $TOKEN_ADDRESS "totalSupply()(uint256)" --rpc-url $SEPOLIA_RPC_URL

# Transferir tokens
cast send $TOKEN_ADDRESS "transfer(address,uint256)" DIRECCION_DESTINO CANTIDAD --private-key $PRIVATE_KEY --rpc-url $SEPOLIA_RPC_URL
```

## Estructura del Proyecto

```
├── src/FoundryToken.sol          # Contrato ERC-20
├── script/
│   ├── DeployFoundryToken.s.sol  # Script de despliegue
│   └── MintFoundryToken.s.sol    # Script de acuñación
├── test/FoundryToken.t.sol       # Suite de tests (100% cobertura)
└── foundry.toml                  # Configuración
```

## Características

- ✅ Estándar ERC-20 completo
- ✅ Acuñación controlada por propietario
- ✅ Contratos OpenZeppelin
- ✅ 100% cobertura de tests
- ✅ Optimizado en gas
- ✅ Verificado en Etherscan

## Seguridad

- Control de acceso con `onlyOwner`
- Validación de inputs (zero address)
- Sin vulnerabilidades conocidas
- Aritmética segura (Solidity 0.8.20)

## Licencia

MIT

---

**Construido con Foundry** | [Documentación](https://book.getfoundry.sh/)
