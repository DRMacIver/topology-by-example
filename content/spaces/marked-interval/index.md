---
name: Marked interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.MarkedInterval.Space
  module: TopologyByExample.Spaces.MarkedInterval
forms:
  subject: the marked interval
---
## Definition

In $I=[0,1]$ choose pairwise disjoint countable dense sets
$Q_n$ for $n\in\mathbb N$. For instance, enumerate the pairs of
a natural number $n$ and a nonempty basic open interval from a
countable base. At each step give $Q_n$ a fresh point of the
interval.

Write $G=I\setminus\bigcup_n Q_n$. Give the points of $Q_n$ the
single marker $n$, and give the points of $G$ every marker.
Adjoin to the ordinary topology the open sets
$U_n=G\cup Q_n$ of points with marker $n$.

## Description

The set $G$ is open in the refinement, since it equals
$U_0\cap U_1$. It is dense in the ordinary topology by the
Baire category theorem. This suffices for
[H-closedness](h-closed.md) of the refinement.
The sets $U_n$ form a countable open cover with
[no point-finite open refinement](countably-metacompact.md),
even though the space is [second countable](second-countable.md).
