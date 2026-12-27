/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerScores

/-!
# Branches associated with the successor increments

Use characteristic functions of the almost disjoint increments
as branches of the binary tree.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Filter Order PsiPartitions GammaTowers.Tree


variable (C : Chain)

open Classical in
/-- The branch with ones at precisely the new integer positions. -/
def path (i : OmegaOne) : Bits := fun n ↦ decide (n ∈ C.inc i)

theorem path_true {i : OmegaOne} {n : ℕ} : C.path i n = true ↔ n ∈ C.inc i := by
  simp only [path, decide_eq_true_eq]

theorem path_blue (i : OmegaOne) : ∃ᶠ n in atTop, C.path i n ≠ true := by
  rw [Nat.frequently_atTop_iff_infinite]
  exact (C.infinite i).mono fun _ h he ↦ (C.path_true.mp he).2 h

theorem path_early {i j : OmegaOne} (h : i < j) :
    (C.part j ∩ {k | C.path i k = true}).Infinite := by
  have hm := C.mono (succ_le_of_lt h)
  intro hf
  apply C.inc_infinite i
  apply (hf.union hm).subset
  intro n hn
  by_cases hx : n ∈ C.part j
  · exact Or.inl ⟨hx, C.path_true.mpr hn⟩
  exact Or.inr ⟨hn.1, hx⟩

theorem path_late {i j : OmegaOne} (h : j ≤ i) :
    (C.part j ∩ {k | C.path i k = true}).Finite :=
  (C.mono h).subset fun _ hn ↦ ⟨hn.1, (C.path_true.mp hn.2).2⟩

theorem full_scores (i : OmegaOne) :
    Tendsto (fun n ↦ score (C.part i) (node (fun _ ↦ true) n)) atTop atTop :=
  scores_unbounded ((C.infinite i).mono fun _ hn ↦ ⟨hn, rfl⟩)

end TopologyByExample.GammaTowers.Chain
