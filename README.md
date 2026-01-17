# FoundryToken (FDY)

Una implementación profesional de token ERC-20 construida con Solidity, contratos de OpenZeppelin y el framework Foundry.

## Descripción General

**FoundryToken** es un token ERC-20 listo para producción que incluye:
- Suministro inicial fijo acuñado en el despliegue
- Capacidad de acuñación controlada por el propietario
- Cumplimiento completo del estándar ERC-20
- Cobertura de pruebas exhaustiva con fuzz testing
- Implementación optimizada en gas

## Detalles del Token

- **Nombre:** Foundry Token
- **Símbolo:** FDY
- **Decimales:** 18
- **Suministro Inicial:** 1,000,000 FDY
- **Framework:** Foundry
- **Versión de Solidity:** ^0.8.20

## Información del Contrato

### Direcciones Desplegadas

| Red | Dirección del Contrato | Enlace al Explorador |
|-----|------------------------|----------------------|
| Sepolia Testnet | `TU_DIRECCION_DEL_CONTRATO_AQUI` | [Ver en Etherscan](https://sepolia.etherscan.io/address/TU_DIRECCION_DEL_CONTRATO_AQUI) |
| Mainnet | `TU_DIRECCION_DEL_CONTRATO_AQUI` | [Ver en Etherscan](https://etherscan.io/address/TU_DIRECCION_DEL_CONTRATO_AQUI) |

> **Nota:** Reemplaza `TU_DIRECCION_DEL_CONTRATO_AQUI` con las direcciones reales de los contratos desplegados.

## Características

### Funcionalidad Principal
- **Estándar ERC-20:** Implementación completa del estándar de token ERC-20
- **Ownable:** Control de acceso usando el patrón Ownable de OpenZeppelin
- **Acuñación:** El propietario puede acuñar tokens adicionales después del despliegue
- **Eventos:** Registro transparente de eventos on-chain para todas las operaciones de acuñación

### Seguridad
- Construido sobre contratos probados en batalla de OpenZeppelin
- Cobertura exhaustiva de pruebas (pruebas unitarias + fuzz tests)
- Control de acceso exclusivo del propietario para funciones privilegiadas
- Sin vulnerabilidades conocidas

## Comenzando

### Prerequisitos

- [Foundry](https://book.getfoundry.sh/getting-started/installation) instalado
- Git para clonar el repositorio
- Una billetera con ETH de testnet para el despliegue

### Instalación

```bash
# Clonar el repositorio
git clone <URL_DE_TU_REPOSITORIO>
cd foundry-2

# Instalar dependencias
forge install
```

### Configuración del Entorno

Crea un archivo `.env` en la raíz del proyecto:

```env
# Requerido para despliegue y acuñación
PRIVATE_KEY=tu_clave_privada_aqui

# Requerido para despliegue en Sepolia
SEPOLIA_RPC_URL=tu_url_rpc_sepolia_aqui

# Requerido para verificación del contrato
ETHERSCAN_API_KEY=tu_api_key_etherscan_aqui

# Requerido para el script de acuñación (configurar después del despliegue)
TOKEN_ADDRESS=tu_direccion_token_desplegado_aqui
```

> **Advertencia de Seguridad:** ¡Nunca hagas commit de tu archivo `.env` ni expongas tus claves privadas!

## Uso

### Compilar

Compilar todos los contratos:

```bash
forge build
```

### Pruebas

Ejecutar la suite completa de pruebas:

```bash
# Ejecutar todas las pruebas con salida detallada
forge test -vvv

# Ejecutar pruebas con reporte de gas
forge test --gas-report

# Ejecutar fuzz tests con cantidad personalizada de iteraciones
forge test --fuzz-runs 5000 -vvv

# Generar reporte de cobertura
forge coverage
```

### Cobertura de Pruebas

El proyecto incluye pruebas exhaustivas:
- ✅ Verificación de suministro inicial y despliegue
- ✅ Validación de metadatos del token
- ✅ Funcionalidad de transferencia (casos válidos e inválidos)
- ✅ Flujos de approve y transferFrom
- ✅ Control de acceso y funcionalidad de acuñación
- ✅ Verificación de emisión de eventos
- ✅ Gestión de propiedad
- ✅ Fuzz testing para casos extremos

### Despliegue

#### Desplegar en Sepolia Testnet

```bash
forge script script/DeployFoundryToken.s.sol:DeployFoundryToken \
  --rpc-url $SEPOLIA_RPC_URL \
  --broadcast \
  --verify \
  -vvvv
```

#### Desplegar en Anvil Local

```bash
# Iniciar nodo local
anvil

# Desplegar (en otra terminal)
forge script script/DeployFoundryToken.s.sol:DeployFoundryToken \
  --rpc-url http://localhost:8545 \
  --broadcast
```

Después del despliegue, actualiza tu archivo `.env` con el `TOKEN_ADDRESS`.

### Acuñar Tokens Adicionales

Una vez desplegado, el propietario puede acuñar tokens adicionales:

```bash
forge script script/MintFoundryToken.s.sol:MintFoundryToken \
  --rpc-url $SEPOLIA_RPC_URL \
  --broadcast \
  -vvvv
```

Personaliza la cantidad a acuñar editando `script/MintFoundryToken.s.sol`.

### Verificación del Contrato

Verifica tu contrato en Etherscan:

```bash
forge verify-contract \
  --chain-id 11155111 \
  --compiler-version v0.8.20+commit.a1b79de6 \
  TU_DIRECCION_DEL_CONTRATO_AQUI \
  src/FoundryToken.sol:FoundryToken \
  --etherscan-api-key $ETHERSCAN_API_KEY
```

## Estructura del Proyecto

```
foundry-2/
├── src/
│   └── FoundryToken.sol          # Contrato principal del token ERC-20
├── script/
│   ├── DeployFoundryToken.s.sol  # Script de despliegue
│   └── MintFoundryToken.s.sol    # Script de acuñación
├── test/
│   └── FoundryToken.t.sol        # Suite de pruebas exhaustiva
├── lib/                          # Dependencias (OpenZeppelin, forge-std)
├── foundry.toml                  # Configuración de Foundry
├── .env.example                  # Plantilla de variables de entorno
└── README.md                     # Este archivo
```

## Comandos de Desarrollo

### Formatear Código

```bash
forge fmt
```

### Snapshots de Gas

```bash
forge snapshot
```

### Limpiar Artefactos de Compilación

```bash
forge clean
```

### Actualizar Dependencias

```bash
forge update
```

## Interactuar con el Contrato

### Usando Cast (CLI de Foundry)

```bash
# Verificar balance de tokens
cast call TU_DIRECCION_DEL_CONTRATO_AQUI "balanceOf(address)(uint256)" TU_DIRECCION_WALLET --rpc-url $SEPOLIA_RPC_URL

# Verificar suministro total
cast call TU_DIRECCION_DEL_CONTRATO_AQUI "totalSupply()(uint256)" --rpc-url $SEPOLIA_RPC_URL

# Transferir tokens
cast send TU_DIRECCION_DEL_CONTRATO_AQUI "transfer(address,uint256)" DIRECCION_DESTINATARIO CANTIDAD --private-key $PRIVATE_KEY --rpc-url $SEPOLIA_RPC_URL
```

## Consideraciones de Seguridad

- **Gestión de Claves Privadas:** Nunca compartas ni hagas commit de claves privadas
- **Privilegios del Propietario:** El propietario del contrato tiene derechos de acuñación; asegura la cuenta del propietario
- **Estado de Auditoría:** Este es un proyecto educativo/demostrativo; realiza una auditoría profesional antes del despliegue en mainnet
- **Pruebas:** Siempre prueba exhaustivamente en testnets antes del despliegue en mainnet

## Licencia

Este proyecto está licenciado bajo la Licencia MIT.

## Recursos

- [Libro de Foundry](https://book.getfoundry.sh/)
- [Contratos de OpenZeppelin](https://docs.openzeppelin.com/contracts/)
- [Documentación de Solidity](https://docs.soliditylang.org/)
- [Estándar de Token ERC-20](https://eips.ethereum.org/EIPS/eip-20)

## Soporte

Para problemas, preguntas o contribuciones, por favor abre un issue en el repositorio.

---

**Construido con ❤️ usando Foundry**
