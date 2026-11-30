---
name: Discrete spaces are completely metrizable
kind: implication
hypotheses: [discrete]
conclusion: completely-metrizable
status: lean
lean: TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology
cross_ids:
  pi-base: [T000085]
---
## Statement

Every [discrete](../properties/discrete.md) space is
[completely metrizable](../properties/completely-metrizable.md).

## Proof

Let $X$ be discrete, and let $d(x, y) = 1$ for $x \ne y$ and $d(x, x) = 0$. This
is a metric: it is symmetric, vanishes exactly on the diagonal, and
$d(x, z) \le d(x, y) + d(y, z)$, since if $x \ne z$ then $y$ differs from $x$ or
from $z$, so the right-hand side is at least $1$. The ball $B(x, 1/2)$ is
$\{x\}$, so every singleton is open for $d$, and $d$ induces the discrete
topology. A Cauchy sequence $(x_n)$ for $d$ has $d(x_m, x_n) < 1$, that is
$x_m = x_n$, for all $m, n \ge N$ for some $N$; so it is eventually constant and
converges. Hence $d$ is complete. $\blacksquare$
