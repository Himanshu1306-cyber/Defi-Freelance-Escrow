// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract pair{
    address payable public owner;
    constructor(){
        owner=payable(msg.sender);
    }

   function getbal() public view returns(uint256){
    return address(this).balance;
   }
   function paytrans(uint256 amt)public payable{
    require(msg.sender==owner,"u rlier");
    require(getbal()>=amt, "paisa kam hai");
    (bool sucess,)=owner.transfer{value:amt}("") ;
    require(sucess,"failed");
   }
   function paysend(uint256 taka)public payable{
    require(msg.sender==owner,"u rlier");
    require(getbal()>=taka, "paisa kam hai");
    (bool sucess,)=owner.send{value:taka}("");
    require (sucess,"failed");
    
   }
   function paycall(uint256 pais)public payable{
    require(msg.sender==owner,"u rlier");
    require(getbal()>=pais, "paisa kam hai");
    (bool sucess,)=owner.call{value:pais}("");
    require(sucess,"failed");
   }
}