---
name: Cantor space with discrete fibres
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CantorDiscreteFibres.Space
  module: TopologyByExample.Spaces.DiscreteCantorFibres
forms:
  subject: Cantor space with discrete fibres
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ have the usual product topology.
Adjoin to $C$ a disjoint countably infinite set
$D_x=\{(x,n):n\in\mathbb N\}$ for each $x\in C$.
Every added point is isolated. At $x\in C$ take as basic neighbourhoods
$$
B(x,U)=U\cup\bigcup_{y\in U\setminus\{x\}}D_y
$$
for ordinary open neighbourhoods $U$ of $x$.
These sets are closed under finite intersections at $x$. At any other
point $y\in U$, the basic neighbourhood $B(y,U\setminus\{x\})$ is
contained in $B(x,U)$. Thus the prescription gives a topology.

## Description

The space is [Hausdorff](t2.md) and [first countable](first-countable.md),
so it is [of pointwise countable type](../../theorems/first-countable-implies-pointwise-countable-type.md).
The compact core $C$ has no enlargement to a compact set of countable
character, so the space is [not of countable type](countable-type.md).
