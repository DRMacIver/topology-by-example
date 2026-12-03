---
value: false
status: lean
lean: TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
---
Let $S = \{(t, t) : t \in (0, 1]\}$ and $T = \{(x, 0) : x \in (0, 1]\}$. The diagonal is closed, since its complement is the union of the punctured vertical lines, and the bottom edge $[0, 1] \times \{0\}$ is closed, since its complement is the horizontal strip $[0, 1] \times (0, 1]$. Hence $\overline{S}$ lies in the diagonal, which misses $T$, and $\overline{T}$ lies in the bottom edge, which misses $S$; thus $S$ and $T$ are separated.

Suppose $A \supseteq S$ and $B \supseteq T$ are disjoint open sets. For each $x \in (0, 1]$, the point $(x, 0)$ lies off the diagonal and in $B$; since [the vertical line through $x$ is an arc](results/arcs.md), there is $n_x \in \mathbb{N}$ such that $(x, t) \in B$ for all $t \in [0, 1/(n_x + 1))$. The uncountable set $(0, 1]$ is the union over $n \in \mathbb{N}$ of the sets $\{x \in (0, 1] : n_x = n\}$, so for some $m \in \mathbb{N}$ this set is infinite.

Set $t = 1/(2(m + 1))$. Since [horizontal lines converge to the diagonal](results/horizontal-convergence.md), the open neighbourhood $A$ of $(t, t)$ contains $(x, t)$ for all but finitely many $x \in [0, 1]$, and therefore for some $x \in (0, 1]$ with $n_x = m$. Since $t < 1/(m + 1)$, this point $(x, t)$ also lies in $B$, contradicting $A \cap B = \emptyset$. $\blacksquare$
