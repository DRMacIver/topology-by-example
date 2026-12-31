/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.MulAction
public import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.MeasureTheory.Group.Integral
import Mathlib.MeasureTheory.Measure.Haar.Basic
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

/-!
# Averaging normalized real displacements

Average the real functions on a compact space using Haar probability on the acting group.
Integration in the space of continuous functions gives continuity of the average without
any countability hypotheses. Inversion lets us work with left invariance alone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Set TopologicalSpace MeasureTheory MeasureTheory.Measure

namespace TopologyByExample.TorusRigidity

variable {G X : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [TopologicalSpace X] [CompactSpace X] [MulAction G X]

/-- A real displacement satisfying the normalized cocycle identity can be corrected by a
continuous function on the space when the acting group is compact. -/
theorem exists_average (x₀ : X) {D : G → X → ℝ} (hc : Continuous D.uncurry)
    (hd : ∀ g h x, D (g * h) x = D g (h • x) - D g (h • x₀) + D h x) :
    ∃ F : C(X, ℝ), ∀ h : G, ∀ x, F x = F (h • x) - F (h • x₀) + D h x := by
  let : MeasurableSpace G := borel G
  have : BorelSpace G := ⟨rfl⟩
  let V : PositiveCompacts G := ⟨⟨univ, isCompact_univ⟩, by simp⟩
  let μ := haarMeasure V
  have : IsProbabilityMeasure μ := ⟨haarMeasure_self (K₀ := V)⟩
  let w : C(G × X, ℝ) := ⟨fun p ↦ D p.1⁻¹ p.2,
    hc.comp (continuous_fst.inv.prodMk continuous_snd)⟩
  let F := ∫ g, w.curry g ∂μ
  have hF (x : X) : F x = ∫ g, D g⁻¹ x ∂μ := by
    exact ContinuousMap.integral_apply
      (w.curry.continuous.integrable_of_hasCompactSupport (.of_compactSpace _)) x
  have hi (x : X) : Integrable (fun g : G ↦ D g⁻¹ x) μ :=
    (hc.comp (continuous_inv.prodMk continuous_const)).integrable_of_hasCompactSupport
      (.of_compactSpace _)
  refine ⟨F, fun h x ↦ ?_⟩
  rw [hF, hF, hF, ← integral_mul_left_eq_self (fun g : G ↦ D g⁻¹ x) h⁻¹]
  simp_rw [mul_inv_rev, inv_inv, hd]
  rw [integral_add ((hi _).sub' (hi _)) (integrable_const _), integral_sub (hi _) (hi _)]
  simp

end TopologyByExample.TorusRigidity
