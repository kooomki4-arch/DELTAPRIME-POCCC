# DeltaPrime Oracle Rounding PoC

This repository contains a proof-of-concept (PoC) demonstrating a
rounding / precision vulnerability in DeltaPrime's oracle pricing logic.

## Summary

The vulnerability arises from asymmetric decimal scaling combined with
very small input amounts ("dust"), which can lead to price inflation when
values are normalized across different decimal domains.

This PoC focuses on:
- Oracle price computation
- Rounding behavior on minimal amounts
- Impact on collateral valuation

## Scope

- DeltaPrime Oracle contracts
- AMM-based price sources
- Decimal normalization logic

## Disclaimer

This PoC is provided for security research purposes only.
No mainnet funds were harmed.