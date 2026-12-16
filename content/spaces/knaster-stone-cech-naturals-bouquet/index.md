---
name: Knaster–Kuratowski bouquet over βℕ
aliases: []
cross_ids: {}
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ListWedge.BetaBouquet
  module: TopologyByExample.Spaces.CompactHausdorff.Bundle13
forms:
  subject: the Knaster–Kuratowski bouquet over βℕ
---
## Definition

The space is the Knaster–Kuratowski bouquet $B(\beta\mathbb{N})$ over the [Stone–Čech compactification of the natural numbers](../stone-cech-naturals/index.md), defined as for the [bouquet over the Tychonoff plank](../knaster-tychonoff-plank-bouquet/index.md) with $\beta\mathbb{N}$ in place of the plank: a copy of the [Knaster–Kuratowski fan](../knaster-kuratowski-fan/index.md) is attached at each point of $\beta\mathbb{N}$ by one foot point, and the apices of all the copies are identified to one apex.

## Description

The apex is a [dispersion point](has-dispersion-point.md). The space is [Tychonoff](completely-regular.md), [paracompact](paracompact.md) and [realcompact](realcompact.md), has [cardinality $2^{\mathfrak c}$](cardinality-2-to-c.md), and [contains $\beta\mathbb{N}$](contains-beta-nat.md) as a closed subspace.
