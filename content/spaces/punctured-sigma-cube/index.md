---
name: 'Punctured $\Sigma$-product of $[0, 1]^{\mathfrak{c}}$'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PuncturedSigmaCube.Space
  module: TopologyByExample.Spaces.FrontierSpaces5
forms:
  subject: 'the punctured $\Sigma$-product of $[0, 1]^{\mathfrak{c}}$'
---
## Definition

Let $\Lambda = \{0, 1\}^{\mathbb{N}}$ be an index set of cardinality $\mathfrak{c}$, and let $Q = [0, 1]^{\Lambda}$ be the corresponding Tychonoff cube with the product topology. For $x \in Q$, write $\operatorname{supp}(x) = \{i \in \Lambda : x(i) \ne 0\}$ for its support. The **punctured $\Sigma$-product of $[0, 1]^{\mathfrak{c}}$** is the subspace
$$
X = \{x \in Q : \operatorname{supp}(x) \text{ is countable and } \operatorname{supp}(x) \ne \emptyset\}
$$
obtained by removing the zero point $0$ from the $\Sigma$-product of $[0, 1]^{\Lambda}$, equipped with the subspace topology inherited from $Q$.

## Description

This space is [Tychonoff](tychonoff-space.md), [locally path connected](locally-path-connected.md), and [pseudocompact](pseudocompact.md), and has [countable strong fan tightness](countable-strong-fan-tightness.md), but is [not countably paracompact](countably-paracompact.md).
