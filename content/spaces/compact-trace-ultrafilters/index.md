---
name: Ultrafilters with a compact common trace topology
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CompactTrace.Space
  module: TopologyByExample.Spaces.CompactTrace
forms:
  subject: the space of ultrafilters with a compact common trace topology
---
## Definition

Take the set of all ultrafilters on $\mathbb N$ and identify $n$ with
its principal ultrafilter. Fix a [free ultrafilter](../free-ultrafilter-topology/index.md)
$F$ on $\mathbb N$. In the [Stone–Čech topology](../stone-cech-naturals/index.md)
a basis consists of the sets
$$
[B]=\{p:B\in p\},\qquad B\subseteq\mathbb N.
$$
Keep the empty set and those Stone–Čech open sets whose traces on
$\mathbb N$ belong to $F$. This gives a topology since $F$ is closed
under finite intersections and passage to supersets.

## Description

The resulting space is [compact](compact.md), [$T_1$](t1.md) and
[hyperconnected](hyperconnected.md). The natural numbers form a dense
open subset whose tails show that the space is [not Baire](baire.md)
and [not selectively sequentially pseudocompact](selectively-sequentially-pseudocompact.md).
