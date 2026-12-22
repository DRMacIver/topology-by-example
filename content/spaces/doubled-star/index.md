---
name: Doubled star with terminal points
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: finite-point-closures, status: lean, lean: TopologyByExample.DoubleStar.finite_point_closures}
lean:
  type: TopologyByExample.DoubleStar.Space
  module: TopologyByExample.Spaces.FanClosures
forms:
  subject: the doubled star with terminal points
---
## Definition

Take a centre $c$ and, for each $r\in\mathbb R$, a leaf $v_r$, an edge
$e_r$ joining the leaf to the centre, and a terminal $t_r$ attached to
the leaf alone. Replace each position $p$ by a pair $P_p$ of points.
An open set is a union of pairs which contains $P_{e_r}$ whenever it
contains $P_c$ or $P_{v_r}$, and contains $P_{t_r}$ whenever it contains
$P_{v_r}$.

The least neighbourhoods of the two copies of a vertex are its star
$$
S_c=P_c\cup\bigcup_{r\in\mathbb R}P_{e_r},
\qquad S_{v_r}=P_{v_r}\cup P_{e_r}\cup P_{t_r}.
$$
For an edge or terminal the star is the pair itself.

## Description

This [contractible](contractible.md) space is
[metacompact](metacompact.md). The terminal pairs ensure that no
countable subfamily of the vertex stars has dense union, so the space
[is not weakly Lindelöf](weakly-lindelof.md).
