---
value: false
status: lean
lean: TopologyByExample.ReverseNatExtensionCantor.not_biconnectedSpace
---
## Proof

Set $A = \iota_1(X) \cup \{\iota_2(0), \iota_2(1)\}$ and $B = \iota_2(\{n \in \mathbb{N} : n \ge 2\})$. Then $A$ and $B$ are disjoint subsets of $Y$ with $Y = A \cup B$, and each has at least two points (for instance $\iota_2(0), \iota_2(1) \in A$ and $\iota_2(2), \iota_2(3) \in B$).

We show that $A$ and $B$ are connected. For any $m, n \ge 2$, the point $\iota_2(\max(m, n)) \in B$ lies in the closure in $B$ of both $\{\iota_2(m)\}$ and $\{\iota_2(n)\}$, so $B$ is not the union of two disjoint nonempty sets open in $B$. Likewise, in $A$, the point $\iota_2(1) \in A$ lies in the closure in $A$ of every singleton in $A$: any open neighbourhood of $\iota_2(1)$ in $Y$ contains $U_1 = \iota_1(X) \cup \{\iota_2(0), \iota_2(1)\} = A$. Hence any two points of $A$ have meeting closures in $A$, so $A$ is not the union of two disjoint nonempty sets open in $A$. Thus $Y = A \cup B$ is a partition of $Y$ into two disjoint nondegenerate connected subsets, so $Y$ is not biconnected. $\blacksquare$
