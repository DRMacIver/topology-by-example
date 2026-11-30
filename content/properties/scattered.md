---
name: Scattered
aliases: []
cross_ids:
  steen-seebach: scattered
  pi-base: P000051
lean: TopologyByExample.ScatteredSpace X
lean_invariant: TopologyByExample.Homeomorph.scatteredSpace_iff
definition_note:
  note: >-
    The class says that every preperfect (dense-in-itself) subset is empty (TopologyByExample.scatteredSpace_iff); TopologyByExample.scatteredSpace_iff_exists_isolated proves the prose form, that every nonempty subset has a point isolated in it.
  lean: [TopologyByExample.scatteredSpace_iff, TopologyByExample.scatteredSpace_iff_exists_isolated]
references:
  - {source: willard, locator: "30E", note: "definition"}
  - {source: engelking, locator: "1.7.10, p. 59", note: "definition"}
forms:
  adjective: scattered
  predicate: is scattered
  negation: is not scattered
  plural: are scattered
  plural_negation: are not scattered
---
## Definition

A point $a$ of a set $A \subseteq X$ is *isolated in* $A$ if some neighbourhood
$U$ of $a$ satisfies $U \cap A = \{a\}$. A space $X$ is **scattered** if every
nonempty subset of $X$ has a point isolated in it.

A point $x$ is an *accumulation point* of a set $A$ if every neighbourhood of
$x$ meets $A \setminus \{x\}$, and $A$ is *dense-in-itself* if every point of
$A$ is an accumulation point of $A$. Equivalently, then, $X$ is scattered if
and only if the empty set is its only dense-in-itself subset, since a point of
$A$ is isolated in $A$ exactly when it is not an accumulation point of $A$.
