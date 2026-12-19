---
name: Face space of a disc attached along two circuits
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FaceDisc.Space
  module: TopologyByExample.Spaces.FaceDisc
forms:
  subject: the face space of the attached disc
---
## Definition

Start with two triangular circuits $A=(0,1,2,0)$ and $B=(0,4,3,0)$
meeting at the vertex $0$. Attach a disc along $A A B^{-1}$ as follows.
Label the vertices of a nine-sided polygon in cyclic order by
$$
(x_0,\ldots,x_8)=(0,1,2,0,1,2,0,3,4).
$$
Use an inner ring of nine more vertices $w_0,\ldots,w_8$ and a centre
$z$. Form the simplicial complex whose maximal faces are
$$
\{x_i,x_{i+1},w_i\},\quad
\{x_{i+1},w_{i+1},w_i\},\quad
\{z,w_i,w_{i+1}\},
$$
with indices taken modulo nine. Equal boundary labels denote the same
vertex, so the first two passes around $A$ use the same three edges.

The **face space** consists of the nonempty faces ordered by inclusion,
with the upper sets open.

## Description

This [84-point space](finite.md) is [locally path connected](locally-path-connected.md)
and has the [fixed-point property](fixed-point-property.md). Its
[fundamental group](results/fundamental-group.md) is infinite cyclic.
