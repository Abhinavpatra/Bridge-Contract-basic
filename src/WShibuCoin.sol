// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;
import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {Ownable}from "@openzeppelin/contracts/access/Ownable.sol";
import { IERC20 } from "@openzeppelin/contracts/token/ERC20/IERC20.sol";

//ETH like: cna be burnt
// you need burn and mint function in the bridged coin

contract WShibuCoin is ERC20, Ownable {
    address public bridgeContract;
    
    constructor() ERC20("WShibuCoin", "WSHIBU") Ownable(msg.sender)  {
        _mint(msg.sender, 1000000 * 10 ** decimals());
    }


    function mint(address _to, uint256 _amount) external onlyOwner {
        _mint(_to, _amount);
    }

    function setBridgeContract(address _bridgeContract) external onlyOwner {
        bridgeContract = _bridgeContract;
    }

    function burn(address _from, uint256 _amount) external {
        require(
            _from == msg.sender ||                    // User can burn own tokens
            msg.sender == bridgeContract,             // OR bridge can burn user's tokens
            "Only the owner or bridge can burn tokens"
        );
    _burn(_from, _amount);
}
}
