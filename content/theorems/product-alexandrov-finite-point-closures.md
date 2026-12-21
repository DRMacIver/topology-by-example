---
name: Compact-open group operations for Alexandrov spaces times finite spaces
kind: transfer
operator: product
conditions: [arg1.finite-point-closures]
clauses:
  - [~arg1.alexandrov, ~arg2.finite, result.compact-open-homeo-group]
status: lean
lean: TopologyByExample.compactOpen_prod_of_finite_point_closures
lean_proof: "fun _ _ ↦ TopologyByExample.compactOpen_prod_of_finite_point_closures c1"
---
## Statement

Suppose $X$ is [Alexandrov](../properties/alexandrov.md) and every
singleton has finite closure. For every [finite](../properties/finite.md)
space $Y$, the product $X\times Y$ has a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

The product is Alexandrov and the closure of $(x,y)$ is contained
in the finite set $\overline{\{x\}}\times Y$. Comparable points in
the same orbit have nested closures of the same finite size, hence
equal closures. Apply the
[criterion for Alexandrov spaces](alexandrov-comparable-orbits.md). $\blacksquare$
