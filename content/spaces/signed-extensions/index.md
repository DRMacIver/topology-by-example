---
name: Signed extensions with countable negative sets
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SignedExtensions.Space
  module: TopologyByExample.Spaces.SignedExtensions
forms:
  subject: the space of signed extensions with countable negative sets
---
## Definition

A point $x$ consists of disjoint sets $P_x,N_x\subseteq\mathbb R$
of positive and negative labels, respectively. Require $P_x$ to be
finite and $N_x$ to be countable.

For finite $E\subseteq\mathbb R\setminus P_x$ take as basic
neighbourhoods of $x$ the sets
$$
B(x,E)=\{y:P_x\subseteq P_y,\ N_x\subseteq N_y,\ E\cap P_y=\varnothing\}.
$$
Two such neighbourhoods intersect in the one obtained by taking
the union of the forbidden sets. If $y\in B(x,E)$, then
$B(y,E)\subseteq B(x,E)$.

## Description

The [strict Fréchet selection](strictly-frechet-urysohn.md) uses
the finiteness of the positive sets. Allowing countably many negative
labels makes the space [almost P](almost-p-space.md) while leaving
[uncountable π-character at the empty assignment](countable-pi-character.md).
