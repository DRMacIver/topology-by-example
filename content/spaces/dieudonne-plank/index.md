---
name: "Dieudonné plank"
aliases: ['$[0, \omega_1] \times [0, \omega]$ with the Dieudonné topology']
cross_ids:
  pi-base: S000191
construction:
  operator: product
  args: [fortissimo-uncountable, countable-successor-ordinal]
lean:
  type: "TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})"
  module: TopologyByExample.Spaces.DieudonnePlank
forms:
  subject: the Dieudonné plank
---
## Definition

The **Dieudonné plank** is the product $T = F \times [0, \omega]$ of the
[fortissimo space](../fortissimo-uncountable/index.md) $F$ on an uncountable set $X$ and the
[ordinal space](../countable-successor-ordinal/index.md) $[0, \omega] = \mathbb{N} \cup \{\omega\}$.
In $F = X \cup \{p\}$ every point of $X$ is isolated and the neighbourhoods of $p$ are the sets
containing $p$ with countable complement; in $[0, \omega]$ every natural number is isolated and
the neighbourhoods of $\omega$ are the sets containing $\omega$ and all but finitely many natural
numbers. Its *corner* is the point $(p, \omega)$. Taking for $X$ the set $\omega_1$ of countable
ordinals, and writing $\omega_1$ for $p$, the plank has the points $(x, k)$ with $x \le \omega_1$ and
$k \le \omega$.

## Description

The space $F$ is [Lindelöf](../../families/fortissimo-spaces/values/lindelof.md) and
$[0, \omega]$ is [compact](../../families/countable-ordinal-spaces/values/compact.md), so the plank
is Lindelöf, by the theorem that
[the product of a Lindelöf space and a compact space is Lindelöf](../../theorems/product-lindelof-compact-factor.md).
Removing the corner leaves an open subspace. For $X = \mathbb{R}$ it is
[not normal](results/deleted-plank-not-normal.md), and for $X = \omega_1$ it is the
[deleted Dieudonné plank](../deleted-dieudonne-plank/index.md), which is
[not normal](../deleted-dieudonne-plank/normal.md) either. So the plank is
[not completely normal](completely-normal.md).
