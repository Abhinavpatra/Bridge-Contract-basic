# Bridge System Explanation

## What the Bridge System Does

This bridge system allows users to move tokens between Ethereum and Base networks by using a lock-and-mint mechanism combined with burn-and-release. On Ethereum, users deposit SHIBU tokens into BridgeEth which locks them, while on Base, users can burn WSHIBU tokens through BridgeBase which destroys them permanently. The system works through trusted relayers who watch for events on one chain and notify the bridge on the other chain, enabling users to either withdraw their locked tokens on Ethereum (when WSHIBU is burned on Base) or mint new WSHIBU tokens on Base (when SHIBU is deposited on Ethereum). The bridges maintain balance mappings and pending balances to track who is owed what tokens, with only the bridge owner having permission to credit these balances based on cross-chain events, creating a centralized but functional token bridging mechanism for learning purposes.

## Test Explanations

### Ethereum Bridge Tests

**testDepositSuccess()**: This test verifies that a user can successfully deposit SHIBU tokens into the Ethereum bridge by first approving the bridge to spend their tokens, then calling deposit() which transfers the tokens from the user to the bridge contract and emits a Deposit event, with the test checking that token balances update correctly on both the user's wallet and the bridge contract.

**testDepositWrongToken()**: This test ensures that users cannot deposit the wrong type of token by attempting to deposit WSHIBU tokens (instead of SHIBU) into the Ethereum bridge, which should revert because the bridge only accepts its designated token type, demonstrating the bridge's token validation logic.

**testDepositInsufficientAllowance()**: This test verifies that the bridge properly validates token approvals by attempting a deposit with insufficient allowance (approving 1 less token than needed), which should cause the transaction to revert because the bridge cannot transfer more tokens than the user has approved.

**testWithdrawSuccess()**: This test simulates the complete withdrawal process where the bridge owner first credits a user's pending balance (simulating a burn event from Base chain), then the user successfully withdraws their tokens from the bridge, with the test verifying that tokens are transferred back to the user and their pending balance is reset to zero.

**testWithdrawInsufficientPendingBalance()**: This test ensures users cannot withdraw more tokens than they're entitled to by attempting a withdrawal without any pending balance, which should revert with an "Insufficient pending balance" error, protecting against unauthorized token extraction from the bridge.

**testBurndedOnOtherSideOnlyOwner()**: This test verifies that only the bridge owner can credit pending balances by having a regular user attempt to call burndedOnOtherSide(), which should revert because this function requires owner privileges to prevent arbitrary balance manipulation by unauthorized parties.

### Base Bridge Tests

**testBurnSuccess()**: This test verifies that users can successfully burn their WSHIBU tokens through the Base bridge, which calls the token's burn function to permanently destroy tokens and reduce total supply, while emitting a Burn event to notify relayers of the cross-chain operation.

**testBurnWrongToken()**: This test ensures the Base bridge only accepts its designated token type by attempting to burn SHIBU tokens (instead of WSHIBU), which should revert because the bridge validates that only the correct token address can be burned through its interface.

**testWithdrawBaseSuccess()**: This test demonstrates the Base bridge's withdrawal mechanism where the owner credits user balances (simulating Ethereum deposits), then the user can withdraw to mint new WSHIBU tokens, though the test reveals the function works with the current access control implementation.

**testDepositHappenedOnOtherSideOnlyOwner()**: This test verifies that only the bridge owner can credit user balances on Base by having a regular user attempt to call depositHappenedOnTheOtherSide(), which should revert to prevent unauthorized balance credits that could lead to unauthorized token minting.

### Integration Tests

**testCompleteEthToBaseFlow()**: This test simulates a complete bridge operation from Ethereum perspective by having a user deposit SHIBU tokens, then the owner crediting their pending balance (simulating Base-side burn), and finally the user withdrawing their tokens back, demonstrating the round-trip token locking and release mechanism.

**testCompleteBaseToEthFlow()**: This test simulates the Base-side bridge operation where a user burns WSHIBU tokens and the owner credits their balance, though it notes that full user withdrawal testing is limited by the current access control implementation, showing the burn-and-credit mechanism works correctly.

### Edge Cases and Security Tests

**testMultipleDepositsAndWithdrawals()**: This test verifies the bridge can handle multiple sequential operations correctly by performing multiple deposits, crediting the total pending balance, then doing partial and complete withdrawals, ensuring the pending balance tracking works correctly across multiple transactions.

**testZeroAmountDeposit()**: This test checks how the bridge handles edge cases by attempting to deposit zero tokens, which succeeds without transferring anything, demonstrating that while allowed, zero-amount operations don't affect balances or cause errors.

**testOwnerCannotWithdrawWithoutDeposit()**: This test ensures the bridge has sufficient token reserves before allowing withdrawals by attempting to withdraw tokens when the bridge has no balance, which should fail because the bridge cannot transfer tokens it doesn't possess.

### Token Contract Tests

**testShibuCoinBasics()**: This test verifies the basic properties of the SHIBU token by checking its name ("ShibuCoin"), symbol ("SHIBU"), and confirming that the deploying address is set as the owner, ensuring the token contract was initialized correctly.

**testWShibuCoinBasics()**: This test verifies the basic properties of the WSHIBU token by checking its name ("WShibuCoin") and symbol ("WSHIBU"), ensuring the wrapped token contract has the correct metadata for identification on the Base network.

**testWShibuBurnFunction()**: This test verifies that users can burn their own WSHIBU tokens directly by calling the burn function, checking that both their balance and the total token supply decrease by the burned amount, demonstrating the deflationary mechanism works correctly.

**testWShibuBurnOnlyOwner()**: This test ensures proper burn authorization by having one user attempt to burn another user's tokens, which should revert with "Only the owner or bridge can burn tokens", protecting users from unauthorized token burns by other parties.