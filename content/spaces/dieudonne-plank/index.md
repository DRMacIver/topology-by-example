---
name: "Dieudonné plank on the reals"
aliases: []
construction:
  operator: product
  args: [fortissimo-uncountable, countable-successor-ordinal]
lean:
  type: "TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})"
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle08
forms:
  subject: the Dieudonné plank on the reals
---
## Definition

The **Dieudonné plank on the reals** is the product $T = F \times [0, \omega]$, where $F$ is
the [fortissimo space on the reals](../fortissimo-uncountable/index.md) and
$[0, \omega] = \mathbb{N} \cup \{\omega\}$ has its
[order topology](../countable-successor-ordinal/index.md). In $F = \mathbb{R} \cup \{p\}$,
each real point is isolated and the neighbourhoods of $p$ are the sets containing $p$ with
countable complement. In $[0, \omega]$, each natural number is isolated and the neighbourhoods
of $\omega$ are the sets containing $\omega$ with finite complement. The point $(p, \omega)$
is the *corner* of $T$.

## Description

The space $F$ is [Lindelöf](../../families/fortissimo-spaces/values/lindelof.md) and
$[0, \omega]$ is [compact](../../families/countable-ordinal-spaces/values/compact.md), so $T$
is Lindelöf, by the theorem that
[the product of a Lindelöf space and a compact space is Lindelöf](../../theorems/product-lindelof-compact-factor.md).
Removing the corner leaves an open subspace that is
[not normal](results/deleted-plank-not-normal.md), so $T$ is
[not completely normal](completely-normal.md). Replacing the underlying set $\mathbb{R}$ of the
fortissimo factor by the countable ordinals gives the
[Dieudonné plank on the first uncountable ordinal](../dieudonne-plank-aleph-one/index.md).
