---
name: 'A continuum of loops near every Julia point'
status: lean
lean: TopologyByExample.small_separated_loops_juliaSet
order: 28
when: [locally-connected, many-components]
---
## Statement

Suppose $J_c$ is locally connected and the interior of $K_c$ is
disconnected. For every $x\in J_c$ and neighbourhood $V$ of $x$ in
$J_c$ there are loops at $x$ in $V$ indexed by all binary sequences.
Given two different sequences, some homomorphism
$\pi_1(J_c,x)^{\mathrm{ab}}\to\mathbb Z$ takes different values on
their classes.

## Proof

Each plane neighbourhood of $x$ contains the
[closure of a bounded Fatou component](../../filled-quadratic-julia-sets/results/small-domains.md)
whose boundary is a Jordan curve. This curve lies in $J_c$, since
the component is relatively clopen in the interior of $K_c$.
Hence every relative neighbourhood of $x$ contains a circle.
The [compact](../values/compact.md) metric space $J_c$ has
[dimension at most one](../values/dim-at-most-one.md) and is
[locally path connected](../../../theorems/completely-metrizable-locally-connected-implies-locally-path-connected.md).
Now apply the [small loops theorem](../../../theorems/small-circles-many-loops.md). $\blacksquare$
