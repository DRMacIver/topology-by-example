---
name: Forked real line
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ForkedRealLine.Space
  module: TopologyByExample.Spaces.ForkedRealLine
forms:
  subject: the forked real line
---
## Definition

Take two copies of $\mathbb R$ and identify the two copies of $t$
exactly when $t<0$. A set is open if its inverse image in each
copy of $\mathbb R$ is open. Thus there is a common negative half-line,
two origins and two positive half-lines.

## Description

The two lines give [one-dimensional charts](locally-one-euclidean.md).
Moving along them towards $-1$ [contracts the space](contractible.md).
A sequence in their common half-line converges to both origins,
so a homeomorphism cannot carry either to $-1$. This rules out
[homogeneity](homogeneous.md).
