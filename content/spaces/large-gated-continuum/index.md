---
name: Large gated continuum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.GatedBig.Space
  module: TopologyByExample.Spaces.GatedBig
forms:
  subject: the large gated continuum
---
## Definition

Carry out the transfinite gated resolution over $\omega_1$ using blocks $[0,1]^{\mathcal{P}(\mathbb{R})}$ of cardinality $2^{2^{\mathfrak{c}}}$ at stage $0$ and at every countable ordinal stage. At each successor stage, tests are indexed by $(\mathbb{N} \to \mathcal{P}(\mathbb{R})) \times \mathbb{R}$ and auxiliary coordinates by $(\mathbb{N} \to \mathcal{P}(\mathbb{R})) \times \mathbb{N}$, so each countable projection $r : \mathbb{N} \to \mathcal{P}(\mathbb{R})$ receives its own independent countable auxiliary cube for gating.

## Description

Because the ambient parameter product is a Tychonoff cube $[0,1]^\kappa$ satisfying the countable chain condition and the parametrisation pulls back every nonempty open set to a set with nonempty interior, the limit is a [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), [locally connected](../../properties/locally-connected.md), [sequentially discrete](../../properties/sequentially-discrete.md) space satisfying the [countable chain condition](../../properties/countable-chain-condition.md), containing a copy of $\beta\mathbb{N}$, and of cardinality strictly greater than $2^{\mathfrak{c}}$ (hence [non-separable](../../properties/separable.md)).
