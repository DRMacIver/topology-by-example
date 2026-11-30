---
name: Cofinite topology on a countably infinite set
aliases: [cofinite topology on the natural numbers, finite complement topology on a countable set, cofinite topology on ℕ]
family: cofinite-topology
hypothesis: [countable, infinite]
witness: {X: ℕ}
example: "the natural numbers $\\mathbb{N}$"
cross_ids:
  steen-seebach: [18]
  pi-base: S000015
construction: base
lean:
  module: TopologyByExample.Spaces.CofiniteNat
references:
  - {source: steen-seebach-2e, locator: "Example 18", note: "as the finite complement topology on a countable space"}
forms:
  subject: the cofinite topology on a countably infinite set
---
## Definition

The **cofinite topology** on $\mathbb{N}$ has as open sets $\emptyset$ and the
sets $U \subseteq \mathbb{N}$ with $\mathbb{N} \setminus U$ finite. Every countably
infinite set with the cofinite topology is homeomorphic to it.

## Description

Every singleton is closed, so the space is
[T₁](../../families/cofinite-topology/values/t1.md), but
[any two nonempty open sets meet](../../families/cofinite-topology/results/open-sets-meet.md),
so it is [not Hausdorff](../../families/cofinite-topology/values/not-hausdorff.md).
It is [compact](../../families/cofinite-topology/values/compact.md), indeed
[every subset is compact](../../families/cofinite-topology/results/every-subset-compact.md),
and [second countable](../../families/cofinite-topology/values/second-countable.md).
So compactness and second countability together with T₁ do not give Hausdorff.
Since [T₀ regular spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md) and
[Urysohn spaces are Hausdorff](../../theorems/urysohn-implies-t2.md), it is not
regular, and hence not completely regular. It is not normal either, since
[T₁ spaces are R₀](../../theorems/t1-implies-r0.md) and
[normal R₀ spaces are completely regular](../../theorems/normal-r0-implies-completely-regular.md),
and so it is neither completely normal nor perfectly normal.
[An injective sequence converges to every point](../../families/cofinite-topology/results/injective-sequences-converge-everywhere.md).

Since any two nonempty open sets meet, the space is
[connected](../../families/cofinite-topology/values/connected.md) and
[locally connected](../../families/cofinite-topology/values/locally-connected.md).
Yet it is
[not path connected](../../families/cofinite-topology/values/not-path-connected.md):
[the only point joined to a point $x$ by a path is $x$ itself](../../families/cofinite-topology/results/path-components-points.md).
So a connected, locally connected, second countable T₁ space need not be path
connected.
