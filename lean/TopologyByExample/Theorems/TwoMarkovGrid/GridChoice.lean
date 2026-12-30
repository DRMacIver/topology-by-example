/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwoMarkovGrid.GridCovers

/-!
# Defeating alternating pairs of finite replies

For each inning all but finitely many rows can be missed while
retaining enough freedom to miss points on that row. Fix one row
working in every inning. Then all but countably many points on
it can be missed throughout a play.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] {ι κ : Type*}

namespace ThinGrid

variable {x : ι → κ → X}

/-- A cover for the odd inning lets a row be missed while the
preceding even inning misses a prescribed infinite set somewhere. -/
def CanMiss (x : ι → κ → X) (R : ℕ → Move X → Move X → Set X)
    (k : ℕ) (i : ι) (A : Move X) : Prop :=
  ∀ C : Move X, ∀ D : Set κ, D.Infinite → ∃ B : Move X,
    (∀ j, x i j ∉ R (2 * k + 1) B A) ∧ ∃ j ∈ D, x i j ∉ R (2 * k) C B

/-- There are only finitely many exceptional rows for a given pair
of innings. -/
theorem finite_exceptions [Nonempty X] (h : ThinGrid x) (R : ℕ → Move X → Move X → Set X)
    (hr : ∀ n A B, Response B (R n A B)) (k : ℕ) :
    {i | ¬ ∃ A, CanMiss x R k i A}.Finite := by
  by_contra hi
  obtain ⟨J,hj,hinf,hl⟩ := h.rows _ hi
  obtain ⟨A,ha⟩ := row_move hl
  have aux (i) (hi : i ∈ J) : ∃ C : Move X, ∃ D : Set κ, D.Infinite ∧
      ∀ B : Move X, (∀ j, x i j ∉ R (2 * k + 1) B A) → ∀ j ∈ D, x i j ∈ R (2 * k) C B := by
    have hn : ¬ CanMiss x R k i A := fun hh ↦ hj hi ⟨A,hh⟩
    unfold CanMiss at hn
    push Not at hn
    exact hn
  have : Nonempty (Move X) := ⟨A⟩
  choose! C D hd hmiss using aux
  obtain ⟨B,hb⟩ := h.point_move hl D hd
  obtain ⟨i,hm,hn⟩ := hinf.exists_notMem_finite (ha _ (hr (2 * k + 1) B A))
  obtain ⟨j,hj',hn'⟩ := hb i hm _ (hr (2 * k) (C i) B)
  exact hn' (hmiss i hm B (fun t ht ↦ hn ⟨hm,t,ht⟩) j hj')

private theorem avoid [Uncountable ι] {p : ℕ → ι → Prop}
    (hf : ∀ k, {i | ¬ p k i}.Finite) : ∃ i, ∀ k, p k i := by
  by_contra! hn
  exact not_countable_univ (α := ι) ((countable_iUnion fun k ↦ (hf k).countable).mono
    fun i _ ↦ mem_iUnion.mpr (hn i))

/-- Any rule making finite responses from two successive covers
misses some fixed point of an uncountable array throughout a
suitable alternating play. -/
theorem evade [Uncountable ι] [Uncountable κ] (h : ThinGrid x)
    (R : ℕ → Move X → Move X → Set X) (hr : ∀ n A B, Response B (R n A B)) :
    ∃ i j, ∃ A B : ℕ → Move X, ∀ k : ℕ,
      x i j ∉ R (2 * k) (A (k - 1)) (B k) ∧ x i j ∉ R (2 * k + 1) (B k) (A k) := by
  have : Nonempty X := ⟨x (Classical.arbitrary ι) (Classical.arbitrary κ)⟩
  obtain ⟨i,hi⟩ := avoid (p := fun k i ↦ ∃ A, CanMiss x R k i A)
    (h.finite_exceptions R hr)
  choose A ha using hi
  let possible (k : ℕ) (j : κ) := ∃ B : Move X,
    x i j ∉ R (2 * k) (A (k - 1)) B ∧ x i j ∉ R (2 * k + 1) B (A k)
  have hf (k) : {j | ¬ possible k j}.Finite := by
    by_contra hd
    obtain ⟨B,hm,j,hj,hn⟩ := ha k (A (k - 1)) _ hd
    exact hj ⟨B,hn,hm j⟩
  obtain ⟨j,hj⟩ := avoid (p := possible) hf
  choose B hb using hj
  exact ⟨i,j,A,B,hb⟩

end ThinGrid
end TopologyByExample.CoverGames
