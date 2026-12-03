---
name: The original fourteen-set example
cross_ids:
  steen-seebach:
  - 32
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.ClosureComplementSubsets.nonempty_original
lean:
  type: TopologyByExample.ClosureComplementSubsets.OriginalSpace
  module: TopologyByExample.Spaces.ClosureComplementOriginal
references:
- source: steen-seebach-2e
  locator: Example 32, item 9, pp. 61–62, Figure 12
forms:
  subject: the original fourteen-set example
---
## Definition

The space is the subset
$$A = \{1/n : n \in \mathbb{N},\, n \ge 1\} \cup (2, 3) \cup (3, 4) \cup \{9/2\} \cup [5, 6] \cup \bigl(\mathbb{Q} \cap [7, 8)\bigr)$$
of $\mathbb{R}$ with the subspace topology inherited from $\mathbb{R}$.

## Description

Iterating closure and complement in $\mathbb{R}$ starting from $A$ produces [exactly fourteen distinct subsets](../../theorems/fourteen-closure-complement-sets.md). As a subspace of $\mathbb{R}$, $A$ is [metrizable](metrizable.md) and [σ-compact](sigma-compact.md), has [cardinality $\mathfrak{c}$](cardinality-c.md), and [has an isolated point](has-isolated-point.md) (so it is of second category, since [spaces with an isolated point are of second category](../../theorems/isolated-point-implies-second-category.md)). However, it is [not Baire](baire.md) — and therefore not completely metrizable, since [completely metrizable spaces are Baire](../../theorems/completely-metrizable-implies-baire.md) — as well as [not connected](connected.md), [not locally connected](locally-connected.md), and [not totally path-disconnected](totally-path-disconnected.md).
