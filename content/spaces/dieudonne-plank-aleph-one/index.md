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

The **Dieudonné plank on the first uncountable ordinal** is $F\times[0,\omega]$, where $F$ is the [fortissimo space of cardinality $\aleph_1$](../fortissimo-aleph-one/index.md). Thus $F$ consists of the ordinals below $\omega_1$ and a new point $p$; each ordinal is isolated, and neighbourhoods of $p$ have countable complement. The second factor has its order topology: the natural numbers are isolated and the neighbourhoods of $\omega$ have finite complement.

## Description

The space is [not completely normal](completely-normal.md): deleting its corner $(p,\omega)$ leaves a nonnormal subspace.
