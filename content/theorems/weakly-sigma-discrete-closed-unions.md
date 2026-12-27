---
name: "Weak σ-discreteness under countable closed unions"
kind: general
concerns: {properties: [weakly-sigma-discrete]}
status: lean
lean: TopologyByExample.WeaklySigmaDiscreteSpace.of_closed_iUnion
---
## Statement

If a space has a countable cover by closed [weakly σ-discrete](../properties/weakly-sigma-discrete.md) subspaces,
it is weakly σ-discrete.

## Proof

Write $D_{ij}$ for layer $j$ of the $i$th subspace. These
are discrete in $X$, and since the subspace is closed,
$\overline{D_{ij}}\subseteq\bigcup_{k\le j}D_{ik}$ by the
[closure criterion](weakly-sigma-discrete-closure-criterion.md).
List the layers in order of increasing $i+j$, breaking ties by
increasing $i$. Each layer then has its closure in the union
of that layer and its predecessors. Apply the criterion again. $\blacksquare$
