---
name: Boolean group on a sparse tower
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Alpha.TowerGroup.Carrier required_pos_ch
  module: TopologyByExample.Spaces.AlphaTwoKExamples
forms:
  subject: the Boolean group on a sparse tower
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md).
Take the underlying set $B$ of the
[Michael modification of a sparse tower](../michael-sparse-tower/index.md),
with the ordinary subspace topology from $2^{\mathbb N}$. Thus $B$
consists of the members of a sparse tower of length $\omega_1$
together with all finite subsets of $\mathbb N$, represented by
their characteristic functions.

Use Okunev's group $H(B)$ of restrictions to $B$ of functions
$2^{\mathbb N}\to\mathbb Z/2\mathbb Z$ depending on finitely many
coordinates. Give it pointwise addition and the topology of pointwise
convergence with discrete target.

## Description

This [countable](countable.md) [topological group](admits-topological-group-structure.md)
is [dense in the compact group](results/density.md)
$(\mathbb Z/2\mathbb Z)^B$. It is
[strictly Fréchet–Urysohn](strictly-frechet-urysohn.md), hence has
[$\alpha_2$](../../theorems/strictly-frechet-urysohn-implies-alpha-2.md),
yet [fails $\alpha_{1.5}$](alpha-1-5.md).

Every [nonempty countable power](results/countable-powers.md)
has the same gap, and all countable powers have the
[Ramsey property](results/ramsey.md).
Every [uncountable power](results/uncountable-powers.md)
fails even $\alpha_4$.
