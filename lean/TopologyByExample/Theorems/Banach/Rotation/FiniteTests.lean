/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.Extension
public import Mathlib.Topology.TietzeExtension

/-!
# Weakly continuous finite-dimensional measurements

Finite-dimensional continuous linear images of the weak ball are
continuous in norm. In finite dimension the whole sphere extension
problem follows from Tietze's theorem.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

theorem continuous_weakBall_linear {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    [FiniteDimensional ℝ F] (L : E →L[ℝ] F) :
    @Continuous (Ball E) F (weakBallTopology E) _ (fun x ↦ L x.val) := by
  let e := (Module.finBasis ℝ F).equivFun.toContinuousLinearEquiv
  let : TopologicalSpace (Ball E) := weakBallTopology E
  apply continuous_iff_continuousAt.mpr
  intro x
  have hw : WeakTendsto (fun y : Ball E ↦ y.val) (@nhds _ (weakBallTopology E) x) x.val :=
    (tendsto_weak_ball (u := id)).mp tendsto_id
  have h := (hw.map L).map e.toContinuousLinearMap
  have ht : Tendsto (fun y : Ball E ↦ e (L y.val)) (@nhds _ (weakBallTopology E) x)
      (𝓝 (e (L x.val))) :=
    tendsto_pi_nhds.mpr fun i ↦ h (ContinuousLinearMap.proj i)
  have hh := (e.symm.continuous.tendsto _).comp ht
  rw [e.symm_apply_apply] at hh
  exact hh.congr fun _ ↦ e.symm_apply_apply _

theorem extendsWeakly_finite [FiniteDimensional ℝ E] {f : Sphere E → ℝ} (h : Continuous f) :
    ExtendsWeakly f := by
  have hc : IsClosed (Sphere E) := isClosed_eq continuous_norm continuous_const
  obtain ⟨g, hg⟩ := (⟨f, h⟩ : C(Sphere E, ℝ)).exists_extension' hc.isClosedEmbedding_subtypeVal
  let : TopologicalSpace (Ball E) := weakBallTopology E
  exact ⟨fun x ↦ g x.val, g.continuous.comp
    (continuous_weakBall_linear (ContinuousLinearMap.id ℝ E)), fun x ↦ congrFun hg x⟩

end TopologyByExample.Banach.Rotation
