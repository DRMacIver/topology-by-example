---
name: Bernstein set
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.BernsteinSet.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.BernsteinSet.nontrivial}
lean:
  type: TopologyByExample.BernsteinSet.Space
  module: TopologyByExample.Spaces.BernsteinSet
forms:
  subject: the Bernstein set
---
## Definition

A **Bernstein set** in $\mathbb R$ is a subset $B$ such that both
$B$ and its complement meet every uncountable closed subset of the
line. Give $B$ the usual subspace topology.

For a construction, enumerate the uncountable closed sets of reals
as $(F_\alpha)_{\alpha<\mathfrak c}$. There are at most continuum
many since open subsets of the line are unions of members of a countable
base, and the intervals $[x,x+1]$ supply that many. Each $F_\alpha$
has cardinality $\mathfrak c$ by the
[perfect set theorem](../../theorems/uncountable-polish-contains-cantor-set.md).
At stage $\alpha$ choose two distinct points of $F_\alpha$ not yet used.
Fewer than $\mathfrak c$ points have been used at any such stage.
Take $B$ to consist of the first points. All second points lie
outside $B$, giving the two required intersections.

## Description

The Bernstein set has [cardinality continuum](cardinality-c.md)
but [only countable compact subsets](compact-sets-countable.md).
It is [completely Baire](completely-baire.md) and
[nowhere locally compact](nowhere-locally-compact.md).
Its continuous images include Baire space, so it
[fails projective Menger selection](projectively-menger.md).
