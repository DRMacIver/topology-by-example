/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Separation.GDelta
import Mathlib.Data.Set.Card.Arithmetic

/-!
# Sub-Ostaszewski spaces

A sub-Ostaszewski space is a locally compact Hausdorff topology on an uncountable well-ordered
set, in which initial segments are countable and open, and in which every uncountable set has a
co-countable closure. Such a space is hereditarily separable and is not Lindelöf. Its one-point
compactification is a hereditarily separable compact Hausdorff space which is not perfectly normal.
If the space is countably compact, then it is perfectly normal and not compact.

Hereditary separability is proved without a transfinite construction. The points `a` of a set `A`
which are not in the closure of the smaller points of `A` form a discrete subspace which is dense
in `A`. An uncountable discrete set would split into two uncountable parts, and the closure of one
of them would meet the other.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

universe u

namespace TopologyByExample

/-- A sub-Ostaszewski space: a locally compact Hausdorff topology on an uncountable well-ordered
set with countable open initial segments, where uncountable sets have co-countable closures. -/
structure IsSubOstaszewski (X : Type u) [TopologicalSpace X] [LinearOrder X] : Prop where
  /-- The order is a well-order. -/
  wellFoundedLT : WellFoundedLT X
  /-- The space is uncountable. -/
  uncountable : Uncountable X
  /-- Proper initial segments are countable. -/
  countable_Iio (a : X) : (Iio a).Countable
  /-- Proper initial segments are open. -/
  isOpen_Iio (a : X) : IsOpen (Iio a)
  /-- The space is Hausdorff. -/
  t2Space : T2Space X
  /-- The space is locally compact. -/
  locallyCompactSpace : LocallyCompactSpace X
  /-- An uncountable set is dense apart from countably many points. -/
  countable_compl_closure (Y : Set X) (hY : ¬ Y.Countable) : (closure Y)ᶜ.Countable

/-- There is a sub-Ostaszewski space. -/
@[expose] def ExistsSubOstaszewskiSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (_ : LinearOrder X), IsSubOstaszewski X

/-- There is a countably compact sub-Ostaszewski space. -/
@[expose] def ExistsCountablyCompactSubOstaszewskiSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (_ : LinearOrder X),
    IsSubOstaszewski X ∧ CountablyCompactSpace X

namespace IsSubOstaszewski

variable {X : Type u} [TopologicalSpace X] [LinearOrder X] (h : IsSubOstaszewski X)

include h

/-- Countable sets are bounded. -/
theorem exists_subset_Iio {S : Set X} (hS : S.Countable) : ∃ a, S ⊆ Iio a := by
  by_contra! hn
  have := h.uncountable
  refine not_countable_univ (α := X) ((hS.biUnion fun s _ ↦
    (h.countable_Iio s).union (countable_singleton s)).mono fun a _ ↦ ?_)
  obtain ⟨s, hs, hsa⟩ := not_subset.mp (hn a)
  exact mem_iUnion₂.mpr ⟨s, hs, (not_lt.mp hsa).lt_or_eq.imp id id⟩

/-- Compact sets are countable. -/
theorem countable_of_isCompact {K : Set X} (hK : IsCompact K) : K.Countable := by
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun a ↦ Iio a) h.isOpen_Iio fun x _ ↦ by
    obtain ⟨a, ha⟩ := h.exists_subset_Iio (countable_singleton x)
    exact mem_iUnion.mpr ⟨a, ha rfl⟩
  exact (t.countable_toSet.biUnion fun a _ ↦ h.countable_Iio a).mono ht

