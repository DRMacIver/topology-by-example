---
name: 'A fixed point test for the connectedness locus'
status: lean
lean: TopologyByExample.PlanarLipschitz.filled_small_error_iff
order: 35
---
## Statement

Fix a nondecreasing $E:(0,1]\to(0,\infty)$ with
$\int_0^1 t/E(t)\,dt=\infty$. The following are equivalent.

1. $c\in M$.
2. Every self-map $g$ of $K_c$ satisfying
   $|g(x)-g(y)|\le d+E(d)$ whenever $0<d=|x-y|<\varepsilon$,
   for some $0<\varepsilon\le1$, has a fixed point.

## Proof

The [filled set](../values/compact.md) is compact and its
[complement is connected](../../quadratic-julia-sets/results/connectedness.md).
It is [connected exactly on $M$](connectedness.md).
Now use the
[metric fixed point criterion for connectedness](../../../theorems/planar-connected-by-metric-fixed-points.md).
Outside $M$ even the [half-turn](isometry-fixed-points.md) has no
fixed point. $\blacksquare$

For example, one can take $E(d)=C d^2(1+\log(1/d))$ for any $C>0$.
Here $E(d)=d\,\omega(d)$ for the
[logarithmic modulus](../../../theorems/planar-logarithmic-modulus.md)
$\omega(d)=C d(1+\log(1/d))$. This is positive and nondecreasing, and
$\int_0^1 t/E(t)\,dt=\int_0^1 dt/\omega(t)=\infty$.
