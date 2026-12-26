---
name: 'Finite sets and complements of singletons with the Scott topology'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FiniteCosingletonScott.Space
  module: TopologyByExample.Spaces.FiniteCosingletonScott
forms:
  subject: 'the Scott space of finite sets and complements of singletons'
---
## Definition

Take as points all finite subsets of $\mathbb N$ and all sets
$\mathbb N\setminus\{n\}$ for $n\in\mathbb N$. For each finite $F$ let
$$
U_F=\{A:F\subseteq A\}.
$$
These sets form a base since $U_\varnothing$ is the whole space and
$U_F\cap U_G=U_{F\cup G}$.

## Description

This [countable](countable.md) [$T_0$](t0.md) space has the
[Scott topology](scott.md) of inclusion and is a [$B$-space](b-space.md).
The empty set gives a [focal point](has-focal-point.md). The complements of
singletons form two disjoint dense $G_\delta$ sets when grouped by the parity
of the omitted number, so the space is [not weakly Volterra](weakly-volterra.md).
