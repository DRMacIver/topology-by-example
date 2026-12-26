/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Operator.Basic
public import Mathlib.Topology.Algebra.Module.Equiv.Pi
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.PiProd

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
  classical
  let row (j : J) : (I → E) →L[𝕜] E :=
    (ContinuousLinearMap.proj (R := 𝕜) j).comp T
  let block (i : I) (j : J) := (row j).comp (ContinuousLinearMap.single 𝕜 (fun _ ↦ E) i)
  choose C hc he using fun i j ↦ hd (block i j)
  obtain ⟨a, h⟩ : ∃ a, a ∉ ⋃ i, ⋃ j, C i j := by
    by_contra! h
    exact ha (countable_univ_iff.mp ((countable_iUnion fun i ↦ countable_iUnion (hc i)).mono
      (fun x _ ↦ by simpa only [mem_iUnion] using h x)))
  choose c hcoeff using fun i j ↦ he i j a
    (fun hx ↦ h (mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨j, hx⟩⟩))
  let M : (I → 𝕜) →ₗ[𝕜] (J → 𝕜) :=
    { toFun x j := ∑ i, c i j * x i
      map_add' x y := by
        funext j
        simp [mul_add, Finset.sum_add_distrib]
      map_smul' r x := by
        funext j
        simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
        exact Finset.sum_congr rfl fun i _ ↦ mul_left_comm _ _ _ }
  have hm : Function.Surjective M := by
    intro y
    obtain ⟨z, hz⟩ := hu a
    obtain ⟨x, hx⟩ := ht (fun j ↦ y j • z)
    refine ⟨fun i ↦ u a (x i), funext fun j ↦ ?_⟩
    have hj : ∑ i, block i j (x i) = y j • z :=
      (ContinuousLinearMap.sum_comp_single 𝕜 _ (row j) x).trans (congrFun hx j)
    have he := congrArg (u a) hj
    rw [map_sum, map_smul, hz, smul_eq_mul, mul_one] at he
    exact (Finset.sum_congr rfl fun i _ ↦ (hcoeff i j (x i)).symm).trans he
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
