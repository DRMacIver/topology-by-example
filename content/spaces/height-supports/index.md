---
name: Countable supports with heights
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HeightSupports.Space
  module: TopologyByExample.Spaces.HeightSupports
forms:
  subject: the space of countable supports with heights
---
## Definition

Take one centre $x_i$ for each $i\in\mathbb R$ and one isolated point
$d_{M,n}$ for each countable set $M\subseteq\mathbb R$ and each
$n\in\mathbb N$. Call $M$ the *support* and $n$ the *height* of $d_{M,n}$.
At $x_i$ use the neighbourhood base
$$
B(i,k)=\{x_i\}\cup\{d_{M,n}:i\in M,\ n\ge k\},
\qquad k\in\mathbb N.
$$
These sets decrease with $k$ and every point of $B(i,k)$ other than
$x_i$ is isolated, so they and the isolated singletons form a base.

## Description

The space is [meta-Lindelöf](meta-lindelof.md) and
[subparacompact](subparacompact.md) and has a
[σ-locally finite network](sigma-locally-finite-network.md).
It is [countably metacompact](../../theorems/submetacompact-implies-countably-metacompact.md)
by [submetacompactness](../../theorems/subparacompact-implies-submetacompact.md).
Yet a cover separating the centres shows it is
[not metacompact](metacompact.md).
