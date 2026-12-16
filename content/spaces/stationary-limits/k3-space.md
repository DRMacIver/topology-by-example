---
value: true
status: lean
lean: TopologyByExample.StationaryLimits.three
---
Fix a ladder at $\alpha$ and either prescribed limit $x$. Remove
$\alpha$ and $\ell(\alpha)$ from its terms, and adjoin $x$.
The resulting subspace $K$ is compact because the remaining
sequence converges to $x$.

Each remaining term is isolated in $K$. Indeed the other terms
together with both prescribed limits form a closed subset of
the space. A ladder at any different ordinal eventually avoids
that subset, since ladders with distinct suprema meet only
finitely. Thus $K$ is Hausdorff, using [$T_1$](t1.md) to
separate an isolated point from any other point.

Suppose a set has open trace on every compact Hausdorff subspace.
If it contains $x$, its trace on $K$ contains a tail of the
ladder. This works for both prescribed limits of every ladder,
so the set is open. $\blacksquare$
