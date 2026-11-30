---
value: false
status: lean
lean: TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
---
## Proof

Let $S = \{(t, t) : t > 0\}$ and $T = \{(x, 0) : x > 0\}$. The diagonal is closed, since its
complement is the union of the punctured vertical lines, and the bottom edge $[0, 1] \times \{0\}$
is closed, since its complement is a strip. So $\overline{S}$ lies in the diagonal, which misses
$T$, and $\overline{T}$ lies in the bottom edge, which misses $S$: the sets are separated.

Suppose $A \supseteq S$ and $B \supseteq T$ are disjoint neighbourhoods. For $x > 0$, the point
$(x, 0)$ is off the diagonal and $B$ is a neighbourhood of it; since
[the vertical line through $x$ is an arc](results/arcs.md), there is $n_x$ with $(x, t) \in B$
for all $t < 1/(n_x + 1)$. The uncountable set $(0, 1]$ is the union over $n$ of the sets
$\{x : n_x = n\}$, so one of them, for $n = m$ say, is infinite. Let $t = 1/(2(m + 1))$. Since
[horizontal lines converge to the diagonal](results/horizontal-convergence.md), the neighbourhood
$A$ of $(t, t)$ contains $(x, t)$ for all but finitely many $x$, so for some $x$ with $n_x = m$. Then
$t < 1/(m + 1)$ gives $(x, t) \in B$, contradicting $A \cap B = \varnothing$. $\blacksquare$
