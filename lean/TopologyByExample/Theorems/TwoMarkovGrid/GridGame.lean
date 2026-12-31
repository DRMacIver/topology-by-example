/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwoMarkovGrid.GridChoice
import all TopologyByExample.Theorems.CoverGames

/-!
# A grid obstruction to 2-Markov Menger strategies

Translate the two visible covers and the inning number into a
response rule. On the alternating play given by the thinning
argument, this rule misses one point at every inning.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] {ι κ : Type*}

namespace ThinGrid

/-- A winning 2-Markov rule would win on all plays that alternate
between two sequences of legal covers. -/
private theorem alternating (h : Wins .point .fin .two X) :
    ∃ R : ℕ → Move X → Move X → Set X, (∀ n A B, Response B (R n A B)) ∧
      ∀ A B : ℕ → Move X, ∀ x : X, ∃ k,
        x ∈ R (2 * k) (A (k - 1)) (B k) ∨ x ∈ R (2 * k + 1) (B k) (A k) := by
  obtain ⟨F,hm,hw⟩ := h.out
  let test (n : ℕ) (C D : Move X) (m : ℕ) := if m = n then D.val else C.val
  let R (n : ℕ) (C D : Move X) := ⋃₀ F (test n C D) n
  refine ⟨R,fun n C D ↦ ?_,fun A B x ↦ ?_⟩
  · have hl (m) : Legal .point (test n C D m) := by
      unfold test
      split
      · exact D.property
      exact C.property
    have hs := (hw _ hl).1 n
    exact ⟨_,by simpa [test] using hs.1,hs.2,rfl⟩
  let P (m : ℕ) := if m % 2 = 0 then (B (m / 2)).val else (A (m / 2)).val
  have hl (m) : Legal .point (P m) := by
    unfold P
    split
    · exact (B _).property
    exact (A _).property
  obtain ⟨U,hu,hx⟩ := (hw _ hl).2 {x} ⟨x,rfl⟩
  obtain ⟨n,hn⟩ := mem_iUnion.mp hu
  let k := n / 2
  have hx' : x ∈ ⋃₀ F P n := mem_sUnion.mpr ⟨U,hn,hx rfl⟩
  have aux (C D : Move X) (hc : ∀ m, m + 1 = n → P m = C.val) (hd : P n = D.val) :
      x ∈ R n C D := by
    have he : F P n = F (test n C D) n := by
      refine hm _ _ _ fun m hh ↦ ?_
      change m = n ∨ m + 1 = n at hh
      rcases hh with rfl | hh
      · exact hd.trans (ite_eq_left rfl).symm
      exact (hc m hh).trans (ite_eq_right (show m ≠ n by omega)).symm
    rw [he] at hx'
    exact hx'
  refine ⟨k,?_⟩
  by_cases he : n % 2 = 0
  · left
    rw [show 2 * k = n by unfold k; omega]
    refine aux _ _ (fun m hh ↦ ?_) (ite_eq_left he)
    simp only [P,ite_eq_right (show m % 2 ≠ 0 by omega),show m / 2 = k - 1 by unfold k; omega]
  right
  rw [show 2 * k + 1 = n by unfold k; omega]
  refine aux _ _ (fun m hh ↦ ?_) (ite_eq_right he)
  simp only [P,ite_eq_left (show m % 2 = 0 by omega),show m / 2 = k by unfold k; omega]

/-- An uncountable grid with locally finite thinnings rules out a
2-Markov Menger strategy. -/
theorem not_two_markov [Uncountable ι] [Uncountable κ] {x : ι → κ → X}
    (h : ThinGrid x) : ¬ Wins .point .fin .two X := by
  intro hw
  obtain ⟨R,hr,hs⟩ := alternating hw
  obtain ⟨i,j,A,B,hn⟩ := h.evade R hr
  obtain ⟨k,hk⟩ := hs A B (x i j)
  exact (not_or.mpr (hn k)) hk

end ThinGrid
end TopologyByExample.CoverGames
