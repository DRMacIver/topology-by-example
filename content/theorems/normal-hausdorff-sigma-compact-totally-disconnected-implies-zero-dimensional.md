---
name: Normal Hausdorff sigma-compact totally disconnected spaces are zero-dimensional
kind: implication
hypotheses: [normal, t2, sigma-compact, totally-disconnected]
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace
---
## Statement

Every [normal](../properties/normal.md), [Hausdorff](../properties/t2.md), [σ-compact](../properties/sigma-compact.md), [totally disconnected](../properties/totally-disconnected.md) space is [zero-dimensional](../properties/zero-dimensional.md).

## Proof

Write $X = \bigcup_{n \in \mathbb{N}} K_n$ with each $K_n$ compact (taking $K_n = \emptyset$ for all $n$ if $X$ is empty). Each $K_n$ is compact Hausdorff (hence weakly locally compact) and totally disconnected, so it is [zero-dimensional](t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional.md). In a compact zero-dimensional space, any two disjoint closed sets $E, F \subseteq K_n$ can be separated by a clopen subset of $K_n$: cover $E$ by clopen neighbourhoods in $K_n$ disjoint from $F$, extract a finite subcover, and take its union.

*Extending disjoint closed sets.* Let $A, B \subseteq X$ be disjoint closed sets and fix $n \in \mathbb{N}$. Choose a subset $C$ clopen in $K_n$ with $A \cap K_n \subseteq C$ and $B \cap K_n \subseteq K_n \setminus C$. Because $K_n$ is compact in the Hausdorff space $X$, it is closed in $X$, so $C$ and $K_n \setminus C$ are closed in $X$. Thus $A \cup C$ and $B \cup (K_n \setminus C)$ are disjoint closed subsets of $X$. By normality, choose disjoint open sets $G$ and $H$ containing $A \cup C$ and $B \cup (K_n \setminus C)$ respectively, and apply normality again to obtain open sets $G_0$ and $H_0$ such that
$$A \cup C \subseteq G_0 \subseteq \overline{G_0} \subseteq G, \qquad B \cup (K_n \setminus C) \subseteq H_0 \subseteq \overline{H_0} \subseteq H.$$
Putting $A' = \overline{G_0}$ and $B' = \overline{H_0}$ yields disjoint closed sets in $X$ with $A \subseteq \operatorname{int}(A')$, $B \subseteq \operatorname{int}(B')$, and $K_n = C \cup (K_n \setminus C) \subseteq \operatorname{int}(A') \cup \operatorname{int}(B')$.

*Clopen separation.* Given any disjoint closed sets $A_0, B_0 \subseteq X$, define disjoint closed sets $(A_n, B_n)$ recursively by applying the extension step to $(A_n, B_n)$ with $K_n$ to obtain $(A_{n+1}, B_{n+1})$. Then $A_n \subseteq \operatorname{int}(A_{n+1}) \subseteq A_{n+1}$ and $B_n \subseteq \operatorname{int}(B_{n+1}) \subseteq B_{n+1}$ for every $n$. Set
$$U = \bigcup_{n \in \mathbb{N}} \operatorname{int}(A_n), \qquad V = \bigcup_{n \in \mathbb{N}} \operatorname{int}(B_n).$$
Both $U$ and $V$ are open, and they are disjoint: if $x \in \operatorname{int}(A_i) \cap \operatorname{int}(B_j)$, then $x \in A_k \cap B_k$ for $k = \max(i, j)$, a contradiction. Since $K_n \subseteq \operatorname{int}(A_{n+1}) \cup \operatorname{int}(B_{n+1})$ for all $n$, we have $U \cup V = X$, so $U$ is clopen with $A_0 \subseteq \operatorname{int}(A_1) \subseteq U$ and $B_0 \subseteq \operatorname{int}(B_1) \subseteq V = X \setminus U$.

Finally, for any point $x \in X$ and open neighbourhood $W$ of $x$, the sets $\{x\}$ and $X \setminus W$ are disjoint and closed (as $X$ is Hausdorff). Separating them by a clopen set $U$ gives $x \in U \subseteq W$, so $X$ is zero-dimensional. $\blacksquare$
