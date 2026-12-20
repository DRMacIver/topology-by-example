---
name: Nonhomogeneous Polish Lipham cone
construction: base
requires: [vidnyanszky-coanalytic-induction]
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamPolishCone.profile
    lean_proof: '@Nontrivial.to_nonempty _ (TopologyByExample.LiphamPolishCone.profile required_pos_vidnyanszky_2d_coanalytic_2d_induction).nt'
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.LiphamPolishCone.profile
    lean_proof: (TopologyByExample.LiphamPolishCone.profile required_pos_vidnyanszky_2d_coanalytic_2d_induction).nt
lean:
  type: TopologyByExample.LiphamPolishCone.Example required_pos_vidnyanszky_2d_coanalytic_2d_induction
  module: TopologyByExample.Spaces.LiphamCategoryModels
forms:
  subject: the nonhomogeneous Polish Lipham cone
---
## Definition

Assume [Vidnyánszky's coanalytic induction principle](../../axioms/vidnyanszky-coanalytic-induction.md).
Take the [Polish biconnected space](../polish-biconnected-vl/index.md) $M$ with
its specified complete metric, and choose a point $p$ outside its countable
set $K$ of marks. Let $F=R^{\mathbb N}$, where $R$ is the
[Rubin–Schori–Walsh space](../rsw-space/index.md).

Use the [cone blow-up](../../operators/baire-lipham-cone.md) of this particular
$M$ at $p$ with fibre $F$. Thus in the product of $M$ and the
[uniform-height cone](../../operators/uniform-cone.md) over $F$, take the union
of the graph of $x\mapsto\gamma(d(x,p))$ on $M\setminus\{p\}$ with
$\{p\}\times(F\times\{1\})$, using the oscillating curve $\gamma$ of the
cone construction.

## Description

The space is [separable](separable.md), [completely metrizable](completely-metrizable.md)
and [biconnected](biconnected.md), with [no dispersion point](has-dispersion-point.md).
The dimension of subspaces near the fibre prevents [homogeneity](homogeneous.md).
