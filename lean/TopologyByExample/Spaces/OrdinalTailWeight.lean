/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailSize
public import TopologyByExample.Spaces.OrdinalTailWidth
public import TopologyByExample.Spaces.ThinBranchWeight

/-!
# All four weight and character invariants coincide

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

open Cardinals Sapirovskii

variable {I : Type} [LinearOrder I] [WellFoundedLT I] [Uncountable I]

theorem local_values (x : Space I) :
    localPiCharacter _ x = width I ∧ localCharacter _ x = width I := by
  obtain ⟨C, hc, hs, he⟩ := exists_nhds_basis_mk_eq_localCharacter x
  let T := {κ : Cardinal | ∃ D : Set (Set (Space I)),
    (∀ b ∈ D, IsOpen b ∧ b.Nonempty) ∧ (∀ U, IsOpen U → x ∈ U → ∃ b ∈ D, b ⊆ U) ∧ #D = κ}
  have hm : #C ∈ T := ⟨C, fun b hb ↦ ⟨(hc b hb).1, x, (hc b hb).2⟩, hs, rfl⟩
  have ht : localPiCharacter _ x ≤ localCharacter _ x :=
    (csInf_le (OrderBot.bddBelow _) hm).trans_eq he
  obtain ⟨D, ho, hp, hd⟩ := csInf_mem (show T.Nonempty from ⟨_, hm⟩)
  have hl := (width_le (x := x) (D := D) ⟨ho, hp⟩).trans_eq hd
  exact ⟨le_antisymm (ht.trans (local_upper x)) hl, le_antisymm (local_upper x) (hl.trans ht)⟩

theorem characters (I : Type) [LinearOrder I] [WellFoundedLT I] [Uncountable I] :
    piCharacter (Space I) = width I ∧ character (Space I) = width I := by
  have h := (aleph0_le_mk I).trans (width_lower I)
  constructor
  · simp only [piCharacter, fun x : Space I ↦ (local_values x).1,
      ciSup_const, max_eq_right h]
  simp only [character, fun x : Space I ↦ (local_values x).2, ciSup_const, max_eq_right h]

theorem weights (I : Type) [LinearOrder I] [WellFoundedLT I] [Uncountable I] :
    weight (Space I) = width I ∧ piWeight (Space I) = width I := by
  have h : weight (Space I) ≤ width I := by
    apply (weight_le_max_card_character _).trans
    rw [card, size, (characters I).2, max_eq_right (aleph0_le_mk I)]
    exact max_le (width_lower I) le_rfl
  have l := (characters I).1.symm.trans_le (piCharacter_le_piWeight _)
  exact ⟨le_antisymm h (l.trans (piWeight_le_weight _)),
    le_antisymm ((piWeight_le_weight _).trans h) l⟩

theorem noncountable_pi : ¬CountablePiCharacter (Space I) := by
  intro h
  obtain ⟨D, hd, hc⟩ := h.out 1
  exact aleph0_lt_mk.not_ge ((width_lower I).trans ((width_le hd).trans hc.le_aleph0))

theorem small_weight (hi : #I ≤ 𝔠) : WeightAtMostContinuum (Space I) := by
  let C := parts (Set.univ : Set (Node I))
  have hc : Tests C :=
    ⟨fun _ h ↦ h.1, fun K h ↦ ⟨K, ⟨h, subset_univ _⟩, Subset.rfl⟩⟩
  apply weight_le_continuum_iff.mp
  rw [(weights I).1]
  exact hc.le.trans (parts_le ((mk_set_le _).trans ((node_size I).trans_le hi)))

end TopologyByExample.OrdinalTail
