# Metadata lifecycle

IDs start at one. The mint counter increments before the ERC-721 recipient hook. Each token starts in phase zero. rotate advances exactly one phase and emits MetadataUpdate. Decode the JSON data URI, then decode the nested SVG data URI to inspect the artwork offline.

The recipient of mint must support safe receipt if it is a contract. Transfer moves the ability to rotate. Operator approval alone does not convey this ability. Royalty information continues to reference the original deployment account after an ownership change.

## Local walkthrough

Deploy.run initializes the contracts. LocalDemo.run also performs the interactions below. The broadcast sender owns the initial balances and roles. Amounts use base units unless scaled by ether.

~~~solidity

        Orbit nft = new Orbit();
        uint256 id = nft.mint(actor);
        nft.rotate(id);

~~~

## Contract reference

### `setOpen`

Enable or suspend free public minting.

~~~solidity
function setOpen(bool active) external onlyOwner
~~~

### `mint`

Mint the next sequential identifier. The cap applies across all accounts.

~~~solidity
function mint(address to) external returns (uint256 id)
~~~

### `rotate`

Advance the owner's palette and notify metadata indexers.

~~~solidity
function rotate(uint256 id) external
~~~

### `tokenURI`

Return self-contained JSON containing a base64 SVG.

~~~solidity
function tokenURI(uint256 id) public view override returns (string memory)
~~~

## Reproduce verification

Use `forge test --match-contract Boundaries -vvvv` for edge cases and `forge test --match-contract Suite` for the complete workflow, fuzz cases and invariants. Run `forge coverage` and inspect the row for `src/Orbit.sol`. The combined total also includes dependency code. A passing invariant only checks the property written in the test over the generated calls.

Local verification used Forge 1.3.5 and Solidity 0.8.30 with the Cancun EVM and 200 optimizer runs. The configuration targets Solidity 0.8.39. Regenerate gas measurements with `forge snapshot` when changing the compiler.

## Continuous integration configuration

The following workflow is provided for review. It is inactive until installed at `.github/workflows/portfolio.yml` in the repository root.

~~~yaml
name: Portfolio checks
on: [push, pull_request]
permissions:
  contents: read
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          submodules: false
      - uses: foundry-rs/foundry-toolchain@v1
        with:
          version: v1.11.0
      - run: |
          if [ -d 2026 ]; then cd 2026; fi
          make deps check demo
          forge test --gas-report
          forge coverage
~~~
