---
name: Meagre chains
kind: general
concerns:
  properties: [second-category]
status: lean
lean: TopologyByExample.JonesChain.meagre
---
## Statement

Let $Z$ be a $T_1$ space that is [meagre in itself](../properties/second-category.md). Then every [chain](../glossary/chain-along-thick-family.md) $C_A(Z)$ is meagre in itself.

## Proof

A set that is nowhere dense in a subspace is nowhere dense in the whole space. The copies $Z_n$ are subspaces [homeomorphic to $Z$](chain-closed-copies.md). So each of them is a meagre set in $C_A(Z)$. An apex $x$ is a closed point. The set $\{x\}$ is not open, because every neighbourhood of $x$ contains points of copies. So $\{x\}$ is nowhere dense. Hence $C_A(Z)$ is a countable union of meagre sets. $\blacksquare$