/-- A set all of whose points are isolated in it is countable. -/
theorem countable_of_discrete {D : Set X}
    (hD : ∀ d ∈ D, ∃ U, IsOpen U ∧ d ∈ U ∧ U ∩ D ⊆ {d}) : D.Countable := by
  by_contra hn
  obtain ⟨s, t, rfl, hst, hc⟩ := Infinite.exists_union_disjoint_cardinal_eq_of_infinite
    (s := D) fun hf ↦ hn hf.countable
  have hiff : s.Countable ↔ t.Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable, ← Cardinal.le_aleph0_iff_set_countable, hc]
  have hs : ¬ s.Countable := fun hs ↦ hn (hs.union (hiff.mp hs))
  have ht : ¬ t.Countable := fun ht ↦ hs (hiff.mpr ht)
  refine ht ((h.countable_compl_closure s hs).mono fun d hd ↦ mem_compl fun hd' ↦ ?_)
  obtain ⟨U, hU, hdU, hUD⟩ := hD d (Or.inr hd)
  obtain ⟨x, hxU, hxs⟩ := mem_closure_iff.mp hd' U hU hdU
  obtain rfl : x = d := hUD ⟨hxU, Or.inl hxs⟩
  exact hst.ne_of_mem hxs hd rfl

/-- Every set has a countable subset which is dense in it. -/
theorem exists_countable_subset_closure (A : Set X) :
    ∃ D ⊆ A, D.Countable ∧ A ⊆ closure D := by
  have := h.wellFoundedLT
  let D := {a ∈ A | a ∉ closure (A ∩ Iio a)}
  refine ⟨D, sep_subset _ _, h.countable_of_discrete fun d hd ↦ ?_, fun a ↦ ?_⟩
  · obtain ⟨b, hb⟩ := h.exists_subset_Iio (countable_singleton d)
    obtain ⟨m, hdm, hm⟩ := wellFounded_lt.has_min (Ioi d) ⟨b, hb rfl⟩
    refine ⟨Iio m \ closure (A ∩ Iio d), (h.isOpen_Iio m).sdiff isClosed_closure,
      ⟨hdm, hd.2⟩, ?_⟩
    · rintro x ⟨⟨hx, hx'⟩, hxA, -⟩
      exact (not_lt.mp fun hdx ↦ hm x hdx hx).lt_or_eq.elim
        (fun hlt ↦ (hx' (subset_closure ⟨hxA, hlt⟩)).elim) id
  · induction a using WellFoundedLT.induction with
    | ind a ih =>
      intro ha
      by_cases had : a ∈ closure (A ∩ Iio a)
      · exact closure_minimal (fun x (hx : x ∈ A ∩ Iio a) ↦ ih x hx.2 hx.1) isClosed_closure had
      · exact subset_closure ⟨ha, had⟩

/-- The one-point compactification is hereditarily separable. -/
theorem hereditarilySeparableSpace_onePoint : HereditarilySeparableSpace (OnePoint X) := by
  refine ⟨fun S ↦ ?_⟩
  obtain ⟨D, hDA, hD, hAD⟩ := h.exists_countable_subset_closure ((↑) ⁻¹' S : Set X)
  let E : Set (OnePoint X) := (↑) '' D ∪ (S ∩ {OnePoint.infty})
  have hE : E.Countable :=
    (hD.image _).union ((countable_singleton _).mono inter_subset_right)
  have hES : E ⊆ S := union_subset (image_subset_iff.mpr hDA) inter_subset_left
  refine ⟨(↑) ⁻¹' E, hE.preimage Subtype.val_injective, fun x ↦ ?_⟩
  rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image, mem_preimage,
    Subtype.image_preimage_coe, inter_eq_right.mpr hES]
  obtain ⟨x, hx⟩ := x
  induction x using OnePoint.rec with
  | infty => exact subset_closure (Or.inr ⟨hx, rfl⟩)
  | coe x =>
    exact closure_mono subset_union_left
      (image_closure_subset_closure_image OnePoint.continuous_coe ⟨x, hAD hx, rfl⟩)

/-- The one-point compactification is not perfectly normal. -/
theorem not_perfectlyNormalSpace_onePoint : ¬ PerfectlyNormalSpace (OnePoint X) := by
  intro hP
  have := h.t2Space
  have := h.locallyCompactSpace
  obtain ⟨T, hTo, hTc, hT⟩ := hP.closed_gdelta
    (isClosed_singleton (x := (OnePoint.infty : OnePoint X)))
  have := h.uncountable
  refine not_countable_univ (α := X) (Countable.mono ?_ (hTc.biUnion
    (t := fun U _ ↦ ((↑) ⁻¹' Uᶜ : Set X)) fun U hU ↦ ?_))
  · intro x _
    have hx : (x : OnePoint X) ∉ ⋂₀ T := hT ▸ OnePoint.coe_ne_infty x
    obtain ⟨U, hU, hxU⟩ := by simpa only [mem_sInter, not_forall] using hx
    exact mem_iUnion₂.mpr ⟨U, hU, hxU⟩
  · have hi : (OnePoint.infty : OnePoint X) ∈ U :=
      mem_sInter.mp (hT ▸ mem_singleton _ : (OnePoint.infty : OnePoint X) ∈ ⋂₀ T) U hU
    exact h.countable_of_isCompact ((OnePoint.isOpen_iff_of_mem hi).mp (hTo U hU)).2

/-- Closed sets are `Gδ` sets. -/
theorem isGδ_of_isClosed {F : Set X} (hF : IsClosed F) : IsGδ F := by
  have := h.t2Space
  by_cases hc : F.Countable
  · obtain ⟨a, ha⟩ := h.exists_subset_Iio hc
    have he : F = Iio a ∩ (Iio a \ F)ᶜ := by
      ext x
      simp only [mem_inter_iff, mem_compl_iff, mem_sdiff, not_and, not_not]
      exact ⟨fun hx ↦ ⟨ha hx, fun _ ↦ hx⟩, fun hx ↦ hx.2 hx.1⟩
    rw [he]
    exact (h.isOpen_Iio a).isGδ.inter ((h.countable_Iio a).mono sdiff_subset).isGδ_compl
  · have := (h.countable_compl_closure F hc).isGδ_compl
    rwa [compl_compl, hF.closure_eq] at this

/-- A countably compact sub-Ostaszewski space is perfectly normal. -/
theorem perfectlyNormalSpace [CountablyCompactSpace X] : PerfectlyNormalSpace X := by
  have := h.t2Space
  have := h.locallyCompactSpace
  have hcpt {F : Set X} (hF : IsClosed F) (hc : F.Countable) : IsCompact F :=
    hc.isLindelof.isCompact hF.isCountablyCompact
  refine { normal := fun s t hs ht hst ↦ ?_, closed_gdelta := fun _ ↦ h.isGδ_of_isClosed }
  by_cases hc : s.Countable
  · exact SeparatedNhds.of_isCompact_isClosed (hcpt hs hc) ht hst
  · have hc' := h.countable_compl_closure s hc
    rw [hs.closure_eq] at hc'
    exact (SeparatedNhds.of_isCompact_isClosed (hcpt ht (hc'.mono hst.subset_compl_left)) hs
      hst.symm).symm

/-- A sub-Ostaszewski space is not compact. -/
theorem not_compactSpace : ¬ CompactSpace X := fun _ ↦
  have := h.uncountable
  not_countable_univ (h.countable_of_isCompact isCompact_univ)

end IsSubOstaszewski

/-- If there is a sub-Ostaszewski space, then some hereditarily separable compact Hausdorff space is
not perfectly normal. -/
theorem ExistsSubOstaszewskiSpace.exists_compact (h : ExistsSubOstaszewskiSpace) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      HereditarilySeparableSpace X ∧ ¬ PerfectlyNormalSpace X := by
  obtain ⟨X, _, _, h⟩ := h
  have := h.t2Space
  have := h.locallyCompactSpace
  exact ⟨OnePoint X, inferInstance, inferInstance, inferInstance,
    h.hereditarilySeparableSpace_onePoint, h.not_perfectlyNormalSpace_onePoint⟩

end TopologyByExample
