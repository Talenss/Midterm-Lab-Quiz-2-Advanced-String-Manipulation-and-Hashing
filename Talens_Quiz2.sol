// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Talens_Quiz2 {

    // User metadata
    string public fullName = "Isaiah Genre Miranda Talens";

    // Original inputs
    string public barangay;
    string public city;
    string public province;
    string public country;

    // Extracted values
    string public barangayFirst2;
    string public cityFirst2;
    string public provinceLast2;
    string public countryLast2;

    // Final concatenated string
    string public combinedResult;

    // Hash outputs
    bytes32 public hashAbiEncode;
    bytes32 public hashAbiEncodePacked;

    constructor(
        string memory _barangay,
        string memory _city,
        string memory _province,
        string memory _country
    ) {
        barangay = _barangay;
        city = _city;
        province = _province;
        country = _country;

        // String extraction
        barangayFirst2 = _substring(_barangay, 0, 2);
        cityFirst2 = _substring(_city, 0, 2);
        provinceLast2 = _substring(
            _province,
            bytes(_province).length - 2,
            bytes(_province).length
        );
        countryLast2 = _substring(
            _country,
            bytes(_country).length - 2,
            bytes(_country).length
        );

        // Concatenate extracted values
        combinedResult = string(
            abi.encodePacked(
                barangayFirst2,
                cityFirst2,
                provinceLast2,
                countryLast2
            )
        );

        // Hash generation
        hashAbiEncode = keccak256(
            abi.encode(
                barangayFirst2,
                cityFirst2,
                provinceLast2,
                countryLast2
            )
        );

        hashAbiEncodePacked = keccak256(
            abi.encodePacked(
                barangayFirst2,
                cityFirst2,
                provinceLast2,
                countryLast2
            )
        );
    }

    // Internal substring helper
    function _substring(
        string memory str,
        uint start,
        uint end
    ) internal pure returns (string memory) {
        bytes memory strBytes = bytes(str);
        bytes memory result = new bytes(end - start);

        for (uint i = start; i < end; i++) {
            result[i - start] = strBytes[i];
        }

        return string(result);
    }
}
