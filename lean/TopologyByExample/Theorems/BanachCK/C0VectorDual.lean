/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.C0VectorAtomic
public import TopologyByExample.Theorems.BanachCK.Based
import TopologyByExample.Theorems.Banach.IsometricExtension
import TopologyByExample.Operators.OnePoint

/-!
# The dual of C₀(X,E) on a scattered locally compact space

The dual is linearly isometric to the ℓ¹ sum of copies of the dual
of E. Extend a functional along extension by zero to the one-point
compactification and discard the weight at infinity. Uniqueness of
the remaining weights yields the norm identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Set OnePoint
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {X E : Type*} [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X]
  [ScatteredSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Hahn–Banach and the compact representation yield weights bounded by the norm. -/
theorem exists_vectorAtomic (L : C₀(X, E) →L[ℝ] ℝ) :
    ∃ w : lp (fun _ : X ↦ (E →L[ℝ] ℝ)) 1, vectorAtomic w = L ∧ ‖w‖ ≤ ‖L‖ := by
  have : ScatteredSpace (OnePoint X) := scatteredSpace_onePoint_iff.mpr ‹ScatteredSpace X›
  obtain ⟨R, hr, he⟩ := Banach.exists_extension_norm_eq_of_isometry zeroExtension L
  let d := BanachCK.vectorDualEquivL1 (OnePoint X) E
  let u := d R
  let v (x : X) := u x
  have hs : Summable fun x ↦ ‖v x‖ := (summable_norm_l1 u).comp_injective coe_injective
  have hm : Memℓp v 1 := memℓp_gen (by simpa using hs)
  refine ⟨⟨v, hm⟩, ContinuousLinearMap.ext fun f ↦ ?_, ?_⟩
  · let g := zeroExtension (𝕜 := ℝ) f
    have hsub : support (fun y ↦ u y (g y)) ⊆ range ((↑) : X → OnePoint X) := by
      intro y hy
      induction y using OnePoint.rec with
      | coe x => exact ⟨x, rfl⟩
      | infty => exact (hy (map_zero (u ∞))).elim
    refine Eq.trans (coe_injective.tsum_eq hsub) ?_
    change d.symm (d R) g = _
    rw [d.symm_apply_apply]
    exact hr f
  rw [norm_l1, ← he, ← d.norm_map R, norm_l1]
  exact tsum_comp_le_tsum_of_inj (summable_norm_l1 u) (fun _ ↦ norm_nonneg _) coe_injective

/-- The uniform norm of an atomic functional is the full ℓ¹ norm of its weights. -/
theorem norm_vectorAtomic (w : lp (fun _ : X ↦ (E →L[ℝ] ℝ)) 1) :
    ‖vectorAtomic w‖ = ‖w‖ := by
  obtain ⟨u, hu, hn⟩ := exists_vectorAtomic (vectorAtomic w)
  exact le_antisymm (norm_vectorAtomic_le w) ((injective_vectorAtomic hu) ▸ hn)

/-- Isometric realization of summable dual vectors as functionals on C₀(X,E). -/
def vectorAtomicEmbedding (X E : Type*) [TopologicalSpace X] [T2Space X]
    [WeaklyLocallyCompactSpace X] [ScatteredSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E] :
    lp (fun _ : X ↦ (E →L[ℝ] ℝ)) 1 →ₗᵢ[ℝ] (C₀(X, E) →L[ℝ] ℝ) where
  toFun := vectorAtomic
  map_add' u v := ContinuousLinearMap.ext fun f ↦
    (summable_vector_eval u f).tsum_add (summable_vector_eval v f)
  map_smul' _ _ := ContinuousLinearMap.ext fun _ ↦ tsum_mul_left
  norm_map' := norm_vectorAtomic

/-- Isometric identification of C₀(X,E)* with ℓ¹(X,E*). -/
def vectorDualEquivL1 (X E : Type*) [TopologicalSpace X] [T2Space X]
    [WeaklyLocallyCompactSpace X] [ScatteredSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E] :
    (C₀(X, E) →L[ℝ] ℝ) ≃ₗᵢ[ℝ] lp (fun _ : X ↦ (E →L[ℝ] ℝ)) 1 :=
  (LinearIsometryEquiv.ofSurjective (vectorAtomicEmbedding X E) fun L ↦
    (exists_vectorAtomic L).imp fun _ h ↦ h.1).symm

/-- The inverse map sums point evaluations with the given weights. -/
@[simp]
theorem vectorDualEquivL1_symm_apply (w : lp (fun _ : X ↦ (E →L[ℝ] ℝ)) 1) (f : C₀(X, E)) :
    (vectorDualEquivL1 X E).symm w f = ∑' x, w x (f x) := rfl

/-- Atomic series for an arbitrary functional. -/
theorem vector_dual_eq_tsum (L : C₀(X, E) →L[ℝ] ℝ) (f : C₀(X, E)) :
    L f = ∑' x, vectorDualEquivL1 X E L x (f x) := by
  rw [← vectorDualEquivL1_symm_apply, LinearIsometryEquiv.symm_apply_apply]

/-- Even for nonseparable coefficient spaces each individual functional has
only countably many nonzero weights. -/
theorem countable_support_vector_dual (L : C₀(X, E) →L[ℝ] ℝ) :
    {x : X | vectorDualEquivL1 X E L x ≠ 0}.Countable :=
  (summable_norm_l1 (vectorDualEquivL1 X E L)).countable_support.mono
    fun _ hx ↦ norm_ne_zero_iff.mpr hx

end TopologyByExample.BanachCK.C0
