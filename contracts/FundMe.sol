//store the fund to its own wallet to do

// SPDX-License-Identifier: GPL-3.0

pragma solidity ^0.8.31;
import {converter} from "./FundMeConverter.sol";
contract FundMe{
    using converter for uint256;
    uint256 public minimumUsd = 5e18;
    address[] fundAddress;
    mapping(address => uint) public addressToAmountFunded;
    address owner;
    constructor(){
        owner = msg.sender;
    }


    function fund() public payable{
        require(msg.value.ethToUsd() >= minimumUsd, "not enough funds");
        fundAddress.push(msg.sender);
        addressToAmountFunded[msg.sender] += msg.value;

    }

    function balance() public view returns(uint){
        uint cash = address(this).balance / 1 ether;
        return cash;
    }

    function withdraw() onlyOwner public{
        uint256 amount = address(this).balance;
        (bool success,) = payable(msg.sender).call{value: amount}("");
        require(success, "Transaction failed");

    } 

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

}