---
name: Countable symmetry groups with an indiscrete factor
kind: transfer
operator: product
clauses:
  - [~arg2.indiscrete, ~result.countable-homeomorphism-group, arg1.finite, arg2.subsingleton]
lean_proof: fun _ _ ↦ TopologyByExample.IndiscreteProd.finite_base
exchange: true
status: lean
lean: TopologyByExample.IndiscreteProd.finite_base
---
## Statement

Let $I$ be [indiscrete](../properties/indiscrete.md) with at least
two points. If $X\times I$ has a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md),
then $X$ is [finite](../properties/finite.md).

The same holds with the two factors exchanged.

## Proof

Choose distinct $i,j\in I$. For each $x\in X$, the points $(x,i)$
and $(x,j)$ are topologically indistinguishable. Infinitely many
such disjoint pairs would allow uncountably many homeomorphisms
by independently interchanging the members of each pair.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
