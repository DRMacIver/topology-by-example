/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Simple
public import TopologyByExample.Forcing.Cichon.InternalNull.Windows

/-!
# Approximating the increasing unions

Choose the first sufficiently late approximation whose remaining
possible increase fits the next prescribed budget. Existence uses
only boundedness and monotonicity of the finite level measures.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.NullTrees

open Preparation Preparation.Random MeasureTheory Point

/-- The test for the jth approximation to the kth open set. -/
def Close (z : ℕ → ℕ) (k j m : ℕ) : Prop :=
  j ≤ m ∧ ∀ n, μ.real (uncovered z k n) ≤
    μ.real (uncovered z k m) + (2⁻¹ : ℝ) ^ Nat.pair k (j + 1)

/-- The first level passing the approximation test. -/
def cutoff (z : ℕ → ℕ) (k j : ℕ) : ℕ := first (Close z k j)

variable {z : ℕ → ℕ}

theorem Valid.close (h : Valid z) (k j : ℕ) : Close z k j (cutoff z k j) := by
  let f (n : ℕ) := μ.real (uncovered z k n)
  have hb : BddAbove (Set.range f) := by
    refine ⟨(2⁻¹ : ℝ) ^ Nat.pair k 0, ?_⟩
    rintro _ ⟨n, rfl⟩
    exact (h k).2 n
  let ε := (2⁻¹ : ℝ) ^ Nat.pair k (j + 1)
  have he : 0 < ε := by unfold ε; positivity
  obtain ⟨i, hi⟩ := exists_lt_of_lt_ciSup (f := f) (sub_lt_self (iSup f) he)
  apply first_spec
  refine ⟨max i j, le_max_right _ _, fun n => ?_⟩
  have hm : f i ≤ f (max i j) := measureReal_mono ((h k).1 (le_max_left _ _))
  exact (le_ciSup hb n).trans (sub_le_iff_le_add.mp (hi.le.trans hm))

theorem Valid.difference (h : Valid z) (k j n : ℕ) :
    μ.real (uncovered z k n \ uncovered z k (cutoff z k j)) ≤
      (2⁻¹ : ℝ) ^ Nat.pair k (j + 1) := by
  let m := cutoff z k j
  have hu := (h k).1
  have he := (h.close k j).2 (max n m)
  refine (measureReal_mono (Set.sdiff_subset_sdiff_left (hu (le_max_left n m)))).trans ?_
  rw [measureReal_sdiff (hu (le_max_right n m)) (region_clopen _).compl.isOpen.measurableSet]
  exact sub_le_iff_le_add'.mpr he

variable {B : Type u} [CompleteBooleanAlgebra B]

theorem readable_cutoff (z : RealName B) (k j : ℕ) :
    Readable fun w => cutoff (real w z) k j := by
  apply Readable.first
  intro m
  refine (Represented.const (j ≤ m)).conj (Represented.all fun n => ?_)
  refine Represented.along (readable_window z (rankAt k) n)
    (fun C w => μ.real (region C)ᶜ ≤
      μ.real (uncovered (real w z) k m) + (2⁻¹ : ℝ) ^ Nat.pair k (j + 1)) ?_
  intro C
  exact (readable_window z (rankAt k) m).test fun D =>
    μ.real (region C)ᶜ ≤ μ.real (region D)ᶜ + (2⁻¹ : ℝ) ^ Nat.pair k (j + 1)

end TopologyByExample.Forcing.Reflection.NullTrees
