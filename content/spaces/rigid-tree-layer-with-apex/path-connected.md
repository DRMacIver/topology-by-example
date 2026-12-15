---
value: false
status: lean
lean: TopologyByExample.RigidTreeExtensions.SplitTree.not_pathConnected
---
## Proof

The sets $\{a\}$ and $\{r\}$ are closed: the complement of $\{a\}$ is $T$, which is open, and the complement of $\{r\}$ is open because it meets $T$ in an open set and contains every point of $T$ other than $r$. Suppose $g \colon [0, 1] \to T \cup \{a\}$ is a path from $r$ to $a$, and let $F = g^{-1}(r)$, a closed set containing $0$. We show that $F$ is open. If $t \in F$, then $g^{-1}(T)$ is an open set containing $t$, so it contains an interval $J$ around $t$, open in $[0, 1]$. The image $g(J)$ is a connected subset of the totally disconnected space $T$ containing $r$, so $g(J) = \{r\}$ and $J \subseteq F$. Thus $F$ is clopen and nonempty, so $F = [0, 1]$, contradicting $g(1) = a$. $\blacksquare$
