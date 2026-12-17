---
name: Sum of four real lines
cross_ids:
  steen-seebach: [32]
construction:
  operator: sum
  args: [punctured-open-interval, punctured-open-interval]
lean:
  type: (ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)
  module: TopologyByExample.Spaces.ClosureComplementComplement
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
forms:
  subject: the sum of four real lines
---
## Definition

The **sum of four real lines** is the disjoint topological sum $(\mathbb{R} \sqcup \mathbb{R}) \sqcup (\mathbb{R} \sqcup \mathbb{R})$ of four copies of the real line with its Euclidean topology, formed as the disjoint sum of two copies of the [punctured open interval](../punctured-open-interval/index.md).

## Description

As a finite disjoint sum of copies of $\mathbb{R}$, the space is [completely metrizable](../../theorems/sum-completely-metrizable.md), [second countable](../../theorems/sum-second-countable.md), [σ-compact](../../theorems/sum-sigma-compact.md), [weakly locally compact](../../theorems/sum-weakly-locally-compact.md), and [locally injectively path connected](../../theorems/sum-locally-injectively-path-connected.md), with [cardinality continuum](../../theorems/sum-cardinality-c.md), while it is [not connected](../../theorems/sum-not-connected.md) and [not compact](../../theorems/sum-compact.md). In Kuratowski's closure–complement problem, it is [homeomorphic to the real subspace $(-\infty, 2) \cup (4, 5) \cup (6, 7) \cup (8, \infty)$](results/complement-closed-interior-closure.md), which arises as the complement of the closure of the interior of the closure of the [real subset generating fourteen distinct sets](../../theorems/fourteen-closure-complement-sets.md).
