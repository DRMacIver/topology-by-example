---
name: "Dieudonné plank on the reals"
aliases: []
construction:
  operator: product
  args: [fortissimo-uncountable, countable-successor-ordinal]
lean:
  type: "TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})"
  module: TopologyByExample.Spaces.DieudonnePlank
forms:
  subject: the Dieudonné plank on the reals
---
## Definition

The **Dieudonné plank on the reals** is the product $T=F\times[0,\omega]$,
where $F$ is the [fortissimo space on the reals](../fortissimo-uncountable/index.md)
and $[0,\omega]=\mathbb N\cup\{\omega\}$ has its
[order topology](../countable-successor-ordinal/index.md).
In $F=\mathbb R\cup\{p\}$ each real point is isolated and neighbourhoods of
$p$ have countable complement. In the ordinal factor, each natural number is
isolated and neighbourhoods of $\omega$ have finite complement. The point
$(p,\omega)$ is the corner.

Replacing the real carrier of the Fortissimo factor by the countable ordinals
gives the [Dieudonné plank on the first uncountable ordinal](../dieudonne-plank-aleph-one/index.md).

## Description

The space $F$ is [Lindelöf](../../families/fortissimo-spaces/values/lindelof.md) and
$[0, \omega]$ is [compact](../../families/countable-ordinal-spaces/values/compact.md), so the plank
is Lindelöf, by the theorem that
[the product of a Lindelöf space and a compact space is Lindelöf](../../theorems/product-lindelof-compact-factor.md).
Removing the corner leaves an open subspace that is
[not normal](results/deleted-plank-not-normal.md). Hence the plank is
[not completely normal](completely-normal.md).
