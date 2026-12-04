---
value: false
status: lean
lean: TopologyByExample.ReverseNatExtensionBernstein.not_biconnectedSpace
---
## Proof

Set $C = \iota_1(X) \cup \{\iota_2(0), \iota_2(1)\}$ and $D = \iota_2(\{n \in \mathbb{N} : n \ge 2\})$. Then $C$ and $D$ are disjoint subsets of $Y$ with $Y = C \cup D$, and each has at least two points (for instance $\iota_2(0), \iota_2(1) \in C$ and $\iota_2(2), \iota_2(3) \in D$).

We show that $C$ and $D$ are connected. For any $m, n \ge 2$, the point $\iota_2(\max(m, n)) \in D$ lies in the closure in $D$ of both $\{\iota_2(m)\}$ and $\{\iota_2(n)\}$, so $D$ is not the union of two disjoint nonempty sets open in $D$. Likewise, in $C$, the point $\iota_2(1) \in C$ lies in the closure in $C$ of every singleton in $C$: any open neighbourhood of $\iota_2(1)$ in $Y$ contains $U_1 = C$. Hence any two points of $C$ have meeting closures in $C$, so $C$ is not the union of two disjoint nonempty sets open in $C$. Thus $Y = C \cup D$ is a partition of $Y$ into two disjoint nondegenerate connected subsets, so $Y$ is not biconnected. $\blacksquare$
