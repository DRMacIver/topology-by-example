---
name: Finite faces with the upper set topology
construction: base
lean:
  type: TopologyByExample.UpperFaces.Space
  module: TopologyByExample.Spaces.UpperFaces
forms:
  subject: the space of finite faces with the upper set topology
---
## Definition

The points are the nonempty finite subsets of $\mathbb N$, called
faces. A family of faces is open if it contains every face extending
one of its members. Write
$$
U_A=\{B:A\subseteq B\}
$$
for the least open neighbourhood of a face $A$. The *star* of a
vertex $i$ is $U_{\{i\}}$.

## Description

The stars give a [point-finite refinement of every open cover](metacompact.md),
yet have [no finite subcover](compact.md). Their complements form
a [countable cover by nowhere dense sets](second-category.md).
