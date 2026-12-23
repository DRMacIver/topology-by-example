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

Determining whether a topological space can be given a compatible topological group structure is a classical problem connecting general topology with algebra. A space that admits such a structure inherits strong global regularity: it is [homogeneous](homogeneous.md), [bihomogeneous](bihomogeneous.md), and satisfies the separation and uniformisation properties shared by all topological groups, while its fundamental group must be abelian. Separating spaces that admit a topological group structure from merely homogeneous spaces or [H-spaces](h-space.md) clarifies exactly how much topology is forced by group operations.
