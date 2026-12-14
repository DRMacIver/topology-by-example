/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Basic.Countable.Basic
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Separation.Hausdorff

/-!
# A Hausdorff basis containing whole levels

Code each point by a sequence beginning with a word prescribed by its level and
continuing with the point itself at every subsequent coordinate. The tails
separate points. By scheduling every word at arbitrarily high levels we ensure
that every basic cylinder contains whole levels of unbounded index.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.BranchGame

/-- On a countable set partitioned into countably many nonempty levels, there is a
Hausdorff topology with a countable basis each member of which contains arbitrarily
high levels. In particular every set meeting all levels meets every basic open. -/
theorem cells {X : Type} [Countable X] (level : X → ℕ) (onto : Function.Surjective level) :
    ∃ (t : TopologicalSpace X) (U : ℕ → Set X),
      @T2Space X t ∧ @TopologicalSpace.IsTopologicalBasis X t (Set.range U) ∧
      ∀ i n : ℕ, ∃ k ≥ n, ∀ x, level x = k → x ∈ U i := by
  obtain ⟨x₀, _⟩ := onto 0
  let : Nonempty (Σ n : ℕ, Fin n → X) := ⟨⟨1, fun _ ↦ x₀⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Σ n : ℕ, Fin n → X)
  let word (x : X) := e (Nat.unpair (level x)).1
  let code (x : X) (j : ℕ) := if h : j < (word x).1 then (word x).2 ⟨j, h⟩ else x
  have tail (x : X) (j : ℕ) (h : (word x).1 ≤ j) : code x j = x := by
    simp only [code, dite_eq_right (not_lt.mpr h)]
  let cell (w : Σ n : ℕ, Fin n → X) := {x : X | ∀ j : Fin w.1, code x j.val = w.2 j}
  let U (i : ℕ) := cell (e i)
  let pref (x : X) (n : ℕ) : Σ m : ℕ, Fin m → X := ⟨n, fun j ↦ code x j.val⟩
  have hmem (x : X) (n : ℕ) : x ∈ cell (pref x n) := fun _ ↦ rfl
  have hrange (w : Σ n : ℕ, Fin n → X) : cell w ∈ range U := by
    obtain ⟨i, hi⟩ := he w
    exact ⟨i, congrArg cell hi⟩
  have hsub (x : X) (n i : ℕ) (hn : (e i).1 ≤ n) (hx : x ∈ U i) :
      cell (pref x n) ⊆ U i := by
    intro y hy j
    exact (hy ⟨j.val, lt_of_lt_of_le j.isLt hn⟩).trans (hx j)
  let : TopologicalSpace X := generateFrom (range U)
  have hb : IsTopologicalBasis (range U) := by
    refine ⟨?_, ?_, rfl⟩
    · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ x ⟨hi, hj⟩
      let m := max (e i).1 (e j).1
      exact ⟨_, hrange (pref x m), hmem x m,
        subset_inter (hsub x m i (le_max_left _ _) hi) (hsub x m j (le_max_right _ _) hj)⟩
    · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, hrange (pref x 0), hmem x 0⟩
  refine ⟨generateFrom (range U), U, ?_, hb, ?_⟩
  · constructor
    intro x y hxy
    let m := max (word x).1 (word y).1
    have hx := tail x m (le_max_left _ _)
    have hy := tail y m (le_max_right _ _)
    refine ⟨_, _, hb.isOpen (hrange (pref x (m + 1))), hb.isOpen (hrange (pref y (m + 1))),
      hmem x _, hmem y _, Set.disjoint_left.mpr ?_⟩
    intro z hzx hzy
    have hxz : code z m = code x m := hzx ⟨m, Nat.lt_succ_self _⟩
    have hyz : code z m = code y m := hzy ⟨m, Nat.lt_succ_self _⟩
    exact hxy (hx.symm.trans (hxz.symm.trans (hyz.trans hy)))
  · intro i n
    refine ⟨Nat.pair i n, Nat.right_le_pair _ _, ?_⟩
    intro x hx j
    have he : word x = e i := by simp [word, hx]
    unfold code
    rw [he, dite_eq_left j.isLt]

end TopologyByExample.BranchGame
