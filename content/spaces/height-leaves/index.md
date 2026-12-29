---
name: Isolated leaves on joined lines over a Luzin family
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HeightLeaves.Space
  module: TopologyByExample.Spaces.HeightLeaves
forms:
  subject: the space of isolated leaves on joined lines over a Luzin family
---
## Definition

Let $X$ be the [Ψ-space of a Luzin family with separated initial
segments](../luzin-traces/index.md). In $X\times\mathbb R$ identify
$(n,n)$ with $(0,n)$ for each positive integer $n$, making no
other identifications. Give the resulting set $Y$ the quotient
topology and write $q$ for the quotient map.

Choose a countable dense set $D\subseteq Y$. Such a set exists
since $\mathbb N\times\mathbb Q$ is countable and dense in the
product. For each $d\in D$ adjoin a new point $d^*$. A set $U$
is open when $U\cap Y$ is open in $Y$ and $d^*\in U$ whenever
$d\in U\cap D$. Both requirements are preserved by arbitrary
unions and finite intersections, and hold for the empty set
and the whole space.

## Description

Every line over a natural number meets the line over zero after
identification. This makes the space [connected](connected.md).
Height still maps it continuously onto the real line, so it is
[not pseudocompact](pseudocompact.md).

The added points form a [countable dense set](separable.md) of
[isolated points](dense-isolated-points.md). The space is
[locally compact](locally-compact.md),
[first countable](first-countable.md) and
[pseudonormal](pseudonormal.md). The copy of $X$ at height zero
prevents [collectionwise Hausdorffness](collectionwise-hausdorff.md).
