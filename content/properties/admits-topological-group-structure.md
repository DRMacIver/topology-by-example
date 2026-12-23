---
name: Admits a topological group structure
aliases: [groupable, Polish groupable]
role: secondary
cross_ids:
  pi-base: P000087
lean: TopologyByExample.AdmitsTopologicalGroupStructure X
lean_invariant: TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff
forms:
  noun: a compatible topological group structure
  predicate: admits a topological group structure
  negation: does not admit a topological group structure
  plural: admit a topological group structure
  plural_negation: do not admit a topological group structure
---
## Definition

A space $X$ **admits a topological group structure** if there exists a group
operation on the underlying set of $X$ for which both multiplication
$X \times X \to X$ and inversion $X \to X$ are continuous.

In particular, every space admitting a topological group structure is nonempty
and [bihomogeneous](bihomogeneous.md), hence [homogeneous](homogeneous.md).

## Motivation

A compatible group structure makes a space look the same at every point, since translations are autohomeomorphisms. It has strong topological consequences: the space is [bihomogeneous](../theorems/admits-topological-group-structure-implies-bihomogeneous.md) and [completely regular](../theorems/admits-group-implies-completely-regular.md), its [fundamental groups are abelian](../theorems/admits-topological-group-structure-implies-abelian-fundamental-group.md), and [first countability](first-countable.md) already makes it [pseudometrizable](../theorems/first-countable-admits-group-structure-implies-pseudometrizable.md). Homogeneity alone is much weaker: the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is bihomogeneous but admits no topological group structure.
