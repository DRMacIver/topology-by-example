/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Set.Countable
public import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.BigOperators.Finsupp.Basic

/-!
# A rational matrix realizing countable prescriptions on both sides

Index the rows and columns by well-founded countably branching trees
with rational labels on edges. A fresh tree can list any countably
many given trees as children, putting arbitrary labels on these edges.
Symmetrizing the parent-to-child matrix retains this property because
two trees cannot be children of one another.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.Probe

/-- A well-founded tree with rational labels on its outgoing edges. -/
inductive I
  | leaf
  | node (f : ℕ → I) (t : ℕ → ℚ)

private def child : I → I → Prop
  | .leaf, _ => False
  | .node f _, j => ∃ n, f n = j

private theorem no_cycle (i j : I) (hi : child i j) : ¬ child j i := by
  induction i generalizing j with
  | leaf => exact False.elim hi
  | node f t ih =>
    obtain ⟨n, rfl⟩ := hi
    exact fun h ↦ ih n _ h ⟨n, rfl⟩

/-- Read an outgoing edge label, with zero for absent edges. -/
def lookup (i j : I) : ℚ := by
  classical
  exact match i with
    | .leaf => 0
    | .node f t => if h : ∃ n, f n = j then t h.choose else 0

private theorem lookup_zero {i j : I} (h : ¬ child i j) : lookup i j = 0 := by
  cases i with
  | leaf => rfl
  | node f t =>
    change ¬ ∃ n, f n = j at h
    simp [lookup, h]

/-- The symmetric matrix of rational probes. -/
def matrix (i j : I) : ℚ := lookup i j + lookup j i

theorem matrix_comm (i j : I) : matrix i j = matrix j i := add_comm ..

/-- Any prescribed rational data on a countable set occurs in a row. -/
theorem interpolate {S : Set I} (hs : S.Countable) (v : I → ℚ) :
    ∃ i : I, ∀ j ∈ S, matrix i j = v j := by
  rcases S.eq_empty_or_nonempty with h | h
  · subst S
    exact ⟨.leaf, by simp⟩
  obtain ⟨g, hg⟩ := hs.exists_surjective h
  let f := fun n ↦ (g n).val
  let i := I.node f (v ∘ f)
  refine ⟨i, fun j hj ↦ ?_⟩
  have he : ∃ n, f n = j := by
    obtain ⟨n, hn⟩ := hg ⟨j, hj⟩
    exact ⟨n, congrArg Subtype.val hn⟩
  rw [matrix, lookup_zero (no_cycle i j he), add_zero]
  simp [i, lookup, he, he.choose_spec]

/-- The central group. -/
abbrev Z := I →₀ ℤ

/-- Probe the finite row vector against the given rational function. -/
def test (v : I → ℚ) : Z →+ ℚ where
  toFun x := x.sum fun i m ↦ (m : ℚ) * v i
  map_zero' := by simp
  map_add' x y := Finsupp.sum_add_index' (by simp) (by simp [add_mul])

/-- The probe belonging to the specified row. -/
def probe (i : I) : Z →+ ℚ := test (matrix i)

/-- A single generator realizes any countable prescription. -/
theorem prescribe {S : Set I} (hs : S.Countable) (v : I → ℚ) :
    ∃ z : Z, ∀ i ∈ S, probe i z = v i := by
  obtain ⟨j, hj⟩ := interpolate hs v
  refine ⟨Finsupp.single j 1, fun i hi ↦ ?_⟩
  simp [probe, test, Finsupp.sum_single_index, matrix_comm i j, hj i hi]

theorem probe_agrees (x : Z) {v : I → ℚ} {i : I}
    (he : ∀ j ∈ x.support, matrix i j = v j) : probe i x = test v x := by
  exact Finset.sum_congr rfl fun j hj ↦ congrArg ((x j : ℚ) * ·) (he j hj)

open Classical in
theorem test_point (x : Z) (j : I) :
    test (fun k ↦ if k = j then 1 else 0) x = (x j : ℚ) := by
  classical
  by_cases hj : x j = 0 <;>
    simp [test, Finsupp.sum, mul_ite, Finset.sum_ite_eq', Finsupp.mem_support_iff, hj]

theorem probes_injective : Injective (fun x : Z ↦ fun i ↦ probe i x) := by
  classical
  intro x y h
  ext j
  let v : I → ℚ := fun k ↦ if k = j then 1 else 0
  obtain ⟨i, hi⟩ := interpolate (x.support.countable_toSet.union y.support.countable_toSet) v
  have e : probe i x = probe i y := congrFun h i
  rw [probe_agrees x (v := v) (fun k hk ↦ hi k (Or.inl hk)),
    probe_agrees y (v := v) (fun k hk ↦ hi k (Or.inr hk))] at e
  exact Int.cast_injective (α := ℚ) ((test_point x j).symm.trans (e.trans (test_point y j)))

end TopologyByExample.OpenProblems.Resolved.Probe
