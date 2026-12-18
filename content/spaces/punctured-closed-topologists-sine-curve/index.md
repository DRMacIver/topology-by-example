---
name: "Punctured closed topologist's sine curve"
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.PuncturedClosedSineCurve
  module: TopologyByExample.Spaces.LocallyCompactPolishWave2
forms:
  subject: "the punctured closed topologist's sine curve"
---
## Definition
The **punctured closed topologist's sine curve** is the open subspace obtained by deleting the right endpoint $(1, \sin 1)$ from the [closed topologist's sine curve](../closed-topologists-sine-curve/index.md):
$$X = \bigl\{(x, \sin(1/x)) : 0 < x < 1\bigr\} \cup \bigl(\{0\} \times [-1, 1]\bigr) \subseteq \mathbb{R}^2.$$

## Description
It is a [non-compact](compact.md), [locally compact](locally-compact.md), [completely metrizable](completely-metrizable.md), [connected](connected.md) space with a [countable dispersion set](has-countable-dispersion-set.md) that is [not path connected](path-connected.md) and [not totally path disconnected](totally-path-disconnected.md).
