---
name: "Point stabilizers in the countable indiscrete product"
kind: transfer
operator: indiscrete-countable-prod
clauses:
  - [result.nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.IndiscreteHomeo.stabilizers
---
## Statement

The [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X\times I_{\aleph_0}$ has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

Given a point $(x,i)$, choose two distinct points $j,k$ of the second factor other than $i$. Interchanging $(x,j)$ and $(x,k)$ and fixing all other points preserves every open set. It is a homeomorphism other than the identity which fixes $(x,i)$. $\blacksquare$
