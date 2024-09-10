// SPDX-License-Identifier: MIT
// Author: Andreas Timm
// Repository: https://github.com/andreas-timm/chains-legacy-contract-connect

pragma solidity ^0.8.25;

interface IConnect {
    event SetConnect(bytes32 namespace, bytes32 indexed id, address indexed contractAddress);

    function connectedContract(bytes32 namespace, bytes32 id) external view returns (address);
}
