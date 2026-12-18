---
value: false
status: lean
lean: TopologyByExample.SemilatticeSeedCompletions.cofiniteLeftRayRat_not_stronglyLocallyHomogeneousSpace
---
Every nonempty compact subset of the space is one with a greatest element. If $h$ is an autohomeomorphism and $b \in \mathbb{Q}$, then $h((-\infty, b])$ is compact, so it has a greatest element $h(z)$ with $z \le b$. If $z < b$, then $h((-\infty, b))$ would also have greatest element $h(z)$ and hence be compact, contradicting that $(-\infty, b)$ is not compact. Thus $z = b$ and $h$ is order-preserving. Now consider the open neighbourhood $W = (-\infty, 2) \setminus \{0\}$ of $1$. Any open neighbourhood $U \subseteq W$ of $1$ contains all but finitely many points of $(-\infty, 0)$, so pick $p \in U$ with $p < 0$. Any autohomeomorphism $h$ fixing the complement of $U$ satisfies $h(0) = 0$; since $h$ is order-preserving, $h(p) \le h(0) = 0 < 1$, so no such $h$ maps $p$ to $1$. $\blacksquare$
