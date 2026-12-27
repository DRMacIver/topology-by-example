/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestTips
public import TopologyByExample.Spaces.OmegaOne

/-!
# Tests stabilising along an ordinal sequence

If every test eventually has a constant label, any choice of one patch
at each of unboundedly many tips admits a subsequence meeting every
neighbourhood at every tip in a final segment.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Filter

variable (D : Data)

open Space

/-- Every test is constant on some final segment of the given tips. -/
def Stabilises (e : OmegaOne ↪ D.Y) : Prop :=
  ∀ i, ∃ b : OmegaOne, ∀ y z : OmegaOne, b < y → b < z →
    D.label i (e y) = D.label i (e z)

variable {D} {e : OmegaOne ↪ D.Y}

theorem thin {A : Set OmegaOne} (ha : ¬BddAbove A)
    (F : OmegaOne → Finset D.I) (b : D.I → OmegaOne) :
    ∃ x : ℕ → OmegaOne, (∀ n, x n ∈ A) ∧ StrictMono x ∧
      ∀ n, ∀ i ∈ F (x n), b i < x (n + 1) := by
  have h (y : OmegaOne) : ∃ z ∈ A, y < z ∧ ∀ i ∈ F y, b i < z := by
    obtain ⟨w, hw⟩ := ((F y).finite_toSet.image b).bddAbove
    obtain ⟨z, hz, hh⟩ := not_bddAbove_iff.mp ha (max y w)
    exact ⟨z, hz, (le_max_left _ _).trans_lt hh, fun i hi ↦
      ((hw (mem_image_of_mem b hi)).trans (le_max_right _ _)).trans_lt hh⟩
  choose f hf hy hb using h
  let x (n : ℕ) := Nat.rec (motive := fun _ ↦ OmegaOne) (f ⊥) (fun _ z ↦ f z) n
  refine ⟨x, fun n ↦ ?_, strictMono_nat_of_lt_succ (fun n ↦ hy (x n)),
    fun n ↦ hb (x n)⟩
  cases n with
  | zero => exact hf _
  | succ m => exact hf (x m)

theorem Stabilises.select (hs : D.Stabilises e) {A : Set OmegaOne} (ha : ¬BddAbove A)
    (F : OmegaOne → Finset D.I) :
    ∃ a, ∃ x : ℕ → OmegaOne, (∀ n, x n ∈ A) ∧ ∀ z, a < z → ∀ L : Finset D.I,
      ∀ᶠ n in atTop, ¬ D.Conflict (e (x n)) (e z) (F (x n)) L := by
  choose b hb using hs
  obtain ⟨x, hx, hm, hr⟩ := thin ha F b
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (countable_range x)
  refine ⟨a, x, hx, fun z hz L ↦ ?_⟩
  have he : ∀ᶠ n in atTop, ∀ i ∈ L, i ∈ F (x n) →
      D.label i (e (x n)) = D.label i (e z) := by
    refine (eventually_all_finset L).mpr fun i _ ↦ ?_
    by_cases h : ∃ m, b i < x m
    · obtain ⟨m, hm'⟩ := h
      refine (eventually_ge_atTop m).mono fun n hn _ ↦ hb i _ _
        (hm'.trans_le (hm.monotone hn)) (hm'.trans_le ?_)
      exact (ha (mem_range_self m)).trans hz.le
    exact Eventually.of_forall fun n hi ↦ (h ⟨_, hr n i hi⟩).elim
  refine he.mono fun n hn ↦ ?_
  rintro ⟨i, hi, hL, h⟩
  exact h (hn i hL hi)

end TopologyByExample.FiniteTests.Data
