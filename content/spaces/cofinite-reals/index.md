---
name: Cofinite topology on a set of at least continuum size
aliases: [cofinite topology on the real line, finite complement topology on an uncountable set, cofinite topology on ℝ]
family: cofinite-topology
hypothesis: [continuum]
witness: {X: ℝ}
example: "the real line $\\mathbb{R}$"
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

The **cofinite topology** on $\mathbb{R}$ has as open sets $\emptyset$ and the
sets $U \subseteq \mathbb{R}$ with $\mathbb{R} \setminus U$ finite. The same holds
for the cofinite topology on any set of at least the cardinality of the continuum.

## Description

Every singleton is closed, so the space is
[T₁](../../families/cofinite-topology/values/t1.md), but
[any two nonempty open sets meet](../../families/cofinite-topology/results/open-sets-meet.md),
so it is [not Hausdorff](../../families/cofinite-topology/values/not-hausdorff.md).
It is [compact](../../families/cofinite-topology/values/compact.md),
[separable](../../families/cofinite-topology/values/separable.md) and
[sequentially compact](../../families/cofinite-topology/values/sequentially-compact.md),
but, unlike the cofinite topology on the natural numbers,
[not first countable](../../families/cofinite-topology/values/not-first-countable.md),
since $\mathbb{R}$ is uncountable.

[Every injective map from a T₁ space into it is continuous](../../families/cofinite-topology/results/injective-maps-continuous.md),
so any injection of $[0, 1]$ is a path. As a consequence the space is
[path connected](../../families/cofinite-topology/values/path-connected.md) and
[locally path connected](../../families/cofinite-topology/values/locally-path-connected.md):
indeed [every nonempty open set is path connected](../../families/cofinite-topology/results/open-sets-path-connected.md).
The cofinite topology on the natural numbers is connected and locally connected
but not path connected; here the larger cardinality supplies the paths.

The space is not totally disconnected. It is
[connected](../../theorems/path-connected-implies-connected.md), and a
connected, totally disconnected space is
[discrete](../../theorems/connected-totally-disconnected-implies-discrete.md),
hence [metrizable](../../theorems/discrete-implies-metrizable.md) and so
[Hausdorff](../../theorems/metrizable-implies-t2.md); this space is not Hausdorff.
So a compact, path connected, locally path connected T₁ space need not be
Hausdorff.
