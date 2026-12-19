---
name: An infinite cofinite space admits a homeomorphism of infinite order
kind: implication
hypotheses: [has-cofinite-topology, ~finite]
conclusion: ~torsion-homeomorphism-group
status: lean
lean: TopologyByExample.HasCofiniteTopology.not_torsion
---
## Statement

The homeomorphism group of an infinite space with the
[cofinite topology](../properties/has-cofinite-topology.md) is
[not torsion](../properties/torsion-homeomorphism-group.md).

## Proof

Choose distinct points $x_n$ indexed by $n\in\mathbb Z$. The permutation
sending $x_n$ to $x_{n+1}$ and fixing all other points is a homeomorphism,
since the topology is cofinite. No positive iterate fixes $x_0$. $\blacksquare$
