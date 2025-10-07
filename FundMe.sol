// get funds from users
// withdraw funds 
// minumum value in dollars 

// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV2V3Interface.sol";

contract FundMe {

    uint256 public minUsd = 5e18;

    function fund() public payable { 
        // allow users to send money
        // set minimum amount of USD 
        require(getConvertedPrice(msg.value) >= minUsd, "ETH value is not enough"); // 1e18 =  1ETH becaause by default we pay with wei  not ETH directly

    }

    function getPrice() public view returns(uint256) {
        // address 0x694AA1769357215DE4FAC081bf1f309aDC325306
        // ABI 
        AggregatorV3Interface priceFeed = AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306);
        (,int256 price,,,) = priceFeed.latestRoundData();
        return uint256(price * 1e10);
    }
    function getConvertedPrice (uint256 ethAmount) public view returns (uint256){
        uint256 ethPrice = getPrice();
        uint256 ehtAmountInUsd =  (ethPrice * ethAmount ) / 1e18;
        
        return  ehtAmountInUsd;
    }
    // function withDraw() public{}
    function getVersion() public view returns (uint256){

    }
}


