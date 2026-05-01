// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract SimpleStorage {
    // Basic boolean, int, uint, address, bytes

    bool hasFavouriteNumber = true;
    int256 oldFavoriteNumber = -88;

    string favoriteNumberword = "Hola";
    address myAddress = 0xc22d1937577041B528DC9E2754d03F630AD4A355;
    bytes32 favByte = "cat";

    uint256 favoriteNumber = 5;
    // uint256[] listOfFavNums;

    struct Person {
        uint256 FavNum;
        string name;
    }

    // Person public alex = Person({FavNum: 7, name: "Alex"});
    Person[] public people; //dynamic array

    mapping(string => uint256) public nameToFavNum;

    function store(uint256 _favNum) public {
        favoriteNumber = _favNum;
    }

    // view  - to read state stops write/modifying contract,
    // pure - stopps modifying and rading from state you can only return comthing pure like 7
    function getFavNum() public view returns (uint256) {
        return favoriteNumber;
    }

    // calldata, memory, storage
    function addPerson(string memory _name, uint256 _FavNum) public {
        people.push(Person(_FavNum, _name));
        nameToFavNum[_name] = _FavNum;
    }
}
