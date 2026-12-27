---
name: A cardinality bound for σ-discrete spaces
kind: implication
hypotheses: [sigma-discrete, weight-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.cardinality_le_continuum
---
## Statement

Every [σ-discrete](../properties/sigma-discrete.md) space of
[weight at most $\mathfrak c$](../properties/weight-at-most-c.md) has
[cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

Fix a base of cardinality at most $\mathfrak c$. Given a discrete
subspace $D$, choose for each $x\in D$ a basic open set meeting $D$
only at $x$. These basic open sets are distinct, so $|D|\le\mathfrak c$.
The same bound holds for a countable union of such subspaces. $\blacksquare$
