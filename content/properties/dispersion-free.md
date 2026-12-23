---
name: Dispersion-free
aliases: [has no dispersion point, without a dispersion point]
role: secondary
counted: false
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

A [dispersion point](has-dispersion-point.md) is a point whose removal turns a connected space into a totally disconnected one. Dispersion-free spaces are those without such a point. Every space that is not [connected](connected.md) is dispersion-free, and so is every [cut-point space](cut-point-space.md), for example the [real line](../spaces/real-line/index.md). The [Knaster–Kuratowski fan](../spaces/knaster-kuratowski-fan/index.md) is not dispersion-free.
