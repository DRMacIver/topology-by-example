/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxSplitting

/-!
# Following a path of branch tests

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

namespace Copy

variable (E : Copy)

/-- Follow the choices indicated by the data, starting with a vacuous test. -/
def path (y : Branch) : ℕ → Node
  | 0 => ⟨0, fun _ ↦ false⟩
  | k + 1 => E.child (path y k) (y k)

theorem grows (y : Branch) : StrictMono fun k ↦ (E.path y k).level := by
  refine strictMono_nat_of_lt_succ fun k ↦ ?_
  rw [path]
  exact E.above _ _

theorem path_depends {x y : Branch} {n : ℕ} (h : ∀ i < n, x i = y i) :
    E.path x n = E.path y n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [path, path, ih (fun i hi ↦ h i (by omega)), h n (by omega)]

theorem ancestor {y b : Branch} {i j : ℕ} (h : i ≤ j) (ha : E.fits (E.path y j) b) :
    E.fits (E.path y i) b := by
  induction j, h using Nat.le_induction with
  | base => exact ha
  | succ j _ ih =>
    rw [path] at ha
    exact ih (E.parent ha)

/-- Compactness supplies one test that succeeds along the whole path. -/
theorem branch (y : Branch) : ∃ c, ∀ k, E.fits (E.path y k) (E.code c) := by
  let D (k : ℕ) := {c | E.fits (E.path y k) (E.code c)}
  have h (k : ℕ) : IsClosed (D k) := by
    let : TopologicalSpace Word := ⊥
    have : DiscreteTopology Word := ⟨rfl⟩
    exact isClosed_eq ((continuous_word (E.path y k).level ⊥).comp E.cont)
      (continuous_const (y := word (E.code (E.path y k).name) (E.path y k).level))
  obtain ⟨c, hc⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed D
    (fun k _ hk ↦ E.ancestor (Nat.le_succ k) hk)
    (fun k ↦ ⟨(E.path y k).name, rfl⟩) (h 0).isCompact h
  exact ⟨c, mem_iInter.mp hc⟩

/-- Beyond a fixed choice at a split none of a prescribed finite family
of tests can succeed. -/
theorem free {A : Set Branch} {F : Set A} (hf : F.Finite) (p : Node) :
    ∃ M : ℕ, ∀ l ≥ M, ∀ b ∈ F, ¬E.fits (E.child p l) b := by
  have h (b : F) : ∃ M : ℕ, ∀ l ≥ M, ¬E.fits (E.child p l) b.val := by
    by_cases he : ∃ k, E.fits (E.child p k) b.val
    · obtain ⟨k, hk⟩ := he
      exact ⟨k + 1, fun _ hl he ↦ E.exclusive hk he hl⟩
    exact ⟨0, fun l _ hl ↦ he ⟨l, hl⟩⟩
  choose g hg using h
  have := hf.fintype
  obtain ⟨M, hm⟩ := (finite_range g).bddAbove
  exact ⟨M, fun l hl b hb ↦ hg ⟨b, hb⟩ l ((hm (mem_range_self _)).trans hl)⟩

end Copy

end TopologyByExample.BranchBox
