---
name: Ultrafilters with a common trace condition
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CommonTrace.Space
  module: TopologyByExample.Spaces.CommonTrace
forms:
  subject: the space of ultrafilters with a common trace condition
---
## Definition

Take the set $X$ of all ultrafilters on $\mathbb N$. Identify $n$ with
its principal ultrafilter and fix a [free ultrafilter](../free-ultrafilter-topology/index.md)
$F$ on $\mathbb N$. Declare the empty set open. A nonempty set
$U\subseteq X$ is open when
$$
U\cap\mathbb N\in F
\quad\text{and}\quad
U\cap\mathbb N\in p\quad\text{for every }p\in U.
$$
For a nonempty intersection of two open sets, both conditions hold
by closure of filters under finite intersections. For a union the
trace contains the trace of each member, so the conditions follow
by upward closure.

## Description

The common filter makes $X$ [hyperconnected](hyperconnected.md).
The condition at each ultrafilter ensures that every sequence of
natural numbers has a cluster point, giving
[countable pracompactness](countably-pracompact.md).

Yet [all compact sets are finite](anticompact.md), and the space
[is not Baire](baire.md). Thus it cannot be
[weakly compact-bounded](../../theorems/anticompact-weakly-compact-bounded-imply-baire.md).
