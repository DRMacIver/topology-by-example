---
name: Peano extension of Pol's compactum
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
  lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.PeanoPol.nontrivial"
- condition: nontrivial
  status: lean
  lean: TopologyByExample.PeanoPol.nontrivial
lean:
  type: TopologyByExample.PeanoPol.Space
  module: TopologyByExample.Spaces.PeanoPol
forms:
  subject: the Peano extension of Pol's compactum
---
## Definition

Choose a continuous surjection $q$ of the Cantor set $C\subseteq[0,1]$ onto [Pol's compactum](../pol-compactum/index.md) $K$ and an embedding $e$ of $K$ into the Hilbert cube. Extend the real coordinates of $e\circ q$ continuously to $[0,1]$, obtaining $E:[0,1]\to\mathbb R^{\mathbb N}$. Write $d(t)=\operatorname{dist}(t,C)$. The **Peano extension of Pol's compactum** is the image of the interval under
$$
t\longmapsto \bigl(d(t),t d(t),E(t)\bigr).
$$
The points with first coordinate zero form a copy of $K$. Elsewhere division of the second coordinate by the first recovers $t$.

## Description

The image is a [compact](compact.md) [metrizable](metrizable.md) space that is [path connected](path-connected.md) and [locally connected](locally-connected.md). Like $K$, it is [weakly infinite-dimensional](weakly-infinite-dimensional.md) and fails to be [countable-dimensional](countable-dimensional.md).
