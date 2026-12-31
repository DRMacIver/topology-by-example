---
name: Rigid Luzin midpoint axis
aliases: []
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LuzinResolution.Axis.Example required_pos_ch
  module: TopologyByExample.Spaces.LuzinResolution.AxisExample
forms:
  subject: the rigid Luzin midpoint axis
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md).
Choose the member $E=E_\varnothing$ of a
[family of sites](../../theorems/luzin-midpoint-axis-family.md)
with the stated test property. In particular $E\subseteq(-1,1)$ meets
each nonempty open subinterval uncountably and every nowhere dense
subset of the line countably.

For $-1\le t\le 1$ let
$$
p_t=(t,(w_x(t))_{x\in E}),\qquad
w_x(t)=
\begin{cases}
\sin(1/(t-x)) & t\ne x,\\
0 & t=x.
\end{cases}
$$
Give $A_E=\{p_t:-1\le t\le1\}$ the subspace topology of
$[-1,1]\times[-1,1]^E$.

Equivalently take the [resolved prism](../../theorems/resolved-prism.md)
at these sites. Restrict to the axis $(t,0,0)$, keeping only the
midpoint of each inserted interval.

## Description

This is a [connected](connected.md) space mapping continuously and
bijectively onto the usual interval. It is
[punctiform](punctiform.md), so it contains no nondegenerate compact
connected set. It is [strongly Choquet](strongly-choquet.md), yet has
a [countable closed partition](sigma-connected.md) with more than
one part.

Every [continuous self-map](../../theorems/luzin-midpoint-axis-incomparable.md)
keeps a closed interval of positions fixed and sends each outside
tail to the adjacent endpoint. In particular the axis has the
[fixed-point property](fixed-point-property.md) and is
[rigid](rigid.md).

The choice of sites supplies
[$2^{\mathfrak c}$ such axes](../../theorems/luzin-midpoint-axis-incomparable.md),
and every continuous map between different members is constant. The
[products of distinct members](../../theorems/luzin-midpoint-axis-products.md)
are still connected, punctiform and rigid, and their
[embedding order](../../theorems/luzin-midpoint-axis-order.md)
is inclusion of the chosen sets of factors.
