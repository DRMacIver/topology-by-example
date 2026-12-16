---
name: Density at most continuum passes to the second factor when the first is nonempty
kind: transfer
operator: product
clauses:
  - [~result.density-at-most-c, arg2.density-at-most-c]
conditions: [arg1.nonempty]
lean_universe: shared
status: lean
lean: TopologyByExample.SmallDensity.snd
---
## Statement

If the [product](../operators/product.md) $X\times Y$ has
[density at most continuum](../properties/density-at-most-c.md) and $X$ is
nonempty, then $Y$ has density at most continuum.

## Proof

Project a dense set of size at most $\mathfrak c$ onto $Y$. The image
has size at most $\mathfrak c$. Every nonempty open subset of $Y$ has
nonempty open preimage because $X$ is nonempty, so the image is dense. $\blacksquare$
