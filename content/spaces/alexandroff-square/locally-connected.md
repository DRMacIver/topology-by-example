---
value: false
status: lean
lean: TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
---
## Proof

The strip $[0, 1] \times [0, 1/4)$ is an open neighbourhood of $(0, 0)$. Suppose it contains a
connected open set $V \ni (0, 0)$. Since [horizontal lines converge to the diagonal](results/horizontal-convergence.md),
$V$ contains $(x, 0)$ for all but finitely many $x$, so for some $x \in (1/2, 1)$. Let $O_1$ be the
punctured vertical line through $x$ and $O_2$ the complement of that vertical line: disjoint open
sets. They cover $V$, since $V$ lies in the strip and so misses $(x, x)$. And $(x, 0) \in V \cap
O_1$, $(0, 0) \in V \cap O_2$. This contradicts the connectedness of $V$. $\blacksquare$
