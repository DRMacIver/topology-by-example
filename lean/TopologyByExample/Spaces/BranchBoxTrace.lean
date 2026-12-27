/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxPaths

/-!
# Marking the levels along a path

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

namespace Copy

variable (E : Copy)

/-- Put a word at each level visited and a blank everywhere else. -/
def trace (y : Branch) (n : ℕ) : Word := by
  classical
  exact if h : ∃ k, (E.path y k).level = n then word (E.code (E.path y h.choose).name) n
    else blank n

theorem visit (y : Branch) (k : ℕ) :
    E.trace y (E.path y k).level = word (E.code (E.path y k).name) (E.path y k).level := by
  have h : ∃ j, (E.path y j).level = (E.path y k).level := ⟨k, rfl⟩
  rw [trace, dite_eq_left h, (E.grows y).injective h.choose_spec]

theorem idle {y : Branch} {n : ℕ} (h : ¬∃ k, (E.path y k).level = n) :
    E.trace y n = blank n := by rw [trace, dite_eq_right h]

theorem hit {y b : Branch} {n : ℕ} (h : E.trace y n = word b n) :
    ∃ k, (E.path y k).level = n ∧ E.fits (E.path y k) b := by
  by_cases he : ∃ k, (E.path y k).level = n
  · obtain ⟨k, rfl⟩ := he
    rw [visit] at h
    exact ⟨k, rfl, h.symm⟩
  exact (never n b ((E.idle he).symm.trans h)).elim

/-- Agreement of the initial segment of the path gives agreement of the
words up to its last level. -/
theorem trace_initial {x y : Branch} {i n : ℕ} (h : ∀ j < i, x j = y j)
    (hn : n ≤ (E.path y i).level) : E.trace x n = E.trace y n := by
  have eq (k : ℕ) (hk : k ≤ i) : E.path x k = E.path y k :=
    E.path_depends (fun j hj ↦ h j (hj.trans_le hk))
  by_cases he : ∃ k, (E.path y k).level = n
  · obtain ⟨k, rfl⟩ := he
    have e := eq k ((E.grows y).le_iff_le.mp hn)
    rw [visit, ← e, visit]
  have hx : ¬∃ k, (E.path x k).level = n := by
    rintro ⟨k, rfl⟩
    rw [← eq i le_rfl] at hn
    exact he ⟨k, by rw [eq k ((E.grows x).le_iff_le.mp hn)]⟩
  rw [E.idle hx, E.idle he]

theorem trace_depends {x y : Branch} {n : ℕ} (h : ∀ j < n, x j = y j) :
    E.trace x n = E.trace y n :=
  E.trace_initial h ((E.grows y).id_le n)

/-- Stop marking words after the i-th node. -/
def stop (t : Branch) (i n : ℕ) :=
  if n ≤ (E.path t i).level then E.trace t n else blank n

end Copy

end TopologyByExample.BranchBox
