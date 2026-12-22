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
