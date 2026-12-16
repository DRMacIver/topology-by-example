---
name: Antipodal sign triples with a dense cofinite subspace
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteSigns.Space
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle09
forms:
  subject: the antipodal sign triples with a dense cofinite subspace
---
## Definition

Take the [antipodal quotient of the nonzero sign triples](../antipodal-sign-triples/index.md)
$A$ and a disjoint copy $D$ of $\mathbb N$. On $X=A\cup D$ take as
open sets the empty set and all cofinite sets $U$ for which $U\cap A$
is open in $A$.

This defines a topology since open traces are preserved by unions and
finite intersections, and a union containing a cofinite set is cofinite.
The subspace $D$ has the cofinite topology and meets every nonempty
open set.

## Description

The space is [hyperconnected](hyperconnected.md) and [Noetherian](noetherian.md).
The subspace $A$ is [a union of path components](results/inclusion.md).
As a result, [torsion in its integral homology persists in $X$](torsion-free-homology.md).
