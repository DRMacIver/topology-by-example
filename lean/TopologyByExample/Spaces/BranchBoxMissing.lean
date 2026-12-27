/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxDiagonal

/-!
# Approaching a path stopped after a finite number of marks

Every finite collection of tests excludes only finitely many of
the possible next choices. A sufficiently late choice also keeps
the letters at the required low levels unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

variable {A : Set Branch}

open PiNat

/-- A path stopped after i choices has only finitely many successful tests
for any one branch. -/
theorem not_detected (A : Set Branch) (E : Copy) (t : Branch) (i : ℕ) :
    pack A (E.stop t i) t ∉ detected A := by
  rintro ⟨a, ha⟩
  obtain ⟨n, hn, he⟩ := ha ((E.path t i).level + 1)
  change E.stop t i n = word a n at he
  rw [Copy.stop, ite_eq_right (by omega)] at he
  exact never n a he

/-- A sufficiently large choice at the next split cannot be distinguished
by the specified bound and tests from stopping at the split. -/
theorem approximate {E : Copy} {N i : ℕ} {F : Set A} {y t : Branch}
    (hy : y ∈ cylinder t i) (hn : N ≤ y i)
    (hf : ∀ a ∈ F, ¬E.fits (E.child (E.path t i) (y i)) a) :
    Space.agree N F (pack A (E.stop t i) t) (pack A (E.trace y) t) := by
  have he := E.path_depends (mem_cylinder_iff.mp hy)
  have hl : N < (E.path y (i + 1)).level := by
    rw [Copy.path]
    exact hn.trans_lt (E.large _ _)
  intro n
  change Letter.agrees N F (⟨n, E.stop t i n, t n⟩ : Letter A) ⟨n, E.trace y n, t n⟩
  rcases le_or_gt n (E.path t i).level with h | h
  · rw [Copy.stop, ite_eq_left h, E.trace_initial (mem_cylinder_iff.mp hy) h]
    exact Letter.agrees.refl _ _ _
  rw [Copy.stop, ite_eq_right h.not_ge]
  have late (k : ℕ) (hk : (E.path y k).level = n) : i < k :=
    (E.grows y).lt_iff_lt.mp (by rw [hk, he]; exact h)
  refine ⟨rfl, fun hm ↦ ?_, fun a ha ↦ iff_of_false (never _ _) (fun hit ↦ ?_)⟩
  · have idle : ¬∃ k, (E.path y k).level = n := by
      rintro ⟨k, hk⟩
      have h₁ := (E.grows y).monotone (show i + 1 ≤ k from late k hk)
      exact (not_le.mpr (lt_trans (show n < N from hm) hl)) (h₁.trans_eq hk)
    rw [E.idle idle]
  obtain ⟨k, hk, hb⟩ := E.hit hit
  have hd := E.ancestor (show i + 1 ≤ k from late k hk) hb
  rw [Copy.path, he] at hd
  exact hf a ha hd

end TopologyByExample.BranchBox
