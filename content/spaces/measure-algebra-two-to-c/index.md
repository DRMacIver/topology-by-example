---
name: 'Stone space of the measure algebra on $\{0, 1\}^{2^{\mathfrak{c}}}$'
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.MeasureAlgebraTwoToC.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.MeasureAlgebraTwoToC.nontrivial
lean:
  type: TopologyByExample.MeasureAlgebraTwoToC.Space
  module: TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
references:
  - source: encyclopedia-general-topology
    locator: Extremally disconnected spaces
  - source: handbook-set-theoretic-topology
    locator: Chapter 22 (Gardner and Pfeffer)
forms:
  subject: 'the Stone space of the measure algebra on $\{0, 1\}^{2^{\mathfrak{c}}}$'
---
## Definition

Endow the product space $\{0, 1\}^{\mathcal{P}(\mathbb{R})}$ with the product fair-coin probability measure $\mu$, let $\mathcal{M}$ be the Boolean algebra of measurable subsets modulo $\mu$-null sets, and let $X$ be the Stone space of ultrafilters on $\mathcal{M}$.

## Description

The Stone space $X$ is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [extremally disconnected](../../properties/extremally-disconnected.md), [zero-dimensional](../../properties/zero-dimensional.md), and satisfies the [countable chain condition](../../properties/countable-chain-condition.md), yet it is [not separable](../../properties/separable.md) and has [weight exceeding the continuum](../../properties/weight-at-most-c.md) because the $2^{\mathfrak{c}}$ independent coordinate cylinders yield $2^{\mathfrak{c}}$ distinct clopen sets.
