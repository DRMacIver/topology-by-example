---
name: Motion in a product with a rigid first factor
kind: general
concerns:
  properties: [artinian, t0, finite, rigid, collectionwise-hausdorff, has-closed-point,
    has-generic-point, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.Branches.product_motion
---
## Statement

Let $F$ be a finite [rigid](../properties/rigid.md) T₀ space
and $Y$ an [Artinian](../properties/artinian.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
T₀ space with an [initial chain of length $|F|+2$](product-initial-chain-actions.md).
Suppose $Y$ has a homeomorphism $g$ whose fixed points are fixed by
every homeomorphism of $Y$.

Then $F\times Y$ also has a homeomorphism whose fixed points are
fixed by every homeomorphism. It can be chosen to fix every closed
point of $F\times Y$.

## Proof

Take $f(x,y)=(x,g(y))$. Each symmetry of $F\times Y$ sends vertical
lines to vertical lines by the [initial chain theorem](product-initial-chain-actions.md).
The induced permutation of their labels is a homeomorphism of $F$
by restriction to a horizontal section and projection, applying the
same argument to the inverse. Rigidity therefore makes each line
invariant. Its induced homeomorphism of $Y$ fixes every fixed point
of $g$, as required.

The first member of the chain is a generic point. Consequently
$Y$ has at most one closed point, since any two would have this
[common generisation](indiscrete-fibres-collectionwise-hausdorff.md).
A closed point of the product has closed second coordinate by
restriction to its vertical line. Thus $f$ fixes it. $\blacksquare$
