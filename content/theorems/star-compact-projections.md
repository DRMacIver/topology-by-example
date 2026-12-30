---
name: Finite stars from full projections
kind: general
concerns: {properties: [star-compact, compact]}
status: lean
lean: TopologyByExample.StarUltrafilters.Full.small_star
---
## Statement

Let $e:X\to K\times 2^J$ induce the topology on $X$, where $K$ is
[compact](../properties/compact.md) and $2$ is discrete. Suppose that
for some infinite cardinal $\lambda$ the projection of $e(X)$ onto
$K\times 2^F$ is onto whenever $|F|\le\lambda$.

For each open cover of $X$ and each $Z\subseteq X$ of size at most
$\lambda$, the [star](../properties/star-compact.md) of the union
of some finite subfamily contains $Z$.

## Proof

Write each cover member as the inverse image of an open set in the
product. For each $z\in Z$ choose a basic box containing $e(z)$ inside
one of these open sets. Let $F$ be the union of the finite sets of bits
used by these boxes, so $|F|\le\lambda$.

Project the ambient open sets onto $K\times 2^F$. The projections are
open and cover by surjectivity. Take a finite subcover. Each chosen box
meets at least one of the corresponding ambient open sets, since
membership in the box depends only on the projection. The intersection
is open and nonempty, so it meets $e(X)$ by the hypothesis for finite
sets of bits. Thus the original cover member through each $z$ meets
a member of the finite selection. $\blacksquare$
