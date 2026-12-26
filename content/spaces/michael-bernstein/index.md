---
name: Concentrated Michael modification mapping onto integer sequence space
aliases: [Bernstein modification of integer sequence space]
family: michael-modifications
hypothesis: [nonempty, metrizable, second-countable, perfect, zero-dimensional, dense-retained, dense-isolated, large, concentrated, small-compacts, onto]
hypothesis_phrase: '$X$ is nonempty, perfect, zero-dimensional, second countable and metrizable, $D$ is dense with only countable compact subsets, $L\setminus D$ is dense of size $\mathfrak c$, $L$ is concentrated on $D$ and a continuous map on $X$ sends $D\cup L$ onto $\mathbb Z^{\mathbb N}$'
witness:
  X: 'ℕ → ℤ'
  D: 'TopologyByExample.MichaelModification.bernD'
  L: 'TopologyByExample.MichaelModification.bernL'
witness_proofs:
  dense-retained: TopologyByExample.MichaelModification.bern_dense.1
  dense-isolated: TopologyByExample.MichaelModification.bern_dense.2
  large: TopologyByExample.MichaelModification.bern_large
  concentrated: TopologyByExample.MichaelModification.bern_concentrated
  small-compacts: TopologyByExample.MichaelModification.bern_small
  onto: TopologyByExample.MichaelModification.bern_covers
example: 'a Bernstein partition of $\mathbb Z^{\mathbb N}$'
example_name: 'the Bernstein modification of integer sequence space'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.MichaelProfiles
forms:
  subject: 'a concentrated Michael modification mapping onto integer sequence space'
---
## Definition

Let $X$ be a nonempty zero-dimensional second-countable metrizable
space without isolated points. Take a dense $D\subseteq X$ with
only countable compact subsets and a set $L$ concentrated on $D$
such that $L\setminus D$ is dense of cardinality $\mathfrak c$.
Suppose a continuous map $X\to\mathbb Z^{\mathbb N}$ sends $D\cup L$
onto $\mathbb Z^{\mathbb N}$. Form the
[Michael modification](../../families/michael-modifications/index.md)
$M(D,L)$.

For an example use the product $X=\mathbb Z^{\mathbb N}$ of countably
many discrete spaces. Take a [Bernstein partition](results/partition.md)
of $X$ into $D$ and $L$, with $L$ of size $\mathfrak c$.
Thus both sets meet every uncountable closed subset of $X$.
They are dense, since every nonempty open set contains a cylinder
specified by finitely many coordinates, and this cylinder is closed
and uncountable. Every compact subset of $D$ is closed in $X$ and
misses $L$, so is countable. Likewise the complement of any open
neighbourhood of $D$ is countable. The identity map gives the
required surjection.

## Description

The modification is
[Lindelöf](../../families/michael-modifications/values/lindelof.md)
but [fails the Menger property](../../families/michael-modifications/values/not-menger.md).
It has a [clopen base](../../families/michael-modifications/values/zero-dimensional.md)
and a [$G_\delta$-diagonal](../../families/michael-modifications/values/gdelta-diagonal.md).
Its retained part is [closed](../../families/michael-modifications/results/retained.md)
but [not a $G_\delta$](../../families/michael-modifications/values/not-gdelta-space.md).
