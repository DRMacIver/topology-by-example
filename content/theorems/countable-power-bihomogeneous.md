---
name: Countable power of a bihomogeneous space is bihomogeneous
kind: transfer
operator: countable-power
rule: all-implies
property: bihomogeneous
status: lean
lean: TopologyByExample.PolishSpaces.piNat_bihomogeneous
---
## Statement

If $X$ is [bihomogeneous](../properties/bihomogeneous.md), then $X^{\mathbb{N}}$ is bihomogeneous.

## Proof

Applying point-swapping autohomeomorphisms coordinatewise swaps any two sequences in $X^{\mathbb{N}}$. $\blacksquare$
