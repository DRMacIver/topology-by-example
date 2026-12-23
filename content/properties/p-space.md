---
name: P-space
aliases: []
role: secondary
cross_ids:
  pi-base: P000147
lean: TopologyByExample.PSpace X
lean_invariant: TopologyByExample.Homeomorph.pSpace_iff
definition_note:
  note: The class states that every countable intersection of open sets is open using
    the equivalent G-delta formulation.
  lean:
  - TopologyByExample.pSpace_iff
references:
- source: misra-1972
  locator: Section 1, p. 349
forms:
  adjective: a P-space
  predicate: is a P-space
  negation: is not a P-space
  plural: are P-spaces
  plural_negation: are not P-spaces
---
## Definition

A space $X$ is a **P-space** if every countable intersection of open subsets of
$X$ is open.

Equivalently, every countable union of closed subsets of $X$ is closed, by
taking complements.

## Motivation

P-spaces generalise [discrete](discrete.md) spaces by relaxing the closure of open sets from arbitrary intersections to countable ones. Every continuous real-valued function on a P-space is locally constant, and every [Lindelöf](lindelof.md) [Hausdorff](t2.md) P-space is [normal](normal.md) and [zero-dimensional](zero-dimensional.md). They arise naturally in the study of rings of continuous functions and as a source of non-discrete spaces in which every convergent sequence is eventually constant.

## Conventions

- Some authors also require a P-space to be
  [completely regular](completely-regular.md) and [T₁](t1.md).
