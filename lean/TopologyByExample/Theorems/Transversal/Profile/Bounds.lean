/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Profile.Eight
public import TopologyByExample.Theorems.AlphaHitting
import all TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Joint profile bounds under the Laver principles

Eight assignments are always realised. Under the two combinatorial
consequences of Laver forcing there is at most one additional case,
the fourth gap with the full dichotomy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Alpha.Transversal.Profile

/-- The assignments left after the collapse of α₂ to α₁. -/
def nine : Finset Bits := allowed.filter fun s ↦ s.2.2.1 → s.1

theorem card_nine : nine.card = 9 := by decide

/-- At a single point the Laver principles suffice just as they do in a space. -/
theorem two_one_of_laver {P : Kind → Prop} {A B : Prop} (hp : LaverPrinciples)
    (h : Possible P A B) (h₂ : P .two) : P .one := by
  obtain ⟨t, -, -, -, he, -⟩ := h.almostDiscrete
  exact (he .one).mp (one_of_two_of_laver hp ((he .two).mpr h₂))

theorem mem_nine {s : Bits} (hp : LaverPrinciples)
    (h : Possible (alpha s) (full s) (partialDichotomy s)) : s ∈ nine := by
  rw [nine, Finset.mem_filter]
  exact ⟨(mem_allowed s).mpr h.compatible, two_one_of_laver hp h⟩

/-- Cardinal bounds on the exact profile set, with an upper bound
of nine under the Laver principles. -/
theorem count_bounds :
    ∃ S : Finset Bits, (∀ s, s ∈ S ↔ Possible (alpha s) (full s) (partialDichotomy s)) ∧
      8 ≤ S.card ∧ S.card ≤ 11 ∧ (LaverPrinciples → S.card ≤ 9) := by
  classical
  let S := Finset.univ.filter fun s ↦ Possible (alpha s) (full s) (partialDichotomy s)
  have hs (s) : s ∈ S ↔ Possible (alpha s) (full s) (partialDichotomy s) := by
    simp only [S, Finset.mem_filter, Finset.mem_univ, true_and]
  refine ⟨S, hs, ?_, ?_, ?_⟩
  · rw [← card_unconditional]
    exact Finset.card_le_card (fun _ h ↦ (hs _).mpr (mem_unconditional h))
  · rw [← card_allowed]
    exact Finset.card_le_card (fun _ h ↦ (mem_allowed _).mpr ((hs _).mp h).compatible)
  · intro hp
    rw [← card_nine]
    exact Finset.card_le_card (fun _ h ↦ mem_nine hp ((hs _).mp h))

end TopologyByExample.Alpha.Transversal.Profile
