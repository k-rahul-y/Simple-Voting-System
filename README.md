# Simple Voting System
This is a basic voting smart contract written in Solidity for the Kharagpur Blockchain Society Core Team Selection (Task 2, Part B).

# Features
- Users can vote for either Candidate 1 or Candidate 2.
- Each wallet address can vote only once.
- Only the admin can start or stop voting.
- Anyone can check the vote count.
- Invalid candidate IDs are rejected.

# How it works
The person who deploys the contract becomes the admin. Initially, voting is disabled.

- `setVoting()` - Enables or disables voting.
- `vote()` - Registers a vote for the selected candidate.
- `getVotes()` - Returns the vote count of both candidates.

A mapping is used to keep track of wallets that have already voted.

# How to run
1. Open Remix IDE.
2. Import the simpleVoting.sol file.
3. Compile using Solidity 0.8.20.
4. Deploy the contract using Remix VM.
5. Enable voting and test using different accounts.

# Limitation
The contract ensures one vote per wallet, not one vote per person.
