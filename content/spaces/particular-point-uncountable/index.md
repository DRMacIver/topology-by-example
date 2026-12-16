---
name: "Uncountable particular point topology"
aliases: [particular point topology on the real numbers]
family: particular-point-topologies
hypothesis: [uncountable]
hypothesis_phrase: "$X$ is uncountable"
order: 3
witness: {X: WithDiscreteTopology ℝ}
witness_proofs:
  uncountable: "⟨TopologyByExample.DiscreteReals.not_countable⟩"
example: "the real numbers $\\mathbb{R}$ as ordinary points"
cross_ids:
  steen-seebach: [10]
  pi-base: S000009
construction: base
lean:
  module: TopologyByExample.Spaces.RealAndMetric.Bundle04
forms:
  subject: the uncountable particular point topology
---
## Definition

The particular point topology on $X \cup \{p\}$ with $X$ uncountable: the open sets are
$\emptyset$ and the sets containing $p$. The example takes the real numbers as the
ordinary points.

## Description

The space is separable, since the single point $p$ is dense, but not Lindelöf, since
the open cover by the sets $\{x, p\}$ has no countable subcover. So it is not second
countable, although it is first countable: every point has a smallest open
neighbourhood. The subspace $X$ is closed and discrete, so the space has an uncountable
closed discrete subspace although it is separable.
