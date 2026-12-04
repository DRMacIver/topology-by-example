---
name: KC
aliases: [compact sets are closed]
role: secondary
cross_ids:
  pi-base: P000100
lean: TopologyByExample.KCSpace X
lean_invariant: TopologyByExample.Homeomorph.kcSpace_iff
forms:
  adjective: KC
  predicate: is KC
  negation: is not KC
  plural: are KC
  plural_negation: are not KC
---
## Definition

A topological space $X$ is **KC** if every compact subset of $X$ is closed.

The condition lies strictly between [Hausdorff](t2.md) and
[unique sequential limits](unique-sequential-limits.md): every Hausdorff space is
KC, and every KC space has unique sequential limits.
