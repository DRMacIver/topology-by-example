---
name: Forked real line
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ForkedRealLine.Space
  module: TopologyByExample.Spaces.ForkedRealLineSheets
forms:
  subject: the forked real line
---
## Definition

Take two copies of $\mathbb R$ and identify the two copies of $t$
exactly when $t<0$. A set is open if its inverse image in each
copy of $\mathbb R$ is open. Thus there is a common negative half-line,
two origins and two positive half-lines.

Write $s_0,s_1:\mathbb R\to X$ for the inclusions of the two copies and
$c:X\to\mathbb R$ for the real coordinate, so that $c\circ s_b$ is the
identity. The map $c$ is continuous since $s_b^{-1}(c^{-1}(V))=V$ for
every open $V\subseteq\mathbb R$. Each *sheet* $s_b(\mathbb R)$ is an
[open copy of the real line](locally-one-euclidean.md), and the two
sheets meet in the points with negative coordinate.

## Description

The two lines give [one-dimensional charts](locally-one-euclidean.md).
Moving along them towards $-1$ [contracts the space](contractible.md).
A sequence in their common half-line converges to both origins,
so a homeomorphism cannot carry either to $-1$. This rules out
[homogeneity](homogeneous.md) and, by a similar argument,
[countable dense homogeneity](countable-dense-homogeneous.md).

The space is [T₁](t1.md) and [second countable](second-countable.md) but
[not Hausdorff](t2.md). It is [locally a Euclidean half-line](locally-half-line.md),
and [every point is a cut point](cut-point-space.md). A path between the two
origins must pass twice through some point, so the space is
[not arc connected](arc-connected.md).
