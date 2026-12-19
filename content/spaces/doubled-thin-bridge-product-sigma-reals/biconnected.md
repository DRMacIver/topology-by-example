---
value: true
status: lean
lean: TopologyByExample.LiphamThin.DoubledThin.biconnectedSpace
---
## Proof

The space $Y$ is connected, because it has the dense connected subspace $X$.

Let $A \subseteq Y$ be connected with at least two points. A finite subset of
the T₁ space $Y$ with at least two points is not connected, and the fibres of
$\pi$ are finite, so $\pi(A)$ is a connected subset of $X$ with at least two
points. Let $B$ be another such set. Any two connected subsets of $X$ with at least two points have a common
point in $D$: their projections to $C$
[meet in an apex](../thin-bridge-product-sigma-reals/biconnected.md), over which $X$
has a single point. The sets $\pi(A)$
and $\pi(B)$ therefore meet in a point $e$ of $D$. Since
$e \ne p$, the fibre of $\pi$ over $e$ is a single point, which lies in both $A$
and $B$. $\blacksquare$
