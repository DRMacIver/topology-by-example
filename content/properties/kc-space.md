---
name: KC
aliases: [compact sets are closed]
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

## Motivation

The KC property isolates one of the most useful consequences of the [Hausdorff](t2.md) axiom—that compact subsets are closed—without requiring arbitrary pairs of points to be separated by disjoint open sets. It sits strictly between [$T_2$](t2.md) and [unique sequential limits](unique-sequential-limits.md), and every KC space is [$T_1$](t1.md). KC spaces are well-behaved in compactification theory, since the one-point compactification of a space is KC if and only if the original space is KC and locally compact in a suitable sense.
