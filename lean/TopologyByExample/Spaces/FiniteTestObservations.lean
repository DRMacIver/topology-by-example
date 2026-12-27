/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestFunctionSupport

/-!
# Discrete observations of finite test spaces

Reading a test and marking the rows at one height both give locally
constant functions. An unanswered test returns the empty set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set

variable (D : Data)

open Space

/-- The singleton containing the answer, or the empty set if missing. -/
def read (i : D.I) : D.Space → Set D.K
  | tip y => {D.label i y}
  | row r => {a | (i, a) ∈ r.graph}

/-- Identify a row at a specified height, and return the default elsewhere. -/
def mark (n : ℕ) : D.Space → Option D.Row
  | tip _ => none
  | row r => if n = r.height then some r else none

theorem continuous_read [TopologicalSpace (Set D.K)] (i : D.I) : Continuous (D.read i) := by
  rw [continuous_def]
  intro U _
  refine D.open_iff.mpr fun y hy ↦ ⟨{i}, 0, ?_⟩
  rintro (z | r) hx
  · exact (show z = y from hx).symm ▸ hy
  have hm := hx.2 i (Finset.mem_singleton_self _)
  have h : D.read i (row r) = D.read i (tip y) := by
    ext a
    exact ⟨fun ha ↦ r.functional i _ _ ha hm, fun ha ↦
      (show a = D.label i y from ha).symm ▸ hm⟩
  exact show D.read i (row r) ∈ U from h.symm ▸ hy

theorem continuous_mark [TopologicalSpace (Option D.Row)] (n : ℕ) :
    Continuous (D.mark n) := by
  rw [continuous_def]
  intro U _
  refine D.open_iff.mpr fun y hy ↦ ⟨∅, n + 1, ?_⟩
  rintro (z | r) hx
  · exact hy
  change (if n = r.height then some r else none) ∈ U
  rw [ite_eq_right (Nat.ne_of_lt hx.1)]
  exact hy

theorem observe_injective {L : Set D.I}
    (h : ∀ x y, (∀ i ∈ L, D.label i x = D.label i y) → x = y) :
    Function.Injective (fun x : D.Space ↦
      (fun i : L ↦ D.read i.val x, fun n ↦ D.mark n x)) := by
  rintro (x | r) (y | s) he
  · apply congrArg tip
    exact h x y fun i hi ↦ singleton_injective (congrFun (Prod.mk.inj he).1 ⟨i, hi⟩)
  · have hh := congrFun (Prod.mk.inj he).2 s.height
    simp [mark] at hh
  · have hh := congrFun (Prod.mk.inj he).2 r.height
    simp [mark] at hh
  have hh := congrFun (Prod.mk.inj he).2 r.height
  by_cases hr : r.height = s.height
  · have he : r = s := by simpa [mark, hr] using hh
    exact congrArg row he
  simp [mark, hr] at hh

end TopologyByExample.FiniteTests.Data
