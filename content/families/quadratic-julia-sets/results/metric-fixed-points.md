---
name: 'A metric fixed point test when the filled set has empty interior'
status: lean
lean: TopologyByExample.PlanarLipschitz.julia_small_error_iff
order: 62
when: [empty-interior]
---
## Statement

Suppose $K_c$ has empty interior. Fix a nondecreasing
$E:(0,1]\to(0,\infty)$ with $\int_0^1t/E(t)\,dt=\infty$.
Then $c\in M$ if and only if every self-map $g$ of $J_c$ satisfying
$|g(x)-g(y)|\le d+E(d)$ for all sufficiently small positive
$d=|x-y|$ has a fixed point.

## Proof

Since $K_c$ is [compact](../../filled-quadratic-julia-sets/values/compact.md)
and has empty interior, $J_c=\partial K_c=K_c$. Apply
[the test on the filled set](../../filled-quadratic-julia-sets/results/metric-fixed-points.md).
$\blacksquare$
