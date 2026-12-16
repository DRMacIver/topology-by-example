---
name: Incidence chain
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.IncidenceChain.Space
  module: TopologyByExample.Spaces.General.Bundle29
forms:
  subject: the incidence chain
---
## Definition

There are three kinds of points.

* The vertices form the set $V=\mathbb Z\times\mathbb R$.
  A vertex $x=(i,r)$ has height $i$.
* The leaves are quadruples $(j,d,S,t)$ with height $j\in\mathbb Z$,
  depth $d\in\mathbb N$, support $S\subseteq V$ and a function
  $t\colon V\to\mathbb R$ assigning a tag to each vertex.
* There are two ends, $+\infty$ and $-\infty$.

Each leaf is isolated. At a vertex $x=(i,r)$ choose a threshold $n\in\mathbb N$,
a finite set $F\subseteq V\setminus\{x\}$ and a countable set $C\subseteq\mathbb R$.
A basic neighbourhood consists of $x$ and all leaves $(j,d,S,t)$ with
$$
|i-j|\le 1,\quad d\ge n,\quad x\in S,\quad F\cap S=\varnothing,\quad t(x)\notin C.
$$

An open set containing a vertex must contain one of its basic neighbourhoods.
An open set containing $+\infty$ must contain all vertices and leaves of
sufficiently large height, and at $-\infty$ the same condition applies
with heights reversed. These conditions suffice for openness. They are
preserved under arbitrary unions and finite intersections, since we can
increase thresholds and take finite unions of the forbidden sets.

## Description

This [regular](regular.md) [$T_1$](t1.md) space has a
[$\sigma$-locally finite $k$-network](sigma-locally-finite-k-network.md).
[Continuous real-valued functions take the same value at the two ends](results/common-end-values.md).
Even at a single height the vertices prevent
[countable paracompactness](countably-paracompact.md) and the
[meta-Lindelöf property](meta-lindelof.md).
