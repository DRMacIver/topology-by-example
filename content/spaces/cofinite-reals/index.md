---
name: Cofinite topology on the real line
aliases: [finite complement topology on an uncountable set, cofinite topology on ℝ]
cross_ids:
  steen-seebach: [19]
  pi-base: S000016
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: CofiniteTopology ℝ
  module: TopologyByExample.Spaces.CofiniteReal
references:
  - {source: steen-seebach-2e, locator: "Example 19", note: "as the finite complement topology on an uncountable set"}
forms:
  subject: the cofinite topology on the real line
---
## Definition

The **cofinite topology** on $\mathbb{R}$ has as open sets $\emptyset$ and the
sets $U \subseteq \mathbb{R}$ with $\mathbb{R} \setminus U$ finite. These form a
topology: a union of such sets is empty or contains one of them, and the
complement of an intersection of two of them is the union of their two finite
complements. The closed sets are the finite sets and $\mathbb{R}$ itself.

## Description

Every singleton is closed, so the space is [T₁](t1.md), but
[any two nonempty open sets meet](results/open-sets-meet.md), so it is
[not Hausdorff](t2.md). It is [compact](compact.md),
[separable](separable.md) and [sequentially compact](sequentially-compact.md),
but, unlike the cofinite topology on the natural numbers,
[not first countable](first-countable.md), since $\mathbb{R}$ is uncountable.

[Every injective map from a T₁ space into it is continuous](results/injective-maps-continuous.md),
so any injection of $[0, 1]$ is a path. As a consequence the space is
[path connected](path-connected.md) and [locally path connected](locally-path-connected.md):
indeed [every nonempty open set is path connected](results/open-sets-path-connected.md).
The cofinite topology on the natural numbers is connected and locally connected
but not path connected; here the larger cardinality supplies the paths. Being
path connected and not Hausdorff, the space is not totally disconnected. Indeed
it is [connected](../../theorems/path-connected-implies-connected.md), and a
connected, totally disconnected space is
[discrete](../../theorems/connected-totally-disconnected-implies-discrete.md),
hence [metrizable](../../theorems/discrete-implies-metrizable.md) and so
[Hausdorff](../../theorems/metrizable-implies-t2.md). So a compact, path connected, locally path connected T₁ space need not be
Hausdorff.
