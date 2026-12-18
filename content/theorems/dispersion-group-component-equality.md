---
name: Connected and path components coincide for groups with circles and countable dispersion
kind: general
concerns:
  properties: [admits-topological-group-structure, t2, has-countable-dispersion-set, finite-fundamental-group, connected, path-connected]
status: lean
lean: TopologyByExample.DispersionCosets.component_eq
---
## Statement

Let $G$ be a [Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and a nontrivial fundamental group at some point. For every $x\in G$,
the path component of $x$ equals its connected component.

## Proof

A path component is connected. For the reverse inclusion, the quotient
by the identity path component is
[zero-dimensional and Hausdorff](dispersion-group-countable-quotient.md).
Distinct points there are separated by a clopen set, so every connected
subset of $G$ projects to at most one point. Thus the component of $x$
lies in the coset through $x$, which is its path component. $\blacksquare$
