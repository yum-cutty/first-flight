// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

import {Test, console} from "forge-std/Test.sol";
import {PasswordStore} from "../src/PasswordStore.sol";
import {DeployPasswordStore} from "../script/DeployPasswordStore.s.sol";

contract PasswordStoreTest is Test {
    PasswordStore public passwordStore;
    address public owner;

    function setUp() public {
        DeployPasswordStore deployer = new DeployPasswordStore();
        passwordStore = deployer.run();
        owner = msg.sender;
    }

    function test_HappyPath() public {
        vm.startPrank(owner);
        string memory password = "i am a password, dont see me !!";
        passwordStore.setPassword(password);
        string memory retrievedPassword = passwordStore.getPassword();
        assertEq(retrievedPassword, password);
        vm.stopPrank();
    }

    function test_anyone_can_setPassword(address randomPerson, string memory newPassword) public {
        // random person set new password
        vm.prank(randomPerson);
        passwordStore.setPassword(newPassword);

        // check if the password indeed gets updated
        vm.prank(owner);
        assertEq(passwordStore.getPassword(), newPassword);
    }

}