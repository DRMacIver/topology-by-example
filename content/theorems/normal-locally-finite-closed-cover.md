---
name: Normality from a locally finite closed cover
kind: general
status: lean
lean: TopologyByExample.normalSpace_of_locallyFinite_closed_cover
---
## Statement

If a space $X$ has a locally finite closed cover whose members are [normal](../properties/normal.md) as subspaces, then $X$ is normal.

## Proof

Let $\{F_i : i \in J\}$ be a locally finite closed cover of $X$ by normal subspaces, let $S = \bigsqcup_{i \in J} F_i$ be their disjoint sum, and let $f : S \to X$ be the natural map acting as the inclusion on each summand. Then $f$ is continuous and surjective. Moreover, $S$ is normal: any two disjoint closed subsets of $S$ intersect each summand $F_i$ in disjoint closed subsets of $F_i$, which can be separated by disjoint open subsets of $F_i$; taking the union of these separating sets over all $i \in J$ separates the original sets in $S$.

We show that $f$ is a closed map. If $C \subseteq S$ is closed, then for each $i \in J$ its intersection $C_i$ with the $i$-th summand is closed in $F_i$, and since $F_i$ is closed in $X$, the image $f(C_i) \subseteq F_i$ is closed in $X$. Because $\{F_i : i \in J\}$ is locally finite, so is the family $\{f(C_i) : i \in J\}$, and hence its union $f(C) = \bigcup_{i \in J} f(C_i)$ is closed in $X$.

Now let $A$ and $B$ be disjoint closed subsets of $X$. Their preimages $f^{-1}(A)$ and $f^{-1}(B)$ are disjoint closed subsets of the normal space $S$, so there exist disjoint open sets $U, V \subseteq S$ with $f^{-1}(A) \subseteq U$ and $f^{-1}(B) \subseteq V$. Set $U' = X \setminus f(S \setminus U)$ and $V' = X \setminus f(S \setminus V)$. Because $f$ is closed, $U'$ and $V'$ are open in $X$. Every $x \in A$ satisfies $f^{-1}(\{x\}) \subseteq U$, so $x \notin f(S \setminus U)$ and hence $A \subseteq U'$; similarly $B \subseteq V'$. Finally, for any $x \in X$, surjectivity of $f$ yields $s \in S$ with $f(s) = x$; since $U \cap V = \emptyset$, either $s \in S \setminus U$ or $s \in S \setminus V$, so $x \in f(S \setminus U) \cup f(S \setminus V)$, showing $U' \cap V' = \emptyset$. Thus $X$ is normal. $\blacksquare$
