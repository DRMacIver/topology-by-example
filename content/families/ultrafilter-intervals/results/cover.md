---
name: A countable cover by segments
order: 7
status: lean
lean: TopologyByExample.UltrafilterIntervals.Domain.countable_cover
---
## Statement

Each $Y(U)$ is a countable union of segments $K(a,b)$ with $a<b$.

## Proof

Cover $U$ by countably many bounded open intervals contained in $U$.
The corresponding segments cover every point projecting into $U$.

For each $x\notin U$ with $F^+(x)\subseteq Y(U)$, choose $b_x>x$
with $(x,b_x)\subseteq U$. These intervals are pairwise disjoint.
Indeed, for two such coordinates $x<y$ we must have $b_x\leq y$ since
$y\notin U$. Choosing a rational point in each interval shows that there
are only countably many of them. Add the segments $K(x,b_x)$ to the
cover. The left fibres over coordinates outside $U$ are covered in the
same way by segments ending there. $\blacksquare$
