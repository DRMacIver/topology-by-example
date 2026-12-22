---
name: Dispersion-free
aliases: [has no dispersion point, without a dispersion point]
role: secondary
lean: ¬ TopologyByExample.HasDispersionPoint X
lean_invariant: TopologyByExample.Homeomorph.not_hasDispersionPoint_iff
forms:
  adjective: dispersion-free
  predicate: is dispersion-free
  negation: has a dispersion point
  plural: are dispersion-free
  plural_negation: have a dispersion point
---
## Definition

A space $X$ is **dispersion-free** if it [has no dispersion point](has-dispersion-point.md):
there is no point $p \in X$ such that $X$ is connected and $X \setminus \{p\}$ is totally
disconnected.

## Motivation

A [dispersion point](has-dispersion-point.md) is an extreme form of cut point whose removal shatters a [connected](connected.md) space into a [totally disconnected](totally-disconnected.md) remainder, as in the Knaster–Kuratowski fan. Being dispersion-free rules out this fragile star-like connectivity, and holds for every disconnected space as well as for all manifolds and homogeneous connected spaces with more than one point. The property is useful when distinguishing ordinary connected spaces from pathological connected spaces held together by a single point.
