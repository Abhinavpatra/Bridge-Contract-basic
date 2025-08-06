# <h1 align="center"> used Forge Template </h1>


## Getting Started

This has a Basic Bridge Contract, with the code for two ERC20 tokens being used, in this, the tokens are supposed to be on different blockchains, and we are tracking and acting as a bridge between them.
- this probably has a few security concerns, but this is to point that i am familiar and can understand and writre brudge contracts

## Use
Flow Logic:

User deposits ShibuCoin on Ethereum → tokens locked in BridgeEth
Off-chain relayer calls burndedOnOtherSide() → credits user's pendingBalance
User withdraws on Ethereum using their pendingBalance

And the reverse:

User burns WShibuCoin on Base → tokens destroyed
Off-chain relayer calls depositHappenedOnTheOtherSide() → credits user's balances
User can withdraw (mint new WShibuCoin) on Base
## Development

This project uses [Foundry](https://getfoundry.sh). See the [book](https://book.getfoundry.sh/getting-started/installation.html) for instructions on how to install and use Foundry.

## Questions to Test Your Understanding:

1. Security: What happens if the owner of BridgeEth goes rogue and calls burndedOnOtherSide() with fake amounts?
2. State Management: Why do you need both pendingBalance (BridgeEth) and balances (BridgeBase)? Could you use the same variable name for clarity?
3. Token Supply: When someone bridges 100 SHIBU from Ethereum to Base, what happens to the total supply of each token?

### Answers
1.  that is a security concern, yes, if the owner goes rogue, the tokens will be burnt
2.  we need both, since they may differ in number, since they are on different blockchains, there count is independent, the count of WSHIBU depends solely on the number of SHIBU someone has deposited, WSHIBU is backed by the SHIBU in its account
3. If someone Bridges 100 SHIBU coin, from Ethereum to Base, then the total supply of each token stays the same, since the tokens are just being deposited and not being burned so SHIBU stays the same, and the WSHIBU count stays the same, because it is not minted untill withdrawned.4