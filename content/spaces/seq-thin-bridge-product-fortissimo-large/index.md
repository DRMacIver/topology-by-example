---
name: 'Sequentially discrete thin bridge product over the one-point Lindelöfisation of $\mathcal{P}(\mathcal{P}(\mathbb{R}))$'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "⟨TopologyByExample.PortProduct.glue _ _ (Classical.arbitrary _, Classical.arbitrary _)⟩"}
lean:
  type: TopologyByExample.SeqThinFamily.SeqThinFortissimoLargeMeagre
  module: TopologyByExample.Spaces.SeqThinFamily
forms:
  subject: 'the sequentially discrete thin bridge product over the one-point Lindelöfisation of $\mathcal{P}(\mathcal{P}(\mathbb{R}))$'
---
## Definition

Let $C$ be [the sequentially discrete thin bridge tree](../seq-thin-bridge-tree/index.md) with its countable closed discrete set $P$ of global apex ports, and let $X$ be the one-point Lindelöfisation $X$ of a discrete set of cardinality $2^{2^{\mathfrak{c}}}$, where every element of $\mathcal{P}(\mathcal{P}(\mathbb{R}))$ is isolated and the point at infinity has cocountable open neighbourhoods. Form the quotient space $Y$ of $C \times X$ obtained by collapsing each fibre $\{p\} \times X$ ($p \in P$) to a single point.

## Description

The space $Y$ is [Hausdorff](t2.md), [regular](regular.md), [normal](normal.md), [paracompact](paracompact.md), [Lindelöf](lindelof.md), fails the [countable chain condition](countable-chain-condition.md), [sequentially discrete](sequentially-discrete.md), [biconnected](biconnected.md), has a [countable dispersion set](has-countable-dispersion-set.md) and no [dispersion point](has-dispersion-point.md), is [not of second category](second-category.md), [contains $\beta\mathbb{N}$](contains-beta-nat.md), and has [cardinality strictly greater than $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md).
