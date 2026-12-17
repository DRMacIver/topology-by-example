---
name: Dieudonné plank on the first uncountable ordinal
aliases: []
cross_ids:
  pi-base: S000191
construction:
  operator: product
  args: [fortissimo-aleph-one, countable-successor-ordinal]
lean:
  type: TopologyByExample.DieudonnePlankCardinality.AlephOnePlank
  module: TopologyByExample.Spaces.DieudonnePlankCardinality
forms:
  subject: the Dieudonné plank on the first uncountable ordinal
references:
- {source: pi-base, locator: S000191}
---
## Definition

The **Dieudonné plank on the first uncountable ordinal** is the product
$F \times [0, \omega]$, where $F$ is the
[fortissimo space of cardinality $\aleph_1$](../fortissimo-aleph-one/index.md) and
$[0, \omega] = \mathbb{N} \cup \{\omega\}$ has its
[order topology](../countable-successor-ordinal/index.md). Thus $F$ consists of the countable
ordinals $[0, \omega_1)$ together with an extra point $p$; each ordinal is isolated, and the
neighbourhoods of $p$ are the sets containing $p$ with countable complement. In $[0, \omega]$,
each natural number is isolated, and the neighbourhoods of $\omega$ are the sets containing
$\omega$ with finite complement. The point $(p, \omega)$ is the *corner* of the plank.

## Description

The space has [cardinality $\aleph_1$](results/cardinality.md). Its factor $F$ is
[Lindelöf](../../families/fortissimo-spaces/values/lindelof.md) and $[0, \omega]$ is
[compact](../../families/countable-ordinal-spaces/values/compact.md), so the product is
Lindelöf by the theorem that
[the product of a Lindelöf space and a compact space is Lindelöf](../../theorems/product-lindelof-compact-factor.md).
However, it is [not completely normal](completely-normal.md): deleting its corner
$(p, \omega)$ leaves a subspace that is not normal.
