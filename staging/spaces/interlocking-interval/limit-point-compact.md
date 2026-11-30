---
value: true
status: lean
lean: TopologyByExample.InterlockingInterval.limitPointCompact
---
We show that every nonempty set $A \subseteq X$ has an accumulation point. Let
$a \in A$. It suffices to find a point $x \ne a$ such that every open set containing
$x$ contains $a$: then every neighbourhood of $x$ contains the point $a$ of $A$ other
than $x$.

*Case $a < 1$.* Let $x = \tfrac32$. The only generating set containing $x$ is
$S_1$, so [the smallest neighbourhood of $x$ is $S_1$](results/smallest-neighbourhoods.md),
and $S_1 \supseteq (0, 1)$ contains $a$.

*Case $a > 1$.* Then $a \in (n, n + 1)$ for some integer $n \ge 1$. Let $x$ be
$n + \tfrac12$ if $a \ne n + \tfrac12$, and $n + \tfrac14$ otherwise. Then $x \ne a$,
and $x$ and $a$ both lie in $(n, n + 1)$, so they are
[topologically indistinguishable](results/indistinguishable-points.md), and every
open set containing $x$ contains $a$. $\blacksquare$
