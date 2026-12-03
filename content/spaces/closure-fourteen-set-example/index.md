---
name: Closure of the fourteen-set example
cross_ids:
  steen-seebach:
  - 32
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.ClosureComplementSubsets.nonempty_closure
lean:
  type: TopologyByExample.ClosureComplementSubsets.ClosureSpace
  module: TopologyByExample.Spaces.ClosureComplementClosure
references:
- source: steen-seebach-2e
  locator: Example 32, item 9, pp. 61–62, Figure 12
forms:
  subject: the closure of the fourteen-set example
---
## Definition

The **closure of the fourteen-set example** is the subspace $X \subseteq \mathbb{R}$ given by
$$X = S \cup [2, 4] \cup \{9/2\} \cup [5, 6] \cup [7, 8],$$
where $S = \{0\} \cup \{1/n : n \ge 1\}$ is the convergent sequence together with its limit, equipped with the subspace topology from the usual topology on $\mathbb{R}$. It is the closure in $\mathbb{R}$ of the subset realising [fourteen distinct sets under closure and complement](../../theorems/fourteen-closure-complement-sets.md).

## Description

This subspace of $\mathbb{R}$ is [compact](compact.md), [metrizable](metrizable.md), and of [cardinality $\mathfrak{c}$](cardinality-c.md). It is [not connected](connected.md) and [not locally connected](locally-connected.md) (local connectedness fails at $0$, the limit of the isolated points $1/n$), yet it is [not totally path disconnected](totally-path-disconnected.md), since it contains nondegenerate closed intervals.
