---
name: A separable refinement of the real line by a maximal codense ideal
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SeparableIdealLine.Space
  module: TopologyByExample.Spaces.SeparableIdealLine
forms:
  subject: the separable refinement of the real line by a maximal codense ideal
---
## Definition

On the ordinary [real line](../real-line/index.md) take a countable
dense set $D$. The subsets of $\mathbb R\setminus D$ form a codense
ideal. [Extend it](../../theorems/maximal-codense-ideals.md) to a maximal
codense ideal $\mathcal M$ and take the
[refinement by $\mathcal M$](../../glossary/maximal-codense-ideal.md).
A set $W$ is open in the refinement if for each $x\in W$ there is
an ordinary open interval $I$ about $x$ and an $E\in\mathcal M$
with $I\setminus E\subseteq W$.

## Description

This [submaximal](submaximal.md), [submetrizable](submetrizable.md)
space is [separable](separable.md) but [not Lindelöf](lindelof.md).
The refinement preserves connectedness and
[every point is a cut point](cut-point-space.md).
