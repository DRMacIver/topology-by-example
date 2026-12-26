---
name: Boolean group of coordinate characters
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BooleanCharacterGroup.Space
  module: TopologyByExample.Spaces.BooleanCharacterFan
forms:
  subject: the Boolean group of coordinate characters
---
## Definition

Give the two-element group $D=\mathbb{Z}/2\mathbb{Z}$ the discrete
topology and let $K=D^{\mathbb{N}}$ with the product topology.
For each $i\in\mathbb{N}$ let $p_i:K\to D$ be the coordinate projection
$p_i(z)=z(i)$.

Let $G$ consist of the finite sums of the $p_i$, including the empty
sum. These functions form a group under pointwise addition, since
each is its own inverse. They are additive because the projections
are additive and $D$ is abelian. They are also
[continuous](results/characters.md).

Give $G$ the subspace topology from the product $D^K$. Thus a basic
neighbourhood of $g\in G$ consists of all $h\in G$ agreeing with $g$
on a given finite set of points of $K$.

## Description

This [countable](countable.md) [Hausdorff](t2.md)
[topological group](admits-topological-group-structure.md) has
[no isolated points](has-isolated-point.md), yet
[every convergent sequence is eventually equal to its limit](sequentially-discrete.md).

It cannot have [countable $\pi$-character](../../properties/countable-pi-character.md).
Otherwise it would be
[first countable](../../theorems/group-countable-pi-character-implies-first-countable.md)
and hence [Fréchet–Urysohn](../../theorems/first-countable-implies-frechet-urysohn.md).
A sequentially discrete Fréchet–Urysohn space is
[discrete](../../theorems/sequentially-discrete-frechet-urysohn-implies-discrete.md),
whereas even the zero character is not isolated.

A finite choice from each set suffices for
[countable fan tightness](countable-fan-tightness.md).
Restricting the choice to [one point from each set](countable-strong-fan-tightness.md)
can fail, as differences of projections in disjoint blocks of coordinates show.
