---
property: baire
value: true
when: [countable-bounded]
status: lean
lean: TopologyByExample.ClosedRayTopologies.baireSpace
---
Let $U_0, U_1, \dots$ be dense open sets. Each $U_n$ is an upper set, and by density it meets every
nonempty open set. We show that $\bigcap_n U_n$ is dense, that is, it meets every closed ray
$[x, \to)$; this suffices, since every nonempty open set contains a closed ray.

Fix $x \in X$. Since $U_n$ is dense it meets $[x, \to)$: choose $y_n \in U_n$ with $x \le y_n$.
The countable set $\{y_n : n \in \mathbb{N}\}$ has an upper bound $b$. For each $n$ we have
$y_n \le b$ and $y_n \in U_n$, so $b \in U_n$, as $U_n$ is an upper set; and $x \le y_0 \le b$. So
$b$ lies in $[x, \to) \cap \bigcap_n U_n$. $\blacksquare$
