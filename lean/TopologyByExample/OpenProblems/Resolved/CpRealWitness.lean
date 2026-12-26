/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.Theorems.HewittRealcompactification
import Mathlib.Topology.Metrizable.Basic

/-!
# A discontinuous function with extendible countable restrictions

Given a point of the Hewitt realcompactification outside Cₚ(X), look at
its values on the coordinate evaluations. If the resulting function were
continuous, pointwise convergence would already pin down the entire point.
For any countable set of coordinates, the reciprocal distance to their
prescribed values would be a continuous observable if no member of Cₚ(X)
matched them. This contradicts its finite limit at the given point.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CpReal

/-- Failure of realcompactness gives a discontinuous function agreeing on
each countable set with some continuous real-valued function on X. -/
public theorem witness {X : Type} [TopologicalSpace X] (h : ¬RealcompactSpace (CpSpace X)) :
    ∃ f : X → ℝ, ¬Continuous f ∧
      ∀ D : Set X, D.Countable → ∃ g : CpSpace X, ∀ x ∈ D, g.val x = f x := by
  have : T35Space (CpSpace X) := by unfold CpSpace; infer_instance
  let E := realEvaluation (X := CpSpace X)
  have hn : ¬closure (range E) ⊆ range E :=
    fun he ↦ h ⟨isEmbedding_realEvaluation, isClosed_of_closure_subset he⟩
  obtain ⟨p, hp, hout⟩ := not_subset.mp hn
  let L := comap E (𝓝 p)
  have hL : NeBot L := by
    refine comap_neBot_iff.mpr fun V hv ↦ ?_
    obtain ⟨_, hv', g, rfl⟩ := mem_closure_iff_nhds.mp hp V hv
    exact ⟨g, hv'⟩
  have ht : Tendsto E L (𝓝 p) := tendsto_comap
  have lim (φ : C(CpSpace X, ℝ)) : Tendsto φ L (𝓝 (p φ)) :=
    tendsto_pi_nhds.mp ht φ
  have hi : IsInducing (Subtype.val : CpSpace X → X → ℝ) := ⟨rfl⟩
  let ev (x : X) : C(CpSpace X, ℝ) :=
    ⟨fun g ↦ g.val x, (continuous_apply x).comp hi.continuous⟩
  let f := fun x ↦ p (ev x)
  refine ⟨f, ?_, fun D hD ↦ ?_⟩
  · intro hf
    let g : CpSpace X := ⟨f, hf⟩
    have hg : Tendsto id L (𝓝 g) :=
      hi.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun x ↦ lim (ev x))
    exact hout ⟨g, tendsto_nhds_unique ((continuous_realEvaluation.tendsto g).comp hg) ht⟩
  · let := hD.to_subtype
    let _ : MetricSpace (D → ℝ) := metrizableSpaceMetric (D → ℝ)
    let r (g : CpSpace X) (x : D) := g.val x
    let z (x : D) := f x
    have hr : Continuous r := continuous_pi fun x ↦ (ev x).continuous
    have hz : Tendsto r L (𝓝 z) := tendsto_pi_nhds.mpr fun x ↦ lim (ev x)
    by_contra hn
    have hne (g : CpSpace X) : dist (r g) z ≠ 0 :=
      dist_ne_zero.mpr fun he ↦ hn ⟨g, fun x hx ↦ congrFun he ⟨x, hx⟩⟩
    let φ : C(CpSpace X, ℝ) :=
      ⟨fun g ↦ (dist (r g) z)⁻¹, (hr.dist continuous_const).inv₀ hne⟩
    have hprod : Tendsto (fun _ : CpSpace X ↦ (1 : ℝ)) L (𝓝 (dist z z * p φ)) :=
      ((hz.dist tendsto_const_nhds).mul (lim φ)).congr
        (fun g ↦ mul_inv_cancel₀ (hne g))
    have he := tendsto_nhds_unique hprod tendsto_const_nhds
    simp at he

end TopologyByExample.OpenProblems.Resolved.CpReal
