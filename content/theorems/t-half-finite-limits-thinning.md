---
name: 'Isolating a limit by thinning in a $T_{1/2}$ space'
kind: general
concerns:
  properties: [t-half, unique-sequential-limits]
status: lean
lean: TopologyByExample.WeakLimits.isolates_half_of_finite
---
## Statement

Suppose in a [$T_{1/2}$](../properties/t-half.md) space every infinite
set converges to at most finitely many points. If $S$ is infinite
and converges to $x$, with $S$ disjoint from the saturation of $\{x\}$,
then some infinite $T\subseteq S$ has a neighbourhood of $x$ in which
the only limit of any infinite subset of $T$ is $x$.

## Proof

[Thin $S$](stable-limits-by-thinning.md) to an infinite set $T$ whose
limit set is unchanged by taking further infinite subsets. All its
limits are nonisolated, so they are closed points. Removing the finitely
many limits other than $x$ gives the desired open neighbourhood.
$\blacksquare$
