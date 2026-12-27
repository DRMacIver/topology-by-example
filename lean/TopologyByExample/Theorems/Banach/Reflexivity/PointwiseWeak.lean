/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Analysis.Normed.Module.DoubleDual
import TopologyByExample.Theorems.Banach.Reflexivity.Riesz
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# Bounded pointwise convergence in C(K)

A uniformly bounded sequence of continuous functions on a compact
Hausdorff space converging pointwise to a continuous function converges
weakly. The same argument applies to countably generated filters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Topology NormedSpace MeasureTheory

namespace TopologyByExample.Banach

variable {K ι : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  {l : Filter ι} [l.IsCountablyGenerated] {f : ι → C(K, ℝ)} {g : C(K, ℝ)} {C : ℝ}

/-- Bounded pointwise convergence to a continuous function implies
convergence against every bounded linear functional. -/
theorem tendsto_dual_of_pointwise (φ : StrongDual ℝ C(K, ℝ)) (hb : ∀ i, ‖f i‖ ≤ C)
    (h : ∀ x, Tendsto (fun i ↦ f i x) l (𝓝 (g x))) :
    Tendsto (fun i ↦ φ (f i)) l (𝓝 (φ g)) := by
  let _ := borel K
  let : BorelSpace K := ⟨rfl⟩
  have hi (μ : Measure K) [IsFiniteMeasure μ] :
      Tendsto (fun i ↦ ∫ x, f i x ∂μ) l (𝓝 (∫ x, g x ∂μ)) :=
    tendsto_integral_filter_of_dominated_convergence (F := fun i x ↦ f i x)
      (fun _ ↦ C) (Eventually.of_forall fun i ↦ (f i).continuous.aestronglyMeasurable)
      (Eventually.of_forall fun i ↦ Eventually.of_forall fun x ↦
        ((f i).norm_coe_le_norm x).trans (hb i)) (integrable_const _)
      (Eventually.of_forall h)
  obtain ⟨μ, ν, _, _, hμ, hν, he⟩ := exists_integral_sub_integral φ
  simp only [he]
  exact (hi μ).sub (hi ν)

/-- Bounded pointwise convergence gives weak convergence in C(K,ℝ). -/
theorem tendsto_weak_of_pointwise (hb : ∀ i, ‖f i‖ ≤ C)
    (h : ∀ x, Tendsto (fun i ↦ f i x) l (𝓝 (g x))) :
    Tendsto (toWeakSpace ℝ C(K, ℝ) ∘ f) l (𝓝 (toWeakSpace ℝ C(K, ℝ) g)) := by
  rw [(isEmbedding_inclusionInDoubleDualWeak ℝ _).tendsto_nhds_iff]
  exact WeakDual.tendsto_iff_forall_eval_tendsto.mpr fun φ ↦ tendsto_dual_of_pointwise φ hb h

/-- A bounded, pointwise continuous family with first-countable
parameter space is continuous into the weak topology. -/
theorem continuous_weak_of_pointwise {X : Type*} [TopologicalSpace X]
    [FirstCountableTopology X] {u : X → C(K, ℝ)} (hb : ∀ i, ‖u i‖ ≤ C)
    (h : ∀ x, Continuous fun i ↦ u i x) : Continuous (toWeakSpace ℝ C(K, ℝ) ∘ u) :=
  continuous_iff_continuousAt.mpr fun i ↦
    tendsto_weak_of_pointwise hb (fun x ↦ (h x).tendsto i)

end TopologyByExample.Banach
