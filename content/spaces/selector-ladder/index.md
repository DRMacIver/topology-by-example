---
name: Selector ladder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "⟨by constructor!⟩"}
lean:
  type: TopologyByExample.SelectorLadder.Space
  module: TopologyByExample.Spaces.SelectorLadder
forms:
  subject: the selector ladder
---
## Definition

Fix a free ultrafilter $\mathcal G$ on $\mathbb N$. The points are a tip $p$,
vertices $v_n$ for $n\in\mathbb N$, and bridges $e(n,A)$ for $n\in\mathbb N$
and finite $A\subseteq\mathbb N$. Write $D_n=D\cap[0,n)$ for the first $n$
membership decisions of a set $D\subseteq\mathbb N$.

A set $U$ is open when it satisfies both conditions below.

* If $e(n,A)\in U$, then $v_n,v_{n+1}\in U$.
* If $p\in U$, then $v_n\in U$ for all sufficiently large $n$. Moreover,
  for each $D\notin\mathcal G$ we require $e(n,D_n)\in U$ for all but
  finitely many $n\in D$.

The conditions are preserved by arbitrary unions and finite intersections.
Call $n$ the level of $e(n,A)$. The vertices are isolated and the least
neighbourhood of each bridge consists of the bridge and its two endpoints.

## Description

Every neighbourhood of the tip contains some bridge at each sufficiently
large level. This gives a [connected neighbourhood basis](locally-connected.md).
Yet [no choice of one bridge per level converges to the tip](path-connected.md).
A path from $v_0$ to $p$ would give just such a choice, even though
[sequences detect closure](frechet-urysohn.md) throughout the space.
