//store the fund to its own wallet to do

// SPDX-License-Identifier: GPL-3.0

pragma solidity ^0.8.30;
import {converter} from "./FundMeConverter.sol";
contract FundMe{
    using converter for uint256;


    function fund() public payable{
        require(msg.value.getPrice() >= 1e18, "not enough funds");

    }

    function balance() public view returns(uint){
        uint cash = address(this).balance / 1 ether;
        return cash;
    }

    function withdraw() public{

    } 

    // function limit() public{

    // }

}