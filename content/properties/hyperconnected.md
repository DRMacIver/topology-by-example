---
name: Hyperconnected
aliases: [irreducible, anti-Hausdorff]
cross_ids:
  steen-seebach: hyperconnected
  pi-base: P000039
  mathlib: PreirreducibleSpace
lean: PreirreducibleSpace X
lean_invariant: TopologyByExample.Homeomorph.preirreducibleSpace_iff
references:
  - {source: encyclopedia-general-topology, locator: "Article a-2, p. 9", note: "also calls these spaces irreducible"}
forms:
  adjective: hyperconnected
  predicate: is hyperconnected
  negation: is not hyperconnected
  plural: are hyperconnected
  plural_negation: are not hyperconnected
---
## Definition

A space $X$ is **hyperconnected** if any two nonempty open subsets of $X$
meet. In particular the empty space is hyperconnected.

Equivalently, every nonempty open subset of $X$ is dense, since a set is dense
exactly when it meets every nonempty open set.

Equivalently, $X$ is not the union of two closed sets both different from $X$:
closed sets $F$ and $G$ with $F \cup G = X$ are both different from $X$ exactly
when their complements are disjoint nonempty open sets.

## Conventions

- Hyperconnected spaces are also called *irreducible*, and sometimes
  *anti-Hausdorff*.
