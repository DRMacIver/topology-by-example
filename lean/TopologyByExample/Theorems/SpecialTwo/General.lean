/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Analysis.Normed.Operator.Banach
public import Mathlib.Analysis.Normed.Ring.Units
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Topology.Algebra.Group.Units

/-!
# Finite-dimensional complex general linear groups

In finite dimension continuity into the general linear group can be
checked on individual vectors. Invertibility follows from injectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SpecialTwo

open Function

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V]

/-- The general linear group in its usual topology. -/
abbrev General (V : Type) [NormedAddCommGroup V] [NormedSpace ℂ V] := (V →L[ℂ] V)ˣ

namespace General

section Algebra

omit [FiniteDimensional ℂ V]

theorem one_apply (x : V) : (1 : General V).val x = x := rfl

theorem mul_apply (g h : General V) (x : V) : (g * h).val x = g.val (h.val x) := rfl

theorem inv_apply (g : General V) (x : V) : (g⁻¹).val (g.val x) = x := by
  rw [← mul_apply, inv_mul_cancel, one_apply]

theorem apply_inv (g : General V) (x : V) : g.val ((g⁻¹).val x) = x := by
  rw [← mul_apply, mul_inv_cancel, one_apply]

theorem injective (g : General V) : Injective g.val :=
  LeftInverse.injective (inv_apply g)

theorem nonzero (g : General V) {x : V} (hx : x ≠ 0) : g.val x ≠ 0 := by
  rw [← map_zero g.val]
  exact (injective g).ne hx

theorem ext {g h : General V} (he : ∀ x, g.val x = h.val x) : g = h :=
  Units.ext (ContinuousLinearMap.ext he)

end Algebra

theorem isUnit (f : V →ₗ[ℂ] V) (hf : Injective f) : IsUnit f.toContinuousLinearMap := by
  let _ : CompleteSpace V := FiniteDimensional.completeSpace ℂ V
  exact ContinuousLinearMap.isUnit_iff_bijective.mpr ⟨hf,
    LinearMap.injective_iff_surjective.mp hf⟩

/-- Regard an injective endomorphism as a point of the general linear group. -/
def ofLinear (f : V →ₗ[ℂ] V) (hf : Injective f) : General V :=
  (isUnit f hf).unit

theorem ofLinear_apply (f : V →ₗ[ℂ] V) (hf : Injective f) (x : V) :
    (ofLinear f hf).val x = f x := rfl

variable {X : Type} [TopologicalSpace X]

theorem continuous_iff {f : X → General V} :
    Continuous f ↔ ∀ v, Continuous (fun x ↦ (f x).val v) := by
  let _ : CompleteSpace V := FiniteDimensional.completeSpace ℂ V
  rw [Units.isOpenEmbedding_val.isInducing.continuous_iff]
  exact continuous_clm_apply

theorem continuousOn_iff {f : X → General V} {s : Set X} :
    ContinuousOn f s ↔ ∀ v, ContinuousOn (fun x ↦ (f x).val v) s := by
  let _ : CompleteSpace V := FiniteDimensional.completeSpace ℂ V
  rw [Units.isOpenEmbedding_val.isInducing.continuousOn_iff]
  exact continuousOn_clm_apply

theorem continuous_apply (v : V) : Continuous (fun g : General V ↦ g.val v) :=
  continuous_iff.mp continuous_id v

end General

end TopologyByExample.SpecialTwo
