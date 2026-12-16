---
name: "Excluded point topology on an uncountable set"
aliases: [uncountable excluded point topology, excluded point topology on the real numbers]
family: excluded-point-topologies
hypothesis: [uncountable]
hypothesis_phrase: "$X$ is uncountable"
order: 3
witness: {X: "WithDiscreteTopology ℝ"}
witness_proofs:
  uncountable: "⟨TopologyByExample.DiscreteReals.not_countable⟩"
example: "the real numbers $\\mathbb{R}$ as ordinary points"
example_name: 'the excluded point topology on $\mathbb{R}$'
cross_ids:
  steen-seebach: [15]
  pi-base: S000013
construction: base
conditions:
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  module: TopologyByExample.Spaces.RealAndMetric.Bundle04
forms:
  subject: the excluded point topology on an uncountable set
---
## Definition

The excluded point topology on $X \cup \{p\}$ with $X$ uncountable: the open sets are
the whole space and the sets not containing $p$. The example takes the real numbers as
the ordinary points.

## Description

The space is [compact](../../families/excluded-point-topologies/values/compact.md), and
every point has a smallest open neighbourhood, so it is first countable. The ordinary
points are uncountably many pairwise disjoint open sets, so the space does not satisfy
the countable chain condition, and is neither separable nor second countable. A compact
space can thus contain an uncountable open discrete subspace.
