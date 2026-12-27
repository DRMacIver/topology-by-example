---
name: 'Quadratic Julia set with a Cremer cycle'
aliases: ['Cremer Julia set']
construction: base
family: quadratic-julia-sets
order: 6
hypothesis: [cremer]
hypothesis_phrase: '$f_c$ has a Cremer cycle'
witness: {c: 'TopologyByExample.nonempty_quadraticCremerSet.some'}
witness_proofs:
  cremer: 'TopologyByExample.nonempty_quadraticCremerSet.some_mem'
example: 'a parameter with a Cremer cycle'
example_name: 'a Julia set at a Cremer parameter'
lean:
  module: TopologyByExample.Spaces.Mandelbrot.CremerAccumulation
---
## Definition

Let $f_c(z)=z^2+c$. Write $K_c$ for the set of points with bounded forward
orbit and $J_c$ for its boundary. Suppose $z\in J_c$ satisfies $f_c^p(z)=z$
for some $p\ge1$, where $(f_c^p)'(z)$ has modulus one and is not a root of
unity. Give $J_c$ the plane subspace topology.

Such parameters occur [densely on the boundary of the Mandelbrot set](../mandelbrot-boundary/results/cremer.md).

## Description

The Julia set is [connected](../../families/quadratic-julia-sets/results/connectedness.md).
A periodic point on a locally connected Julia set would have to be
[repelling or parabolic](../../families/quadratic-julia-sets/results/multipliers.md).
Here every locally connected subset has
[empty relative interior](../../families/quadratic-julia-sets/results/patches.md),
and any countable collection of paths [misses a dense set](../../families/quadratic-julia-sets/results/paths.md).
