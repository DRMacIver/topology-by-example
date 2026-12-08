---
name: Countable power of a contractible space is contractible
kind: transfer
operator: countable-power
rule: all-implies
property: contractible
status: lean
lean: TopologyByExample.PolishSpaces.piNat_contractible
---
## Statement

If $X$ is [contractible](../properties/contractible.md), then $X^{\mathbb{N}}$ is contractible.

## Proof

Applying a contraction of $X$ simultaneously in every coordinate contracts $X^{\mathbb{N}}$ to a constant sequence. $\blacksquare$
