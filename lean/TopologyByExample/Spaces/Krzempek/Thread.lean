/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Krzempek.Tripling

/-!
# Threads in the three-fold tent system

An initial value and a string of branches determine a thread. A coordinate
determines the earlier coordinates, and also the initial segment of the
string if the thread starts away from the endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Krzempek

open unitInterval

/-- An infinite string of choices of inverse branch. -/
abbrev Code := ℕ → Fin 3

/-- The thread determined by the starting parameter and the branch choices. -/
def run (c : Code) (s : I) : ℕ → I
  | 0 => s
  | n + 1 => branch (c n) (run c s n)

@[simp] theorem run_zero (c : Code) (s : I) : run c s 0 = s := rfl

theorem run_succ (c : Code) (s : I) (n : ℕ) :
    run c s (n + 1) = branch (c n) (run c s n) := rfl

@[fun_prop] theorem continuous_run {X : Type*} [TopologicalSpace X]
    {c : X → Code} {f : X → I} (hc : Continuous c) (hf : Continuous f) (n : ℕ) :
    Continuous (fun x ↦ run (c x) (f x) n) := by
  induction n with
  | zero => exact hf
  | succ n ih =>
    have h : Continuous (fun z : Fin 3 × I ↦ branch z.1 z.2) :=
      continuous_prod_of_discrete_left.mpr (fun i ↦ (branch i).continuous)
    exact h.comp (((continuous_apply n).comp hc).prodMk ih)

@[simp] theorem tent_run (c : Code) (s : I) (n : ℕ) :
    tent (run c s (n + 1)) = run c s n := tent_branch _ _

theorem run_mirror (c : Code) (s : I) (n : ℕ) :
    run (Fin.rev ∘ c) (σ s) n = σ (run c s n) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [run_succ, run_succ c, ih, comp_apply, branch_mirror]

theorem run_dist (c : Code) (s t : I) (n : ℕ) :
    dist (run c s n) (run c t n) ≤ dist s t := by
  induction n with
  | zero => exact le_rfl
  | succ n ih => exact (branch_dist _ _ _).trans ih

variable {n k : ℕ} {s t : I} {c d : Code}

theorem run_congr (h : ∀ j < n, c j = d j) (s : I) : run c s n = run d s n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [run_succ, run_succ, h _ n.lt_succ_self, ih (fun j hj ↦ h j (Nat.lt_succ_of_lt hj))]

theorem run_surjective (n : ℕ) (s : I) : ∃ c t, run c t n = s := by
  induction n generalizing s with
  | zero => exact ⟨fun _ ↦ 0, s, rfl⟩
  | succ n ih =>
    obtain ⟨i, hi⟩ := exists_branch s
    obtain ⟨c, t, ht⟩ := ih (tent s)
    refine ⟨Function.update c n i, t, ?_⟩
    have he : run (Function.update c n i) t n = run c t n :=
      run_congr (fun j hj ↦ update_of_ne hj.ne _ _) _
    rw [run_succ, update_self, he, ht, hi]

theorem run_back (h : run c s n = run d t n) (hk : k ≤ n) :
    run c s k = run d t k := by
  induction n with
  | zero => simpa [Nat.eq_zero_of_le_zero hk] using h
  | succ n ih =>
    rcases hk.eq_or_lt with rfl | hk
    · exact h
    · exact ih (by simpa using congrArg tent h) (Nat.le_of_lt_succ hk)

theorem run_start (h : run c s n = run d t n) : s = t := run_back h (Nat.zero_le _)

theorem run_interior (h₀ : s ≠ 0) (h₁ : s ≠ 1) (n : ℕ) :
    run c s n ≠ 0 ∧ run c s n ≠ 1 := by
  induction n with
  | zero => exact ⟨h₀, h₁⟩
  | succ n ih =>
    exact ⟨fun h ↦ ih.1 (by simpa using congrArg tent h),
      fun h ↦ ih.2 (by simpa using congrArg tent h)⟩

theorem code_eq (h : run c s n = run d t n) (h₀ : s ≠ 0) (h₁ : s ≠ 1)
    (hk : k < n) : c k = d k := by
  have he := run_back h (Nat.succ_le_of_lt hk)
  rw [run_succ, run_succ, ← run_back h hk.le] at he
  obtain ⟨hl, hr⟩ := run_interior (c := c) h₀ h₁ k
  exact branch_injective hl hr he

end TopologyByExample.Krzempek
