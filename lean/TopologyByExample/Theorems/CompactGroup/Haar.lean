/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactGroup.Defect
import Mathlib.MeasureTheory.Measure.Haar.Basic
import Mathlib.MeasureTheory.Group.Integral
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

/-!
# Averaging a circle-valued map into a character

Average the real cocycle of a circle-valued map with respect to Haar
probability. Its coboundary is the cocycle, so exponentiating the average
gives a continuous correction to a homomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.CompactGroup

variable {G : Type} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
    [CompactSpace G]

private theorem cocycle_coboundary (D : C(G × G, ℝ)) (hD : ∀ g, D (1, g) = 0)
    (hc : ∀ g h k, D (g, h) + D (g * h, k) = D (g, h * k) + D (h, k)) :
    ∃ b : C(G, ℝ), b 1 = 0 ∧ ∀ g h, D (g, h) + b (g * h) = b g + b h := by
  let _ := borel G
  have : BorelSpace G := ⟨rfl⟩
  let μ : Measure G :=
    Measure.haarMeasure (⟨⟨univ, isCompact_univ⟩, by simp⟩ : PositiveCompacts G)
  have : IsProbabilityMeasure μ := ⟨Measure.haarMeasure_self⟩
  let F : C(G, C(G, ℝ)) := (D.comp .prodSwap).curry
  let b : C(G, ℝ) := ∫ k, F k ∂μ
  have hb (g : G) : b g = ∫ k, D (g, k) ∂μ :=
    ContinuousMap.integral_apply (F.continuous.integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)) g
  have hi (g : G) : Integrable (fun k ↦ D (g, k)) μ :=
    (D.continuous.comp (continuous_const.prodMk continuous_id)).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  refine ⟨b, by simp [hb, hD], fun g h ↦ ?_⟩
  have hi' : Integrable (fun k ↦ D (g, h * k)) μ :=
    (show Continuous (fun k ↦ D (g, h * k)) by fun_prop).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  have he : (∫ k, D (g, h) + D (g * h, k) ∂μ) = ∫ k, D (g, h * k) + D (h, k) ∂μ := by
    simp_rw [hc]
  rw [integral_add (integrable_const _) (hi _), integral_add hi' (hi _),
    integral_mul_left_eq_self (fun k ↦ D (g, k)) h, integral_const] at he
  simpa only [hb, probReal_univ, one_smul] using he

/-- A based circle-valued map on a compact connected group differs from a continuous
character by the exponential of a continuous real-valued function. -/
public theorem exists_circle_character [ConnectedSpace G]
    (f : C(G, Circle)) (hf : f 1 = 1) :
    ∃ (χ : G →* Circle) (b : C(G, ℝ)), Continuous χ ∧ b 1 = 0 ∧
      ∀ g, χ g = f g * Circle.exp (b g) := by
  obtain ⟨D, hD, he, hc⟩ := circle_defect_log f hf
  obtain ⟨b, hb, h⟩ := cocycle_coboundary D hD hc
  refine ⟨{ toFun := fun g ↦ f g * Circle.exp (b g)
            map_one' := by simp [hf, hb]
            map_mul' := fun g k ↦ ?_ }, b,
    f.continuous.mul (Circle.exp.continuous.comp b.continuous), hb, fun _ ↦ rfl⟩
  calc
    f (g * k) * Circle.exp (b (g * k)) =
        (f g * f k) * (Circle.exp (D (g, k)) * Circle.exp (b (g * k))) := by
      rw [← he g k]
      ac_rfl
    _ = _ := by rw [← Circle.exp_add, h, Circle.exp_add]; ac_rfl

end TopologyByExample.CompactGroup
