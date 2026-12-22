---
name: "One-point attachment to punctured fans"
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UltrafilterAttachment.PointFans
  module: TopologyByExample.Spaces.UniformAttachmentFans
forms:
  subject: the one-point attachment to punctured fans
---
## Definition

For each $r\in\mathbb{R}$ take a copy $P_r$ of the
[punctured Knaster–Kuratowski fan](../punctured-knaster-kuratowski-fan/index.md)
in leg coordinates $(c,y)$ with $0\le y<1/2$. Let $D$ be the disjoint sum
of all these copies, the [diagonal sequence line](../diagonal-sequence-line/index.md),
the [convergent sequence with two limits](../two-limit-sequence/index.md)
and the [discrete double power set of the reals](../discrete-supercontinuum/index.md).
Mark every point of the last three summands. In each $P_r$ mark exactly
the points with $y\ge 1/4$. Write $K$ for the set of marked points.

Adjoin a point $p$ to $D$. A set $U\subseteq X=D\cup\{p\}$ is open if
$U\cap D$ is open in $D$ and $p\in U$ whenever $U$ meets $K$.
These conditions are preserved by finite intersections and arbitrary unions.
The subspace $D$ is closed, since $\{p\}$ is open, and every open set of $D$
extends to an open set of $X$ by adjoining $p$.

## Description

The added point is a [dispersion point](has-dispersion-point.md).
A height function on the lower bands shows that the space is
[not pseudocompact](pseudocompact.md), and the two-limit sequence
prevents [coherence](coherent.md).
