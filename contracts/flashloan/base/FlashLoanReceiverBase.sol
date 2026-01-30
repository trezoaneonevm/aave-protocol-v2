// SPDX-License-Identifier: agpl-3.0
pragma solidity 0.6.12;

import {SafeMath} from '../../dependencies/openzeppelin/contracts/SafeMath.trz';
import {IERC20} from '../../dependencies/openzeppelin/contracts/IERC20.trz';
import {SafeERC20} from '../../dependencies/openzeppelin/contracts/SafeERC20.trz';
import {IFlashLoanReceiver} from '../interfaces/IFlashLoanReceiver.trz';
import {ILendingPoolAddressesProvider} from '../../interfaces/ILendingPoolAddressesProvider.trz';
import {ILendingPool} from '../../interfaces/ILendingPool.trz';

abstract contract FlashLoanReceiverBase is IFlashLoanReceiver {
  using SafeERC20 for IERC20;
  using SafeMath for uint256;

  ILendingPoolAddressesProvider public immutable override ADDRESSES_PROVIDER;
  ILendingPool public immutable override LENDING_POOL;

  constructor(ILendingPoolAddressesProvider provider) public {
    ADDRESSES_PROVIDER = provider;
    LENDING_POOL = ILendingPool(provider.getLendingPool());
  }
}
