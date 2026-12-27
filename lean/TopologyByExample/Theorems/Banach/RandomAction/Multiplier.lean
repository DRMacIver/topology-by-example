/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.Polish
public import Mathlib.MeasureTheory.Function.L2Space

/-!
# Unitary multiplication operators on Hilbert-valued square integrable functions

Measurability is taken in the strong operator topology. Evaluation
at a varying vector is jointly continuous for isometries, so these
operators preserve strong measurability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter MeasureTheory TopologicalSpace
open scoped InnerProductSpace

namespace TopologyByExample.Banach.RandomAction

universe u v w z

open scoped Oscillation.Strong

variable {Ω : Type u} [MeasurableSpace Ω] {μ : Measure Ω}
  {E : Type v} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
  {A : Ω → E ≃ₗᵢ[ℂ] E}

theorem apply_memLp (h : AEStronglyMeasurable A μ) (f : Lp E 2 μ) :
    MemLp (fun t ↦ A t (f t)) 2 μ := by
  have hc : Continuous (fun p : (E ≃ₗᵢ[ℂ] E) × E ↦ p.1 p.2) :=
    Oscillation.Strong.continuous_apply_of_continuous continuous_fst continuous_snd
  exact (Lp.memLp f).of_le
    (hc.comp_aestronglyMeasurable (h.prodMk (Lp.aestronglyMeasurable f)))
    (ae_of_all _ fun _ ↦ (LinearIsometryEquiv.norm_map _ _).le)

/-- Act on each fiber by the given unitary. -/
def applyLp (h : AEStronglyMeasurable A μ) (f : Lp E 2 μ) : Lp E 2 μ :=
  (apply_memLp h f).toLp _

theorem applyLp_ae (h : AEStronglyMeasurable A μ) (f : Lp E 2 μ) :
    ∀ᵐ t ∂μ, applyLp h f t = A t (f t) :=
  (apply_memLp h f).coeFn_toLp

theorem applyLp_symm (h : AEStronglyMeasurable A μ) :
    AEStronglyMeasurable (fun t ↦ (A t).symm) μ :=
  continuous_inv.comp_aestronglyMeasurable h

theorem applyLp_cancel (h : AEStronglyMeasurable A μ) (f : Lp E 2 μ) :
    applyLp h (applyLp (applyLp_symm h) f) = f := by
  apply Lp.ext
  filter_upwards [applyLp_ae h (applyLp (applyLp_symm h) f),
    applyLp_ae (applyLp_symm h) f] with t ht ht'
  rw [ht, ht', LinearIsometryEquiv.apply_symm_apply]

/-- The multiplication operator as a surjective linear isometry. -/
def multiplier (h : AEStronglyMeasurable A μ) : Lp E 2 μ ≃ₗᵢ[ℂ] Lp E 2 μ where
  toFun := applyLp h
  invFun := applyLp (applyLp_symm h)
  left_inv := applyLp_cancel (applyLp_symm h)
  right_inv := applyLp_cancel h
  map_add' f g := by
    apply Lp.ext
    filter_upwards [applyLp_ae h (f + g), applyLp_ae h f, applyLp_ae h g, Lp.coeFn_add f g,
      Lp.coeFn_add (applyLp h f) (applyLp h g)] with t ht hf hg h₁ h₂
    rw [ht, h₁, h₂, Pi.add_apply, Pi.add_apply, hf, hg, map_add]
  map_smul' c f := by
    apply Lp.ext
    filter_upwards [applyLp_ae h (c • f), applyLp_ae h f, Lp.coeFn_smul c f,
      Lp.coeFn_smul c (applyLp h f)] with t ht hf h₁ h₂
    rw [ht, h₁, RingHom.id_apply, h₂, Pi.smul_apply, Pi.smul_apply, hf, map_smul]
  norm_map' f := by
    apply Lp.norm_eq_norm_of_ae_eq
    filter_upwards [applyLp_ae h f] with t ht
    exact (congrArg norm ht).trans ((A t).norm_map _)

theorem multiplier_ae (h : AEStronglyMeasurable A μ) (f : Lp E 2 μ) :
    ∀ᵐ t ∂μ, multiplier h f t = A t (f t) := applyLp_ae h f

end TopologyByExample.Banach.RandomAction
