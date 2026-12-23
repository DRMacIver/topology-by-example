---
name: Preserving low dimension with a finite collectionwise Hausdorff factor
kind: transfer
operator: product
clauses:
  - [~arg1.finite, ~arg1.t0, ~arg1.collectionwise-hausdorff, ~arg2.alexandrov, ~arg2.dim-at-most-one, result.dim-at-most-one]
lean_proof: fun _ _ _ _ _ ↦ TopologyByExample.ProductSeparation.one_of_closed
exchange: true
status: lean
lean: TopologyByExample.ProductSeparation.one_of_closed
---
## Statement

Let $X$ be a finite [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
T₀ space and $Y$ an [Alexandrov](../properties/alexandrov.md) space of
[dimension at most one](../properties/dim-at-most-one.md).
Then $X\times Y$ has dimension at most one.

The same holds with the two factors exchanged.

## Proof

Order points by $x\le y$ when $y\in\overline{\{x\}}$.
Every $x\in X$ lies below a maximal point $p(x)$ by finiteness.
It lies below only one, as two distinct maximal points have disjoint
open neighbourhoods. Thus $p$ is constant on comparable pairs and
its fibres are clopen.

Given a finite open cover $(U_i)$ of the product, shrink the induced
cover on each $\{p\}\times Y$ for $p$ maximal to multiplicity at most
two. For $(x,y)$ use the memberships in the shrinking at $(p(x),y)$.
This gives open sets, since the fibres of $p$ are open. They still
refine the original sets since $(x,y)\le(p(x),y)$.
The multiplicity bound is unchanged.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
