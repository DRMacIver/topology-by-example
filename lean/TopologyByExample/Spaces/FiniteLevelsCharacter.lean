/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsLower
public import TopologyByExample.Spaces.FiniteLevelsSize
public import TopologyByExample.Cardinals.TinyBundle004

/-!
# The exact character at the lower levels

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

open Cardinal Cardinals

variable {D : Type} [Infinite D] {k n : ℕ}

/-- At a nonisolated point, every family of open sets cutting out the
point uses at least as many tests as there are coordinates. -/
theorem tests (x : Point D k n) (hx : x.val.card < n)
    (U : Set (Set (Point D k n))) (ho : ∀ V ∈ U, IsOpen V) (he : ⋂₀ U = {x}) :
    #D ≤ max ℵ₀ #U := by
  classical
  have hm : x ∈ ⋂₀ U := he.symm ▸ mem_singleton _
  choose F hf using fun V : U ↦
    control ((ho _ V.property).mem_nhds (mem_sInter.mp hm _ V.property))
  have hcov : (↑x.val : Set D)ᶜ ⊆ ⋃ V : U, (↑(F V) : Set D) := by
    intro i hi
    by_contra h
    have ha := Finset.card_insert_of_notMem (show i ∉ x.val from hi)
    let y : Point D k n := ⟨insert i x.val, x.lower.trans (Finset.card_le_card
      (Finset.subset_insert _ _)), ha.le.trans hx⟩
    have hmem : y ∈ ⋂₀ U := by
      refine mem_sInter.mpr fun V hv ↦ hf ⟨V, hv⟩ y ?_
      intro d hd
      exact Finset.mem_insert.trans (or_iff_right
        (ne_of_mem_of_not_mem (mem_iUnion.mpr ⟨⟨V, hv⟩, hd⟩) h))
    rw [he, mem_singleton_iff] at hmem
    exact (ha.trans_ne (Nat.succ_ne_self _)) (congrArg (fun z ↦ z.val.card) hmem)
  have hk : ℵ₀ ≤ max ℵ₀ #U := le_max_left _ _
  exact (mk_compl_finset_of_infinite x.val).symm.le.trans ((mk_le_mk_of_subset hcov).trans
    ((mk_iUnion_le _).trans ((mul_le_mul' (le_max_right _ _) (ciSup_le' fun V ↦
      (le_aleph0_iff_set_countable.mpr (F V).countable_toSet).trans hk)).trans_eq
        (mul_eq_self hk))))

theorem characters (h : k < n) :
    pseudocharacter (Point D k n) = #D ∧ character (Point D k n) = #D := by
  have hp := aleph0_le_pseudocharacter (Point D k n)
  obtain ⟨x, hx⟩ := exists_size (D := D) k le_rfl h.le
  obtain ⟨U, ho, he, hc⟩ := (pseudocharacter_le_iff hp).mp le_rfl x
  have hl := (tests x (hx.trans_lt h) U ho he).trans (max_le hp hc)
  have hu := (character_le_weight _).trans_eq
    (sizes (D := D) h.le (Nat.zero_le k |>.trans_lt h)).2.2
  exact ⟨((pseudocharacter_le_character _).trans hu).antisymm hl,
    hu.antisymm (hl.trans (pseudocharacter_le_character _))⟩

end Point

end TopologyByExample.FiniteLevels
