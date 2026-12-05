---
value: true
status: lean
lean: instance
---
## Proof

We first show that $Y'$ is normal, then that every closed subset of $Y'$ is a $G_\delta$ set.

*Normality of $Y'$.* Let $F_1, F_2 \subseteq Y'$ be disjoint closed sets. Set $E_1 = (q')^{-1}(F_1)$ and $E_2 = (q')^{-1}(F_2)$, which are disjoint closed subsets of $X$. Let $D \subseteq A \cup B$ be the union of whichever of $A$ and $B$ miss both $E_1$ and $E_2$. Then $D$ is closed in $X$ and disjoint from $E_1$. By normality of $X$, there exist disjoint open sets $U \supseteq E_1$ and $V \supseteq E_2 \cup D$. Set $V' = V \setminus D$. Both $U$ and $V'$ are open in $X$, disjoint, contain $E_1$ and $E_2$ respectively, and each either contains or is disjoint from $A$ and from $B$. Hence $U$ and $V'$ are $q'$-saturated, and $q'(U)$ and $q'(V')$ are disjoint open neighbourhoods of $F_1$ and $F_2$ in $Y'$.

*Every closed subset of $Y'$ is a $G_\delta$ set.* Let $F \subseteq Y'$ be closed. Since $X$ is perfectly normal, the closed set $(q')^{-1}(F)$ equals $\bigcap_{n \in \mathbb{N}} U_n$ for open sets $U_n \subseteq X$. Let $D \subseteq A \cup B$ be the union of whichever of $A$ and $B$ are disjoint from $(q')^{-1}(F)$. Then $D$ is closed in $X$ and disjoint from $(q')^{-1}(F)$, so by normality of $X$ there exist disjoint open sets $G \supseteq (q')^{-1}(F)$ and $H \supseteq D$. For every $n \in \mathbb{N}$, the open set $U_n \cap G$ contains whichever of $A, B$ lie in $(q')^{-1}(F)$ and is disjoint from whichever of $A, B$ do not; thus $U_n \cap G$ is $q'$-saturated, $q'(U_n \cap G)$ is open in $Y'$, and $F = \bigcap_{n \in \mathbb{N}} q'(U_n \cap G)$. $\blacksquare$
