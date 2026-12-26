/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.PeriodicFour.Completion
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55

/-!
# The weak ball need not give the maximal compactification even with dense orbit

Use the completion of periodic sequences in the fourth-power mean
norm. The constant unit vector `e` has dense orbit under the full
isometry group. The function `x ↦ ‖e + x‖` on the sphere is bounded
and right-uniformly continuous. On two sequences converging weakly to
zero its fourth power has different constant values, precluding any
continuous extension to the weak closed ball.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Topology UniformSpace
open TopologyByExample.Banach TopologyByExample.Banach.PeriodicFour
open TopologyByExample.OpenProblems.Opit2Ch38To55
open TopologyByExample.OpenProblems.Solutions.TbeOp2409

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4949

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- The norm of the sum with a fixed unit vector is a bounded
right-uniformly continuous function on the sphere. -/
theorem isRUC_norm_add {v : V} (hv : ‖v‖ = 1) :
    IsRUCGFunc (fun (g : IsoSOT V) (x : {x : V | ‖x‖ = 1}) ↦
      (⟨g x.val, (IsoSOT.norm_apply g x.val).trans x.property⟩ : {x : V | ‖x‖ = 1}))
      (fun x ↦ ‖v + x.val‖) := by
  refine ⟨(continuous_const.add continuous_subtypeVal).norm, ⟨2, fun x ↦ ?_⟩, fun ε hε ↦ ?_⟩
  · rw [abs_of_nonneg (norm_nonneg _)]
    exact (norm_add_le _ _).trans (by rw [hv, x.property]; norm_num)
  refine ⟨{g : IsoSOT V | ‖v - g v‖ < ε},
    isOpen_lt (continuous_const.sub (IsoSOT.continuous_eval_const v)).norm continuous_const,
    ?_, fun g hg x ↦ ?_⟩
  · change ‖v - (1 : IsoSOT V) v‖ < ε
    rwa [IsoSOT.one_apply, sub_self, norm_zero]
  change |‖v + g x.val‖ - ‖v + x.val‖| < ε
  rw [← IsoSOT.norm_apply g (v + x.val)]
  change |‖v + g x.val‖ - ‖IsoSOT.toLIE g (v + x.val)‖| < ε
  rw [map_add, IsoSOT.coe_toLIE]
  exact (abs_norm_sub_norm_le _ _).trans_lt (by rw [add_sub_add_right_eq_sub]; exact hg)

/-- If a function on the weak closed ball extends the norm of the sum
on the unit sphere, its value at zero determines every constant fourth
power attained along a weakly null sequence in the sphere. -/
theorem fourth_power_eq_of_extension {v : V} {F : {x : V | ‖x‖ ≤ 1} → ℝ}
    (hF : @Continuous _ ℝ (TopologicalSpace.induced (Subtype.val : {x : V | ‖x‖ ≤ 1} → V)
      (⨅ φ : V →L[ℝ] ℝ, TopologicalSpace.induced (φ : V → ℝ) inferInstance)) _ F)
    (hFv : ∀ x : {x : V | ‖x‖ = 1}, F ⟨x.val, x.property.le⟩ = ‖v + x.val‖)
    {u : ℕ → V} (hu : ∀ n, ‖u n‖ = 1)
    (hw : ∀ φ : V →L[ℝ] ℝ, Tendsto (fun n ↦ φ (u n)) atTop (𝓝 0))
    {a : ℝ} (ha : ∀ n, ‖v + u n‖ ^ 4 = a) :
    F ⟨0, by simp⟩ ^ 4 = a := by
  let B := {x : V | ‖x‖ ≤ 1}
  let t := ⨅ φ : V →L[ℝ] ℝ, TopologicalSpace.induced (φ : V → ℝ) inferInstance
  let s := TopologicalSpace.induced (Subtype.val : B → V) t
  let z : B := ⟨0, by simp [B]⟩
  let w : ℕ → B := fun n ↦ ⟨u n, (hu n).le⟩
  have ht : Tendsto w atTop (@nhds B s z) := by
    rw [@nhds_induced V B t, tendsto_comap_iff]
    unfold t
    rw [nhds_iInf, tendsto_iInf]
    intro φ
    rw [@nhds_induced ℝ V _, tendsto_comap_iff]
    change Tendsto (fun n ↦ φ (u n)) atTop (𝓝 (φ 0))
    rw [map_zero]
    exact hw φ
  have hl := ((@Continuous.tendsto B ℝ s _ F hF z).comp ht).pow 4
  have hc : Tendsto (fun _ : ℕ ↦ a) atTop (𝓝 (F z ^ 4)) :=
    hl.congr fun n ↦ (congrArg (· ^ 4) (hFv ⟨u n, hu n⟩)).trans (ha n)
  exact tendsto_nhds_unique hc tendsto_const_nhds

/-- The full isometry group can have a dense orbit on the sphere
of a separable reflexive space while a bounded right-uniformly
continuous function has no continuous extension to the weak ball. -/
theorem disproved :
    ¬ MegrelishviliAlmostTransitiveReflexiveSphereMaximalCompactificationWeakBall := by
  intro h
  let W := Completion PeriodicFour
  let v : W := const 1
  have hv : ‖v‖ = 1 := by simp [v, W]
  have hW : IsReflexiveBanach W :=
    ⟨inferInstance, isReflexive_iff_forall_exists.mp isReflexive_completion⟩
  have h' := h W hW inferInstance (IsoSOT W) (IsoSOT.isoSOTHomeomorph W)
    inferInstance (fun _ ↦ rfl) (fun _ _ _ ↦ rfl)
  obtain ⟨F, hF, hFv⟩ := h' ⟨⟨v, hv⟩, dense_orbit_one_completion⟩
    (fun x ↦ ‖v + x.val‖) (isRUC_norm_add hv)
  obtain ⟨a, b, hab, ha, hb⟩ := exists_gap_unitSignal
  have hpos := fourth_power_eq_of_extension hF hFv norm_unitSignal tendsto_dual_unitSignal ha
  have hneg := fourth_power_eq_of_extension hF hFv (u := fun n ↦ -unitSignal n)
    (fun n ↦ (norm_neg _).trans (norm_unitSignal n)) (fun φ ↦ by
      simpa using (tendsto_dual_unitSignal φ).neg) hb
  exact hab.ne (hneg.symm.trans hpos)

end TopologyByExample.OpenProblems.Solutions.TbeOp4949
