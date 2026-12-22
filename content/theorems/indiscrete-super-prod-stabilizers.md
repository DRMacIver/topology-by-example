---
name: "Point stabilizers in the double-power-continuum indiscrete product"
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [result.nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.IndiscreteHomeo.stabilizers
---
## Statement

The [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X\times I_{2^{2^{\mathfrak c}}}$ has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

Given a point $(x,i)$, choose two distinct points $j,k$ of the second factor other than $i$. Interchanging $(x,j)$ and $(x,k)$ and fixing all other points preserves every open set. It is a homeomorphism other than the identity which fixes $(x,i)$. $\blacksquare$
