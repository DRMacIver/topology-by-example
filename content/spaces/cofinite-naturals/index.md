---
name: Cofinite topology on the natural numbers
aliases: [finite complement topology on a countable set, cofinite topology on ℕ]
cross_ids:
  steen-seebach: [18]
  pi-base: S000015
construction: base
lean:
  type: CofiniteTopology ℕ
  module: TopologyByExample.Spaces.CofiniteNat
references:
  - {source: steen-seebach-2e, locator: "Example 18", note: "as the finite complement topology on a countable space"}
forms:
  subject: the cofinite topology on the natural numbers
---
## Definition

The **cofinite topology** on $\mathbb{N}$ has as open sets $\emptyset$ and the
sets $U \subseteq \mathbb{N}$ with $\mathbb{N} \setminus U$ finite. These form a
topology: a union of such sets is empty or contains one of them, and the
complement of an intersection of two of them is the union of their two finite
complements.

## Description

Every singleton is closed, so the space is [T₁](t1.md), but
[any two nonempty open sets meet](results/open-sets-meet.md), so it is
[not Hausdorff](t2.md). It is [compact](compact.md), indeed
[every subset is compact](results/every-subset-compact.md), and
[second countable](second-countable.md). So compactness and second countability
together with T₁ do not give Hausdorff. Since
[T₀ regular spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md) and
[Urysohn spaces are Hausdorff](../../theorems/urysohn-implies-t2.md), it is not
regular, and none of the stronger separation properties holds.
[An injective sequence converges to every point](results/injective-sequences-converge-everywhere.md).
