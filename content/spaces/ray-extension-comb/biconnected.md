---
value: false
status: lean
lean: TopologyByExample.RayExtensionComb.not_biconnectedSpace
---
## Proof

Set $A = \iota_1(X) \cup \iota_2((-\infty, 0))$ and $B = \iota_2([0, \infty))$. Then $A$ and $B$ are disjoint subsets of $Y$ with $Y = A \cup B$, and each has at least two points (for instance $\iota_2(-2), \iota_2(-1) \in A$ and $\iota_2(0), \iota_2(1) \in B$).

We show that $A$ and $B$ are connected. For any $r, s \in [0, \infty)$, the point $\iota_2(\min(r, s)) \in B$ lies in the closure in $B$ of both $\{\iota_2(r)\}$ and $\{\iota_2(s)\}$, so $B$ is not the union of two disjoint nonempty sets open in $B$. Likewise, in $A$, any point $\iota_2(r)$ with $r < 0$ lies in the closure in $A$ of every singleton in $\iota_1(X)$, and for any $r, s < 0$ the point $\iota_2(\min(r, s)) \in A$ lies in the closure in $A$ of both $\{\iota_2(r)\}$ and $\{\iota_2(s)\}$. Hence any two points of $A$ have meeting closures in $A$, so $A$ is not the union of two disjoint nonempty sets open in $A$. Thus $Y = A \cup B$ is a partition of $Y$ into two disjoint nondegenerate connected subsets, so $Y$ is not biconnected. $\blacksquare$
