// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract MyERC20 {
    string public name;
    string public symbol;
    uint8 public immutable decimals;

    uint256 private _totalSupply;

    mapping(address => uint256) private balances;
    mapping(address => mapping(address => uint256)) private allowances;

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    constructor(
        string memory _name,
        string memory _symbol,
        uint8 _decimals,
        uint256 initialSupply
    ) {
        name = _name;
        symbol = _symbol;
        decimals = _decimals;

        _mint(msg.sender, initialSupply);
    }
    
    function totalSupply() external view returns (uint256) {
        return _totalSupply;
    }

    function balanceOf(address acconut) external view returns (uint256) {
        return balances[acconut];
    }

    function transfer(address to, uint256 amount) external returns (bool) {
        _transfer(msg.sender, to, amount);
        return true;
    }

    function allowance(address owner, address spender) external view returns (uint256) {
        return allowances[owner][spender];
    }

    function approve(address spender, uint256 amount) external returns (bool) {
        allowances[msg.sender][spender] = amount;
        emit Approval(msg.sender, spender, amount);
        return true;
    }

    function transferFrom(address owner, address to, uint256 amount) external returns (bool) {
        uint256 currentAllowance = allowances[owner][msg.sender];
        require(currentAllowance >= amount, "ERC20: insufficient allowance");

         allowances[owner][msg.sender] = currentAllowance - amount;
        emit Approval(owner, msg.sender, allowances[owner][msg.sender]);

        _transfer(owner, to, amount);
        return true;
    }

    function _transfer(address from, address to, uint256 amount) internal {
        require(to != address(0), "ERC20: transfer to zero address");
        require(balances[from] >= amount, "ERC20: insufficient balance");

        balances[from] -= amount;
        balances[to] += amount;

        emit Transfer(from, to, amount);
    }

    function _mint(address acconut, uint256 amount) internal {
        require(acconut != address(0), "ERC20: mint to zero address");

        _totalSupply += amount;
        balances[acconut] += amount;

        emit Transfer(address(0), acconut, amount);
    }
    
}
