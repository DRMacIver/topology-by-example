---
property: strongly-2-homogeneous
value: true
status: lean
lean: TopologyByExample.AlmostDisjointMotion.MotionSpace.stronglyTwoHomogeneousSpace
---
Let $x\ne y$ and $z\ne w$ be points of $X$. We apply property 3 of [the system and the reserved set](../results/system.md) twice. For the small set $\varnothing$ it gives $g\in G$ with $gx=z$. Then $gy\ne z$. For the small set $\{z\}$ it gives $k\in G$ with $kgy=w$ and
$kz=z$. So $kg$ maps $x$ to $z$ and $y$ to $w$, and it is a [homeomorphism](../results/compact-sets-and-homeomorphisms.md). $\blacksquare$
