---
name: One-point compactification of the Wilansky ultrafilter space
construction:
  operator: one-point-compactification
  args: [wilansky-ultrafilter-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: OnePoint TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle03
forms:
  subject: the one-point compactification of the Wilansky ultrafilter space
---
## Definition

The [one-point compactification](../../operators/one-point-compactification.md) of the [Wilansky ultrafilter space](../wilansky-ultrafilter-space/index.md).

## Description

Although the Wilansky ultrafilter space has unique sequential limits, every closed compact subset meets $\mathbb{N}$ in a finite set, so in its one-point compactification the sequence of natural numbers converges both to $\omega_0$ and to $\infty$. This shows that unique sequential limits are not preserved by one-point compactification.
