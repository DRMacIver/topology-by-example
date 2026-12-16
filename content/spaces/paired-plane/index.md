---
name: Plane with blocks attached to pairs of rational points
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PairedPlane.Space
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle14
forms:
  subject: the plane with blocks attached to pairs of rational points
---
## Definition

For each $s=(u,v)\in\mathbb Q^2$ mark the pair of points
$p_s=(u,v)$ and $q_s=(u,v+1)$ in the real plane. Fix a bijection
$\nu:\mathbb Q^2\to\mathbb N$. Adjoin a separate copy $K_s$ of
the [hyperconnected block](../few-maps-limits/results/blocks.md)
$B_{\nu(s)}$ for each $s$.

A set is open if its traces on the plane and the blocks are open
and it meets $K_s$ whenever it contains either $p_s$ or $q_s$.
Hyperconnectedness ensures that if two such sets both contain an
endpoint then their intersection still meets the block. The condition
is also preserved by arbitrary unions. The blocks are open, and each
open set of the plane extends to an open set by adjoining all the blocks.

## Description

This [rigid](rigid.md) [$T_1$](t1.md) space is
[connected](connected.md) and has [no cut points](has-cut-point.md).
Its horizontal coordinate gives an
[obstruction to cozero complementation](cozero-complemented.md).
