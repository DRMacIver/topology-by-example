---
value: true
status: lean
lean: TopologyByExample.RealsContinuumPower.baireSpace
---
Let $U_n$ be dense open subsets, and let $O$ be a nonempty open set.
Choose a closed cylinder $B_0$ inside $O$, restricting finitely many coordinates
to compact sets with nonempty interior. Recursively choose such a cylinder
$B_{n+1}$ inside the intersection of $U_n$ with the open cylinder obtained by
taking the interiors of the restrictions of $B_n$.

For each coordinate the allowed sets decrease. If the coordinate is ever
restricted, its subsequent allowed sets are nonempty closed subsets of a fixed
compact set, so their intersection is nonempty. A coordinate that is never
restricted can take any real value. Choose a value from each coordinate
intersection. The resulting function belongs to every $B_n$, and hence to
$O\cap\bigcap_n U_n$. Thus $\bigcap_n U_n$ is dense. $\blacksquare$
