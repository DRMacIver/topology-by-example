---
name: 'Vanishing Euler characteristic in H-spaces of dimension at most one with compact point closures'
kind: implication
hypotheses: [compact-point-closures, dim-at-most-one, path-connected, h-space, semilocally-contractible, '~rationally-acyclic']
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.CompactPointClosures.euler
---
## Statement

Let $X$ be a [path connected](../properties/path-connected.md),
[semilocally contractible](../properties/semilocally-contractible.md)
[H-space](../properties/h-space.md) with
[compact point closures](../properties/compact-point-closures.md).
Suppose $X$ has [dimension at most one](../properties/dim-at-most-one.md).
If $X$ is not [rationally acyclic](../properties/rationally-acyclic.md),
then its [Euler characteristic vanishes](../properties/euler-characteristic-zero.md).

## Proof

Over the images of any finite family of singular simplices of a
fixed degree, neighbourhood assignments have
[refinements of multiplicity at most two](compact-point-closures-simplex-refinement.md).
Apply the [Euler characteristic criterion](h-space-euler-bounded-refinements.md)
with this uniform bound. $\blacksquare$
