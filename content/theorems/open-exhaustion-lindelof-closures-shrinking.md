---
name: Shrinking from an open exhaustion with Lindelöf closures
kind: general
concerns: {properties: [countable-extent, normal-hausdorff, countably-paracompact, shrinking]}
status: lean
lean: TopologyByExample.ChartShrinking.shrinking_of_exhaustion
---
## Statement

Suppose $X$ is [normal Hausdorff](../properties/normal-hausdorff.md)
and [countably paracompact](../properties/countably-paracompact.md)
with [countable extent](../properties/countable-extent.md).
Let $(G_\alpha)_{\alpha<\omega_1}$ be an increasing open cover such
that each $\overline{G_\alpha}$ is Lindelöf. Then $X$ is
[shrinking](../properties/shrinking.md).

## Proof

Use the closed Lindelöf subspaces
$$
K_\alpha=\overline{G_\alpha}\setminus\bigcup_{\beta<\alpha}G_\beta .
$$
They cover $X$ since each point has a first index at which it belongs
to $G_\alpha$. As in the
[countable tightness argument](countable-tightness-lindelof-cover-shrinking.md),
choose a subcover $\mathcal U$ of the given open cover and assign ranks
$r(U)<\omega_1$ so that there are countably many members below any
fixed rank.

This time use the closed set
$$
Z=X\setminus\bigcup_{U\in\mathcal U}(U\cap G_{r(U)}).
$$
If $x\in Z\cap G_\alpha$, every $U$ containing $x$ has rank below
$\alpha$. Thus [countably many members cover $Z$](countable-extent-point-countable-locus.md).
On the other hand, if $x\in K_\alpha\setminus Z$, some $U$ satisfies
$x\in U\cap G_{r(U)}$. The definition of $K_\alpha$ forces $r(U)\ge\alpha$.

These are exactly the two properties used in the
[preceding proof](countable-tightness-lindelof-cover-shrinking.md).
First shrink the countable cover over $Z$, then cover the remaining
closed part of each $K_\alpha$ by countably many open sets with closures
in members of rank at least $\alpha$. The
[regular σ-shrinking criterion](countably-paracompact-sigma-shrinking.md)
again applies. $\blacksquare$
