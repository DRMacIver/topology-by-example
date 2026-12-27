---
name: "Cardinality and spread in σ-discrete spaces"
kind: general
concerns: {properties: [sigma-discrete, countable-spread]}
status: lean
lean: TopologyByExample.Cardinals.card_le_spread_of_sigmaDiscrete
---
## Statement

If $X$ is [σ-discrete](../properties/sigma-discrete.md), then
$\max(\aleph_0,|X|)\le s(X)$,
where $s(X)$ denotes the spread with lower bound $\aleph_0$.

## Proof

Write $X$ as a countable union of discrete subspaces.
Each has cardinality at most $s(X)$ by the definition of
spread. As $\aleph_0\cdot s(X)=s(X)$, this proves
the bound. In particular [countable spread](sigma-discrete-countable-spread-imply-countable.md)
forces $X$ to be countable. $\blacksquare$
