---
name: Gated slalom continuum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.GatedSlalom.Space
  module: TopologyByExample.Spaces.GatedSlalom
forms:
  subject: the gated slalom continuum
---
## Definition

Carry out the transfinite gated resolution over $\omega_1$ starting at stage $0$ from the [fuzzy slalom compactum](../fuzzy-slalom-compactum/index.md) $B$ rather than from $[0,1]^{\mathbb{R}}$, adding one Hilbert-cube block $[0,1]^{\mathbb{R}}$ at each countable ordinal to kill convergent sequences and extend binary colourings while preserving monotone projections and connectedness.

## Description

Because $B$ is compact, Hausdorff, connected, locally connected, $\sigma$-linked, non-separable, and embeds in $[0,1]^{\mathbb{R}}$, the resulting inverse limit is a [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), [locally connected](../../properties/locally-connected.md), [sequentially discrete](../../properties/sequentially-discrete.md) space of [cardinality $2^{\mathfrak{c}}$](../../properties/cardinality-2-to-c.md) that contains a copy of $\beta\mathbb{N}$, satisfies the [countable chain condition](../../properties/countable-chain-condition.md), and is [non-separable](../../properties/separable.md) via its continuous surjection onto $B$.
