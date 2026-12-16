/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Countable
public import Mathlib.Order.Cover
public import Mathlib.Order.Filter.CountablyGenerated
public import Mathlib.Order.SuccPred.Basic
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Order.Basic
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IsLUB
public import Mathlib.Topology.Order.LeftRightNhds
public import Mathlib.Topology.Separation.Regular

/-!
# `TopologyByExample.Theorems.ForcingBaseTwin092`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.OrderEndpoints
section _Consolidated_001

/-!
# Countably many one-sided endpoints of a set

Let `O` be a subset of a separable, densely ordered linear order with the order topology. Only
countably many points `x ∉ O` are the right end of an open interval `(a, x) ⊆ O` with `a < x`:
for two such points `x < y` the point `x` cannot lie in the interval of `y`, so the intervals are
disjoint, and each contains a point of a fixed countable dense set. The same holds for left ends.
These are used to show that the double arrow space is hereditarily Lindelöf.

## Main statements

* `TopologyByExample.countable_setOf_notMem_Ioo_subset_left`: countably many points `x ∉ O` have
  an interval `(a, x) ⊆ O` with `a < x`.
* `TopologyByExample.countable_setOf_notMem_Ioo_subset_right`: countably many points `x ∉ O` have
  an interval `(x, b) ⊆ O` with `x < b`.

## Tags

order topology, separable, countable, endpoints

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample

variable {α : Type*} [LinearOrder α] [TopologicalSpace α] [OrderTopology α] [DenselyOrdered α]
  [SeparableSpace α]

/-- In a separable, densely ordered linear order with the order topology, only countably many
points `x` outside a set `O` have an open interval `(a, x)`, `a < x`, contained in `O`. -/
theorem countable_setOf_notMem_Ioo_subset_left (O : Set α) :
    {x | x ∉ O ∧ ∃ a < x, Ioo a x ⊆ O}.Countable := by
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense α
  have h : ∀ x ∈ {x | x ∉ O ∧ ∃ a < x, Ioo a x ⊆ O}, ∃ d ∈ D, ∃ a < d, d < x ∧ Ioo a x ⊆ O := by
    rintro x ⟨-, a, hax, haO⟩
    obtain ⟨d, hdD, had, hdx⟩ := hD.exists_between hax
    exact ⟨d, hdD, a, had, hdx, haO⟩
  choose! d hdD a had hdx haO using h
  refine MapsTo.countable_of_injOn hdD (fun x hx y hy hxy ↦ ?_) hDc
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · exact hx.1 (haO y hy ⟨(had y hy).trans (hxy ▸ hdx x hx), hlt⟩)
  · exact hy.1 (haO x hx ⟨(had x hx).trans (hxy.symm ▸ hdx y hy), hlt⟩)

/-- In a separable, densely ordered linear order with the order topology, only countably many
points `x` outside a set `O` have an open interval `(x, b)`, `x < b`, contained in `O`. -/
theorem countable_setOf_notMem_Ioo_subset_right (O : Set α) :
    {x | x ∉ O ∧ ∃ b > x, Ioo x b ⊆ O}.Countable := by
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense α
  have h : ∀ x ∈ {x | x ∉ O ∧ ∃ b > x, Ioo x b ⊆ O}, ∃ d ∈ D, ∃ b > d, x < d ∧ Ioo x b ⊆ O := by
    rintro x ⟨-, b, hxb, hbO⟩
    obtain ⟨d, hdD, hxd, hdb⟩ := hD.exists_between hxb
    exact ⟨d, hdD, b, hdb, hxd, hbO⟩
  choose! d hdD b hdb hxd hbO using h
  refine MapsTo.countable_of_injOn hdD (fun x hx y hy hxy ↦ ?_) hDc
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · exact hy.1 (hbO x hx ⟨hlt, (hxy ▸ hxd y hy).trans (hdb x hx)⟩)
  · exact hx.1 (hbO y hy ⟨hlt, (hxy.symm ▸ hxd x hx).trans (hdb y hy)⟩)

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.OrderJumps
section _Consolidated_002

/-!
# Linear orders with jumps between any two points

A *jump* in a linear order is a pair `c ⋖ d`: `c < d` with nothing strictly between them. In the
order topology the set `Set.Iic c = Set.Iio d` is then both closed and open. If every two points
are separated by a jump, these sets separate points, so the space is totally separated.

## Main statements

* `TopologyByExample.isClopen_Iic_of_covBy`, `TopologyByExample.isClopen_Ici_of_covBy`: the two
  sides of a jump are clopen.
