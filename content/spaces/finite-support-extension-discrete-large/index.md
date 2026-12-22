---
name: "Finite-support extension of a discrete space of size 2^(2^𝔠)"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.DiscreteSupportExamples.instNontrivialLarge
lean:
  type: TopologyByExample.DiscreteSupportExamples.LargeSpace
  module: TopologyByExample.Spaces.DiscreteSupportExamples
forms:
  subject: the finite-support extension of a discrete space of cardinality $2^{2^{\mathfrak{c}}}$
---
## Definition

Let $Y$ be a discrete space of cardinality $2^{2^{\mathfrak{c}}}$ (realised as $\mathcal{P}(\mathcal{P}(\mathbb{R}))$ with the discrete topology) and form its [finite support extension](../../operators/finite-support-extension.md), adjoining to $Y$ one vertex for each finite subset of $Y$, including the empty set.

## Description

The space is [ultraconnected](ultraconnected.md), [semiregular](semiregular.md), [Alexandrov](alexandrov.md), and [anticompact](anticompact.md), has [cardinality greater than $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md), fails the [countable chain condition](countable-chain-condition.md), and is [not Lindelöf](lindelof.md) and [not countably compact](countably-compact.md).
