---
name: "Cardinality and extent in σ-closed-discrete spaces"
kind: general
concerns: {properties: [sigma-closed-discrete, countable-extent]}
status: lean
lean: TopologyByExample.Cardinals.card_le_extent_of_sigmaClosedDiscrete
---
## Statement

If $X$ is [σ-closed-discrete](../properties/sigma-closed-discrete.md), then
$\max(\aleph_0,|X|)\le e(X)$,
where $e(X)$ denotes the extent with lower bound $\aleph_0$.

## Proof

Write $X$ as a countable union of closed discrete subspaces.
Each has cardinality at most $e(X)$ by the definition of
extent. As $\aleph_0\cdot e(X)=e(X)$, this proves
the bound. In particular [countable extent](sigma-closed-discrete-countable-extent-imply-countable.md)
forces $X$ to be countable. $\blacksquare$
