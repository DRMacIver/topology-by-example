---
name: Countable supports with finite colour images and an isolated extra point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FiniteColour.Space false
  module: TopologyByExample.Spaces.FiniteColour
forms:
  subject: the space of countable supports with finite colour images and an isolated extra point
---
## Definition

In the [space of countable supports with finite colour images](../finite-colour-supports/index.md),
isolate the extra point $b$, leaving the neighbourhood bases at the
other points unchanged.

Thus $b$ and all $d_M$, for $M$ a countably infinite subset of
$\mathbb R$, are isolated. For $i\in\mathbb R$ the point $x_i$ has
basic neighbourhoods
$$
N(i,F)=\{x_i\}\cup
\{d_M:i\in M\text{ and }c[M]\text{ is finite for every }c\in F\},
$$
where $F$ ranges over finite sets of colourings $c:\mathbb R\to\mathbb N$.
Write $D$ for the set consisting of $b$ and all $d_M$.

## Description

The space is [$T_1$](t1.md), [meta-Lindelöf](meta-lindelof.md)
and [countably metacompact](countably-metacompact.md).
It is [not submetacompact](submetacompact.md).
