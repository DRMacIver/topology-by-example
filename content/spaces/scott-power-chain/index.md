---
name: Continuum power of the Sierpiński space under a Scott chain
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ScottPowerChain.Point
  module: TopologyByExample.Spaces.UpperChain.ScottPower
forms:
  subject: the continuum power of the Sierpiński space under a Scott chain
---
## Definition

Let $I=\mathcal P(\mathbb N)$ and let $K=\mathcal P(I)$ carry the topology
of the [continuum power of the Sierpiński space](../sierpinski-continuum-power/index.md).
Its basic open sets are the sets of all supersets of a given finite subset
of $I$. Take a disjoint copy of the [Scott chain](../nat-top-scott/index.md)
$T=\mathbb N\cup\{\top\}$ with nonempty open sets
$$
R_n=\{m\in\mathbb N:m\ge n\}\cup\{\top\},\qquad n\in\mathbb N.
$$

On $X=K\cup T$ take the open sets to be the open subsets of $T$ together
with all $V\cup T$ for $V$ open in $K$. These sets are closed under
finite intersections and arbitrary unions. The subspaces $K$ and $T$
have their original topologies, with $K$ closed and $T$ open.

## Description

The chain supplies a [countable $\pi$-base](countable-pi-weight.md).
The closed subspace $K$ supplies [a copy of $\beta\mathbb N$](contains-beta-nat.md)
and witnesses the [failure of $\alpha_4$](alpha-4.md).
The space is [compact](compact.md), [compactly generated](k2-space.md)
and [pseudoradial](pseudoradial.md).
