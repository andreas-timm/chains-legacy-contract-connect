// SPDX-License-Identifier: MIT
// Author: Andreas Timm
// Repository: https://github.com/andreas-timm/chains-legacy-contract-connect

pragma solidity ^0.8.25;

import {Connect} from "./Connect.sol";

// version: 0.0.4
abstract contract ConnectLock is Connect {
    //      namespace       => id      => lock
    mapping(bytes32 => mapping(bytes32 => bool)) public connectedContractLock;

    function _setConnectLock(bytes32 namespace, bytes32 id) internal {
        connectedContractLock[namespace][id] = true;
    }

    function _setConnect(bytes32 namespace, bytes32 id, address contractAddress) internal virtual override(Connect) {
        require(connectedContractLock[namespace][id] == false, "a");
        super._setConnect(namespace, id, contractAddress);
    }
}
