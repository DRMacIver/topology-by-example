/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.PsiComparisons
public import TopologyByExample.Theorems.BanachCK.PsiPowers
public import TopologyByExample.Theorems.Banach.PowerComparison

/-!
# Distinct linear types with common Lipschitz and dual types

For a compactified Ψ-space satisfying the linear bounds on powers,
the linear comparisons are all exact. All its positive finite powers
are nevertheless bi-Lipschitz equivalent and have linearly isometric
duals. The hypothesis of a small Luzin set on pairs gives an example
with cardinality below the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Function
open scoped Cardinal

namespace TopologyByExample.PsiSpace

open Banach

/-- Simultaneously compare the linear, Lipschitz and dual types of positive powers. -/
theorem classify_positive_powers {A : Set (Set ℕ)}
    (ha : CardinalCharacteristics.IsAlmostDisjointFamily A)
    (h : ∀ m n : ℕ, ∀ T : (Fin m → C(OnePoint (PsiSpace A), ℝ)) →L[ℝ]
      (Fin n → C(OnePoint (PsiSpace A), ℝ)), (IsEmbedding T → m ≤ n) ∧ (DenseRange T → n ≤ m))
    (m n : ℕ) :
    let E := C(OnePoint (PsiSpace A), ℝ)
    let X := Fin (m + 1) → E
    let Y := Fin (n + 1) → E
    BiLipschitzEquivalent X Y ∧ Nonempty ((X →L[ℝ] ℝ) ≃ₗᵢ[ℝ] (Y →L[ℝ] ℝ)) ∧
      ((∃ T : X →L[ℝ] Y, IsEmbedding T) ↔ m ≤ n) ∧
      ((∃ T : X →L[ℝ] Y, DenseRange T) ↔ n ≤ m) ∧
      ((∃ T : X →L[ℝ] Y, Surjective T) ↔ n ≤ m) ∧
      (Nonempty (X ≃L[ℝ] Y) ↔ m = n) := by
  obtain ⟨he, hd⟩ := compare_onePoint_powers ha ha rfl (Fin (m + 1)) (Fin (n + 1))
  refine ⟨he, hd, ?_⟩
  simpa only [Nat.succ_le_succ_iff, Nat.succ.injEq] using
    classify_linear_power_maps ℝ _ h (m + 1) (n + 1)

/-- Under the Luzin hypothesis all six comparisons hold for a single small family. -/
theorem exists_small_classified_powers (h : ExistsSmallLuzinOnPairs) :
    ∃ A : Set (Set ℕ), CardinalCharacteristics.IsAlmostDisjointFamily A ∧ ¬Countable A ∧
      #A < 𝔠 ∧ ∀ m n : ℕ,
        let E := C(OnePoint (PsiSpace A), ℝ)
        let X := Fin (m + 1) → E
        let Y := Fin (n + 1) → E
        BiLipschitzEquivalent X Y ∧ Nonempty ((X →L[ℝ] ℝ) ≃ₗᵢ[ℝ] (Y →L[ℝ] ℝ)) ∧
          ((∃ T : X →L[ℝ] Y, IsEmbedding T) ↔ m ≤ n) ∧
          ((∃ T : X →L[ℝ] Y, DenseRange T) ↔ n ≤ m) ∧
          ((∃ T : X →L[ℝ] Y, Surjective T) ↔ n ≤ m) ∧
          (Nonempty (X ≃L[ℝ] Y) ↔ m = n) := by
  obtain ⟨A, ha, hu, hc, hb, -⟩ := exists_small_power_bounds h
  exact ⟨A, ha, hu, hc, classify_positive_powers ha hb⟩

end TopologyByExample.PsiSpace
