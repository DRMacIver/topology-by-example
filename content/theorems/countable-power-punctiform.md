---
name: Countable power of a punctiform space is punctiform
kind: transfer
operator: countable-power
rule: all-implies
property: punctiform
status: lean
lean: TopologyByExample.PolishSpaces.piNat_punctiform
---
## Statement

If $X$ is [punctiform](../properties/punctiform.md), then $X^{\mathbb{N}}$ is punctiform.

## Proof

Every coordinate projection of a compact connected subset of $X^{\mathbb{N}}$ is compact and connected in $X$, hence a singleton. $\blacksquare$
