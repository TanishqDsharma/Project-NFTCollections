# Local walkthrough

Deploy.run initializes the contracts. LocalDemo.run also performs the interactions below. The broadcast sender owns the initial balances and roles. Amounts use base units unless scaled by ether.

~~~solidity

        Orbit nft = new Orbit();
        uint256 id = nft.mint(actor);
        nft.rotate(id);
        
~~~

## Interface notes

@notice A limited collection of on-chain SVGs. Owners rotate through three color phases. The creator controls the public mint window and receives a 5% royalty where marketplaces honor ERC-2981.
contract Orbit is ERC721Royalty, Ownable {
@notice Enable or suspend free public minting.

- function setOpen(bool active) external onlyOwner {
@notice Mint the next sequential identifier. The cap applies across all accounts.

- function mint(address to) external returns (uint256 id) {
@notice Advance the owner's palette and notify metadata indexers.

- function rotate(uint256 id) external {
@notice Return self-contained JSON containing a base64 SVG.

- function tokenURI(uint256 id) public view override returns (string memory) {

## Reproduce measurements

Run forge snapshot to refresh .gas-snapshot. Compare numbers only with the same compiler, optimizer and test inputs. Use forge test -vvvv for per-call event and balance traces.
