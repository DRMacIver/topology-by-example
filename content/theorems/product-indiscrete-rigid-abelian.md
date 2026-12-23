---
name: Commuting homeomorphisms with an indiscrete factor over a rigid space
kind: transfer
operator: product
clauses:
  - [~arg2.indiscrete, ~arg1.rigid, ~arg2.abelian-homeomorphism-group, result.abelian-homeomorphism-group]
lean_proof: fun _ _ _ ↦ TopologyByExample.IndiscreteProd.abelian_fibres
exchange: true
status: lean
lean: TopologyByExample.IndiscreteProd.abelian_fibres
---
## Statement

If $X$ is [rigid](../properties/rigid.md) and $I$ is
[indiscrete](../properties/indiscrete.md) with
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
then $X\times I$ also has abelian homeomorphism group.

The same holds with the two factors exchanged.

## Proof

For nonempty $I$, the classes of indistinguishable points in $X\times I$
are precisely the fibres over $X$, since a
[rigid space is T₀](rigid-implies-t0.md). A homeomorphism permutes
these fibres, inducing a homeomorphism of $X$ by restricting to a section
and projecting. Thus it preserves each fibre. The restrictions commute
on each fibre, so the original homeomorphisms commute on the whole product.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
