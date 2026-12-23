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

In a $P$-space every countable intersection of open sets is open. Every [discrete](../theorems/discrete-implies-p-space.md) space is a $P$-space, and so is every [Alexandrov](../theorems/alexandrov-implies-p-space.md) space, where all intersections of open sets are open. For spaces with more separation the property excludes most familiar behaviour: a [T₁ $P$-space is anticompact](../theorems/p-space-t1-implies-anticompact.md), and a [first countable $P$-space is Alexandrov](../theorems/first-countable-p-space-implies-alexandrov.md), hence discrete if it is T₁. There are non-discrete examples, such as the [cocountable topology on the reals](../spaces/cocountable-reals/index.md).

## Conventions

- Some authors also require a P-space to be
  [completely regular](completely-regular.md) and [T₁](t1.md).
