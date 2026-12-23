---
name: Cardinality of a Bernstein extension
kind: transfer
operator: bernstein-extension
lean_universe: shared
clauses:
  - [~arg1.cardinality-at-most-c, ~arg2.cardinality-at-most-c, result.cardinality-at-most-c]
status: lean
lean: TopologyByExample.BernsteinExtension.mk_le_continuum
---
## Statement

If $X$ and $N$ have [at most $\mathfrak c$ points](../properties/cardinality-at-most-c.md), then so does the [Bernstein extension](../operators/bernstein-extension.md) $\mathcal B(X,N)$.

## Proof

There are at most $\mathfrak c\cdot\aleph_0+\aleph_1\le\mathfrak c$ copies of $N$, each with at most $\mathfrak c$ points, and at
most $\mathfrak c$ points of $X$. $\blacksquare$
