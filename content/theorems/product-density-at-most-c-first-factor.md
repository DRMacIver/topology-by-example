---
name: Density at most continuum passes to the first factor when the second is nonempty
kind: transfer
operator: product
clauses:
  - [~result.density-at-most-c, arg1.density-at-most-c]
conditions: [arg2.nonempty]
lean_universe: shared
status: lean
lean: TopologyByExample.SmallDensity.fst
---
## Statement

If the [product](../operators/product.md) $X\times Y$ has
[density at most continuum](../properties/density-at-most-c.md) and $Y$ is
nonempty, then $X$ has density at most continuum.

## Proof

Project a dense set of size at most $\mathfrak c$ onto $X$. The image
has size at most $\mathfrak c$. Every nonempty open subset of $X$ has
nonempty open preimage because $Y$ is nonempty, so the image is dense. $\blacksquare$
