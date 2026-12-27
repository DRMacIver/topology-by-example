/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.PowerMatrix
import Mathlib.LinearAlgebra.Dimension.Constructions

/-!
# A dimension obstruction for finite Banach powers

Suppose an uncountably indexed family of nonzero functionals on `E` has
the property that the adjoint of every bounded endomorphism preserves
all but countably many of their lines. Then a bounded operator between
finite powers of `E` can be onto only if the target has no more factors
than the source. Indeed, applying one common good functional to all
blocks reduces the problem to scalar linear algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.BanachCK

variable {𝕜 E A I J : Type*} [NontriviallyNormedField 𝕜] [NormedAddCommGroup E]
  [NormedSpace 𝕜 E] [Fintype I] [Fintype J]
  (u : A → E →L[𝕜] 𝕜) (ha : ¬Countable A) (hu : ∀ a, ∃ x, u a x = 1)
  (hd : ∀ T : E →L[𝕜] E, ∃ C : Set A, C.Countable ∧
    ∀ a ∉ C, ∃ c : 𝕜, ∀ x, u a (T x) = c * u a x)

include ha hu hd in
/-- Surjectivity between finite powers gives a dimension inequality. -/
theorem card_le_of_surjective_power (T : (I → E) →L[𝕜] (J → E)) (ht : Function.Surjective T) :
    Fintype.card J ≤ Fintype.card I := by
  obtain ⟨C, hc, he⟩ := exists_matrix_at_coordinates u hd T
  obtain ⟨a, h⟩ : ∃ a, a ∉ C := by
    by_contra! h
    exact ha (countable_univ_iff.mp (hc.mono fun x _ ↦ h x))
  obtain ⟨M, hM⟩ := he a h
  have hm : Function.Surjective M := by
    intro y
    obtain ⟨z, hz⟩ := hu a
    obtain ⟨x, hx⟩ := ht (fun j ↦ y j • z)
    refine ⟨u a ∘ x, ?_⟩
    rw [← hM, hx]
    exact funext fun j ↦ by simp [hz]
  simpa only [Module.finrank_pi] using LinearMap.finrank_le_finrank_of_surjective hm

include ha hu hd in
/-- Powers with different numbers of factors are not isomorphic. -/
theorem card_eq_of_equiv_power (e : (I → E) ≃L[𝕜] (J → E)) :
    Fintype.card I = Fintype.card J :=
  le_antisymm
    (card_le_of_surjective_power u ha hu hd e.symm.toContinuousLinearMap e.symm.surjective)
    (card_le_of_surjective_power u ha hu hd e.toContinuousLinearMap e.surjective)

include ha hu hd in
/-- In particular no bounded linear map onto the square exists. -/
theorem not_surjective_square (T : E →L[𝕜] E × E) : ¬ Function.Surjective T := by
  intro ht
  let e := ContinuousLinearEquiv.funUnique Unit 𝕜 E
  let f := (ContinuousLinearEquiv.finTwoArrow 𝕜 E).symm
  have h := card_le_of_surjective_power u ha hu hd
    (f.toContinuousLinearMap.comp (T.comp e.toContinuousLinearMap))
    (f.surjective.comp (ht.comp e.surjective))
  simp at h

end TopologyByExample.BanachCK
