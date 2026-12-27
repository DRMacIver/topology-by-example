/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeanChainable.Turns
import Mathlib.Tactic.Linarith

/-!
# The long fold from many alternating excursions

Read from the first high point or the first low point according to
the relative depths of two successive troughs. In the second case
reverse the sign of the coarse reading.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.MeanChainable

variable {X : Type*} {n : ℕ} {Q : Levels X} {s : X → ℝ} {f : Fin n → X × X}

theorem Optimal.fold (h : Optimal Q s f) {i j k : Fin n}
    (hij : i.val + 1 = j.val) (hjk : j.val + 1 = k.val)
    (hi : Q.q (f j).1 ≤ Q.q (f i).1 + 1) (hk : Q.q (f j).1 ≤ Q.q (f k).1 + 1) :
    Nonempty (Fold Q s) ∨ Nonempty (Fold Q.rev s) := by
  have hl := (h.1 i).2.2.2 j (by omega)
  have hr := (h.1 j).2.2.2 k (by omega)
  rcases le_total (Q.q (f j).2) (Q.q (f i).2) with ht | ht
  · left
    exact ⟨{ a := (f i).1
             b := (f i).2
             c := (f j).1
             d := (f j).2
             ab := (h.1 i).2.2.1
             bc := hl
             cd := (h.1 j).2.2.1
             low := (h.1 i).2.1
             high := (h.1 j).1
             peak := hi
             trough := by linarith
             first := fun x ha hb ↦ (h.descending i x ha hb).1
             middle := h.ascending hij
             last := fun x hc hd ↦ (h.descending j x hc hd).2 }⟩
  · right
    exact ⟨{ a := (f i).2
             b := (f j).1
             c := (f j).2
             d := (f k).1
             ab := hl
             bc := (h.1 j).2.2.1
             cd := hr
             low := by rw [Levels.rev_q, Levels.rev_lo]; exact neg_le_neg (h.1 j).1
             high := by rw [Levels.rev_hi, Levels.rev_q]; exact neg_le_neg (h.1 j).2.1
             peak := by simp only [Levels.rev_q]; linarith
             trough := by simp only [Levels.rev_q]; linarith
             first := fun x ha hb ↦ neg_le_neg (h.ascending hij x ha hb).2
             middle := fun x hb hc ↦
               ⟨neg_le_neg (h.descending j x hb hc).2, neg_le_neg (h.descending j x hb hc).1⟩
             last := fun x hc hd ↦ neg_le_neg (h.ascending hjk x hc hd).1 }⟩

/-- The two possible orientations are interchangeable for the mean obstruction. -/
theorem Alternating.long_fold [TopologicalSpace X] [CompactSpace X]
    {N : ℕ} {f : Fin (2 * N + 1) → X × X} (h : Alternating Q s f)
    (hq : Continuous Q.q) (hs : Continuous s) (hb : ∀ x, 0 ≤ Q.q x ∧ Q.q x < N) :
    Nonempty (Fold Q s) ∨ Nonempty (Fold Q.rev s) := by
  obtain ⟨g, hg⟩ := h.exists_optimal hq hs
  obtain ⟨i, j, k, hij, hjk, hi, hk⟩ := three_turns (fun i ↦ Q.q (g i).1)
    (fun _ ↦ hb _)
  exact hg.fold hij hjk hi hk

end TopologyByExample.MeanChainable
