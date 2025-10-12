// get funds from users
// withdraw funds 
// minumum value in dollars 

// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

// import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV2V3Interface.sol";
import {PriceConverter} from "./PriceConverter.sol";

contract FundMe {
    using PriceConverter for uint256;

    uint256 public constant MINIMUM_USD = 5e18; // adding constant make it a constant sinces its not changing. it helps reduce gas cost.
    // 772269  2446  347 
    //         2512  413 

    address[] public funders;
    mapping(address funder => uint256 amountFunded) public addressToAmountFunded;
    
    address public immutable i_owner;

    constructor() {
        i_owner = msg.sender;
    }
    function fund() public payable { 
        // allow users to send money
        // set minimum amount of USD 
        require(msg.value.getConvertedPrice() >= MINIMUM_USD, "ETH value is not enough"); // 1e18 =  1ETH becaause by default we pay with wei  not ETH directly
        funders.push(msg.sender);
        addressToAmountFunded[msg.sender] += msg.value;
    }

    function withdraw() public onlyOwner{
        for(uint256 funderIndex = 0; funderIndex < funders.length; funderIndex++) {
            address funder = funders[funderIndex];
            addressToAmountFunded[funder] = 0;
            // payable(funder).transfer(address(this).balance);
        }
        funders = new address[](0); // reset the array to empty 

        // transfer
        // payable(msg.sender).transfer(address(this).balance);
        // send
        // bool sendSuccess =  payable(msg.sender).send(address(this).balance);
        // require(sendSuccess, "Send failed");
        // call   
        (bool callSuccess,) = payable(msg.sender).call{value: address(this).balance}("");
        require(callSuccess, "call failed!");

    }

    modifier onlyOwner() {
        require(msg.sender == i_owner, "Sender is not the owner!");
        _; 
        /*
        _; this is to tell that, do above first and then do the rest of the function.. if it was on first line. . 
        then it would run the function first and then run the modifier
        */
    }

    receive() external payable {
        fund();
    }

    fallback() external payable {
        fund();
    }

}


