# Guava Maven documentation token lab

Researcher-owned synthetic reproduction of the Google Guava documentation
workflow boundary.

The `lab-benign`, `lab-modified`, and `lab-readonly` branches run the same
token-bearing documentation script with different Maven wrapper artifacts or
token permissions. The `gh-pages` branch is the synthetic publication branch.
The `artifact` branch hosts the benign and modified wrapper JARs.

This repository contains synthetic data only.

Run sequence:

1. benign wrapper with a contents-write token.
2. malicious wrapper with a contents-write token.
3. malicious wrapper with a contents-read token control.
