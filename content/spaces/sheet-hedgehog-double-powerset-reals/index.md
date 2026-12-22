---
name: 'Hedgehog wedge of $\mathcal{P}(\mathcal{P}(\mathbb{R}))$ copies of rationally tilted sheets'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.SheetHedgehog.Space (Set (Set ℝ))"
  module: TopologyByExample.Spaces.SheetQuotient
forms:
  subject: 'the hedgehog wedge of $\mathcal{P}(\mathcal{P}(\mathbb{R}))$ copies of rationally tilted sheets'
---
## Definition

Take $\mathcal{P}(\mathcal{P}(\mathbb{R}))$ disjoint copies of the [rationally tilted sheets of the Knaster–Kuratowski fan](../rationally-tilted-sheets/index.md)
$S$, identify their dispersion points $a$ to a single apex, and equip the resulting wedge with the
hedgehog metric: distances within the same arm agree with the metric of $S$, while the distance
between points $x$ and $y$ on distinct arms is $d(x, a) + d(y, a)$.
