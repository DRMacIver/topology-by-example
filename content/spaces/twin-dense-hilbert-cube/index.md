---
name: Hilbert cube with two dense sets declared open
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.TwinCube.Space
  module: TopologyByExample.Spaces.TwinCube
forms:
  subject: the Hilbert cube with two dense sets declared open
---
## Definition

Let $C=[0,1]^{\mathbb N}$ with the product topology. For $i\in\{0,1\}$ let $D_i$
be the set of sequences that are eventually equal to $i$. The points are those of $C$,
and the topology is the coarsest one that contains the topology of $C$ and in which
$D_0$ and $D_1$ are open.

The sets $D_0$ and $D_1$ are disjoint. Let $R=C\setminus(D_0\cup D_1)$, which contains every
sequence that eventually agrees with $n\mapsto n\bmod 2$. The sets $D_0$, $D_1$ and $R$ are dense in $C$,
since every finite sequence in $[0,1]$ extends to an element of each of them. A point of $R$ has the same
neighbourhoods as in $C$. A point of $D_i$ has a neighbourhood base of sets $U\cap D_i$ with $U$ open in $C$.

## Description

The space has [the same continuous real functions](../../theorems/twin-dense-refinement-continuous-maps.md) as the Hilbert cube, so it is
[pseudocompact](pseudocompact.md). It is [injectively path connected](injectively-path-connected.md) and
[locally injectively path connected](locally-injectively-path-connected.md). It is [semiregular](semiregular.md) and
[not regular](regular.md). It is [second countable](second-countable.md) and
[metacompact](metacompact.md), but [not σ-compact](sigma-compact.md). It is
[a countable union of nowhere dense sets](second-category.md).
