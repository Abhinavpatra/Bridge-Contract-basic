// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import {Ownable} from "../lib/openzeppelin-contracts/contracts/access/Ownable.sol";
import { IERC20 } from "@openzeppelin/contracts/token/ERC20/IERC20.sol";

interface ISHIBU is IERC20{
    function burn(address _from, uint256 _amount) external;
    function mint(address _to, uint256 _amount) external;
}

contract BridgeBase is Ownable{
    // withdraw, deposit, and if tokens are burned on the other side i.e. WCoin
    address tokenAddress;
    mapping(address => uint) public balances; // Made public for external readability

    event Burn(address indexed _from, uint amount);

    constructor(address _tokenAddress)Ownable(msg.sender){
        tokenAddress = _tokenAddress;
    }   

    function withdraw( ISHIBU _tokenAddress , uint256 _amount) public {
        require(address(_tokenAddress) == tokenAddress);
        require(balances[msg.sender] >= _amount, "Insufficient balance"); // Added missing require
        _tokenAddress.mint(msg.sender, _amount);
        balances[msg.sender] -= _amount;
    }
// this runs when a deposit happens on the other chain, allowing the user to withdraw tokensx
    function depositHappenedOnTheOtherSide(address _userAccount, uint256 _amount) public onlyOwner {
        balances[_userAccount] += _amount;

    }

    function burn(ISHIBU _tokenAddress, uint256 _amount) public {
        require(tokenAddress ==  address(_tokenAddress));
        _tokenAddress.burn(msg.sender, _amount);
        emit Burn(msg.sender, _amount);
    }   
}