* `TopologyByExample.totallySeparatedSpace_of_exists_covBy`: a linear order with the order
  topology in which every two points `a < b` have a jump `a ≤ c ⋖ d ≤ b` between them is totally
  separated.

## Tags

order topology, covering relation, jump, clopen, totally separated

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {α : Type*} [LinearOrder α] [TopologicalSpace α] [OrderTopology α]

/-- If `c ⋖ d`, then `Set.Iic c = Set.Iio d` is clopen in the order topology. -/
theorem isClopen_Iic_of_covBy {c d : α} (h : c ⋖ d) : IsClopen (Iic c) :=
  ⟨isClosed_Iic, h.Iio_eq ▸ isOpen_Iio⟩

/-- If `c ⋖ d`, then `Set.Ici d = Set.Ioi c` is clopen in the order topology. -/
theorem isClopen_Ici_of_covBy {c d : α} (h : c ⋖ d) : IsClopen (Ici d) :=
  ⟨isClosed_Ici, h.Ioi_eq ▸ isOpen_Ioi⟩

/-- A linear order with the order topology in which any two points `a < b` have a jump
`a ≤ c ⋖ d ≤ b` between them is totally separated: the clopen set `Set.Iic c` contains `a` but
not `b`. -/
theorem totallySeparatedSpace_of_exists_covBy
    (h : ∀ a b : α, a < b → ∃ c d, a ≤ c ∧ c ⋖ d ∧ d ≤ b) : TotallySeparatedSpace α := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun a b hab ↦ ?_
  rcases hab.lt_or_gt with hab | hab
  · obtain ⟨c, d, hac, hcd, hdb⟩ := h a b hab
    exact ⟨Iic c, isClopen_Iic_of_covBy hcd, hac, fun hbc ↦ (hcd.lt.trans_le hdb).not_ge hbc⟩
  · obtain ⟨c, d, hbc, hcd, hda⟩ := h b a hab
    exact ⟨Ici d, isClopen_Ici_of_covBy hcd, hda, fun hdb ↦ (hbc.trans_lt hcd.lt).not_ge hdb⟩

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.OrderTopology
section _Consolidated_003

/-!
# Linearly orderable spaces

A topological space `X` is *linearly orderable* if its topology is the order topology of some
linear order on `X`, and *completely linearly orderable* if that linear order can be taken to be
complete (every subset has a supremum and an infimum, so in particular there is a least and a
greatest element). We state these as `∃ o : LinearOrder X, letI := o; OrderTopology X` and
`∃ o : CompleteLinearOrder X, letI := o; OrderTopology X`.

## Main statements

* `TopologyByExample.exists_linearOrder_of_exists_completeLinearOrder`: a completely linearly
  orderable space is linearly orderable.
* `TopologyByExample.compactSpace_of_exists_completeLinearOrder`: a completely linearly orderable
  space is compact.
* `TopologyByExample.exists_completeLinearOrder_of_compactSpace`: conversely, a nonempty compact
  linearly orderable space is completely linearly orderable (indeed the given order is
  complete: `TopologyByExample.exists_isLUB_of_compactSpace`,
  `TopologyByExample.exists_isGLB_of_compactSpace`).
* `TopologyByExample.t2Space_of_exists_linearOrder`: a linearly orderable space is Hausdorff.
* `TopologyByExample.firstCountableTopology_of_countable_cofinal`: a linear order with the order
  topology is first countable if every `Set.Iio a` has a countable cofinal subset and every
  `Set.Ioi a` has a countable coinitial subset; `TopologyByExample.exists_countable_cofinal_Iio`
  and `TopologyByExample.exists_countable_coinitial_Ioi` give such subsets in a densely ordered
  first-countable linear order.
* `TopologyByExample.firstCountableTopology_of_countable_Iio`: the special case of a linear
  order with a successor function in which every `Set.Iio a` is countable (such as `ω₁`).
* `TopologyByExample.exists_countable_forall_mem_Ico`: in a second countable linear order with
  the order topology, any family of nonempty intervals `[x, b x)` has a countable subfamily
  covering the whole space.

## Tags

order topology, linearly ordered topological space, LOTS, compact, Hausdorff, first countable

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

section Orderable

variable {X : Type*} [TopologicalSpace X]

