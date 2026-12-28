---
name: An ultrafilter space with countable subsets as labels
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LargeTraceUltrafilter.Space
  module: TopologyByExample.Spaces.LargeTraceUltrafilter
forms:
  subject: the ultrafilter space with countable subsets as labels
---
## Definition

Let $Y=\mathcal P(\mathbb R)$ and let
$$
B=\{(A,r): A\subseteq Y,\ A\text{ countable},\ r\in\mathbb R\}.
$$
Take the disjoint union $X=Y\sqcup B$ as a set. We call the points
of $B$ labels.

Fix an ultrafilter $\mathcal F$ on $Y$ containing every set whose
complement has size at most $\mathfrak c$. Such sets form a proper
filter since $|Y|=2^{\mathfrak c}>\mathfrak c$, so an ultrafilter
extension exists. Declare $U\subseteq X$ open if $U=\varnothing$
or $U\cap Y\in\mathcal F$. This gives a topology by upward closure
and closure under finite intersections in $\mathcal F$.

## Description

The space is [hyperconnected](hyperconnected.md) and is a
[door space](door.md). Every dense set has
[more than $\mathfrak c$ points](density-at-most-c.md). The labels
allow a single open cover to
[defeat every countable star selection of points](strongly-star-lindelof.md).
