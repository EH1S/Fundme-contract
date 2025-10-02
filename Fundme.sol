// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {PriceConverter} from "./Priceconverter.sol";
error notOwner();
contract Fundme {
        using PriceConverter for uint256;
    
    uint256 public constant MINIMUM_USD = 50 * 1e18;
    
    address[] public funders;
    mapping(address funders => uint256 Amountfunded) public adddressToAmountfunded;
    address public immutable i_owner;
  
    constructor () {
        i_owner = msg.sender;
    }
    function fund() public payable {
        require(msg.value.getConversionRate() >= MINIMUM_USD, "Not enough ETH");
        
        funders.push(msg.sender);
    }
    //funtion withdraw() public {}
    function withdraw() public onlyOwner{
        
        for(uint256 funderIndex=0; funderIndex < funders.length; funderIndex++ ) {
           address funder = funders[funderIndex];
           adddressToAmountfunded[funder] =0;
        }
      
        funders = new address[](0);
        payable(msg.sender).transfer(address(this).balance);    
       
    }
        
        if(msg.sender != i_owner) {
            revert notOwner();}
        _;
    }
    
}