/-- A space whose topology is the order topology of a complete linear order has a linear order
whose order topology is its topology. -/
theorem exists_linearOrder_of_exists_completeLinearOrder
    (h : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) :
    ∃ o : LinearOrder X, letI := o; OrderTopology X := by
  obtain ⟨o, h⟩ := h
  exact ⟨o.toLinearOrder, h⟩

/-- A space whose topology is the order topology of a complete linear order is compact. -/
theorem compactSpace_of_exists_completeLinearOrder
    (h : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) : CompactSpace X := by
  obtain ⟨o, h⟩ := h
  have : OrderTopology X := h
  exact compactSpace_of_completeLinearOrder

/-- A space whose topology is the order topology of a linear order is Hausdorff. -/
theorem t2Space_of_exists_linearOrder (h : ∃ o : LinearOrder X, letI := o; OrderTopology X) :
    T2Space X := by
  obtain ⟨o, h⟩ := h
  have : OrderTopology X := h
  infer_instance

end Orderable

/-! ### Compact linear orders are complete -/

section Compact

variable {α : Type*} [LinearOrder α] [TopologicalSpace α] [OrderTopology α] [CompactSpace α]
  [Nonempty α]

/-- In a nonempty compact linear order with the order topology, every set has a least upper
bound: the greatest element of its closure if it is nonempty, and the least element of the space
if it is empty. -/
theorem exists_isLUB_of_compactSpace (s : Set α) : ∃ x, IsLUB s x := by
  rcases s.eq_empty_or_nonempty with rfl | hs
  · obtain ⟨m, hm⟩ := isCompact_univ.exists_isLeast (univ_nonempty (α := α))
    exact ⟨m, isLUB_empty_iff.2 fun x ↦ hm.2 (mem_univ x)⟩
  · obtain ⟨x, -, hx⟩ := isClosed_closure.isCompact.exists_isLUB hs.closure
    exact ⟨x, by rwa [IsLUB, upperBounds_closure] at hx⟩

/-- In a nonempty compact linear order with the order topology, every set has a greatest lower
bound. -/
theorem exists_isGLB_of_compactSpace (s : Set α) : ∃ x, IsGLB s x := by
  rcases s.eq_empty_or_nonempty with rfl | hs
  · obtain ⟨m, hm⟩ := isCompact_univ.exists_isGreatest (univ_nonempty (α := α))
    exact ⟨m, isGLB_empty_iff.2 fun x ↦ hm.2 (mem_univ x)⟩
  · obtain ⟨x, -, hx⟩ := isClosed_closure.isCompact.exists_isGLB hs.closure
    exact ⟨x, by rwa [IsGLB, lowerBounds_closure] at hx⟩

end Compact

/-- A nonempty compact space whose topology is the order topology of a linear order is the order
topology of a complete linear order (indeed, the given order is complete). -/
theorem exists_completeLinearOrder_of_compactSpace {X : Type*} [TopologicalSpace X]
    [CompactSpace X] (h : ∃ o : LinearOrder X, letI := o; OrderTopology X) [Nonempty X] :
    ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X := by
  obtain ⟨o, h⟩ := h
  have : OrderTopology X := h
  choose u hu using exists_isLUB_of_compactSpace (α := X)
  choose l hl using exists_isGLB_of_compactSpace (α := X)
  let : CompleteLattice X :=
    { (inferInstance : Lattice X) with
      sSup := u
      sInf := l
      isLUB_sSup := hu
      isGLB_sInf := hl
      top := u univ
      le_top := fun x ↦ (hu univ).1 (mem_univ x)
      bot := l univ
      bot_le := fun x ↦ (hl univ).1 (mem_univ x) }
  exact ⟨{ o, this, LinearOrder.toBiheytingAlgebra X with }, h⟩

/-! ### Countable cofinal sets and first countability of order topologies -/

section FirstCountable

variable {α : Type*} [LinearOrder α] [TopologicalSpace α] [OrderTopology α]

