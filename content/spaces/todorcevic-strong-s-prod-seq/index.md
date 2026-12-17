---
name: Product of the one-point compactification of Todorčević’s strong S-space with $\omega + 1$
construction: base
requires: [bounding-number-aleph-one]
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.TodorcevicStrongSProdSeq.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.TodorcevicStrongSProdSeq.nontrivial
lean:
  type: TopologyByExample.TodorcevicStrongSProdSeq.Space
  module: TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
references:
  - source: todorcevic-1989-partition
    locator: Chapter 0 and §6
forms:
  subject: the product of the one-point compactification of Todorčević’s strong S-space with $\omega + 1$
---
## Definition

Assume [$\mathfrak{b} = \aleph_1$](../../axioms/bounding-number-aleph-one.md) and let $\alpha(S)$ be the [one-point compactification of Todorčević’s strong S-space](../one-point-todorcevic-strong-s/index.md). This space is the product $\alpha(S) \times (\omega + 1)$ with a convergent sequence.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [scattered](../../properties/scattered.md), [zero-dimensional](../../properties/zero-dimensional.md), [separable](../../properties/separable.md), [hereditarily separable](../../properties/hereditarily-separable.md), [Fréchet–Urysohn](../../properties/frechet-urysohn.md), of [cardinality at most continuum](../../properties/cardinality-at-most-c.md), and of [weight at most continuum](../../properties/weight-at-most-c.md), yet is [not first countable](../../properties/first-countable.md) and [not completely normal](../../properties/completely-normal.md).
