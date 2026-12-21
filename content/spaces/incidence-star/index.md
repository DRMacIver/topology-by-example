---
name: Incidence space of a star with continuum many leaves
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.IncidenceStar.Point
  module: TopologyByExample.Spaces.IncidenceStar
forms:
  subject: the incidence space of a star with continuum many leaves
---
## Definition

Take a central vertex $c$, a leaf $v_r$ for each $r\in\mathbb R$,
and one further point $e_r$ for the edge from $c$ to $v_r$.
A set is open if it contains every edge incident to a vertex it
contains. Thus the smallest open neighbourhoods are
$$
S_c=\{c\}\cup\{e_r:r\in\mathbb R\},\qquad
S_r=\{v_r,e_r\},\qquad \{e_r\}.
$$

## Description

The [closed discrete set of leaves](closed-discrete-continuum.md)
has cardinality continuum, although every open cover has
[a member dense in the space](weakly-lindelof.md). The vertex stars
give an [open refinement of multiplicity at most two](metacompact.md).
The space is [contractible](contractible.md).
