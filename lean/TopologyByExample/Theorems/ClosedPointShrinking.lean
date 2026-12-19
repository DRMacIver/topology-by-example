/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.ForbiddenTriples.Games
import all TopologyByExample.ForbiddenTriples.Games
public import TopologyByExample.Theorems.ClosedPointCovering
public import TopologyByExample.Theorems.CollectionwisePairs
import all TopologyByExample.Theorems.CollectionwisePairs
import Mathlib.Tactic.TypeStar

/-!
# Shrinking neighbourhoods by separating closed points

When every point specialises to a closed point, collectionwise Hausdorffness
separates any two points with disjoint closures. Compact neighbourhood closures
let us separate a point from a closed set missing its closure. Countable
paracompactness then gives pseudonormality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CollectionwiseHausdorffSpace

variable {X : Type*} [TopologicalSpace X] [CollectionwiseHausdorffSpace X]

/-- Distinct closed specialisations have disjoint open neighbourhoods, which
also contain the original points. -/
theorem separate_of_closedPoints
    (h : ∀ x : X, ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X)) {x y : X}
    (hd : Disjoint (closure ({x} : Set X)) (closure {y})) :
    SeparatedNhds ({x} : Set X) {y} := by
  obtain ⟨a, hxa, ha⟩ := h x
  obtain ⟨b, hyb, hb⟩ := h y
  have hne : a ≠ b := fun he ↦ disjoint_left.mp hd hxa (he.symm ▸ hyb)
  obtain ⟨U, V, hu, hv, hau, hbv, huv⟩ := separate ha hb hne
  exact ⟨U, V, hu, hv,
    singleton_subset_iff.mpr ((specializes_iff_mem_closure.mpr hxa).mem_open hu hau),
    singleton_subset_iff.mpr ((specializes_iff_mem_closure.mpr hyb).mem_open hv hbv), huv⟩

variable [LocallyRelativelyCompactSpace X]

/-- Separate the point from the part of the closed set in a compact
neighbourhood closure, then intersect with the neighbourhood. -/
theorem shrink_of_closedPoints
    (h : ∀ x : X, ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X))
    {x : X} {t : Set X} (ht : IsClosed t) (hd : Disjoint (closure {x}) t) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Disjoint (closure U) t := by
  obtain ⟨V, hv, hxv, hk⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
  have hs : SeparatedNhds {x} (closure V ∩ t) := by
    rw [separatedNhds_iff_disjoint, (hk.inter_right ht).disjoint_nhdsSet_right]
    intro y hy
    have hxy := separate_of_closedPoints h
      (hd.mono_right (closure_minimal (singleton_subset_iff.mpr hy.2) ht))
    simpa only [nhdsSet_singleton] using hxy.disjoint_nhdsSet
  obtain ⟨U, W, hu, hw, hx, hvt, hdw⟩ := hs
  refine ⟨U ∩ V, hu.inter hv, ⟨hx rfl, hxv⟩, disjoint_left.mpr fun y hy hyt ↦ ?_⟩
  exact disjoint_left.mp (hdw.closure_left hw) (closure_mono inter_subset_left hy)
    (hvt ⟨closure_mono inter_subset_right hy, hyt⟩)

variable [CountablyParacompactSpace X]

/-- A locally finite open refinement combines the neighbourhoods of the
countably many points without introducing new closure points on the other side. -/
theorem pseudonormal_of_closedPoints
    (h : ∀ x : X, ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X)) :
    PseudonormalSpace X := by
  constructor
  intro s t hc hs ht hd
  have : Countable s := hc.to_subtype
  choose U ho hx hu using fun x : s ↦ shrink_of_closedPoints h ht
    (hd.mono_left (closure_minimal (singleton_subset_iff.mpr x.property) hs))
  have hcov : ⋃₀ insert sᶜ (range U) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hxs : x ∈ s
    · exact ⟨_, mem_insert_of_mem _ (mem_range_self (f := U) ⟨x, hxs⟩), hx _⟩
    · exact ⟨_, mem_insert _ _, hxs⟩
  obtain ⟨V, hv, hvc, hf, href⟩ := CountablyParacompactSpace.locallyFinite_refinement _
    ((countable_range U).insert sᶜ) (by
      rintro _ (rfl | ⟨x, rfl⟩)
      · exact hs.isOpen_compl
      · exact ho x) hcov
  let I := {v : V | (v.val ∩ s).Nonempty}
  let W (i : I) := i.val.val
  have hfin : LocallyFinite W := hf.comp_injective Subtype.val_injective
  have hsW : s ⊆ ⋃ i, W i := by
    intro x hxs
    obtain ⟨v, hv', hxv⟩ := mem_sUnion.mp (hvc.symm ▸ mem_univ x : x ∈ ⋃₀ V)
    exact mem_iUnion.mpr ⟨⟨⟨v, hv'⟩, x, hxv, hxs⟩, hxv⟩
  refine ⟨⋃ i, W i, (closure (⋃ i, W i))ᶜ, isOpen_iUnion (fun i ↦ hv _ i.val.property),
    isClosed_closure.isOpen_compl, hsW, ?_, disjoint_compl_right.mono_left subset_closure⟩
  rw [hfin.closure_iUnion, compl_iUnion, subset_iInter_iff]
  intro i
  obtain ⟨u, hmem, hsub⟩ := href _ i.val.property
  rcases hmem with rfl | ⟨x, rfl⟩
  · obtain ⟨y, hy, hys⟩ := i.property
    exact (hsub hy hys).elim
  · exact ((hu x).mono_left (closure_mono hsub)).subset_compl_left

/-- Compact point closures supply closed specialisations in a T₀ space. -/
theorem pseudonormal_of_t0 [T0Space X] : PseudonormalSpace X :=
  pseudonormal_of_closedPoints fun x ↦ closedPoint_of_compact_closure_singleton x
    (isCompact_closure_singleton_of_locallyRelativelyCompact x)

/-- D-spaces in the sense of van Douwen supply closed specialisations directly. -/
theorem pseudonormal_of_dSpace (hd : VanDouwenDSpace X) : PseudonormalSpace X := by
  apply pseudonormal_of_closedPoints
  intro x
  obtain ⟨y, hy, hxy⟩ := ForbiddenTriples.closed_specialization X hd x
  exact ⟨y, hxy, hy⟩

end TopologyByExample.CollectionwiseHausdorffSpace
