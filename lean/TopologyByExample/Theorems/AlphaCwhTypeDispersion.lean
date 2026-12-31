/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCwhTypePoint
public import TopologyByExample.Theorems.AlphaCwhTypePseudo
public import TopologyByExample.Theorems.DispersionMinimal
import all TopologyByExample.Theorems.AlphaCwhTypePseudo

/-!
# Compact closures from countably many exceptional specialisations

If two distinct points are comparable in the specialisation order,
at least one belongs to any dispersion set. In a collectionwise
Hausdorff space with closed specialisations this controls the closed
points in the remainder of a compact set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CollectionwiseHausdorffSpace

variable {X : Type*} [TopologicalSpace X] [CollectionwiseHausdorffSpace X]

/-- The closed points in the closure of a compact set arise by
specialisation from the compact set itself. -/
private theorem specialisation_of_compact
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X))
    {K : Set X} (hk : IsCompact K) {y : X} (hy : y ∈ closure K) (hc : IsClosed ({y} : Set X)) :
    ∃ x ∈ K, y ∈ closure ({x} : Set X) := by
  by_contra! hn
  have hdis : SeparatedNhds {y} K := by
    rw [separatedNhds_iff_disjoint, hk.disjoint_nhdsSet_right]
    intro x hx
    have hd : Disjoint (closure {y}) (closure {x}) := by
      rw [hc.closure_eq, disjoint_singleton_left]
      exact hn x hx
    simpa only [nhdsSet_singleton] using (separate_of_closedPoints pts hd).disjoint_nhdsSet
  obtain ⟨U, V, hu, -, hyu, hkv, huv⟩ := hdis
  exact disjoint_left.mp (huv.closure_right hu) (hyu rfl) (closure_mono hkv hy)

/-- Allow a countable set of exceptions to the property that
specialisation from a point of K is trivial. -/
theorem compact_closure_of_exceptions
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X))
    {K D : Set X} (hk : IsCompact K) (hd : D.Countable)
    (he : ∀ x ∈ K, x ∉ D → ∀ y ∈ closure ({x} : Set X), y ∉ D → x = y) :
    IsCompact (closure K) := by
  choose r hr hc using fun x ↦ pts x
  let E := D ∪ r '' D
  have hec : E.Countable := hd.union (hd.image r)
  have hsub (y : X) (hy : y ∈ closure K) : r y ∈ K ∪ (E ∩ closure K) := by
    have hrc := closure_minimal (singleton_subset_iff.mpr hy) isClosed_closure (hr y)
    obtain ⟨x, hx, hxy⟩ := specialisation_of_compact pts hk hrc (hc y)
    by_cases hxD : x ∈ D
    · have heq : r x = r y := by
        by_contra hne
        have hd' : Disjoint (closure {r x}) (closure {r y}) := by
          rw [(hc x).closure_eq, (hc y).closure_eq, disjoint_singleton]
          exact hne
        obtain ⟨U, V, hu, hv, hxu, hyv, huv⟩ := separate_of_closedPoints pts hd'
        exact disjoint_left.mp huv ((specializes_iff_mem_closure.mpr (hr x)).mem_open hu (hxu rfl))
          ((specializes_iff_mem_closure.mpr hxy).mem_open hv (hyv rfl))
      exact Or.inr ⟨Or.inr ⟨x, hxD, heq⟩, hrc⟩
    by_cases hyD : r y ∈ D
    · exact Or.inr ⟨Or.inl hyD, hrc⟩
    exact Or.inl ((he x hx hxD _ hxy hyD) ▸ hx)
  have hl : IsLindelof (closure K) := by
    refine isLindelof_of_countable_subcover fun U ho hcov ↦ ?_
    have hl := hk.isLindelof.union (hec.mono (inter_subset_left (t := closure K))).isLindelof
    obtain ⟨I, hi, hh⟩ := hl.elim_countable_subcover U ho
      ((union_subset subset_closure inter_subset_right).trans hcov)
    refine ⟨I, hi, fun y hy ↦ ?_⟩
    obtain ⟨i, hi, hri⟩ := mem_iUnion₂.mp (hh (hsub y hy))
    exact mem_iUnion₂.mpr ⟨i, hi, (specializes_iff_mem_closure.mpr (hr y)).mem_open (ho i) hri⟩
  refine hl.isCompact (isCountablyCompact_closure_of_wayBelow pts ⟨subset_univ _, ?_⟩)
  intro U ho hc
  obtain ⟨F, hf, hfin, hcov⟩ := hk.elim_finite_subcover_image ho
    (by simpa only [sUnion_eq_biUnion] using (subset_univ K).trans hc)
  exact ⟨F, hf, hfin, by simpa only [sUnion_eq_biUnion] using hcov⟩

/-- Outside a countable dispersion set all specialisations are trivial. -/
theorem compact_closure_dispersion [HasCountableDispersionSet X]
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X))
    {K : Set X} (hk : IsCompact K) : IsCompact (closure K) := by
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  have : TotallyDisconnectedSpace (Dᶜ : Set X) := totallyDisconnectedSpace_subtype_iff.mpr hd
  apply compact_closure_of_exceptions pts hk hc
  intro x _ hx y hy hn
  have hs : (⟨x, hx⟩ : (Dᶜ : Set X)) ⤳ ⟨y, hn⟩ :=
    (subtype_specializes_iff _ _).mpr (specializes_iff_mem_closure.mpr hy)
  exact congrArg Subtype.val hs.eq

/-- Turn a compact neighbourhood into a closed compact neighbourhood. -/
theorem local_dispersion [HasCountableDispersionSet X] [WeaklyLocallyCompactSpace X]
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X)) :
    LocallyRelativelyCompactSpace X := by
  constructor
  intro x
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hx,
    (compact_closure_dispersion pts hk).of_isClosed_subset isClosed_closure
      (closure_mono interior_subset)⟩

variable [T0Space X]

/-- A single dispersion point already suffices for closed specialisations. -/
theorem local_dispersion_point [HasDispersionPoint X] [WeaklyLocallyCompactSpace X] :
    LocallyRelativelyCompactSpace X :=
  local_dispersion closed_specialisation_dispersion_point

/-- Countable metacompactness supplies closed specialisations. -/
theorem local_dispersion_countable [HasCountableDispersionSet X] [CountablyMetacompactSpace X]
    [WeaklyLocallyCompactSpace X] : LocallyRelativelyCompactSpace X :=
  local_dispersion DispersionMinimal.closedPoint

/-- Use the compact closures to shrink on a countable closed set. -/
theorem pseudo_type_dispersion [HasCountableDispersionSet X] [CountablyParacompactSpace X]
    (hp : PointwiseCountableType X) : PseudonormalSpace X :=
  pseudo_of_shrinks (fun hf ↦ shrink_of_type DispersionMinimal.closedPoint hp
    (fun _ ↦ compact_closure_dispersion DispersionMinimal.closedPoint) hf)

end TopologyByExample.CollectionwiseHausdorffSpace
