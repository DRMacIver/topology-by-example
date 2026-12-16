---
name: Countable power of an uncountable discrete space
aliases: ['Baire space of weight continuum', '$B(\mathfrak{c})$', '$B(\kappa)$', generalised Baire space]
cross_ids:
  steen-seebach: [104]
  pi-base: S000102
construction:
  operator: countable-power
  args: [discrete-reals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "ℕ → WithDiscreteTopology ℝ"
  module: TopologyByExample.Spaces.Polish.Bundle01
forms:
  subject: the countable power of an uncountable discrete space
---
## Definition

Let $D$ be an uncountable set with the
[discrete topology](../discrete-reals/index.md), for instance the real line
$\mathbb{R}$ with the discrete topology. The space $D^{\mathbb{N}}$ is the
[countable power](../../operators/countable-power.md) of $D$: the set of all
sequences in $D$, with the product topology. For a finite sequence
$s = (s_0, \dots, s_{n-1})$ in $D$ let
$N_s = \{x : x_k = s_k \text{ for } k < n\}$; these open and closed sets form a
base, as for the [Baire space](../baire-space/index.md) $\mathbb{N}^{\mathbb{N}}$.
When $D$ has cardinality $\kappa$ the space is the *Baire space of weight* $\kappa$,
written $B(\kappa)$.

## Description

For $D = \mathbb{R}$ the topology is
[given by the Baire metric](results/baire-metric.md): $d(x, y) = 2^{-n}$ for
$x \ne y$, where $n$ is the first index at which $x$ and $y$ differ. This metric
is [an ultrametric](results/ultrametric.md). The space is
[completely metrizable](../../theorems/countable-power-completely-metrizable.md) and
[zero-dimensional](../../theorems/countable-power-zero-dimensional.md), like
$\mathbb{N}^{\mathbb{N}}$, but, since $D$ is uncountable, it is
[not separable](../../theorems/countable-power-separable.md) and
[not Lindelöf](../../theorems/countable-power-lindelof.md). It does not even have
the [countable chain condition](../../theorems/countable-power-countable-chain-condition.md),
the sets $N_{(a)}$, $a \in D$, being uncountably many disjoint nonempty open sets.
So a completely metrizable space need not be separable.
