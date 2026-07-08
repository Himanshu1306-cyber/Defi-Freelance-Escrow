// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract creatingseller{
    string public name;
   
    constructor(string memory _name){
       name=_name;
    }
     address public add;
    string public bio;
    
    function profile(address _add,string memory _bio)public{
        add=_add;
        bio=_bio;
        
    }

}
contract flipkart{
    struct allseller{
     address addseller;
    string nname;
    }
    allseller[] public sell;
   
    function newseller(string memory _nname)public {
   
        creatingseller sold= new creatingseller(_nname);
        sell.push(allseller(address(sold),_nname));
       
       
    }
    function getallseller()public view returns(allseller[] memory){
       return sell;
    }
}