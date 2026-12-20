---
name: Fortissimo space under a Scott chain
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FortissimoChain.Point
  module: TopologyByExample.Spaces.FortissimoChain.Base
forms:
  subject: the Fortissimo space under a Scott chain
---
## Definition

Let $X$ be the disjoint union of the sets $F = \omega_1 \cup \{p\}$ and
$T = \mathbb{N} \cup \{\top\}$. Here $\omega_1$ is the set of countable
ordinals, and $p$ and $\top$ are two additional points.

Give $F$ the [fortissimo topology](../fortissimo-aleph-one/index.md).
Every subset of $\omega_1$ is open in $F$, and the open neighbourhoods of
$p$ are the sets containing $p$ with countable complement in $F$.
Give $T$ the [Scott topology](../nat-top-scott/index.md) in which the
nonempty open sets are the rays
$R_n = \{m \in \mathbb{N} : n \le m\} \cup \{\top\}$ for $n \in \mathbb{N}$.

A subset of $X$ is open if its traces on $F$ and $T$ are open in their
respective topologies and it contains all of $T$ whenever it meets $F$.
These conditions are preserved by arbitrary unions and finite intersections.
They give $F$ and $T$ their prescribed subspace topologies, with $F$ closed
and $T$ open.

## Description

Every nonempty open set contains a ray. Thus $X$ is
[hyperconnected](hyperconnected.md), has [no isolated points](has-isolated-point.md)
and has a [countable $\pi$-base](countable-pi-weight.md).
It is [well-based](well-based.md) and [quasi-sober](quasi-sober.md),
yet the closed subspace $F$ witnesses that $X$ is
[not compactly generated](k2-space.md).