/-- A linear order with the order topology is first countable if each `Set.Iio a` has a
countable cofinal subset and each `Set.Ioi a` has a countable coinitial subset. -/
theorem firstCountableTopology_of_countable_cofinal
    (hl : ∀ a : α, ∃ s ⊆ Iio a, s.Countable ∧ ∀ b < a, ∃ c ∈ s, b ≤ c)
    (hr : ∀ a : α, ∃ s ⊆ Ioi a, s.Countable ∧ ∀ b > a, ∃ c ∈ s, c ≤ b) :
    FirstCountableTopology α where
  nhds_generated_countable a := by
    obtain ⟨s, hsa, hsc, hs⟩ := hl a
    obtain ⟨t, hta, htc, ht⟩ := hr a
    have h₁ : ⨅ b ∈ Iio a, 𝓟 (Ioi b) = ⨅ c ∈ Ioi '' s, 𝓟 c := by
      rw [iInf_image]
      refine le_antisymm (le_iInf₂ fun c hc ↦ iInf₂_le c (hsa hc)) (le_iInf₂ fun b hb ↦ ?_)
      obtain ⟨c, hc, hbc⟩ := hs b hb
      exact iInf₂_le_of_le c hc (principal_mono.2 (Ioi_subset_Ioi hbc))
    have h₂ : ⨅ b ∈ Ioi a, 𝓟 (Iio b) = ⨅ c ∈ Iio '' t, 𝓟 c := by
      rw [iInf_image]
      refine le_antisymm (le_iInf₂ fun c hc ↦ iInf₂_le c (hta hc)) (le_iInf₂ fun b hb ↦ ?_)
      obtain ⟨c, hc, hcb⟩ := ht b hb
      exact iInf₂_le_of_le c hc (principal_mono.2 (Iio_subset_Iio hcb))
    have := isCountablyGenerated_biInf_principal (hsc.image Ioi)
    have := isCountablyGenerated_biInf_principal (htc.image Iio)
    rw [nhds_eq_order, h₁, h₂]
    infer_instance

/-- A linear order with the order topology, in which every element that is not maximal has a
successor (a `SuccOrder`, as in any well order), is first countable as soon as every initial
segment `Set.Iio a` is countable: `Set.Iio a` is a countable cofinal subset of itself, and
`{Order.succ a}` is a coinitial subset of `Set.Ioi a`. -/
theorem firstCountableTopology_of_countable_Iio [SuccOrder α] (h : ∀ a : α, (Iio a).Countable) :
    FirstCountableTopology α :=
  firstCountableTopology_of_countable_cofinal
    (fun a ↦ ⟨Iio a, subset_rfl, h a, fun b hb ↦ ⟨b, hb, le_rfl⟩⟩)
    fun a ↦ ⟨{Order.succ a} ∩ Ioi a, inter_subset_right,
      (countable_singleton _).mono inter_subset_left, fun _ hb ↦
        ⟨Order.succ a, ⟨rfl, Order.lt_succ_of_not_isMax (not_isMax_of_lt hb)⟩,
          Order.succ_le_of_lt hb⟩⟩

/-- In a second countable linear order with the order topology, if `x < b x` for every `x`, then
countably many of the intervals `[x, b x)` cover the space.

The intervals `(x, b x)` have a countable subfamily with the same union `W`. The points `x` outside
`W` have pairwise disjoint intervals `(x, b x)`, so there are countably many of them, and each lies
in its own `[x, b x)`. -/
theorem exists_countable_forall_mem_Ico [SecondCountableTopology α] {b : α → α}
    (hb : ∀ x, x < b x) : ∃ t : Set α, t.Countable ∧ ∀ y, ∃ x ∈ t, y ∈ Ico x (b x) := by
  obtain ⟨T, hTc, hT⟩ := isOpen_iUnion_countable (fun x ↦ Ioo x (b x)) fun _ ↦ isOpen_Ioo
  set R := (⋃ x, Ioo x (b x))ᶜ
  have key : ∀ x ∈ R, ∀ y ∈ R, x < y → Disjoint (Ioo x (b x)) (Ioo y (b y)) := by
    intro x _ y hy hxy
    have hby : b x ≤ y := not_lt.1 fun h ↦ hy (mem_iUnion.2 ⟨x, hxy, h⟩)
    exact disjoint_left.2 fun z hz hz' ↦ (hz.2.trans_le hby).not_gt hz'.1
  have hR : R.Countable := by
    refine PairwiseDisjoint.countable_of_Ioo (fun x hx y hy hne ↦ ?_) fun x _ ↦ hb x
    rcases hne.lt_or_gt with h | h
    exacts [key x hx y hy h, (key y hy x hx h).symm]
  refine ⟨T ∪ R, hTc.union hR, fun y ↦ ?_⟩
  by_cases hy : y ∈ ⋃ x, Ioo x (b x)
  · rw [← hT, mem_iUnion₂] at hy
    obtain ⟨x, hx, hyx⟩ := hy
    exact ⟨x, .inl hx, Ioo_subset_Ico_self hyx⟩
  · exact ⟨y, .inr hy, left_mem_Ico.2 (hb y)⟩

