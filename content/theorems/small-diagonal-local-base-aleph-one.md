---
name: 'In a $T_1$ space with a small diagonal, a point with a local base of size at most $\aleph_1$ is a $G_\delta$ point'
kind: general
concerns: {properties: [small-diagonal, t1, gdelta-points]}
status: lean
lean: TopologyByExample.Independence.gdelta_of_card
---
## Statement

Let $x$ have a local base of at most $\aleph_1$ open sets in a
[$T_1$](../properties/t1.md) space with a
[small diagonal](../properties/small-diagonal.md).
Then $\{x\}$ is a [$G_\delta$ set](../properties/gdelta-points.md).

## Proof

Index an open local base by a subset of $\omega_1$. If $\{x\}$ is
not a $G_\delta$, choose for each $\alpha<\omega_1$ a point
$y_\alpha\ne x$ in every basic neighbourhood indexed below $\alpha$.
Then $y_\alpha$ converges to $x$ outside countable exceptions.
A [small diagonal forces the range to be countable](small-diagonal-cocountable-limits.md).
Each point in that range occurs only countably often, since its
complement is a neighbourhood of $x$. This cannot account for all
$\omega_1$ indices. $\blacksquare$
