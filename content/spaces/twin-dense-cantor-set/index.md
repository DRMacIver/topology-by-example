---
name: Cantor set with two dense sets declared open
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.TwinCantor.Space
  module: TopologyByExample.Spaces.TwinCantor
forms:
  subject: the Cantor set with two dense sets declared open
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ with the product topology. For $i\in\{0,1\}$ let $D_i$
be the set of sequences that are eventually equal to $i$. The points are those of $C$,
and the topology is the coarsest one that contains the topology of $C$ and in which
$D_0$ and $D_1$ are open.

The sets $D_0$ and $D_1$ are countable, disjoint and dense in $C$. Their complement
$R=C\setminus(D_0\cup D_1)$ is dense as well, since it contains every sequence that is
eventually alternating. A point of $R$ has the same neighbourhoods as in $C$. A point of
$D_i$ has a neighbourhood base of sets $U\cap D_i$ with $U$ open in $C$.

## Description

The space has the same continuous real functions as the Cantor set, so it is
[pseudocompact](pseudocompact.md) and [totally separated](totally-separated.md).
It is [semiregular](semiregular.md) and [not regular](regular.md). It is
[second countable](second-countable.md) and [metacompact](metacompact.md), but
[not σ-compact](sigma-compact.md). It is
[a countable union of nowhere dense sets](second-category.md).
