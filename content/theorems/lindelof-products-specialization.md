---
name: Lindelöf products and a closed subspace reached by specialization
kind: general
concerns: {properties: [alster, productively-lindelof, powerfully-lindelof, lindelof-square]}
status: lean
lean: TopologyByExample.LindelofProductAgreement.of_specialization
---
## Statement

Let $X$ be a closed subspace of $Y$. Suppose that every $y\in Y$
has $\overline{\{y\}}\cap X\ne\varnothing$. Then $X$ and $Y$ agree on each of the following four conditions.
They may be [Alster](../properties/alster.md), [productively Lindelöf](../properties/productively-lindelof.md), [powerfully Lindelöf](../properties/powerfully-lindelof.md) or have a [Lindelöf square](../properties/lindelof-square.md).

## Proof

Each condition passes to closed subspaces by the proper preimage
theorems used in the [proper surjection theorem](lindelof-products-proper-surjections.md).
In the other direction consider the subspace
$$
Z=\{(x,y)\in X\times Y:x\in\overline{\{y\}}\}.
$$
The first projection has the diagonal as a continuous section. Since
$(x,x)\in\overline{\{(x,y)\}}$ for $(x,y)\in Z$, the projection is
[proper](proper-specializing-section.md). Therefore each condition
on $X$ passes to $Z$. The second projection maps $Z$ continuously onto
$Y$, and each condition passes to continuous images. $\blacksquare$
