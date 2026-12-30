/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofDeleted

/-!
# Two points with cocountable neighbourhoods

After choosing a cover member at one ordered pair, it suffices to
cover countably many rows and columns of the deleted square.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.LindelofDeletedSquare

variable {X : Type*} [TopologicalSpace X]

private theorem of_remainder {s : Set X} {x : X} (hx : x ∈ s)
    (h : ∀ U : Set X, x ∈ U → IsOpen U → ∃ t ⊆ s, IsLindelof t ∧ s \ U ⊆ t) :
    IsLindelof s := by
  refine isLindelof_of_countable_subcover fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  obtain ⟨t, ht, hl, hu⟩ := h (U i) hi (ho i)
  obtain ⟨A, ha, he⟩ := hl.elim_countable_subcover U ho (ht.trans hc)
  refine ⟨insert i A, ha.insert i, fun y hy ↦ ?_⟩
  by_cases hyi : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, mem_insert _ _, hyi⟩
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (he (hu ⟨hy, hyi⟩))
  exact mem_iUnion₂.mpr ⟨j, mem_insert_of_mem _ hj, hyj⟩

/-- Two distinct points with cocountable neighbourhoods suffice for the
deleted square to be Lindelöf. -/
theorem of_two_cocountable_points {p q : X} (hne : p ≠ q)
    (hp : ∀ U : Set X, p ∈ U → IsOpen U → Uᶜ.Countable)
    (hq : ∀ V : Set X, q ∈ V → IsOpen V → Vᶜ.Countable) :
    LindelofDeletedSquare X := by
  have puncture (x : X) : IsLindelof ({x}ᶜ : Set X) := by
    obtain ⟨y, hy, h⟩ : ∃ y : X, y ≠ x ∧ ∀ U : Set X, y ∈ U → IsOpen U → Uᶜ.Countable := by
      by_cases he : p = x
      · exact ⟨q, he ▸ hne.symm, hq⟩
      exact ⟨p, he, hp⟩
    refine of_remainder (x := y) hy fun U hu ho ↦ ?_
    exact ⟨_, sdiff_subset, ((h U hu ho).mono (sdiff_subset_compl _ _)).isLindelof, Subset.rfl⟩
  refine of_remainder (x := (p, q)) hne fun W hw ho ↦ ?_
  obtain ⟨U, V, hu, hv, hpu, hqv, h⟩ := isOpen_prod_iff.mp ho p q hw
  let R (a : X) := (fun b : X ↦ (a, b)) '' {a}ᶜ
  let C (b : X) := (fun a : X ↦ (a, b)) '' {b}ᶜ
  have hr (a : X) : IsLindelof (R a) :=
    (puncture a).image (continuous_const.prodMk continuous_id)
  have hc (b : X) : IsLindelof (C b) :=
    (puncture b).image (continuous_id.prodMk continuous_const)
  refine ⟨(⋃ a ∈ Uᶜ, R a) ∪ (⋃ b ∈ Vᶜ, C b), ?_,
    ((hp U hpu hu).isLindelof_biUnion (fun a _ ↦ hr a)).union
      ((hq V hqv hv).isLindelof_biUnion fun b _ ↦ hc b), ?_⟩
  · refine union_subset (iUnion₂_subset fun a _ ↦ ?_) (iUnion₂_subset fun b _ ↦ ?_)
    · rintro _ ⟨b, hb, rfl⟩
      exact (show b ≠ a from hb).symm
    · rintro _ ⟨a, ha, rfl⟩
      exact ha
  · rintro ⟨a, b⟩ ⟨hab, hw⟩
    change a ≠ b at hab
    by_cases ha : a ∈ U
    · have hb : b ∉ V := fun hb ↦ hw (h ⟨ha, hb⟩)
      exact Or.inr (mem_iUnion₂.mpr ⟨b, hb, a, hab, rfl⟩)
    exact Or.inl (mem_iUnion₂.mpr ⟨a, ha, b, hab.symm, rfl⟩)

end TopologyByExample.LindelofDeletedSquare