variable [DenselyOrdered α] [FirstCountableTopology α]

/-- In a densely ordered first-countable linear order, each `Set.Iio a` has a countable cofinal
subset. -/
theorem exists_countable_cofinal_Iio (a : α) :
    ∃ s ⊆ Iio a, s.Countable ∧ ∀ b < a, ∃ c ∈ s, b ≤ c := by
  by_cases h : ∃ y, y < a
  · obtain ⟨y, hy⟩ := h
    obtain ⟨u, -, hu, hlim⟩ := exists_seq_strictMono_tendsto' hy
    refine ⟨range u, range_subset_iff.2 fun n ↦ (hu n).2, countable_range u, fun b hb ↦ ?_⟩
    obtain ⟨n, hn⟩ := (hlim.eventually (Ioi_mem_nhds hb)).exists
    exact ⟨u n, mem_range_self n, hn.le⟩
  · push Not at h
    exact ⟨∅, empty_subset _, countable_empty, fun b hb ↦ absurd hb (not_lt.2 (h b))⟩

/-- In a densely ordered first-countable linear order, each `Set.Ioi a` has a countable coinitial
subset. -/
theorem exists_countable_coinitial_Ioi (a : α) :
    ∃ s ⊆ Ioi a, s.Countable ∧ ∀ b > a, ∃ c ∈ s, c ≤ b := by
  by_cases h : ∃ y, a < y
  · obtain ⟨y, hy⟩ := h
    obtain ⟨u, -, hu, hlim⟩ := exists_seq_strictAnti_tendsto' hy
    refine ⟨range u, range_subset_iff.2 fun n ↦ (hu n).1, countable_range u, fun b hb ↦ ?_⟩
    obtain ⟨n, hn⟩ := (hlim.eventually (Iio_mem_nhds hb)).exists
    exact ⟨u n, mem_range_self n, hn.le⟩
  · push Not at h
    exact ⟨∅, empty_subset _, countable_empty, fun b hb ↦ absurd hb (not_lt.2 (h b))⟩

end FirstCountable

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.SierpinskiContinuum
section _Consolidated_004

/-!
# Sierpiński's theorem on countable closed partitions of continua

*Sierpiński's theorem* (1918): a compact connected Hausdorff space is not the union of countably
many pairwise disjoint nonempty closed sets, unless there is only one of them. In particular the
unit interval is not such a union.

We prove it for a compact preconnected subset of a Hausdorff space, in the form: if such a set is
covered by countably many pairwise disjoint closed sets, then it meets at most one of them.

The proof is the classical nested-continua argument. The *boundary bumping* lemma says that if
`D` is a compact preconnected set and `U` an open set meeting `D`, then the connected component
of a point `x ∈ D \ U` in `D \ U` meets the closure of `U`. With it, a compact preconnected set
meeting two of the pieces and any given piece `F k` contain a compact preconnected subset that
misses `F k` and still meets two of the pieces. Enumerating the pieces gives a decreasing
sequence of nonempty compact sets, the `n`-th missing the `n`-th piece; a point of their
intersection lies in no piece, a contradiction.

As a consequence, every continuous map from a compact preconnected Hausdorff space (for example
the unit interval) to a countable T₁ space is constant, since its fibres are countably many
pairwise disjoint closed sets covering the domain. So a countable T₁ space has only constant
paths: its path components are points, and it is not path connected unless it has at most one
point. (The application to the cofinite topology on `ℕ` is in
`TopologyByExample.Spaces.CofiniteNat`.)

## Main statements

