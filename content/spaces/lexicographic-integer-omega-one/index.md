---
name: Lexicographically ordered integer power over the countable ordinals
aliases: [lexicographic integer omega-one power]
cross_ids:
  pi-base: S000214
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LexicographicIntegerOmegaOne
  module: TopologyByExample.Spaces.LexicographicIntegerOmegaOne
forms:
  subject: the lexicographically ordered integer power over the countable ordinals
references:
  - {source: pi-base, locator: S000214}
---
## Definition

The underlying set is $\mathbb Z^{\omega_1}$, the functions from the countable ordinals to the integers. For distinct functions $f,g$, write $f<g$ when $f(\alpha)<g(\alpha)$ at their first differing coordinate $\alpha$. Equip this set with the order topology.

## Description

For $x\in\mathbb Z^{\omega_1}$ and $\alpha<\omega_1$, let $C_\alpha(x)$ be the set of functions agreeing with $x$ at all coordinates below $\alpha$. These sets form a [clopen neighbourhood base](zero-dimensional.md). They give a [paracompact](paracompact.md) [Baire space](baire.md) in which [every compact subset is finite](anticompact.md), although [no point is isolated](scattered.md).
