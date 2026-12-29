---
name: Countable type from first countability and a σ-locally finite $k$-network
kind: implication
hypotheses: [first-countable, sigma-locally-finite-k-network]
conclusion: countable-type
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.countableType
---
## Statement

Every [first countable](../properties/first-countable.md) space with a
[σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
is of [countable type](../properties/countable-type.md).

## Proof

Each compact set $K$ has a
[countable outer base](k-networks-compact-outer-bases.md).
Thus $K$ itself serves as the compact set of countable character
containing $K$. $\blacksquare$
