---
name: Complement of the fourteen-set example
cross_ids:
  steen-seebach:
  - 32
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.ClosureComplementSubsets.nonempty_complement
lean:
  type: TopologyByExample.ClosureComplementSubsets.ComplementSpace
  module: TopologyByExample.Spaces.ClosureComplementComplement
references:
- source: steen-seebach-2e
  locator: Example 32, item 9, pp. 61–62, Figure 12
forms:
  subject: the complement of the fourteen-set example
---
## Definition

The space is $\mathbb{R} \setminus A$ with the subspace topology inherited from $\mathbb{R}$, where
$$A = \{1/n : n \in \mathbb{N},\, n \ge 1\} \cup (2, 3) \cup (3, 4) \cup \{9/2\} \cup [5, 6] \cup \bigl(\mathbb{Q} \cap [7, 8)\bigr).$$

## Description

The space is the complement in $\mathbb{R}$ of [the original fourteen-set example](../fourteen-set-original/index.md), and is one of the [fourteen distinct closure–complement subsets](../../theorems/fourteen-closure-complement-sets.md) obtained from $A$. It is [completely metrizable](completely-metrizable.md) and [second countable](second-countable.md), of [cardinality $\mathfrak{c}$](cardinality-c.md), but is [not σ-compact](sigma-compact.md), [not connected](connected.md), [not locally connected](locally-connected.md), and [not totally path-disconnected](totally-path-disconnected.md). Since [completely metrizable spaces are Baire](../../theorems/completely-metrizable-implies-baire.md), it is a Baire subspace of $\mathbb{R}$ whose complement [is not Baire](../fourteen-set-original/baire.md).
