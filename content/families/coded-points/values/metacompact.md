---
property: metacompact
value: false
status: lean
lean: TopologyByExample.CodedPoints.not_metacompactSpace
---
Let $Z$ be the set of the points $\zeta_\xi$ from the fourth fact in the [description of the space](../index.md). All subsets of $Z$ are closed. So the sets $T\setminus(Z\setminus\{\zeta_\xi\})$ with $\xi\in N$ form an open cover. Suppose that $\mathcal V$ is a point-finite open refinement of it, and for each $\xi$ choose $V_\xi\in\mathcal V$ with $\zeta_\xi\in V_\xi$. A member of $\mathcal V$ contains at most one point of $Z$, so the sets $V_\xi$ are different. For each $\xi$ the set $V_\xi$ contains a basic neighbourhood of $\zeta_\xi$ that restricts only coordinates of height at most some number $k_\xi$. There is a $k$ such that $N'=\{\xi:k_\xi\le k\}$ is uncountable. By the fifth fact, with $N_i=N'$ for all $i$, some point is in infinitely many of the sets $V_\xi$, a contradiction. $\blacksquare$
