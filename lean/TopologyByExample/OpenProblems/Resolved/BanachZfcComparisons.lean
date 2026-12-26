/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.PsiPowerTypes
import TopologyByExample.OpenProblems.Resolved.BanachZfcPowers

/-!
# A ZFC example separating linear type from Lipschitz and dual type

Apply the comparison theorem to the example with scalar plus
separable-range operators furnished by TBE-OP-0752.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Topology Function

namespace TopologyByExample.OpenProblems.Solutions.SmallAdFamilies

open Banach

/-- In ZFC, all positive finite powers of a single function space are bi-Lipschitz
equivalent with linearly isometric duals but linearly isomorphic only for the same
number of factors. The directions of bounded linear embeddings and dense-range maps
are determined by the order on the exponents. -/
public theorem exists_psi_classified_positive_powers :
    ∃ A : Set (Set ℕ), CardinalCharacteristics.IsAlmostDisjointFamily A ∧ ¬Countable A ∧
      ∀ m n : ℕ,
        let E := C(OnePoint (PsiSpace A), ℝ)
        let X := Fin (m + 1) → E
        let Y := Fin (n + 1) → E
        BiLipschitzEquivalent X Y ∧ Nonempty ((X →L[ℝ] ℝ) ≃ₗᵢ[ℝ] (Y →L[ℝ] ℝ)) ∧
          ((∃ T : X →L[ℝ] Y, IsEmbedding T) ↔ m ≤ n) ∧
          ((∃ T : X →L[ℝ] Y, DenseRange T) ↔ n ≤ m) ∧
          ((∃ T : X →L[ℝ] Y, Surjective T) ↔ n ≤ m) ∧
          (Nonempty (X ≃L[ℝ] Y) ↔ m = n) := by
  obtain ⟨A, ha, hu, h⟩ := exists_psi_distinct_finite_powers
  exact ⟨A, ha, hu, PsiSpace.classify_positive_powers ha (fun m n ↦ (h m n).1)⟩

end TopologyByExample.OpenProblems.Solutions.SmallAdFamilies
