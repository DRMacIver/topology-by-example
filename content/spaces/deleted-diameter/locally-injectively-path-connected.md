---
value: true
status: lean
lean: TopologyByExample.DeletedDiameter.locallyInjectivelyPathConnectedSpace
---
We show that every basic open neighbourhood $B_r(p)$ is injectively path connected. Every point
$q \in B_r(p) \setminus \{p\}$ has second coordinate $q_2 \ne p_2$, so the straight-line segment
$\gamma(t) = (1 - t)p + t q$ ($t \in I$) lies on a non-horizontal line. By convexity of the disc
$D_r(p)$, this segment stays inside $D_r(p)$, and it meets the horizontal line through $p$ only at
$p$, so its image lies in $B_r(p)$.

The map $\gamma$ is [continuous](results/non-horizontal-lines.md) and injective; since $I$ is
compact and the space is [submetrizable](submetrizable.md) (hence Hausdorff), $\gamma$ is an arc
in $B_r(p)$ from $p$ to $q$. Given any two distinct points of $B_r(p)$, either one of them is $p$
or [joining their arcs to $p$](../../theorems/joining-arcs-in-hausdorff-spaces.md) yields an arc
between them in $B_r(p)$. Thus $B_r(p)$ is injectively path connected. $\blacksquare$
