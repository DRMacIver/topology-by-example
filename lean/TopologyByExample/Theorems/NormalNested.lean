/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaNormalLimits
public import TopologyByExample.Theorems.StrongLocalNested
public import Mathlib.Topology.NoetherianSpace

/-!
# Completely normal C-spaces have nested bases

Principal upper sets with a common upper bound have comparable
generators in a completely normal space. Their interiors therefore
form a nested base in the C-space case. Noetherianity suffices for
the C-space property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NormalNested

open StrongLocalNested Alpha.NormalLimits

variable {X : Type*} [TopologicalSpace X]

/-- A completely normal space has a neighbourhood consisting entirely
of points comparable to x whenever the incomparable points form a compact set. -/
theorem comparable_neighbourhood [CompletelyNormalSpace X] (x : X)
    (hc : IsCompact {y : X | ¬ x ⤳ y ∧ ¬ y ⤳ x}) :
    {y : X | x ⤳ y ∨ y ⤳ x} ∈ 𝓝 x := by
  let I := {y : X | ¬ x ⤳ y ∧ ¬ y ⤳ x}
  choose V W hv hw hx hy hd using fun y : I ↦ separate y.property.1 y.property.2
  obtain ⟨F, hf⟩ := hc.elim_finite_subcover W hw
    (fun y h ↦ mem_iUnion.mpr ⟨⟨y, h⟩, hy _⟩)
  refine mem_of_superset ((biInter_mem F.finite_toSet).mpr fun i _ ↦
    (hv i).mem_nhds (hx i)) fun y h ↦ ?_
  change x ⤳ y ∨ y ⤳ x
  by_contra! hn
  obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (hf hn)
  exact disjoint_left.mp (hd i) (mem_iInter₂.mp h i hi) hyi

/-- Every completely normal Noetherian space is a C-space. -/
theorem cSpace [CompletelyNormalSpace X] [NoetherianSpace X] : CSpace X := by
  constructor
  intro U hu x hx
  have hc := comparable_neighbourhood x (NoetherianSpace.isCompact _)
  by_cases h : ∀ y ∈ U, x ⤳ y → y ⤳ x
  · refine ⟨x, hx, mem_interior_iff_mem_nhds.mpr ?_⟩
    rw [saturation_singleton_eq]
    exact mem_of_superset (inter_mem (hu.mem_nhds hx) hc)
      fun y hy ↦ specLE_iff_specializes.mpr (hy.2.elim (h y hy.1) id)
  push Not at h
  obtain ⟨y, hy, hxy, hyx⟩ := h
  have hm : (closure {y})ᶜ ∈ 𝓝 x :=
    isClosed_closure.isOpen_compl.mem_nhds (mt specializes_iff_mem_closure.mpr hyx)
  refine ⟨y, hy, mem_interior_iff_mem_nhds.mpr ?_⟩
  rw [saturation_singleton_eq]
  refine mem_of_superset (inter_mem hm hc) fun z hz ↦ specLE_iff_specializes.mpr ?_
  rcases hz.2 with hxz | hzx
  · exact (comparable (p := 𝓝 x) hxz hxy).resolve_right
      (fun hyz ↦ hz.1 (specializes_iff_mem_closure.mp hyz))
  exact hzx.trans hxy

variable [CSpace X]

/-- Among C-spaces, complete normality is equivalent to having a
base of principal interiors whose intersecting members are nested. -/
theorem iff_nested : CompletelyNormalSpace X ↔
    IsTopologicalBasis (principalInteriors X) ∧ Nested (principalInteriors X) := by
  refine ⟨fun _ ↦ ⟨?_, ?_⟩, fun h ↦ ?_⟩
  · apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ ⟨_, rfl⟩
      exact isOpen_interior
    intro x U hx hu
    obtain ⟨y, hy, hi⟩ := CSpace.exists_mem_interior_saturation U hu x hx
    exact ⟨_, mem_range_self y, hi, interior_subset.trans
      (show saturation ({y} : Set X) ⊆ U from fun _ hz ↦ hz U ⟨hu, singleton_subset_iff.mpr hy⟩)⟩
  · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ ⟨z, hx, hy⟩
    have hx' := interior_subset hx
    have hy' := interior_subset hy
    simp only [saturation_singleton_eq] at hx' hy' ⊢
    rcases comparable (p := 𝓝 z) (specLE_iff_specializes.mp (show SpecLE x z from hx'))
        (specLE_iff_specializes.mp (show SpecLE y z from hy')) with h | h
    · exact Or.inl (interior_mono fun _ hw ↦ (specLE_iff_specializes.mpr h).trans hw)
    exact Or.inr (interior_mono fun _ hw ↦ (specLE_iff_specializes.mpr h).trans hw)
  have := hereditary_of_nested h.1 h.2
  exact completelyNormal_of_hereditaryCollectionwise

/-- The nested basis gives a well-ordered decreasing local basis. -/
theorem wellBased [h : CompletelyNormalSpace X] : RadialMore.WellBased X :=
  wellBased_of_nested (iff_nested.mp h).1 (iff_nested.mp h).2

/-- The nested basis also gives hereditary collectionwise normality. -/
theorem hereditary [h : CompletelyNormalSpace X] : HereditarilyCollectionwiseNormalSpace X :=
  hereditary_of_nested (iff_nested.mp h).1 (iff_nested.mp h).2

end TopologyByExample.NormalNested
