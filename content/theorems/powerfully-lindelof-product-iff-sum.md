---
name: Powerful Lindelöfness of products and sums
kind: general
concerns: {properties: [powerfully-lindelof]}
status: lean
lean: TopologyByExample.PowerfullyLindelof.prod_iff_sum
---
## Statement

For nonempty $X$ and $Y$, the product $X\times Y$ is [powerfully Lindelöf](../properties/powerfully-lindelof.md) if and
only if the disjoint sum $X\sqcup Y$ is powerfully Lindelöf.

## Proof

Suppose the product is powerfully Lindelöf. Its product with a discrete
two-point space is [powerfully Lindelöf](product-powerfully-lindelof-compact.md).
Map this space onto $X\sqcup Y$ by using the first projection on one copy
and the second on the other. This gives a
[continuous image](powerfully-lindelof-continuous-images.md).

For the converse, fix one point of each space. Collapse $Y$ to the
chosen point of $X$ to get a retraction $X\sqcup Y\to X$ and similarly
obtain a retraction onto $Y$. Apply these maps separately to the first
two coordinates of $(X\sqcup Y)^{\mathbb N}$ to map it continuously onto
$X\times Y$. The [countable power](countable-power-powerfully-lindelof.md)
of a powerfully Lindelöf space is powerfully Lindelöf, and the property
passes to continuous images. $\blacksquare$