* `IsPreconnected.subsingleton_setOf_inter_nonempty`: a compact preconnected subset of a
  Hausdorff space covered by countably many pairwise disjoint closed sets meets at most one of
  them (Sierpiński's theorem).
* `PreconnectedSpace.subsingleton_setOf_nonempty_of_iUnion_eq_univ`: the same for the whole
  space.
* `PreconnectedSpace.constant_of_countable`: a continuous map from a compact preconnected
  Hausdorff space to a countable T₁ space is constant.
* `Joined.eq_of_countable`, `pathComponent_eq_singleton_of_countable`,
  `not_pathConnectedSpace_of_countable`: in a countable T₁ space only equal points are joined by a
  path, path components are points, and the space is not path connected if it is nontrivial.

## References

* W. Sierpiński, *Un théorème sur les ensembles fermés*, Bull. Int. Acad. Sci. Cracovie (1918),
  49–51.
* S. Willard, *General Topology*, Exercise 28E.

## Tags

Sierpiński's theorem, continuum, countable partition, closed sets, boundary bumping,
path connected, countable space

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function

variable {X : Type*} [TopologicalSpace X]

/-- *Boundary bumping*: if `D` is a compact preconnected subset of a Hausdorff space and `U` is an
open set meeting `D`, then the connected component in `D \ U` of any point of `D \ U` meets the
closure of `U`. -/
theorem connectedComponentIn_diff_inter_closure_nonempty [T2Space X]
    {D U : Set X} (hDc : IsPreconnected D) (hD : IsCompact D) (hU : IsOpen U)
    (hDU : (D ∩ U).Nonempty) {x : X} (hx : x ∈ D \ U) :
    (connectedComponentIn (D \ U) x ∩ closure U).Nonempty := by
  by_contra hK
  rw [not_nonempty_iff_eq_empty] at hK
  have : CompactSpace (D \ U : Set X) := isCompact_iff_compactSpace.1 (hD.diff hU)
  set T : Set (D \ U : Set X) := (↑) ⁻¹' closure U
  have hT : IsClosed T := isClosed_closure.preimage continuous_subtypeVal
  -- The component of `x` in `D \ U` is the intersection of the clopen sets containing it, so
  -- finitely many of them already miss the compact set `T`.
  let ι := {s : Set (D \ U : Set X) // IsClopen s ∧ ⟨x, hx⟩ ∈ s}
  have h : Disjoint T (⋂ s : ι, s.val) := by
    rw [← connectedComponent_eq_iInter_isClopen, Set.disjoint_left]
    intro z hzT hzK
    have hz : (z : X) ∈ connectedComponentIn (D \ U) x := by
      rw [connectedComponentIn_eq_image hx]
      exact mem_image_of_mem _ hzK
    exact (eq_empty_iff_forall_notMem.1 hK) z ⟨hz, hzT⟩
  obtain ⟨u, hu⟩ := hT.isCompact.elim_finite_subfamily_closed (fun s : ι ↦ s.val)
    (fun s ↦ s.property.1.1) h
  set W : Set (D \ U : Set X) := ⋂ i ∈ u, i.val
  have hW : IsClopen W := isClopen_biInter_finset fun i _ ↦ i.property.1
  have hxW : (⟨x, hx⟩ : (D \ U : Set X)) ∈ W := mem_iInter₂.2 fun i _ ↦ i.property.2
  have hWT : ∀ z ∈ W, (z : X) ∉ closure U := fun z hzW hzT ↦ hu.notMem_of_mem_left hzT hzW
  obtain ⟨O, hO, hOW⟩ := isOpen_induced_iff.1 hW.isOpen
  have hWc : IsClosed (((↑) : (D \ U : Set X) → X) '' W) :=
    (hW.isClosed.isCompact.image continuous_subtypeVal).isClosed
  -- The image of `W` is relatively clopen in `D`, so it is all of `D`; but `D` meets `U`.
  have hcov : D ⊆ O \ closure U ∪ (((↑) : (D \ U : Set X) → X) '' W)ᶜ := by
    intro z hzD
    by_cases hz : z ∈ ((↑) : (D \ U : Set X) → X) '' W
    · obtain ⟨w, hwW, rfl⟩ := hz
      refine Or.inl ⟨?_, hWT w hwW⟩
      rwa [← hOW] at hwW
    · exact Or.inr hz
  have hdisj : D ∩ ((O \ closure U) ∩ (((↑) : (D \ U : Set X) → X) '' W)ᶜ) = ∅ := by
    rw [eq_empty_iff_forall_notMem]
    rintro z ⟨hzD, ⟨hzO, hzU⟩, hzW⟩
    have hzDU : z ∈ D \ U := ⟨hzD, fun h ↦ hzU (subset_closure h)⟩
    refine hzW ⟨⟨z, hzDU⟩, ?_, rfl⟩
    rwa [← hOW]
  rcases isPreconnected_iff_subset_of_disjoint.1 hDc _ _ (hO.sdiff isClosed_closure)
      hWc.isOpen_compl hcov hdisj with hDO | hDW
  · obtain ⟨z, hzD, hzU⟩ := hDU
    exact (hDO hzD).2 (subset_closure hzU)
  · exact hDW hx.1 (mem_image_of_mem _ hxW)

section Sierpinski

variable [T2Space X] {ι : Type*} {F : ι → Set X}

/-- The inductive step of Sierpiński's theorem: a compact preconnected set covered by pairwise
disjoint closed sets and meeting two of them contains, for any index `k`, a compact preconnected
subset that misses `F k` and still meets two of them. -/
private lemma exists_subset_disjoint (hF : ∀ i, IsClosed (F i)) (hd : Pairwise (Disjoint on F))
    {D : Set X} (hDc : IsPreconnected D) (hD : IsCompact D) (hDF : D ⊆ ⋃ i, F i) {i j : ι}
    (hij : i ≠ j) (hi : (D ∩ F i).Nonempty) (hj : (D ∩ F j).Nonempty) (k : ι) :
    ∃ E ⊆ D, IsPreconnected E ∧ IsCompact E ∧ Disjoint E (F k) ∧
      ∃ i j, i ≠ j ∧ (E ∩ F i).Nonempty ∧ (E ∩ F j).Nonempty := by
  by_cases hk : (D ∩ F k).Nonempty
  swap
  · refine ⟨D, subset_rfl, hDc, hD, ?_, i, j, hij, hi, hj⟩
    rw [Set.disjoint_iff_inter_eq_empty]
    exact not_nonempty_iff_eq_empty.1 hk
  -- Some piece `F m` other than `F k` meets `D`.
  obtain ⟨m, hmk, hm⟩ : ∃ m, m ≠ k ∧ (D ∩ F m).Nonempty := by
    by_cases hik : i = k
    · exact ⟨j, hik ▸ hij.symm, hj⟩
    · exact ⟨i, hik, hi⟩
  obtain ⟨U, V, hU, hV, hkU, hmV, hUV⟩ := SeparatedNhds.of_isCompact_isCompact
    (hD.inter_right (hF k)) (hD.inter_right (hF m))
    ((hd hmk.symm).mono inter_subset_right inter_subset_right)
  obtain ⟨x, hxD, hxm⟩ := hm
  have hxU : x ∉ U := fun h ↦ hUV.notMem_of_mem_left h (hmV ⟨hxD, hxm⟩)
  have hx : x ∈ D \ U := ⟨hxD, hxU⟩
  obtain ⟨y, hyE, hyU⟩ := connectedComponentIn_diff_inter_closure_nonempty hDc hD hU
    (hk.mono (subset_inter inter_subset_left hkU)) hx
  set E := connectedComponentIn (D \ U) x
  have hED : E ⊆ D \ U := connectedComponentIn_subset _ _
  have hEc : IsClosed E := by
    refine closure_subset_iff_isClosed.1 <|
      isPreconnected_connectedComponentIn.closure.subset_connectedComponentIn
        (subset_closure (mem_connectedComponentIn hx)) ?_
    exact closure_minimal hED (hD.isClosed.inter hU.isClosed_compl)
  obtain ⟨l, hl⟩ := mem_iUnion.1 (hDF (hED hyE).1)
  have hlm : l ≠ m := by
    rintro rfl
    exact (hUV.closure_left hV).notMem_of_mem_left hyU (hmV ⟨(hED hyE).1, hl⟩)
  refine ⟨E, hED.trans sdiff_subset, isPreconnected_connectedComponentIn,
    hD.of_isClosed_subset hEc (hED.trans sdiff_subset), ?_, l, m, hlm, ⟨y, hyE, hl⟩,
    ⟨x, mem_connectedComponentIn hx, hxm⟩⟩
  rw [Set.disjoint_left]
  intro z hzE hzk
  exact (hED hzE).2 (hkU ⟨(hED hzE).1, hzk⟩)

/-- **Sierpiński's theorem.** If a compact preconnected subset `C` of a Hausdorff space is covered
by countably many pairwise disjoint closed sets, then it meets at most one of them. -/
theorem IsPreconnected.subsingleton_setOf_inter_nonempty [Countable ι]
    (hF : ∀ i, IsClosed (F i)) (hd : Pairwise (Disjoint on F)) {C : Set X}
    (hCc : IsPreconnected C) (hC : IsCompact C) (hCF : C ⊆ ⋃ i, F i) :
    {i | (C ∩ F i).Nonempty}.Subsingleton := by
  intro i hi j hj
  by_contra hij
  have : Nonempty ι := ⟨i⟩
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  -- The compact preconnected subsets of `C` that meet two of the pieces.
  let P : Set X → Prop := fun E ↦ E ⊆ C ∧ IsPreconnected E ∧ IsCompact E ∧
    ∃ i j, i ≠ j ∧ (E ∩ F i).Nonempty ∧ (E ∩ F j).Nonempty
  have step (E : {E // P E}) (n : ℕ) : ∃ E' : {E // P E}, E'.val ⊆ E.val ∧
      Disjoint E'.val (F (e n)) := by
    obtain ⟨hEC, hEc, hE, i, j, hij, hi, hj⟩ := E.property
    obtain ⟨E', hE'E, hE'c, hE', hE'n, h'⟩ :=
      exists_subset_disjoint hF hd hEc hE (hEC.trans hCF) hij hi hj (e n)
    exact ⟨⟨E', hE'E.trans hEC, hE'c, hE', h'⟩, hE'E, hE'n⟩
  choose g hg using step
  let s : ℕ → {E // P E} := fun n ↦
    Nat.rec ⟨C, subset_rfl, hCc, hC, i, j, hij, hi, hj⟩ (fun n E ↦ g E n) n
  have hs (n : ℕ) : s (n + 1) = g (s n) n := rfl
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ (s n).val) (fun n ↦ (hs n).symm ▸ (hg (s n) n).1)
    (fun n ↦ by
      obtain ⟨-, -, -, i, -, -, hi, -⟩ := (s n).property
      exact hi.mono inter_subset_left)
    hC (fun n ↦ (s n).property.2.2.1.isClosed)
  rw [mem_iInter] at hp
  obtain ⟨k, hk⟩ := mem_iUnion.1 (hCF ((s 0).property.1 (hp 0)))
  obtain ⟨n, rfl⟩ := he k
  have hpn := hp (n + 1)
  rw [hs] at hpn
  exact (hg (s n) n).2.notMem_of_mem_left hpn hk

/-- **Sierpiński's theorem** for spaces: if a compact preconnected Hausdorff space is the union of
countably many pairwise disjoint closed sets, then at most one of them is nonempty. -/
theorem PreconnectedSpace.subsingleton_setOf_nonempty_of_iUnion_eq_univ [PreconnectedSpace X]
    [CompactSpace X] [Countable ι] (hF : ∀ i, IsClosed (F i)) (hd : Pairwise (Disjoint on F))
    (hFU : ⋃ i, F i = univ) : {i | (F i).Nonempty}.Subsingleton := by
  simpa using isPreconnected_univ.subsingleton_setOf_inter_nonempty hF hd isCompact_univ hFU.ge

end Sierpinski


section Countable

variable {Y : Type*} [TopologicalSpace Y] [T1Space Y] [Countable Y]

/-- A continuous map from a compact preconnected Hausdorff space to a countable T₁ space is
constant: its fibres are countably many pairwise disjoint closed sets covering the domain. -/
theorem PreconnectedSpace.constant_of_countable [T2Space X] [CompactSpace X]
    (hp : PreconnectedSpace X) {f : X → Y} (hf : Continuous f) {x y : X} : f x = f y :=
  PreconnectedSpace.subsingleton_setOf_nonempty_of_iUnion_eq_univ (F := fun z : Y ↦ f ⁻¹' {z})
    (fun _ ↦ isClosed_singleton.preimage hf)
    (fun _ _ hab ↦ (disjoint_singleton.2 hab).preimage f) (by ext; simp)
    ⟨x, mem_singleton _⟩ ⟨y, mem_singleton _⟩

/-- In a countable T₁ space every path is constant. -/
theorem Path.eq_of_countable {x y : Y} (γ : Path x y) (s t : unitInterval) : γ s = γ t :=
  PreconnectedSpace.constant_of_countable inferInstance γ.continuous

/-- In a countable T₁ space two points joined by a path are equal. -/
theorem Joined.eq_of_countable {x y : Y} (h : Joined x y) : x = y := by
  simpa using h.somePath.eq_of_countable 0 1

/-- In a countable T₁ space the path component of a point is that point alone. -/
theorem pathComponent_eq_singleton_of_countable (x : Y) : pathComponent x = {x} := by
  ext y
  rw [mem_pathComponent_iff, mem_singleton_iff]
  exact ⟨fun h ↦ h.eq_of_countable.symm, fun h ↦ h ▸ Joined.refl x⟩

/-- A countable T₁ space with at least two points is not path connected. -/
theorem not_pathConnectedSpace_of_countable [Nontrivial Y] : ¬PathConnectedSpace Y := fun h ↦ by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne Y
  exact hxy (h.joined x y).eq_of_countable

end Countable


end

end _Consolidated_004
