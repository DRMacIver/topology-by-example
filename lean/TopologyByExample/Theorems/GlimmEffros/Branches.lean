/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GlimmEffros.Levels

/-!
# Binary branches and their nested translates

Each binary digit chooses whether to include the next group element in an
ordered product. The resulting translates nest along each branch. A common
tail of digits relates all later products by a single left multiplier.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.GlimmEffros

open MulAction

variable {G X : Type*} [Group G] [MetricSpace X] [MulAction G X]

/-- A sequence of levels satisfying the branching conditions. -/
structure Tree (p : Pair G X) (C : Cover G X) where
  /-- Data at each level. -/
  L : ℕ → Level p
  /-- Generator for the second branch at each level. -/
  g : ℕ → G
  /-- The empty product is available at the root. -/
  root : 1 ∈ (L 0).F
  /-- The required nesting, diameter and separation conditions. -/
  step : ∀ n, Extends C n (L n) (L (n + 1)) (g n)

theorem exists_tree [ContinuousConstSMul G X] (p : Pair G X) (C : Cover G X) :
    Nonempty (Tree p C) := by
  choose next g h using fun n (L : Level p) ↦ Level.extend C n L
  let L₀ : Level p := ⟨{1}, finite_singleton _, univ, univ_mem, isClosed_univ⟩
  let L : ℕ → Level p := Nat.rec L₀ next
  exact ⟨⟨L, fun n ↦ g n (L n), show 1 ∈ ({1} : Set G) from rfl,
    fun n ↦ h n (L n)⟩⟩

namespace Tree

variable {p : Pair G X} {C : Cover G X} (T : Tree p C)

/-- Group element corresponding to the first `n` choices along a branch. -/
def word (x : ℕ → Bool) : ℕ → G
  | 0 => 1
  | n + 1 => word x n * (if x n then T.g n else 1)

theorem word_succ (x : ℕ → Bool) (n : ℕ) :
    T.word x (n + 1) = T.word x n * (if x n then T.g n else 1) := rfl

theorem word_mem (x : ℕ → Bool) (n : ℕ) : T.word x n ∈ (T.L n).F := by
  induction n with
  | zero => exact T.root
  | succ n ih =>
    have h := (T.step n).products _ ih
    rw [word]
    split
    · exact h.2
    · rw [mul_one]
      exact h.1

theorem word_prefix {x y : ℕ → Bool} {n : ℕ} (he : ∀ i < n, x i = y i) :
    T.word x n = T.word y n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [word, word, he n (by omega), ih (fun i hi ↦ he i (by omega))]

theorem word_tail {x y : ℕ → Bool} {n : ℕ} (he : ∀ i ≥ n, x i = y i)
    {m : ℕ} (hm : n ≤ m) :
    T.word y n * (T.word x n)⁻¹ * T.word x m = T.word y m := by
  induction hm with
  | refl => simp
  | @step m hm ih =>
    rw [T.word_succ x m, ← mul_assoc, ih, he m hm, T.word_succ y m]

/-- A point in any later translate belongs to the earlier translate. -/
theorem nested (x : ℕ → Bool) {n m : ℕ} (hm : n ≤ m) {z : X} (hz : z ∈ (T.L m).U) :
    ∃ w ∈ (T.L n).U, T.word x n • w = T.word x m • z := by
  induction hm generalizing z with
  | refl => exact ⟨z, hz, rfl⟩
  | @step m _ ih =>
    obtain ⟨h₀, h₁⟩ := (T.step m).nested z hz
    rw [word, mul_smul]
    split
    · exact ih h₁
    · rw [one_smul]
      exact ih h₀

end Tree

end TopologyByExample.GlimmEffros
