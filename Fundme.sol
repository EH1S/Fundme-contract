// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {PriceConverter} from "./Priceconverter.sol";
error notOwner();
contract Fundme {
        using PriceConverter for uint256;
    //from before gas is 	780456 780472
    //after gas is 780456
    uint256 public constant MINIMUM_USD = 50 * 1e18;
    
    address[] public funders;
    mapping(address funders => uint256 Amountfunded) public adddressToAmountfunded;
    address public immutable i_owner;
    //737344 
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
        //reset the array 
        funders = new address[](0);
        //actually withdraw the funds
        // transfer send call
        // msg.sender is of type address, while payable(msg.sender) is of type payable address
        payable(msg.sender).transfer(address(this).balance);
        //send
         bool sendSuccess = payable(msg.sender).send(address(this).balance);
         require(sendSuccess, "Send failed");
        //call
        (bool callSuccess, ) = payable(msg.sender).call{value: address(this).balance}("");
        require(callSuccess, "Call Failed");
       
    }
    // the "_;" afteer the require means add everything in the function after modifying
    // if its before, it means run the function that we are to modify first then modify, kapesh ;) ?
    modifier onlyOwner() {
        //require(msg.sender == i_owner , "Must be Owner");
        if(msg.sender != i_owner) {
            revert notOwner();}
        _;
    }
    
}
