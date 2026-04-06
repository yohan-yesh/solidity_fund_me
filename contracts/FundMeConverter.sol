// SPDX-License-Identifier: GPL-3.0

pragma solidity ^0.8.31;

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

library converter{
    function getPrice() internal view returns(uint256){
        address ethAddress = 0x694AA1769357215DE4FAC081bf1f309aDC325306;
        (, int256 answer, , ,) = AggregatorV3Interface(ethAddress).latestRoundData();
        return uint256(answer * 1e10);

    }

    function ethToUsd(uint256 amount) internal view returns(uint256){
        uint256 ethPrice = getPrice();
        return (amount * ethPrice)/(1e18);
       

    }
}