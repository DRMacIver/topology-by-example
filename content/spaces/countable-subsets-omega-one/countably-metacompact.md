---
value: true
status: lean
lean: TopologyByExample.CountableSubsetsOmegaOne.instCountablyMetacompactSpace
---
Let $\mathcal{U}$ be a countable open cover. For each point $x$ let $r(x)$ be the least $\alpha$ such that
$N(x, \alpha)$ lies in a member of $\mathcal{U}$. If $y \in N(x, r(x))$, then
$N(y, r(x)) = N(x, r(x))$, so $r(y) \le r(x)$, and symmetrically $r(x) \le r(y)$; hence the sets
$N(x, r(x))$ are equal or disjoint. They form an open refinement of $\mathcal{U}$ in which every
point lies in exactly one member, so it is point-finite. $\blacksquare$
