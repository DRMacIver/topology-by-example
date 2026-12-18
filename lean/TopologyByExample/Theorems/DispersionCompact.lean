/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableCompactScattered
public import TopologyByExample.Theorems.SemiregularBaire
public import TopologyByExample.Theorems.DispersionHomotopy
public import TopologyByExample.Theorems.GenericPoints

/-!
# Dispersion points and compact neighbourhoods

In countable connected spaces with compact neighbourhoods every open set
containing a dispersion point is dense. Under semiregularity such a point
is focal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [Countable X] [WeaklyLocallyCompactSpace X]

/-- No nonempty open set can miss an open neighbourhood of the dispersion point. -/
theorem dense_of_open_dispersion [PreconnectedSpace X] {p : X}
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) {V : Set X} (hv : IsOpen V) (h : p ∈ V) :
    Dense V := by
  intro x
  by_contra hx
  obtain ⟨K, hk, hxk⟩ := exists_compact_mem_nhds x
  let D := K ∩ Vᶜ
  let U := interior K ∩ (closure V)ᶜ
  have hxu : x ∈ U := ⟨mem_interior_iff_mem_nhds.mpr hxk, hx⟩
  have hu : IsOpen U := isOpen_interior.inter isClosed_closure.isOpen_compl
  have hs : U ⊆ D := fun y hy ↦ ⟨interior_subset hy.1, fun he ↦ hy.2 (subset_closure he)⟩
  have hdp : D ⊆ {p}ᶜ := fun y hy he ↦ hy.2 ((show y = p from he).symm ▸ h)
  have : CompactSpace D := isCompact_iff_compactSpace.mp (hk.inter_right hv.isClosed_compl)
  have : TotallyDisconnectedSpace D := totallyDisconnectedSpace_subtype_iff.mpr
    (fun S hS ↦ hp S (hS.trans hdp))
  have : ScatteredSpace D := countable_totallyDisconnected_compact_scattered
  obtain ⟨y, hy, O, ho, he⟩ := ScatteredSpace.exists_isolated
    (s := (Subtype.val : D → X) ⁻¹' U) ⟨⟨x, hs hxu⟩, hxu⟩
  obtain ⟨W, hw, hwo, hyw⟩ := mem_nhds_iff.mp ho
  obtain ⟨A, ha, rfl⟩ := isOpen_induced_iff.mp hwo
  have his : IsOpen ({y.val} : Set X) := by
    have eq : A ∩ U = {y.val} := by
      refine Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hyw, hy⟩)
      rintro z ⟨hz, hzu⟩
      exact congrArg Subtype.val (show (⟨z, hs hzu⟩ : D) = y from he ⟨hw hz, hzu⟩)
    rw [← eq]
    exact ha.inter hu
  have hn : p ∉ closure ({y.val} : Set X) := by
    intro hm
    obtain ⟨z, hz, rfl⟩ := mem_closure_iff.mp hm V hv h
    exact y.property.2 hz
  have hc : IsClosed ({y.val} : Set X) := by
    have ht : closure ({y.val} : Set X) ⊆ {p}ᶜ :=
      fun z hz he ↦ hn ((show z = p from he) ▸ hz)
    have hsub := hp _ ht isPreconnected_singleton.closure
    exact isClosed_of_closure_subset fun z hz ↦ hsub hz (subset_closure rfl)
  have hall := (show IsClopen ({y.val} : Set X) from ⟨hc, his⟩).eq_univ (singleton_nonempty _)
  exact hn (subset_closure (hall.symm ▸ mem_univ p))

variable [SemiregularSpace X]

omit [Countable X] [WeaklyLocallyCompactSpace X] in
private theorem focal_of_dense {p : X} (h : ∀ V : Set X, IsOpen V → p ∈ V → Dense V) :
    HasFocalPoint X := by
  refine HasFocalPoint.iff_unique_nhds.mpr ⟨p, fun U hu ↦ ?_⟩
  obtain ⟨V, hs, hv, hp⟩ := mem_nhds_iff.mp hu
  obtain ⟨R, hr, he, hrV⟩ := (semiregularSpace_iff_isRegularOpen.mp
    (inferInstance : SemiregularSpace X)).exists_subset_of_mem_open hp hv
  have heq : interior (closure R) = R := hr
  rw [(h R hr.isOpen he).closure_eq, interior_univ] at heq
  exact univ_subset_iff.mp (heq ▸ hrV.trans hs)

/-- In a countable semiregular space with compact neighbourhoods a dispersion
point has only the whole space as a neighbourhood. -/
theorem focal_of_countable_semiregular_weaklyLocallyCompact_dispersion
    [HasDispersionPoint X] : HasFocalPoint X := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  exact focal_of_dense fun _ ho h ↦ dense_of_open_dispersion hp ho h

/-- The same focal point conclusion holds for nonempty biconnected spaces. -/
theorem focal_of_countable_semiregular_weaklyLocallyCompact_biconnected
    [BiconnectedSpace X] [Nonempty X] : HasFocalPoint X := by
  by_cases hd : HasDispersionPoint X
  · exact focal_of_countable_semiregular_weaklyLocallyCompact_dispersion
  by_cases ht : T1Space X
  · obtain ⟨x, hx⟩ := (dense_isolated_of_countable_semiregular_weaklyLocallyCompact
      (X := X)).nonempty
    have hall := (show IsClopen ({x} : Set X) from ⟨isClosed_singleton, hx⟩).eq_univ
      (singleton_nonempty _)
    exact HasFocalPoint.iff_unique_nhds.mpr ⟨x, fun U hu ↦
      univ_subset_iff.mp (hall ▸ singleton_subset_iff.mpr (mem_of_mem_nhds hu))⟩
  obtain ⟨p, hp⟩ := HasGenericPoint.iff_dense.mp
    (BiconnectedSpace.generic_of_not_t1_of_not_dispersion ht hd)
  exact focal_of_dense (p := p) fun _ _ h ↦ hp.mono (singleton_subset_iff.mpr h)

end TopologyByExample
