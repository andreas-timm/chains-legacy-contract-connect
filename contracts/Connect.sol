// SPDX-License-Identifier: MIT
// Author: Andreas Timm
// Repository: https://github.com/andreas-timm/chains-legacy-contract-connect

pragma solidity ^0.8.25;

import {IConnect} from "./IConnect.sol";

// version: 0.0.4
abstract contract Connect is IConnect {
    //      namespace       => id      => contractAddress
    mapping(bytes32 => mapping(bytes32 => address)) public connectedContract;

    function _setConnect(bytes32 namespace, bytes32 id, address contractAddress) internal virtual {
        connectedContract[namespace][id] = contractAddress;
        emit SetConnect(namespace, id, contractAddress);
    }
}
