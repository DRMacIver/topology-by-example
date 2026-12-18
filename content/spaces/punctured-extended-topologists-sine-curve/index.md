---
name: "Punctured extended topologist's sine curve"
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.PuncturedExtendedSineCurve
  module: TopologyByExample.Spaces.LocallyCompactPolishWave2
forms:
  subject: "the punctured extended topologist's sine curve"
---
## Definition
The **punctured extended topologist's sine curve** is the open subspace obtained by deleting the corner point $(1, 1)$ from the [extended topologist's sine curve](../extended-topologists-sine-curve/index.md):
$$X = \bigl\{(x, \sin(1/x)) : 0 < x \le 1\bigr\} \cup \bigl(\{0\} \times [-1, 1]\bigr) \cup \bigl([0, 1) \times \{1\}\bigr) \subseteq \mathbb{R}^2.$$

## Description
It is a [non-compact](compact.md), [locally compact](locally-compact.md), [completely metrizable](completely-metrizable.md), [path connected](path-connected.md) space with a [countable dispersion set](has-countable-dispersion-set.md) that is [not locally connected](locally-connected.md).
