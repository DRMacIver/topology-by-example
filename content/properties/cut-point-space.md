---
name: Cut-point space
aliases: [cut point space]
role: secondary
counted: false
cross_ids:
  pi-base: P000205
lean: TopologyByExample.CutPointSpace X
lean_invariant: TopologyByExample.Homeomorph.cutPointSpace_iff
forms:
  noun: a cut-point space
  predicate: is a cut-point space
  negation: is not a cut-point space
  plural: are cut-point spaces
  plural_negation: are not cut-point spaces
---
## Definition

A **cut-point space** is a nonempty [connected](connected.md) space $X$ in
which every point is a [cut point](has-cut-point.md). Thus the subspace
$X \setminus \{p\}$ is disconnected for each $p \in X$.

## Motivation

In a cut-point space the removal of any single point disconnects the space, as happens for the [real line](../spaces/real-line/index.md). No cut-point space is [compact](../theorems/cut-point-space-implies-not-compact.md). In a [homogeneous](homogeneous.md) connected space one cut point is enough, because then [every point is a cut point](../theorems/homogeneous-has-cut-point-implies-cut-point-space.md). Having all points as cut points is far stronger than having [one](../theorems/cut-point-space-implies-has-cut-point.md): the [unit interval](../spaces/unit-interval/index.md) has cut points, but its endpoints are not among them.
