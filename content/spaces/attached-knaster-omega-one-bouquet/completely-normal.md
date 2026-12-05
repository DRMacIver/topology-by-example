---
value: true
status: lean
lean: TopologyByExample.AttachedKnasterOmegaOneBouquet.completelyNormalSpace
---
## Proof

Because $B$ is [Hausdorff](../knaster-omega-one-bouquet/t2.md) and [completely normal](../knaster-omega-one-bouquet/completely-normal.md), separated sets $A, C \subseteq X$ have separated traces on $B_0 \cong B$, which are separated by disjoint open sets $U, V \subseteq B$. If $a_1 \notin A \cup C$, then $r^{-1}(U)$ and $r^{-1}(V)$ separate $A$ and $C$. If $a_1 \in A$, then $a_0 \in \overline{\{a_1\}} \subseteq \overline{A}$ gives $a_0 \notin C$, so $r^{-1}(U) \cup \{a_1\}$ and $r^{-1}(V \setminus \{a\})$ are disjoint open sets separating $A$ and $C$. Exchanging the roles of $A$ and $C$ handles $a_1 \in C$. $\blacksquare$
