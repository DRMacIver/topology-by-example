---
name: "Uniform ultrafilter attachment to punctured fans"
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UltrafilterAttachment.UniformFans
  module: TopologyByExample.Spaces.UniformAttachmentFans
forms:
  subject: the uniform ultrafilter attachment to punctured fans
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

Let $\omega_1$ be the first uncountable ordinal. On $A=\omega_1\times\mathbb{N}$
take the [uniform ultrafilter](../uniform-ultrafilter-omega1/index.md)
$\mathcal F$ containing every cocountable subset and each tail
$\omega_1\times\{n:n\ge m\}$. An *ultrafilter* is a family of subsets
closed under supersets and finite intersections, containing exactly one
of each set and its complement.

On $X=A\sqcup D$ declare $U$ open if $U\cap D$ is open in $D$ and
$$
U\cap(A\cup K)\ne\emptyset\quad\Longrightarrow\quad U\cap A\in\mathcal F.
$$
The filter laws give closure under finite intersections and arbitrary unions.
The subspace $D$ is closed, since $A$ is open, and every open set of $D$
extends to an open set of $X$ by adjoining $A$.

## Description

This space is [biconnected](biconnected.md) and
[has no countable dispersion set](has-countable-dispersion-set.md).
Its lower bands witness [failure of the countable chain condition](countable-chain-condition.md)
and [second category](second-category.md). Varying a height function
from fan to fan shows that the space is [not pseudocompact](pseudocompact.md).
