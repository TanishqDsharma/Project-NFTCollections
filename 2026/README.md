# Orbit

A limited collection of on-chain SVGs. Owners rotate through three color phases. The creator controls the public mint window and receives a 5% royalty where marketplaces honor ERC-2981.

**Unaudited educational build. Use a disposable Anvil chain only.**

## Run locally

Use Bash with Git, Make and Foundry. The CI target is Foundry 1.11.0 and solc 0.8.39. Run these commands from the directory containing this README.

```sh
make deps
make check
make demo
forge test --gas-report
forge coverage
```

Run `anvil` in a second terminal on its default port. Use `make local` to send the demonstration transactions from its first unlocked account. The demo creates a fresh deployment on each run. Never point it at a public endpoint.

## Architecture

```mermaid
flowchart LR
  User --> Orbit
  Orbit --> Accounting["Phase modulo 3"]
  Accounting --> Result["SVG metadata"]
```

Each rotation changes the palette. Three rotations restore the original JSON. The royalty on 100 units is five units.

## Verification

The workflow test executes the scripted scenario and checks resulting balances or state transitions. The fuzz suite runs 1,000 cases. The invariant suite checks the following property after randomized calls.

```solidity
nft.minted()<=4096
```

See [the walkthrough](docs/GUIDE.md) for call order and the generated interface reference. [Review trust assumptions](SECURITY.md) before adapting any contract.
