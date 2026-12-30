/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecMartin.Concentration
public import TopologyByExample.Cardinals.GDeltaLindelof
import TopologyByExample.Theorems.CountableSpread

/-!
# Concentration bounds the Lindelöf degree of the Gδ modification

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecMartin

open Cardinal CardinalCharacteristics Cardinals

universe u

variable {X : Type u} [TopologicalSpace X] {Q : Set X} {κ : Cardinal.{u}}

/-- Concentration on a countable set, with complements of size at most
κ, persists in the Gδ modification when κ⁺ < 𝔟. In particular the
modification has Lindelöf degree at most κ. -/
theorem degree (hk : ℵ₀ ≤ κ) (hb : Order.succ κ < Cardinal.lift.{u} boundingNumber)
    (hq : Q.Countable) (h : ∀ U : Set X, IsOpen U → Q ⊆ U → #(Uᶜ : Set X) ≤ κ) :
    gdeltaLindelofDegree X ≤ κ := by
  apply (gdeltaLindelofDegree_le_iff hk).mpr
  intro G ho he
  choose V hv hv' using fun x ↦ mem_sUnion.mp
    (show x ∈ ⋃₀ G from he.symm ▸ mem_univ x)
  let H := V '' Q
  have hh : H ⊆ G := image_subset_iff.mpr fun x _ ↦ hv x
  have hc : Q ⊆ ⋃₀ H := fun x hx ↦ mem_sUnion.mpr ⟨_, mem_image_of_mem _ hx, hv' x⟩
  have hs := concentration hk hb hq h (fun U hu ↦ ho U (hh hu)) hc
  refine ⟨H ∪ V '' (⋃₀ H)ᶜ, union_subset hh (image_subset_iff.mpr (fun x _ ↦ hv x)),
    (mk_union_le _ _).trans ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · exact (add_le_add ((le_aleph0_iff_set_countable.mpr (hq.image V)).trans hk)
      ((mk_image_le).trans hs)).trans_eq (Cardinal.add_eq_self hk)
  by_cases hx : x ∈ ⋃₀ H
  · exact sUnion_mono subset_union_left hx
  exact mem_sUnion.mpr ⟨V x, .inr (mem_image_of_mem _ hx), hv' x⟩

/-- If 𝔟 > ℵ₁, every space concentrated on a countable set has
Lindelöf Gδ modification. -/
theorem modification (hb : ¬ boundingNumber = ℵ₁)
    (hq : Q.Countable) (h : ∀ U : Set X, IsOpen U → Q ⊆ U → Uᶜ.Countable) :
    LindelofGDeltaModification X := by
  have hh : Order.succ ℵ₀ < Cardinal.lift.{u} boundingNumber := by
    rw [succ_aleph0]
    simpa using Cardinal.lift_lt.{0, u}.mpr
      (lt_of_le_of_ne aleph_one_le_boundingNumber (Ne.symm hb))
  exact gdeltaLindelofDegree_eq_aleph0_iff.mp (le_antisymm
    (degree le_rfl hh hq fun U hu hs ↦ le_aleph0_iff_set_countable.mpr (h U hu hs))
    (aleph0_le_gdeltaLindelofDegree X))

/-- Countably many nonisolated points and countable extent suffice,
without any separation hypothesis. -/
theorem of_few (hb : ¬ boundingNumber = ℵ₁)
    (hq : {x : X | ¬ IsOpen ({x} : Set X)}.Countable)
    (he : ∀ D : Set X, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) :
    LindelofGDeltaModification X := by
  apply modification hb hq
  intro U hu hs
  apply countableExtent_iff.mp he _ hu.isClosed_compl
  exact isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨{x}, by_contra fun h ↦ hx (hs h),
      inter_eq_self_of_subset_left (singleton_subset_iff.mpr hx)⟩

end TopologyByExample.NodecMartin
