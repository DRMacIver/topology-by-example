/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.WeakSphere
public import TopologyByExample.Theorems.Banach.Rotation.Energy

/-!
# The weak-ball extension property for distance functions

Distances to fixed points are among the right uniformly continuous
functions on the sphere. Their weak-ball extensions imply agreement of
the weak and norm topologies on every sphere of fixed radius.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The closed unit ball, as a subtype of the original space. -/
abbrev Ball (E : Type*) [NormedAddCommGroup E] := {x : E | ‖x‖ ≤ 1}

/-- The unit sphere of the norm. -/
abbrev Sphere (E : Type*) [NormedAddCommGroup E] := {x : E | ‖x‖ = 1}

/-- The topology induced on the ball by the continuous real linear functionals. -/
abbrev weakBallTopology (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] :
    TopologicalSpace (Ball E) :=
  TopologicalSpace.induced (Subtype.val : Ball E → E)
    (⨅ φ : StrongDual ℝ E, TopologicalSpace.induced (φ : E → ℝ) inferInstance)

/-- Continuous extension to the weakly topologized closed ball. -/
def ExtendsWeakly (f : Sphere E → ℝ) : Prop :=
  ∃ F : Ball E → ℝ, @Continuous _ ℝ (weakBallTopology E) _ F ∧
    ∀ x : Sphere E, F ⟨x.val, x.property.le⟩ = f x

/-- Test only translates of the norm, allowing arbitrary scalar multiples. -/
def NormExtends (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] : Prop :=
  ∀ x : E, ∀ b : ℝ, ExtendsWeakly (fun u : Sphere E ↦ ‖x + b • u.val‖)

variable {ι : Type*} {l : Filter ι} {f : ι → E} {x : E}

theorem tendsto_weak_ball {u : ι → Ball E} {w : Ball E} :
    Tendsto u l (@nhds _ (weakBallTopology E) w) ↔
      WeakTendsto (fun i ↦ (u i).val) l w.val := by
  let t := ⨅ φ : StrongDual ℝ E, TopologicalSpace.induced (φ : E → ℝ) inferInstance
  unfold weakBallTopology WeakTendsto
  rw [@nhds_induced E (Ball E) t, tendsto_comap_iff]
  unfold t
  rw [nhds_iInf, tendsto_iInf]
  apply forall_congr'
  intro φ
  rw [@nhds_induced ℝ E _, tendsto_comap_iff]
  rfl

theorem tendsto_extension {F : Ball E → ℝ}
    (hc : @Continuous _ ℝ (weakBallTopology E) _ F)
    {u : ι → Ball E} {w : Ball E} (h : WeakTendsto (fun i ↦ (u i).val) l w.val) :
    Tendsto (fun i ↦ F (u i)) l (𝓝 (F w)) :=
  (@Continuous.tendsto _ ℝ (weakBallTopology E) _ F hc w).comp (tendsto_weak_ball.mpr h)

theorem NormExtends.kadec (h : NormExtends E) (hw : WeakTendsto f l x)
    (hn : ∀ i, ‖f i‖ = ‖x‖) : Tendsto f l (𝓝 x) := by
  by_cases hx : x = 0
  · have he (i : ι) : f i = x := by
      rw [hx]
      exact norm_eq_zero.mp ((hn i).trans (by rw [hx, norm_zero]))
    exact tendsto_const_nhds.congr (fun i ↦ (he i).symm)
  let r := ‖x‖⁻¹
  have hu (i) : ‖r • f i‖ = 1 := by
    rw [norm_smul, hn, Real.norm_of_nonneg (by unfold r; positivity),
      inv_mul_cancel₀ (norm_ne_zero_iff.mpr hx)]
  have hv : ‖r • x‖ = 1 := norm_smul_inv_norm (𝕜 := ℝ) hx
  obtain ⟨F, hc, he⟩ := h (-x) ‖x‖
  have ht := tendsto_extension hc (w := ⟨_, hv.le⟩)
    (u := fun i ↦ ⟨_, (hu i).le⟩) (hw.smul (tendsto_const_nhds (x := r)))
  have heq (y : E) (hy : ‖r • y‖ = 1) : F ⟨_, hy.le⟩ = ‖y - x‖ := by
    rw [he ⟨_, hy⟩]
    change ‖-x + ‖x‖ • (‖x‖⁻¹ • y)‖ = _
    rw [smul_inv_smul₀ (norm_ne_zero_iff.mpr hx), add_comm, sub_eq_add_neg]
  rw [heq x hv, sub_self, norm_zero] at ht
  exact tendsto_iff_norm_sub_tendsto_zero.mpr (ht.congr fun i ↦ heq _ (hu i))

end TopologyByExample.Banach.Rotation
