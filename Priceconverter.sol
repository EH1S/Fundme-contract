// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;
import {AggregatorV3Interface} from "./AggregatorV3Interface.sol";
library PriceConverter {
    function getPrice() internal view returns(uint256) {

        AggregatorV3Interface priceFeed = AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306);
        /*uint80 roundId,
      int256 answer,
      uint256 startedAt,
      uint256 updatedAt,
      uint80 answeredInRound
      */
        (, int256 price,,,) = priceFeed.latestRoundData();
         return uint256(price) * 1e10; // Now returns price with 18 decimals
    }
    
    function getConversionRate(uint256 ethAmount) internal view returns(uint256) {
        //address:0x694AA1769357215DE4FAC081bf1f309aDC325306
        //ABI:
        uint256 ethPrice = getPrice();
        uint256 ethAmountInUsd = (ethPrice * ethAmount) / 1e18; 
        return ethAmountInUsd;
        
    }
    function getVersion() internal view returns(uint256) {
        return AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306).version();
        
    }

}
