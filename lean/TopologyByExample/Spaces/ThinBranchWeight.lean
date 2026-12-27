/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchLocal
public import TopologyByExample.Spaces.ThinBranchDensity

/-!
# Exact weight and π-weight

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open Cardinals RankedP

variable {I : Type} [Uncountable I] {B : Set (ℕ → I)}

theorem character_eq (B : Set (ℕ → I)) :
    piCharacter (Space B) = width I ∧ character (Space B) = width I := by
  have h := (aleph0_le_mk I).trans (width_lower I)
  constructor
  · simp only [piCharacter, fun x : Space B ↦ (local_values x).1,
      ciSup_const, max_eq_right h]
  simp only [character, fun x : Space B ↦ (local_values x).2, ciSup_const, max_eq_right h]

theorem noncountable_pi : ¬CountablePiCharacter (Space B) := by
  intro h
  obtain ⟨D, hd, hc⟩ := h.out (⟨∅, span_zero⟩ : Space B)
  exact aleph0_lt_mk.not_ge ((width_lower I).trans ((width_le hd).trans hc.le_aleph0))

theorem weight_eq (B : Set (ℕ → I)) :
    weight (Space B) = max (width I) #B ∧ piWeight (Space B) = max (width I) #B := by
  have h : weight (Space B) ≤ max (width I) #B := by
    apply (weight_le_max_card_character _).trans
    rw [card, size, (character_eq B).2]
    have ht : #I ≤ max (width I) #B := (width_lower I).trans (le_max_left _ _)
    exact max_le (max_le ((aleph0_le_mk I).trans ht)
      (max_le ht (le_max_right _ _))) (le_max_left _ _)
  have l : max (width I) #B ≤ piWeight (Space B) := max_le
    ((character_eq B).1.symm.trans_le (piCharacter_le_piWeight _))
    (branch_lower.trans (density_le_piWeight _))
  exact ⟨le_antisymm h (l.trans (piWeight_le_weight _)),
    le_antisymm ((piWeight_le_weight _).trans h) l⟩

theorem Thin.weight_eq (h : Thin B) : weight (Space B) = width I :=
  (TopologyByExample.ThinBranch.weight_eq B).1.trans (max_eq_left h.le_width)

theorem weight_small (hi : #I ≤ 𝔠) : WeightAtMostContinuum (Space B) := by
  let C := parts (Set.univ : Set (Node I))
  have hc : Tests C :=
    ⟨fun _ h ↦ h.1, fun K h ↦ ⟨K, ⟨h, subset_univ _⟩, Subset.rfl⟩⟩
  apply weight_le_continuum_iff.mp
  rw [(weight_eq B).1]
  refine max_le (hc.le.trans (parts_le ((mk_set_le _).trans ((node_size I).trans_le hi)))) ?_
  apply (mk_set_le _).trans
  rw [mk_arrow, lift_id, lift_id, mk_nat]
  exact (power_le_power_right hi).trans_eq continuum_power_aleph0

end TopologyByExample.ThinBranch
