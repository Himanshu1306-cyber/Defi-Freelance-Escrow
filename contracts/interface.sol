// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract hashie{
  function get(address add,uint256 x)public pure returns(bytes4){

  }
  function getauto()public pure returns(bytes4){
    return this.get.selector;
  }
  function getmanual(address add,uint256 x)public pure returns(bytes4){
    bytes32 fullhash=keccak256("get(address,uint256)");
    return bytes4(fullhash);
  }
 
}