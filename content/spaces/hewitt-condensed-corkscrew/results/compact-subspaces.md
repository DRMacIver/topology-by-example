---
name: Compact subspaces are scattered
status: lean
lean: TopologyByExample.HewittCondensedCorkscrew.scatteredSpace_of_isCompact
order: 60
---
## Statement

Every compact subspace of $X$ is [scattered](../../../properties/scattered.md).

## Proof

We show that every compact set $K \subseteq X$ is contained in a finite union of images $q_i(T_i)$, and that every finite union of images $q_i(T_i)$ is scattered.

*Singletons and thin sets are closed.* For any $S \subseteq X$ that meets the ordinary points of each copy $T_i$ in at most one point, the preimage $q_i^{-1}(S)$ contains at most three points (at most one ordinary point and the two ends $a^-, a^+$). Because singletons are closed in $T_i$, every such preimage is closed in $T_i$, so $S$ is closed in $X$. In particular, $X$ is $T_1$. Moreover, every subset of $S$ satisfies the same condition and is therefore also closed in $X$, so $S$ is a closed discrete subspace.

*$K$ meets only finitely many copies.* Choose one point of $K$ from the ordinary part of each copy $T_i$ that $K$ meets. The resulting subset $S \subseteq K$ is closed and discrete in $X$, hence closed and discrete in the compact subspace $K$, and must therefore be finite. Thus $K \subseteq \bigcup_{i \in F} q_i(T_i)$ for a finite set $F$ of indices.

*Each image $q_i(T_i)$ is closed and scattered.* Each map $q_i$ is closed, as shown in the proof of [closed plank quadrants](closed-plank.md), so $q_i(T_i)$ is closed in $X$. Let $D \subseteq q_i(T_i)$ be nonempty, and let $E_i = \{q_i(a^-), q_i(a^+)\}$ be the set of the two attached points of $T_i$.

- If $D \subseteq E_i$, then $D$ is finite and $T_1$, hence discrete, so every point of $D$ is isolated in $D$.
- Otherwise $D' = D \setminus E_i$ is nonempty, so $q_i^{-1}(D')$ is a nonempty subset of $T_i$. Since $T_i$ is [scattered](../../tychonoff-corkscrew/scattered.md), $q_i^{-1}(D')$ has an isolated point $t$: there is an open neighbourhood $W$ of $t$ in $T_i$ such that $W \cap q_i^{-1}(D') = \{t\}$. Because $q_i(t) \in D'$ is not in $E_i$, its fibre $q_i^{-1}(\{q_i(t)\})$ in $T_i$ is $\{t\} \subseteq W$. Since $q_i$ is a closed map, $O = X \setminus q_i(T_i \setminus W)$ is an open neighbourhood of $q_i(t)$ in $X$, and $q_i^{-1}(O) \subseteq W$. Because $E_i$ is finite and $X$ is $T_1$, the set $O \setminus E_i$ is an open neighbourhood of $q_i(t)$ in $X$. Any point $y \in (O \setminus E_i) \cap D$ lies in $D'$ and satisfies $y = q_i(w)$ for some $w \in T_i$; since $y \in O$, we have $w \in W \cap q_i^{-1}(D') = \{t\}$, so $y = q_i(t)$. Thus $q_i(t)$ is isolated in $D$.

*Finite unions of closed scattered subspaces are scattered.* We argue by induction on the size of $F$ that every nonempty subset $D \subseteq \bigcup_{i \in F} q_i(T_i)$ has an isolated point. The empty case is vacuous. For $F = \{i\} \cup F'$, if $D \subseteq q_i(T_i)$ then $D$ has an isolated point by the previous step; otherwise $D \setminus q_i(T_i)$ is nonempty, open in $D$ (since $q_i(T_i)$ is closed), and contained in $\bigcup_{j \in F'} q_j(T_j)$, so it has an isolated point by the induction hypothesis, which is also isolated in $D$.

Since $K \subseteq \bigcup_{i \in F} q_i(T_i)$ and scatteredness is hereditary, $K$ is scattered. $\blacksquare$
