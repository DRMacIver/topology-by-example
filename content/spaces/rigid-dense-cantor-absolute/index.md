---
name: A rigid dense subspace of the absolute of Cantor space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SpreadClosure.FixedBase
  module: TopologyByExample.Spaces.SpreadClosure.FixedValues
forms:
  subject: the rigid dense subspace of the absolute of Cantor space
---
## Definition

Let $K$ be the [Iliadis absolute](../../operators/iliadis-absolute.md)
of the Cantor space. Choose a [rigid dense subspace](../../theorems/rigid-dense-spread-function.md)
$X$ of size $\mathfrak c$ with a labelling by the finite subsets
of $\mathbb R$ such that every infinite subset accumulates in every
layer. Choose $X$ so it also carries pairwise disjoint countably
closed sets $H_n$ whose closures have a common point.

## Construction

The absolute is compact Hausdorff and extremally disconnected. Its
weight is at most $\mathfrak c$, since there are at most that many
regular open sets in the Cantor space. The projection onto Cantor
space is irreducible. The inverse images of the nonempty members of
a countable base form a $\pi$-base. Each such inverse image is
infinite, so $K$ has no isolated points.

As an [extremally disconnected F-space](../../theorems/extremally-disconnected-implies-f-space.md),
$K$ [contains a copy of $\beta\mathbb N$](../../theorems/f-space-compact-t2-infinite-implies-contains-beta-nat.md).
This gives [disjoint countably closed sets](../../theorems/beta-nat-disjoint-countably-closed.md)
in $K$ with a common adherent point. Prescribe the
[small set of points retaining this property](../../theorems/countably-closed-obstruction-small-subspaces.md)
when applying the rigid subspace construction.

## Description

The dense subspace inherits [countable $\pi$-weight](countable-pi-weight.md)
but fails [countable tightness](countable-tightness.md). Its
[rigidity](rigid.md) coexists with very many accumulation points
for every infinite subset.
