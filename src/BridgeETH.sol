// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;
import {Ownable} from "../lib/openzeppelin-contracts/contracts/access/Ownable.sol";
import { IERC20 } from "@openzeppelin/contracts/token/ERC20/IERC20.sol";


contract BridgeEth is Ownable{
    // withdraw, deposit, and if tokens are burned on the other side i.e. WCoin
    
    event Deposit(address indexed depositor, uint amount);
    event Withdraw(address indexed depositor, uint amount);
    mapping(address => uint256) public pendingBalance;
    
    address tokenAddress;
    constructor(address _tokenAddress) Ownable(msg.sender){
        tokenAddress = _tokenAddress;
    }
    function deposit(IERC20 _tokenAddress, uint256 _amount) public {

        require(address(_tokenAddress) == tokenAddress );

        require(_tokenAddress.allowance(msg.sender, address(this)) >= _amount);
        
        require(_tokenAddress.transferFrom(msg.sender, address(this), _amount));

        emit Deposit(msg.sender, _amount);

// 3 checks, tokenAddress is right or not, whether allowance allowed was enough or not: for the transfer, verifies the transfer from the user's wallet is successful. the 3rd is where the transfer actually takes place

    }

    function withdraw(IERC20 _tokenAddress, uint256 _amount) public{
        require(tokenAddress == address( _tokenAddress));
        require(pendingBalance[msg.sender] >= _amount, "Insufficient pending balance");

        pendingBalance[msg.sender] -= _amount;
        _tokenAddress.transfer(msg.sender, _amount);

        emit Withdraw(msg.sender, _amount);

    }

    function burndedOnOtherSide(address _userAccount, uint256 _amount) public onlyOwner {
        pendingBalance[_userAccount] += _amount;

    }

}
