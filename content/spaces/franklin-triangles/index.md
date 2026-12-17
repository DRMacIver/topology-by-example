---
name: Franklin triangles
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "↥TopologyByExample.FranklinTriangles.K"
  module: TopologyByExample.Spaces.FranklinTrianglesMap
forms:
  subject: the space of Franklin triangles
---
## Definition

Use the maximal almost disjoint family $\mathcal A$ from
[Franklin's compactum](../franklin-compact/index.md).
In the product $\mathbb R^{\mathbb N\sqcup\mathcal A}$ let $d_A$
be the unit vector at $A$. For each natural number $n$ let $v_n$
be the indicator of
$$
\{n\}\cup\{A\in\mathcal A:n\in A\}.
$$
Take the union of the segments $[0,d_A]$, $[0,v_n]$ and the closed
triangles with vertices $0,v_n,d_A$ for $n\in A$.

## Description

The vertex set is a copy of Franklin's compactum $F$. Map the point
at infinity to zero, $n$ to $v_n$ and $A$ to $d_A$. This map $e$ is
injective and continuous. Each coordinate is the indicator of either
a singleton natural number or the set consisting of $A$ and the natural
numbers in $A$, both compact open in the underlying $\Psi$-space.
Compactness makes $e$ an embedding.
