---
name: Cocountable topology on an uncountable set
aliases: [cocountable topology on the real line, countable complement topology, cocountable topology on ℝ]
family: cocountable-topology
hypothesis: [uncountable]
order: 1
witness: {X: ℝ}
example: "the real line $\\mathbb{R}$"
example_name: 'the cocountable topology on $\mathbb{R}$'
witness_proofs:
  uncountable: TopologyByExample.CocountableReal.uncountable
cross_ids:
  steen-seebach: [20]
  pi-base: S000017
construction: base
lean:
  module: TopologyByExample.Spaces.RealAndMetric.Bundle05
references:
  - {source: steen-seebach-2e, locator: "Example 20, p. 50", note: "as the countable complement topology on an uncountable set"}
forms:
  subject: the cocountable topology on an uncountable set
---
## Definition

An uncountable set $X$ with the cocountable topology, whose open sets are $\emptyset$
and the sets with countable complement; for instance the real line $\mathbb{R}$ with the
cocountable topology.

## Description

The space is [hyperconnected](../../families/cocountable-topology/values/hyperconnected.md),
hence connected, and it is [T₁](../../families/cocountable-topology/values/t1.md) but not
Hausdorff. It is [Lindelöf](../../families/cocountable-topology/values/lindelof.md) but
[not separable](../../families/cocountable-topology/values/not-separable.md), since every
countable set is closed.

Its [compact sets are the finite sets](../../families/cocountable-topology/results/compact-iff-finite.md)
and its [convergent sequences are eventually constant](../../families/cocountable-topology/results/convergent-sequences.md).
So the space is sequentially discrete although no point is isolated: sequences cannot
tell it apart from a discrete space, and it is not first countable. It is not
σ-compact, and only constant paths exist in it, though it is connected.
