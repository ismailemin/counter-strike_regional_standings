// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 *  ██╗  ██╗███████╗██╗     ██╗      ██████╗     ██╗    ██╗ ██████╗ ██████╗ ██╗     ██████╗
 *  ██║  ██║██╔════╝██║     ██║     ██╔═══██╗    ██║    ██║██╔═══██╗██╔══██╗██║     ██╔══██╗
 *  ███████║█████╗  ██║     ██║     ██║   ██║    ██║ █╗ ██║██║   ██║██████╔╝██║     ██║  ██║
 *  ██╔══██║██╔══╝  ██║     ██║     ██║   ██║    ██║███╗██║██║   ██║██╔══██╗██║     ██║  ██║
 *  ██║  ██║███████╗███████╗███████╗╚██████╔╝    ╚███╔███╔╝╚██████╔╝██║  ██║███████╗██████╔╝
 *  ╚═╝  ╚═╝╚══════╝╚══════╝╚══════╝ ╚═════╝      ╚══╝╚══╝  ╚═════╝ ╚═╝  ╚═╝╚══════╝╚═════╝
 *
 *  Deployed on the Ethereum blockchain. Forever.
 */

contract HelloWorld {

    // ─── State ────────────────────────────────────────────────────────────────

    address public immutable deployer;
    uint256 public immutable deployedAt;
    uint256 public greetCount;
    string  private _message;

    mapping(address => uint256) public greetsByAddress;

    // ─── Events ───────────────────────────────────────────────────────────────

    event Greeted(address indexed who, string message, uint256 count);
    event MessageUpdated(address indexed by, string oldMessage, string newMessage);

    // ─── Errors ───────────────────────────────────────────────────────────────

    error OnlyDeployer();
    error EmptyMessage();

    // ─── Constructor ──────────────────────────────────────────────────────────

    constructor() {
        deployer    = msg.sender;
        deployedAt  = block.timestamp;
        _message    = "Hello, World!";
    }

    // ─── Modifiers ────────────────────────────────────────────────────────────

    modifier onlyDeployer() {
        if (msg.sender != deployer) revert OnlyDeployer();
        _;
    }

    // ─── Core Logic ───────────────────────────────────────────────────────────

    /// @notice Selamla dünyayı — çağıran cüzdanın sayacını artırır.
    function greet() external returns (string memory) {
        unchecked {
            greetCount++;
            greetsByAddress[msg.sender]++;
        }
        emit Greeted(msg.sender, _message, greetCount);
        return _message;
    }

    /// @notice Mesajı değiştir (sadece deployer).
    function setMessage(string calldata newMsg) external onlyDeployer {
        if (bytes(newMsg).length == 0) revert EmptyMessage();
        emit MessageUpdated(msg.sender, _message, newMsg);
        _message = newMsg;
    }

    // ─── View / Pure ──────────────────────────────────────────────────────────

    function getMessage() external view returns (string memory) {
        return _message;
    }

    /// @notice Sözleşmenin kaç gündür canlıda olduğunu döndürür.
    function daysLive() external view returns (uint256) {
        return (block.timestamp - deployedAt) / 1 days;
    }

    /// @notice Zincire gömülü saf bir selamlama — gas yok, keyif var.
    function pureHello() external pure returns (string memory) {
        return "Merhaba, Blockchain!";
    }
}
