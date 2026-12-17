---
name: Uniform cone over the one-point compactification of Todorčević’s strong S-space
construction: base
requires:
- bounding-number-aleph-one
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.TodorcevicStrongSCone.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.TodorcevicStrongSCone.nontrivial
lean:
  type: TopologyByExample.TodorcevicStrongSCone.Space
  module: TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
references:
- source: todorcevic-1989-partition
  locator: Section 7
forms:
  subject: the uniform cone over the one-point compactification of Todorčević’s strong
    S-space
---
## Definition

Assume [$\mathfrak{b} = \aleph_1$](../../axioms/bounding-number-aleph-one.md) and let $K$ be the [one-point compactification of Todorčević’s strong S-space](../one-point-todorcevic-strong-s/index.md). The **uniform cone over $K$** is the quotient space $(K \times [0, 1]) / (K \times \{0\})$ obtained by collapsing the bottom face to a single apex.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), [hereditarily separable](../../properties/hereditarily-separable.md), [Fréchet–Urysohn](../../properties/frechet-urysohn.md), of [cardinality at most continuum](../../properties/cardinality-at-most-c.md), and of [weight at most continuum](../../properties/weight-at-most-c.md), yet is [not first countable](../../properties/first-countable.md) and [not completely normal](../../properties/completely-normal.md).
