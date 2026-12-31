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
$X$ of $K$ of size $\mathfrak c$ with a function $\ell$ from $X$ to the
set of finite subsets of $\mathbb R$ such that every infinite subset of
$X$ has, for each finite $p\subseteq\mathbb R$, an accumulation point
$x\in X$ with label $\ell(x)=p$. Choose $X$ so that it also has pairwise
disjoint subsets $H_n$, for $n\in\mathbb N$, whose closures have a common
point and which are countably closed, that is, $H_n$ contains the closure
of each of its countable subsets.

## Construction

The absolute is compact Hausdorff and extremally disconnected. Its
weight is at most $\mathfrak c$, since there are at most that many
regular open sets in the Cantor space. The projection onto Cantor
space is irreducible. The inverse images of the nonempty members of
a countable base therefore form a $\pi$-base. Each such inverse image is
infinite, so $K$ has no isolated points. In particular $K$ is separable.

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
