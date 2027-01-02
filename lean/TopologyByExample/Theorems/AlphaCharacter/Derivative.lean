/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCharacter.Compact
public import TopologyByExample.Theorems.PointwiseCountableType
import all TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Cardinals.TinyBundle004
import TopologyByExample.Cardinals.Inequalities

/-!
# Character of the derivative

In a Hausdorff space of pointwise countable type the least infinite
bound on local bases modulo finite sets is exactly the character of
the derivative. This is also its pseudocharacter. The same comparison
holds at any infinite cardinal bounding the outer bases of the compact
sets used at the individual points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open Cardinals

universe u

variable {X : Type u} [TopologicalSpace X] [T2Space X] {x : X} {K D : Set X}
  {κ : Cardinal.{u}}

/-- It suffices to bound the pseudocharacter on the nonisolated points
of K, with isolation understood in the ambient space. -/
theorem baseModFinite_of_psi (hk : ℵ₀ ≤ κ) (hx : x ∈ K) (hc : IsCompact K)
    (hb : OuterBase K κ) (hd : K ∩ cbDerivedSet univ ⊆ D) (hp : pseudocharacter D ≤ κ) :
    HasBaseModFinite x κ := by
  by_cases hn : x ∈ cbDerivedSet univ
  · let a : D := ⟨x, hd ⟨hx, hn⟩⟩
    obtain ⟨B, ho, he, hcard⟩ := (pseudocharacter_le_iff hk).mp hp a
    have hx' : a ∈ ⋂₀ B := he.symm ▸ mem_singleton _
    have ht (b : B) : ∃ T : Set X, IsClosed T ∧ T ∈ 𝓝 x ∧
        ∀ z ∈ K ∩ cbDerivedSet univ, z ∈ T → ∀ h : z ∈ D, (⟨z, h⟩ : D) ∈ b.val := by
      obtain ⟨U, hu, hu'⟩ := isOpen_induced_iff.mp (ho _ b.property)
      have hxu : x ∈ U := show a ∈ Subtype.val ⁻¹' U by
        rw [hu']
        exact mem_sInter.mp hx' _ b.property
      have hC := (hc.inter_right isClosed_cbDerivedSet_univ).diff hu
      obtain ⟨W, V, hw, hv, hs, hm, hd⟩ := hC.separation_of_notMem (x := x) fun h ↦ h.2 hxu
      refine ⟨Wᶜ, hw.isClosed_compl, mem_of_superset (hv.mem_nhds hm)
        (fun _ hz ↦ disjoint_right.mp hd hz), fun z hz hw' h ↦ ?_⟩
      rw [← hu']
      exact by_contra fun he ↦ hw' (hs ⟨hz, he⟩)
    choose T ht hm hs using ht
    refine baseModFinite_of_compact hk hx hc hb hcard ht hm ?_
    intro z hz
    have he' : (⟨z, hd hz.1⟩ : D) ∈ ⋂₀ B :=
      mem_sInter.mpr fun b h ↦ hs ⟨b, h⟩ z hz.1 (mem_iInter.mp hz.2 ⟨b, h⟩) _
    rw [he, mem_singleton_iff] at he'
    exact congr_arg Subtype.val he'
  exact baseModFinite_of_isolated (not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mp hn) hk

/-- Compare the three bounds for arbitrary compact outer bases. -/
theorem derived_bounds (hk : ℵ₀ ≤ κ)
    (h : ∀ x : X, ∃ K : Set X, x ∈ K ∧ IsCompact K ∧ OuterBase K κ) :
    ((∀ x : X, HasBaseModFinite x κ) ↔ character ↥(cbDerivedSet (univ : Set X)) ≤ κ) ∧
      (character ↥(cbDerivedSet (univ : Set X)) ≤ κ ↔
        pseudocharacter ↥(cbDerivedSet (univ : Set X)) ≤ κ) := by
  have hm : pseudocharacter ↥(cbDerivedSet (univ : Set X)) ≤ κ →
      ∀ x : X, HasBaseModFinite x κ := by
    intro hp x
    obtain ⟨K, hx, hc, hb⟩ := h x
    exact baseModFinite_of_psi hk hx hc hb inter_subset_right hp
  have he : character ↥(cbDerivedSet (univ : Set X)) ≤ κ →
      pseudocharacter ↥(cbDerivedSet (univ : Set X)) ≤ κ :=
    fun he ↦ (pseudocharacter_le_character _).trans he
  exact ⟨⟨character_derived_le hk, fun h ↦ hm (he h)⟩,
    ⟨he, fun h ↦ character_derived_le hk (hm h)⟩⟩

/-- For spaces of pointwise countable type every infinite cardinal works. -/
theorem derived_character (h : PointwiseCountableType X) :
    character ↥(cbDerivedSet (univ : Set X)) = pseudocharacter ↥(cbDerivedSet (univ : Set X)) ∧
      ∀ κ : Cardinal.{u}, ℵ₀ ≤ κ →
        ((∀ x : X, HasBaseModFinite x κ) ↔ character ↥(cbDerivedSet (univ : Set X)) ≤ κ) := by
  have hm (κ : Cardinal.{u}) (hk : ℵ₀ ≤ κ) := derived_bounds (X := X) hk (by
    intro x
    obtain ⟨K, hx, hc, hb⟩ := h x
    exact ⟨K, hx, hc, outerBase_of_countable hb hk⟩)
  exact ⟨le_antisymm ((hm _ (aleph0_le_pseudocharacter _)).2.mpr le_rfl)
    (pseudocharacter_le_character _), fun κ hk ↦ (hm κ hk).1⟩

end TopologyByExample.Alpha
