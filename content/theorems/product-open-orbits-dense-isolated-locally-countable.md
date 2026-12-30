---
name: Local countability in products with open orbits
kind: transfer
operator: product
clauses:
  - [~arg1.dense-isolated-points, ~arg2.locally-countable, ~result.open-orbits, arg1.locally-countable]
exchange: true
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.OpenOrbitsSpace.locallyCountable_fst
lean_proof: >-
  fun h _ _ ↦ TopologyByExample.OpenOrbitsSpace.locallyCountable_fst (Y := Y) h
---
## Statement

Suppose $X$ has [dense isolated points](../properties/dense-isolated-points.md)
and $Y$ is nonempty and [locally countable](../properties/locally-countable.md).
If the [product](../operators/product.md) $X\times Y$ has
[open homeomorphism orbits](../properties/open-orbits.md), then $X$ is
locally countable.

## Proof

Write $D$ for the set of isolated points of $X$. The set $D\times Y$
is dense, and each of its points has a countable neighbourhood of
the form $\{d\}\times V$. Every orbit meets $D\times Y$, so every
point of the product has a countable neighbourhood. Restrict these
neighbourhoods to a slice $X\times\{y\}$. $\blacksquare$
