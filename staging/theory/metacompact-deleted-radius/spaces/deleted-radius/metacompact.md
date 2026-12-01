---
value: true
status: lean
lean: TopologyByExample.DeletedRadius.metacompactSpace
---
Take an open cover. Since the space is [hereditarily Lindelöf](hereditarily-lindelof.md), it has a
countable subcover $\{U_i\}$. Let $E_i$ be the Euclidean interior of $U_i$ and
put $R=X\setminus\bigcup_i E_i$.

The set $R$ is countable. For each $z\in R$, choose a basic deleted-radius
neighbourhood of radius $r_z>0$ contained in some $U_i$. Its punctured part is
Euclidean open, so it contains no other point of $R$. Fix $\rho>0$ and restrict
to points with $r_z>\rho$. If two distinct such points had Euclidean distance
less than $\rho/2$, each would have to lie on the other's deleted rightward
radius, which is impossible. Their Euclidean balls of radius $\rho/4$ are
therefore pairwise disjoint. Second countability makes this set of points
countable. Taking $\rho=1/(n+1)$ proves the claim.

Each Euclidean open set $E_i$ is a countable union of Euclidean closed sets.
These sets remain closed in the finer deleted-radius topology and lie inside
$U_i$. Together they cover all but the countable set $R$. The
[countable remainder criterion](../../theorems/countable-closed-refinement-countable-remainder.md)
now gives a point-finite open refinement. $\blacksquare$
