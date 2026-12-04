---
value: false
status: lean
lean: TopologyByExample.OpenNatCantorIndiscrete.not_biconnectedSpace
---
## Proof

Set $A = \iota_1(B) \cup \{\iota_2(0), \iota_2(1)\}$ and $D = \iota_2(\{n \in \mathbb{N} : n \ge 2\})$. Then $A$ and $D$ are disjoint subsets of $Y$ with $Y = A \cup D$, and each has at least two points (for instance $\iota_2(0), \iota_2(1) \in A$ and $\iota_2(2), \iota_2(3) \in D$).

We show that $A$ and $D$ are connected. For any $m, n \ge 2$, the point $\iota_2(\max(m, n)) \in D$ lies in the closure in $D$ of both $\{\iota_2(m)\}$ and $\{\iota_2(n)\}$, so $D$ is not the union of two disjoint nonempty sets open in $D$. Likewise, in $A$, the point $\iota_2(1) \in A$ lies in the closure in $A$ of every singleton in $A$: any open neighbourhood of $\iota_2(1)$ in $Y$ contains $U_1 = A$. Hence $A$ is not the union of two disjoint nonempty sets open in $A$. Thus $Y = A \cup D$ is a partition of $Y$ into two disjoint nondegenerate connected subsets, so $Y$ is not biconnected. $\blacksquare$
