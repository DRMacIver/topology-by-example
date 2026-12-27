/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import TopologyByExample.Theorems.Banach.Oscillation.Strong
public import Mathlib.Tactic.Linarith
public import Mathlib.Topology.MetricSpace.Cauchy

/-!
# Testing strong convergence on a dense set

For isometries convergence and the Cauchy condition can both be
tested on a fixed dense set. Linearity also allows one to use
generators with dense linear span.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter

namespace TopologyByExample.Banach.Oscillation.Strong

universe u v w z

open TopologicalSpace

variable {𝕜 : Type u} [NormedField 𝕜] {E : Type v} [NormedAddCommGroup E]
  [NormedSpace 𝕜 E] {ι : Type w}

theorem tendsto_iff {g : ι → E ≃ₗᵢ[𝕜] E} {l : Filter ι} {a : E ≃ₗᵢ[𝕜] E} :
    Tendsto g l (𝓝 a) ↔ ∀ x : E, Tendsto (fun i ↦ g i x) l (𝓝 (a x)) :=
  evaluation_embedding.tendsto_nhds_iff.trans tendsto_pi_nhds

theorem tendsto_of_dense {g : ι → E ≃ₗᵢ[𝕜] E} {l : Filter ι} {a : E ≃ₗᵢ[𝕜] E}
    {s : Set E} (hs : Dense s)
    (h : ∀ x ∈ s, Tendsto (fun i ↦ g i x) l (𝓝 (a x))) : Tendsto g l (𝓝 a) := by
  refine tendsto_iff.mpr fun x ↦ Metric.tendsto_nhds.mpr fun ε he ↦ ?_
  obtain ⟨y, hy, hd⟩ := hs.exists_dist_lt x (show 0 < ε / 3 by positivity)
  filter_upwards [Metric.tendsto_nhds.mp (h y hy) (ε / 3) (by positivity)] with i hi
  apply (dist_triangle4 _ (g i y) (a y) _).trans_lt
  rw [(g i).isometry.dist_eq, a.isometry.dist_eq, dist_comm y]
  linarith

theorem tendsto_of_dense_span {g : ι → E ≃ₗᵢ[𝕜] E} {l : Filter ι} {a : E ≃ₗᵢ[𝕜] E}
    {s : Set E} (hs : Dense (Submodule.span 𝕜 s : Set E))
    (h : ∀ x ∈ s, Tendsto (fun i ↦ g i x) l (𝓝 (a x))) : Tendsto g l (𝓝 a) := by
  apply tendsto_of_dense hs
  intro x hx
  change x ∈ Submodule.span 𝕜 s at hx
  induction hx using Submodule.span_induction with
  | mem x hx => exact h x hx
  | zero => simpa using (tendsto_const_nhds (x := (0 : E)) (f := l))
  | add x y _ _ hx hy => simpa only [map_add] using hx.add hy
  | smul c x _ hx => simpa only [map_smul] using hx.const_smul c

theorem cauchySeq_of_dense {g : ℕ → E ≃ₗᵢ[𝕜] E} {s : Set E} (hs : Dense s)
    (h : ∀ x ∈ s, CauchySeq fun i ↦ g i x) (x : E) : CauchySeq fun i ↦ g i x := by
  refine Metric.cauchySeq_iff.mpr fun ε he ↦ ?_
  obtain ⟨y, hy, hd⟩ := hs.exists_dist_lt x (show 0 < ε / 3 by positivity)
  obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.mp (h y hy) (ε / 3) (by positivity)
  refine ⟨N, fun i hi j hj ↦ (dist_triangle4 _ (g i y) (g j y) _).trans_lt ?_⟩
  rw [(g i).isometry.dist_eq, (g j).isometry.dist_eq, dist_comm y]
  linarith [hN i hi j hj]

end TopologyByExample.Banach.Oscillation.Strong
