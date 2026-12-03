---
value: false
status: lean
lean: TopologyByExample.HartModifiedCocountable.not_biconnectedSpace
---
## Proof

Partition $X$ into two uncountable subsets $A$ and $B$ (for instance, $A = (-\infty, 0) \subseteq Y$ and $B = X \setminus A$). Any two nonempty subsets $U, V$ open in $A$ can be written as $U = U' \cap A$ and $V = V' \cap A$ with $U', V'$ nonempty open sets in $X$. Because $X \setminus U'$ and $X \setminus V'$ are countable, $A \setminus U$ and $A \setminus V$ are countable; since $A$ is uncountable, $U \cap V \ne \emptyset$. Thus $A$ is hyperconnected and hence connected, and the same argument shows that $B$ is connected. Since neither $A$ nor $B$ has at most one point, $X$ is not biconnected. $\blacksquare$
