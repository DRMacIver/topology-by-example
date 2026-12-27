/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerLarge
public import TopologyByExample.Spaces.SplitPowerWeight
public import TopologyByExample.Theorems.PiBases
import TopologyByExample.Cardinals.TinyBundle008
import TopologyByExample.Cardinals.TinyBundle005
import TopologyByExample.Cardinals.TinyBundle004
import TopologyByExample.Cardinals.Inequalities

/-!
# Local cardinal invariants of split Cantor powers

Countable neighbourhood bases in each factor give the upper
bound. Independent coordinates give matching lower bounds for
tightness and the two weaker characters.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open OpenProblems.Solutions.TbeOp0149 Cardinal Cardinals

namespace SplitSet

variable (A : SplitSet) (I : Type) [Nonempty I]

theorem char_bound : character (I → A.Point) ≤ max ℵ₀ #I := by
  classical
  rw [character_le_iff (le_max_left _ _)]
  intro x
  let B (s : Finset (I × ℕ)) : Set (I → A.Point) :=
    ⋂ p ∈ s, (fun z : I → A.Point ↦ z p.1) ⁻¹' N (x p.1) p.2
  refine ⟨range B, ?_, ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨s, rfl⟩
    exact ⟨isOpen_biInter_finset fun p _ ↦
      (isOpen_N _ _).preimage (continuous_apply p.1),
      mem_iInter₂.mpr fun p _ ↦ mem_N_self _ _⟩
  · intro W hw hx
    obtain ⟨s, U, hu, hs⟩ := isOpen_pi_iff.mp hw x hx
    have h₁ (i : I) : ∃ k, i ∈ s → N (x i) k ⊆ U i := by
      by_cases hi : i ∈ s
      · obtain ⟨k, -, hk⟩ := (nhds_basis_N (x i)).mem_iff.mp
          ((hu i hi).1.mem_nhds (hu i hi).2)
        exact ⟨k, fun _ ↦ hk⟩
      exact ⟨0, fun h ↦ (hi h).elim⟩
    choose k hk using h₁
    refine ⟨_, mem_range_self (f := B) (s.image fun i ↦ (i, k i)), fun z hz ↦ hs ?_⟩
    intro i hi
    exact hk i hi (mem_iInter₂.mp hz (i, k i) (Finset.mem_image_of_mem _ hi))
  rw [mk_finset_of_infinite, mk_prod, lift_id, lift_id, mk_nat]
  exact Cardinal.mul_le_of_le (le_max_left _ _) (le_max_right _ _) (le_max_left _ _)

theorem local_cardinals :
    character (I → A.Point) = max ℵ₀ #I ∧ piCharacter (I → A.Point) = max ℵ₀ #I ∧
      pseudocharacter (I → A.Point) = max ℵ₀ #I ∧ tightness (I → A.Point) = max ℵ₀ #I := by
  have := A.nontrivial
  obtain ⟨-, hp, hq⟩ := Standard.coords_le_power I A.Point
  have ht := Standard.mk_le_tightness_power I A.Point
  have hc := A.char_bound I
  exact ⟨hc.antisymm (max_le (aleph0_le_character _) (hp.trans (piCharacter_le_character _))),
    ((piCharacter_le_character _).trans hc).antisymm (max_le (aleph0_le_piCharacter _) hp),
    ((pseudocharacter_le_character _).trans hc).antisymm
      (max_le (aleph0_le_pseudocharacter _) hq),
    ((tightness_le_character _).trans hc).antisymm (max_le (aleph0_le_tightness _) ht)⟩

theorem small_pi_weight (h : #I ≤ 𝔠) : piWeight (I → A.Point) = max ℵ₀ #I := by
  rw [piWeight_eq_max_density_piCharacter, density_eq_aleph0_iff.mpr (A.small_separable I h),
    (A.local_cardinals I).2.1, max_eq_right (le_max_left _ _)]

theorem pi_weight : piWeight (I → A.Point) = max ℵ₀ #I := by
  rcases le_total #I 𝔠 with h | h
  · exact A.small_pi_weight I h
  apply le_antisymm
  · refine (piWeight_le_weight _).trans ?_
    rw [A.weight_eq]
    exact max_le (le_max_right _ _) (le_max_of_le_right
      (((mk_set_le A.Y).trans_eq cantor_card).trans h))
  exact (A.local_cardinals I).2.1.symm.trans_le (piCharacter_le_piWeight _)

theorem no_tight [Uncountable I] : ¬CountablyTightSpace (I → A.Point) := by
  intro h
  exact aleph0_lt_mk.not_ge ((le_max_right _ _).trans_eq
    ((A.local_cardinals I).2.2.2.symm.trans (tightness_eq_aleph0_iff.mpr h)))

theorem no_pi [Uncountable I] : ¬CountablePiCharacter (I → A.Point) := by
  intro h
  exact aleph0_lt_mk.not_ge ((le_max_right _ _).trans_eq
    ((A.local_cardinals I).2.1.symm.trans (piCharacter_eq_aleph0_iff.mpr h)))

theorem no_gdelta [Uncountable I] : ¬∀ x : I → A.Point, IsGδ ({x} : Set (I → A.Point)) := by
  intro h
  exact aleph0_lt_mk.not_ge ((le_max_right _ _).trans_eq
    ((A.local_cardinals I).2.2.1.symm.trans (pseudocharacter_eq_aleph0_iff.mpr h)))

end SplitSet

end TopologyByExample.SplitPower
