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
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# Scalar matrices for maps between powers

Suppose every bounded endomorphism preserves the lines of a given
family of functionals under pullback, with countably many exceptions.
Then each map between finite powers induces a scalar matrix at every
coordinate outside a common countable exceptional set. A dense-range
map forces those scalar matrices to be onto.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.BanachCK

variable {𝕜 E A I J : Type*} [NontriviallyNormedField 𝕜] [NormedAddCommGroup E]
  [NormedSpace 𝕜 E] (u : A → E →L[𝕜] 𝕜)
  (hd : ∀ T : E →L[𝕜] E, ∃ C : Set A, C.Countable ∧
    ∀ a ∉ C, ∃ c : 𝕜, ∀ x, u a (T x) = c * u a x)

include hd in
/-- Outside countably many indices, applying the chosen functional
intertwines the operator with a scalar matrix. -/
theorem exists_matrix_at_coordinates [Finite I] [Countable J] (T : (I → E) →L[𝕜] (J → E)) :
    ∃ C : Set A, C.Countable ∧ ∀ a ∉ C, ∃ M : (I → 𝕜) →ₗ[𝕜] (J → 𝕜),
      ∀ x : I → E, u a ∘ T x = M (u a ∘ x) := by
  classical
  let _ := Fintype.ofFinite I
  let row (j : J) : (I → E) →L[𝕜] E := (ContinuousLinearMap.proj (R := 𝕜) j).comp T
  let block (i : I) (j : J) := (row j).comp (ContinuousLinearMap.single 𝕜 (fun _ ↦ E) i)
  choose C hc he using fun i j ↦ hd (block i j)
  refine ⟨⋃ i, ⋃ j, C i j, countable_iUnion fun i ↦ countable_iUnion (hc i), fun a ha ↦ ?_⟩
  choose c hcoeff using fun i j ↦ he i j a
    (fun hx ↦ ha (mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨j, hx⟩⟩))
  let M : (I → 𝕜) →ₗ[𝕜] (J → 𝕜) :=
    { toFun x j := ∑ i, c i j * x i
      map_add' x y := by
        funext j
        simp [mul_add, Finset.sum_add_distrib]
      map_smul' r x := by
        funext j
        simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
        exact Finset.sum_congr rfl fun i _ ↦ mul_left_comm _ _ _ }
  refine ⟨M, fun x ↦ funext fun j ↦ ?_⟩
  have hj : ∑ i, block i j (x i) = T x j := ContinuousLinearMap.sum_comp_single 𝕜 _ (row j) x
  rw [comp_apply, ← hj, map_sum]
  exact Finset.sum_congr rfl fun i _ ↦ hcoeff i j (x i)

include hd in
/-- A dense-range linear map of finite powers cannot increase the number of factors. -/
theorem card_le_of_denseRange_power [CompleteSpace 𝕜] [Fintype I] [Fintype J]
    (ha : ¬Countable A) (hu : ∀ a, ∃ x, u a x = 1)
    (T : (I → E) →L[𝕜] (J → E)) (ht : DenseRange T) : Fintype.card J ≤ Fintype.card I := by
  obtain ⟨C, hc, he⟩ := exists_matrix_at_coordinates u hd T
  obtain ⟨a, h⟩ : ∃ a, a ∉ C := by
    by_contra! h
    exact ha (countable_univ_iff.mp (hc.mono fun x _ ↦ h x))
  obtain ⟨M, hm⟩ := he a h
  obtain ⟨z, hz⟩ := hu a
  let p : (J → E) → (J → 𝕜) := fun y ↦ u a ∘ y
  have hp : Continuous p := continuous_pi fun j ↦ (u a).continuous.comp (continuous_apply j)
  have hps : Surjective p := by
    intro y
    exact ⟨fun j ↦ y j • z, funext fun j ↦ by simp [p, hz]⟩
  have hr := hps.denseRange.comp ht hp
  have hsub : range (p ∘ T) ⊆ (LinearMap.range M : Set (J → 𝕜)) := by
    rintro _ ⟨x, rfl⟩
    exact ⟨_, (hm x).symm⟩
  have hs : Surjective M := by
    have h := closure_minimal hsub (LinearMap.range M).isClosed_of_finiteDimensional
    rw [hr.closure_range] at h
    exact fun y ↦ h (mem_univ y)
  simpa only [Module.finrank_pi] using LinearMap.finrank_le_finrank_of_surjective hs

end TopologyByExample.BanachCK
