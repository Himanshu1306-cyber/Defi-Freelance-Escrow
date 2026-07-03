// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract sovereign{
    struct profile{
        string name;
        string bio;
        uint256 age;
        string profilepicurl;
        bool iscreated;
    }
    profile[] public users;
    mapping(address => profile) public raw;
    function newuser(address add,string memory _name,string memory _bio,uint256 _age,string memory _profilepicurl)public{
        raw[add]=profile(_name,_bio,_age,_profilepicurl,true);
        // raw[add]=users;
    }
    function showuser(address _add)public view returns(string memory,string memory,uint256,string memory,bool){
          profile storage myprof=raw[_add];
       
       return (myprof.name, myprof.bio,myprof.age,myprof.profilepicurl,myprof.iscreated);
}

    //   function showprof(address _add,uint256 index)public returns(string memory,string memory,uint256,string memory,bool){
    //     raw[_add]=  users[index] ;
    //     return (users[index].name,users[index].bio,users[index].age,users[index].profilepicurl,false);
    //   }
      
}