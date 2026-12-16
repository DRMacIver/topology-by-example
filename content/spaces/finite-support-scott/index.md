---
name: Finite supports with maximal points
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FiniteSupportScott.Space
  module: TopologyByExample.Spaces.DomainTheory.Bundle03
forms:
  subject: the space of finite supports with maximal points
---
## Definition

Take the finite subsets $F$ of $\mathbb R$, one extra point $t$, and
points $q_a$ for $a\in\mathbb R$. The support $s(z)$ of a point $z$
is given by
$$
s(F)=F,\qquad s(t)=\mathbb R,\qquad s(q_a)=\mathbb R\setminus\{a\}.
$$
A basis consists of the singletons $\{q_a\}$ and the sets
$$
U_F=\{z:F\subseteq s(z)\}
$$
for finite $F\subseteq\mathbb R$. This covers the space since
$U_\varnothing$ is the whole space, and $U_F\cap U_G=U_{F\cup G}$.

## Description

This is a [$B$-space](b-space.md) with the [Scott topology](scott.md)
of its [specialisation order](results/order.md). It
[fails to be compactly generated](k2-space.md), even though the
empty support gives it a [focal point](has-focal-point.md).
