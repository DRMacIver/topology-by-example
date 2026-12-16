---
name: The line with uncountable fibres
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FibreLine.Space
  module: TopologyByExample.Spaces.RealAndMetric.Bundle07
forms:
  subject: the line with uncountable fibres
---
## Definition

On $\mathbb R\times\mathbb R$ write $F_x=\{x\}\times\mathbb R$ for
the fibre over $x$. At $(x,t)$ take as basic neighbourhoods
$$
P((x,t),V)=\{(x,t)\}\cup\bigcup_{y\in V\setminus\{x\}} F_y
$$
for open neighbourhoods $V$ of $x$ in the usual real line.
These sets are closed under finite intersections at a fixed centre.
At a point over $y\ne x$ in such a set, the open set $V\setminus\{x\}$
gives a basic neighbourhood contained in it. Thus they form a base.

## Description

The space is [semimetrizable](semimetrizable.md). The large fibres
prevent both a [$G_\delta$-diagonal](gdelta-diagonal.md) and a
[$\sigma$-locally finite network](sigma-locally-finite-network.md).
