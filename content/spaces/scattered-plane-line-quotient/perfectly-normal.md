---
value: true
status: lean
lean: instance
---
## Proof

We first show that $Y$ is normal, then that every closed subset of $Y$ is a $G_\delta$ set.

*Normality of $Y$.* Let $F_1, F_2 \subseteq Y$ be disjoint closed sets. Their preimages $q^{-1}(F_1)$ and $q^{-1}(F_2)$ are disjoint closed subsets of the normal space $X$, so there exist disjoint open sets $U, V \subseteq X$ with $q^{-1}(F_1) \subseteq U$ and $q^{-1}(F_2) \subseteq V$. If $p_0 \in F_1$, then $A \subseteq U$ and $V \cap A = \emptyset$, so $U$ and $V$ are both $q$-saturated and $q(U), q(V)$ are disjoint open neighbourhoods of $F_1$ and $F_2$ in $Y$. Exchanging the roles of $F_1$ and $F_2$ handles the case $p_0 \in F_2$. If $p_0 \notin F_1 \cup F_2$, then $q^{-1}(F_1)$ and $q^{-1}(F_2)$ are disjoint from $A$, so $U \setminus A$ and $V \setminus A$ are disjoint $q$-saturated open sets in $X$ whose images $q(U \setminus A)$ and $q(V \setminus A)$ separate $F_1$ and $F_2$ in $Y$.

*Every closed subset of $Y$ is a $G_\delta$ set.* Let $F \subseteq Y$ be closed. Since $X$ is perfectly normal, the closed set $q^{-1}(F)$ equals $\bigcap_{n \in \mathbb{N}} U_n$ for open sets $U_n \subseteq X$. If $p_0 \in F$, then $A \subseteq q^{-1}(F) \subseteq U_n$ for every $n$, so each $U_n$ is $q$-saturated, each $q(U_n)$ is open in $Y$, and $F = \bigcap_{n \in \mathbb{N}} q(U_n)$. If $p_0 \notin F$, then $q^{-1}(F)$ and $A$ are disjoint closed subsets of the normal space $X$, so there exist disjoint open sets $G \supseteq q^{-1}(F)$ and $H \supseteq A$. Then each $U_n \cap G$ is open in $X$ and disjoint from $A$, hence $q$-saturated, so $q(U_n \cap G)$ is open in $Y$ and $F = \bigcap_{n \in \mathbb{N}} q(U_n \cap G)$. $\blacksquare$
