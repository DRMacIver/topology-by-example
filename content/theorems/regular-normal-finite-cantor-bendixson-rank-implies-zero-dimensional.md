---
name: Regular normal spaces of finite Cantor-Bendixson rank are zero dimensional
kind: implication
hypotheses: [regular, normal, finite-cantor-bendixson-rank]
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.zeroDimensionalSpace_of_regularSpace_of_normalSpace_of_finiteCBRank
---
## Statement

Every [regular](../properties/regular.md) [normal](../properties/normal.md) space
of [finite Cantor-Bendixson rank](../properties/finite-cantor-bendixson-rank.md) is
[zero dimensional](../properties/zero-dimensional.md).

## Proof

We argue by induction on $n$ such that $X^{(n)} = \varnothing$. For $n = 0$ the
space is empty and trivially zero dimensional.

Assume the claim holds for $n$, and let $X$ be regular and normal with
$X^{(n+1)} = \varnothing$. Let $x \in X$ and let $U$ be an open neighbourhood of
$x$. If $x \notin X^{(1)}$, then $\{x\}$ is open in $X$; by regularity there is an
open neighbourhood $V$ of $x$ with $\overline{V} \subseteq \{x\}$, forcing
$\overline{\{x\}} = \{x\}$, so $\{x\}$ is a clopen neighbourhood of $x$ contained
in $U$.

Suppose instead that $x \in X^{(1)}$. The Cantor-Bendixson derivative $D = X^{(1)}$ is closed in
$X$, hence is itself regular and normal, and satisfies $D^{(n)} = X^{(n+1)} = \varnothing$.
By the induction hypothesis, $D$ is zero dimensional. Choose an open neighbourhood
$V$ of $x$ in $X$ with $\overline{V} \subseteq U$ by regularity, and choose a
clopen subset $K$ of $D$ such that $x \in K \subseteq D \cap V$. Then $K$ and
$D \setminus K$ are closed subsets of $X$, and $K$ is disjoint from the closed set
$F = (D \setminus K) \cup (X \setminus V)$. By normality, there exists an open
set $W$ of $X$ with $K \subseteq W$ and $\overline{W} \cap F = \varnothing$. Since
$\overline{W} \subseteq V \subseteq U$ and $\overline{W} \cap D = K \subseteq W$,
every point of $\overline{W} \setminus W$ lies outside $D = X^{(1)}$ and is
therefore isolated in $X$. Thus $\overline{W} = W \cup (\overline{W} \setminus W)$
is open as well as closed, and satisfies $x \in \overline{W} \subseteq U$.
$\blacksquare$
