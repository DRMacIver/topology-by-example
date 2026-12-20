---
value: true
status: lean
lean: TopologyByExample.LiphamThin.MultipliedThin.biconnectedSpace
---
## Proof

The space $Y$ is connected: it is the union of the connected sheets, which all
contain the nonempty set $X \setminus \{p\}$.

Let $A \subseteq Y$ be connected with at least two points. The fibre of $\pi$
over $p$ is discrete and the other fibres are single points, so $\pi(A)$ is a
connected subset of $X$ with at least two points. Let $B$ be another such set.
Any two connected subsets of $X$ with at least two points have a common
point in $D$: their projections to $C$
[meet in an apex](../thin-bridge-product-sigma-reals/biconnected.md), over which $X$
has a single point. The sets $\pi(A)$ and $\pi(B)$ therefore meet in a point
$e$ of $D$. Since $e \ne p$, the fibre of $\pi$ over $e$ is a
single point, which lies in both $A$ and $B$. $\blacksquare$
