---
name: Ultrafilter tracks over the interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.IntervalTracks.Space
  module: TopologyByExample.Spaces.IntervalTracks
forms:
  subject: the space of ultrafilter tracks over the interval
---
## Definition

Let $I=[0,1]$ and let $B=\mathbb N\cup\{p\}$ be a
[single ultrafilter space](../single-ultrafilter/index.md) for a free
ultrafilter on $\mathbb N$. Call each continuous map $t:B\to I$ a
*track*. Take distinct points of the following three kinds.

* For $x\in I$ take a root $r_x$.
* For each track $t$ take a copy of $B$ with vertices $v_{t,b}$.
* For each $t$ and $b\in B$ take a link $\ell_{t,b}$ with endpoints
  $v_{t,b}$ and $r_{t(b)}$.

A set is open if its trace on each copy of $B$ is open and it
contains each link for which it contains at least one endpoint.
Both conditions persist under arbitrary unions and finite
intersections.

## Description

The roots form a discrete subspace, yet a
[continuous real function](results/functions.md) takes values there
that vary continuously with the usual interval parameter. This makes
the whole space [connected](connected.md). At a vertex, closures of
cozero sets can be tested on just one track. This gives an
[F-space](f-space.md) in which [separation by zero sets fails](zero-set-f-space.md).
It has [dimension at most one](dim-at-most-one.md) and is
[a countable union of discrete subspaces](countable-dimensional.md).
