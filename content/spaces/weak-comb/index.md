---
name: Comb of lines with the weak topology
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.WeakComb
  module: TopologyByExample.Spaces.WeakCombCuts
forms:
  subject: the comb of lines with the weak topology
---
## Definition

Take a real line as a spine. For each $n\in\mathbb N$, attach a fresh copy
$L_n$ of the real line by identifying its origin with $a_n=1/(n+1)$ on
the spine. Give the **comb of lines** the weak topology. A set is open if
and only if its traces on the spine and on each $L_n$ are open in those lines.

## Description

The [sequential](sequential.md) comb contains a simple obstruction to the
[Fréchet–Urysohn property](frechet-urysohn.md). The points off the spine
approach each attachment point, and the attachment points converge to the
origin of the spine. No sequence of points off the spine converges directly
to that origin.
