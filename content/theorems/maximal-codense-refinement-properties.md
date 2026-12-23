---
name: Properties of refinements by maximal codense ideals
kind: general
status: lean
lean: TopologyByExample.LocalRefinement.IsLocal.properties
---
## Statement

Let $\mathcal M$ be a [maximal codense ideal](../glossary/maximal-codense-ideal.md) on a nonempty space $X$, and let $Y$ be the [refinement](../glossary/maximal-codense-ideal.md) of $X$ by ideals $\mathcal J_x\subseteq\mathcal M$ with an exceptional set $T$.

1. If $X$ is [connected](../properties/connected.md), then so is $Y$.
2. The space $Y$ is [pseudocompact](../properties/pseudocompact.md) if and only if $X$ is.
3. If $X$ satisfies the [countable chain condition](../properties/countable-chain-condition.md), then so does $Y$.
4. If $X\setminus D\in\mathcal M$ for some countable set $D$, then $Y$ is [separable](../properties/separable.md).
5. If some member of $\mathcal M$ is dense in $X$, then $Y$ is not [semiregular](../properties/semiregular.md).
6. If $X$ is the union of countably many members of $\mathcal M$, then $Y$ is meagre in itself.

## Proof

We use the [basic properties](../glossary/maximal-codense-ideal.md) of refinements, and the following two facts.

(a) *Let $U\setminus E$ and $U'\setminus E'$ be sets with $U,U'$ open in $X$ and $E,E'\in\mathcal M$. If $U\cap U'$ is not empty, then the two sets have a common point.* The set $E\cup E'$ is in $\mathcal M$, so it does not contain $U\cap U'$.

(b) *If $U$ is open in $X$ and $E\in\mathcal M$, then the closure of $U\setminus E$ in $Y$ contains $U$.* A neighbourhood of $y\in U$ in $Y$ contains a set $U'\setminus E'$ with $y\in U'$. So it meets $U\setminus E$, by (a).

*Part 1.* Suppose that $Y$ is the union of disjoint nonempty open sets $A_1$ and $A_2$. For each $a\in A_i$ there are an open set $U_a\ni a$ of $X$ and $E_a\in\mathcal M$ with $U_a\setminus E_a\subseteq A_i$. If $a\in A_1$ and $b\in U_a\cap A_2$, then $U_a\cap U_b$ is not empty, and by (a) the sets $A_1$ and $A_2$ have a common point, which is impossible. So $U_a\subseteq A_1$ for all $a\in A_1$, and $A_1$ is open in $X$. In the same way $A_2$ is open in $X$, so $X$ is not connected.

*Part 2.* We show that every continuous function $f\colon Y\to\mathbb R$ is continuous on $X$. Let $x\in X$ and let $N$ be a closed neighbourhood of $f(x)$. The set $f^{-1}(N)$ is closed in $Y$ and contains a set $U\setminus E$ with $x\in U$, where $U$ is open in $X$ and $E\in\mathcal M$. By (b) it contains $U$. Conversely, a continuous function on $X$ is continuous on $Y$, because the topology of $Y$ is finer. So $X$ and $Y$ have the same continuous real functions.

*Part 3.* Let $(W_s)_{s\in S}$ be a family of pairwise disjoint nonempty open subsets of $Y$. For each $s$ choose a nonempty open subset $U_s$ of $X$ and $E_s\in\mathcal M$ with $U_s\setminus E_s\subseteq W_s$. By (a) the sets $U_s$ are pairwise disjoint. So $S$ is countable.

*Part 4.* A nonempty open subset of $Y$ contains a set $U\setminus E$ with $U$ nonempty and open in $X$ and $E\in\mathcal M$. Since $E\cup(X\setminus D)\in\mathcal M$, the set $U\setminus E$ contains a point of $D$. So $D$ is dense in $Y$.

*Part 5.* Let $E\in\mathcal M$ be dense in $X$. The set $E\cup T$ is in $\mathcal M$, so there is a point $x\in X\setminus(E\cup T)$. The set $X\setminus(E\cup T)$ is open in $Y$. Suppose that it contains a regular open set $W$ of $Y$ with $x\in W$. Then $W$ contains a set $U\setminus F$ with $x\in U$, where $U$ is open in $X$ and $F\in\mathcal M$. By (b) the set $U$ is contained in the closure of $W$ in $Y$. As $U$ is open in $Y$, it is contained in the interior of this closure, which is $W$. But $U$ meets the dense set $E$, a contradiction.

*Part 6.* Let $X=\bigcup_nE_n$ with $E_n\in\mathcal M$. The set $E_n\cup T$ is closed in $Y$. A nonempty open subset of $Y$ contains a set $U\setminus F$ with $U$ nonempty and open in $X$ and $F\in\mathcal M$, and $U$ is not contained in $F\cup E_n\cup T$. So $E_n\cup T$ is nowhere dense in $Y$. The space $Y$ is the union of these sets. $\blacksquare$
