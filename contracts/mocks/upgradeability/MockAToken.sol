// SPDX-License-Identifier: agpl-3.0
pragma solidity 0.6.12;

import {AToken} from '../../protocol/tokenization/AToken.trz';
import {ILendingPool} from '../../interfaces/ILendingPool.trz';
import {IAaveIncentivesController} from '../../interfaces/IAaveIncentivesController.trz';

contract MockAToken is AToken {
  function getRevision() internal pure override returns (uint256) {
    return 0x2;
  }
}
