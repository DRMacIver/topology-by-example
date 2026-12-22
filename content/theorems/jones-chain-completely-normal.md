---
name: Jones chains of completely normal spaces are completely normal
kind: general
status: lean
lean: TopologyByExample.DoubleJones.Data.completelyNormalSpace
---
## Statement

Let $Y$ be a [completely normal](../properties/completely-normal.md) space and let $H,K\subseteq Y$ be disjoint closed sets. Then the [Jones chain](../glossary/jones-chain.md) $J(Y,H,K)$ is completely normal.

## Proof

Two sets are *separated* if neither meets the closure of the other. We show that separated sets have disjoint open neighbourhoods.

*The chain without identifications.* Let $R=J(Y,\emptyset,\emptyset)$. Its levels are pairwise disjoint open sets. Let $S,T\subseteq R$ be separated. In each level $n$ choose disjoint open sets $U_n\supseteq S\cap[n,Y]$ and $V_n\supseteq T\cap[n,Y]$. If $+\infty\in S$, then $+\infty\notin\overline T$, so $T$ misses all sufficiently high levels. For these levels we take $U_n=[n,Y]$ and $V_n=\emptyset$. We proceed in the same way if $+\infty\in T$, with the roles of $S$ and $T$ exchanged, and at $-\infty$. Then $S\cup\bigcup_nU_n$ and $T\cup\bigcup_nV_n$ are disjoint open sets.

*The identification is a closed map.* Let $q\colon R\to J(Y,H,K)$ be the map with $q([n,y])=[n,y]$ that fixes the ends. It is continuous and surjective. Let $C\subseteq R$ be closed and let $C_n=\{y:[n,y]\in C\}$. The set $\{y:[n,y]\in q(C)\}$ is the union of $C_n$, $C_{n-1}\cap G_{n-1}$ and $C_{n+1}\cap G_n$, where $G_n\in\{H,K\}$ is the set along which the levels $n$ and $n+1$ are glued. So it is closed. If $+\infty\notin C$, then $C$ misses all sufficiently high levels, and so does $q(C)$. The same holds at $-\infty$. So $q(C)$ is closed.

*Conclusion.* Let $S$ and $T$ be separated in $J(Y,H,K)$. By continuity $q^{-1}(S)$ and $q^{-1}(T)$ are separated in $R$, so they have disjoint open neighbourhoods $U$ and $V$. Let $U'$ and $V'$ be the complements of $q(R\setminus U)$ and $q(R\setminus V)$. These sets are open, and $S\subseteq U'$ and $T\subseteq V'$. A point $p\in U'\cap V'$ would satisfy $q^{-1}(p)\subseteq U\cap V=\emptyset$, which is impossible since $q$ is surjective. $\blacksquare$
