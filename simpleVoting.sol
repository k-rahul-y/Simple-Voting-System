// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SimpleVoting {

    address public admin;
    bool public votingActive;

    uint candidate1Votes;
    uint candidate2Votes;

    mapping(address => bool) public hasVoted;

    constructor() {
        admin = msg.sender;
        votingActive = false;
    }

    // Only admin can start or stop voting
    function setVoting(bool status) public {
        require(msg.sender == admin, "Only admin can do this");
        votingActive = status;
    }

    function vote(uint candidateId) public {
        require(votingActive == true, "Voting is OFF");
        require(hasVoted[msg.sender] == false, "You have already voted");
        require(candidateId == 1 || candidateId == 2, "Choose 1 or 2");

        if (candidateId == 1) {
            candidate1Votes = candidate1Votes + 1;
        } else {
            candidate2Votes = candidate2Votes + 1;
        }

        // Prevent duplicate voting
        hasVoted[msg.sender] = true;
    }

    function getVotes() public view returns (uint, uint) {
        return (candidate1Votes, candidate2Votes);
    }
}
