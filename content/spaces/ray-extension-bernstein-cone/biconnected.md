---
value: false
status: lean
lean: TopologyByExample.RayExtensionBernsteinCone.not_biconnectedSpace
---
## Proof

Set $C = \iota_1(X) \cup \iota_2((-\infty, 0))$ and $D = \iota_2([0, \infty))$. Then $C$ and $D$ are disjoint subsets of $Y$ with $Y = C \cup D$, and each has at least two points (for instance $\iota_2(-2), \iota_2(-1) \in C$ and $\iota_2(0), \iota_2(1) \in D$).

We show that $C$ and $D$ are connected. For any $r, s \in [0, \infty)$, the point $\iota_2(\min(r, s)) \in D$ lies in the closure in $D$ of both $\{\iota_2(r)\}$ and $\{\iota_2(s)\}$, so $D$ is not the union of two disjoint nonempty sets open in $D$. Likewise, in $C$, any point $\iota_2(r)$ with $r < 0$ lies in the closure in $C$ of every singleton in $\iota_1(X)$, and for any $r, s < 0$ the point $\iota_2(\min(r, s)) \in C$ lies in the closure in $C$ of both $\{\iota_2(r)\}$ and $\{\iota_2(s)\}$. Hence any two points of $C$ have meeting closures in $C$, so $C$ is not the union of two disjoint nonempty sets open in $C$. Thus $Y = C \cup D$ is a partition of $Y$ into two disjoint nondegenerate connected subsets, so $Y$ is not biconnected. $\blacksquare$
