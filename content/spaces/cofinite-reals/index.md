---
name: Cofinite topology on a set of at least continuum size
aliases: [cofinite topology on the real line, finite complement topology on an uncountable set, cofinite topology on ℝ]
family: cofinite-topology
hypothesis: [continuum]
hypothesis_phrase: "$X$ has at least the cardinality of the continuum"
order: 2
witness: {X: ℝ}
example: "the real line $\\mathbb{R}$"
example_name: 'the cofinite topology on $\mathbb{R}$'
witness_proofs:
  continuum: TopologyByExample.CofiniteReal.continuum_le
cross_ids:
  steen-seebach: [19]
  pi-base: S000016
construction: base
lean:
  module: TopologyByExample.Spaces.CofiniteReal
references:
  - {source: steen-seebach-2e, locator: "Example 19", note: "as the finite complement topology on an uncountable set"}
forms:
  subject: the cofinite topology on a set of at least continuum size
---
## Definition

A set $X$ of cardinality at least $\mathfrak{c}$ with the cofinite topology, whose
open sets are $\emptyset$ and the sets with finite complement; for instance the
real line $\mathbb{R}$ with the cofinite topology.

## Description

Since $|X| \ge \mathfrak{c}$, any two distinct points of a nonempty open set $U$ are the
endpoints of an injection of $[0, 1]$ into $U$, and such a map is continuous, since
[every injective map from a T₁ space into the space is continuous](../../families/cofinite-topology/results/injective-maps-continuous.md).
So [every nonempty open set is path connected](../../families/cofinite-topology/results/open-sets-path-connected.md),
and the space is
[injectively path connected](../../families/cofinite-topology/values/injectively-path-connected.md) and
[locally injectively path connected](../../families/cofinite-topology/values/locally-injectively-path-connected.md).
It is [compact](../../families/cofinite-topology/values/compact.md) and
[T₁](../../families/cofinite-topology/values/t1.md) but
[not Hausdorff](../../families/cofinite-topology/values/not-hausdorff.md), and, $X$ being
uncountable, [not first countable](../../families/cofinite-topology/values/not-first-countable.md).
So a compact, injectively path connected, locally injectively path connected T₁ space need be neither
Hausdorff nor first countable.
