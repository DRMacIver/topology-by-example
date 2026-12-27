/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.StrongLimits
public import Mathlib.Topology.MetricSpace.Polish

/-!
# The strong isometry group of a separable Banach space is Polish

Evaluate an isometry and its inverse on one dense sequence.
This gives a closed embedding into a product of two sequence spaces.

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

/-- Evaluation of both maps on a testing sequence. -/
def record (d : ι → E) (a : E ≃ₗᵢ[𝕜] E) : (ι → E) × (ι → E) :=
  (fun i ↦ a (d i), fun i ↦ a.symm (d i))

theorem continuous_record (d : ι → E) : Continuous (record (𝕜 := 𝕜) d) :=
  (continuous_pi fun i ↦ continuous_eval (d i)).prodMk
    (continuous_pi fun i ↦ (continuous_eval (d i)).comp continuous_inv)

theorem record_embedding {d : ι → E} (hd : DenseRange d) :
    IsEmbedding (record (𝕜 := 𝕜) d) := by
  apply IsInducing.isEmbedding
  refine isInducing_iff_nhds.mpr fun a ↦ le_antisymm
    (((continuous_record d).tendsto a).le_comap) ?_
  let l := comap (record (𝕜 := 𝕜) d) (𝓝 (record d a))
  have ht : Tendsto (record (𝕜 := 𝕜) d) l (𝓝 (record d a)) := tendsto_comap
  change Tendsto id l (𝓝 a)
  apply tendsto_of_dense hd
  rintro _ ⟨i, rfl⟩
  exact tendsto_pi_nhds.mp ht.fst_nhds i

theorem record_closed [CompleteSpace E] {d : ℕ → E} (hd : DenseRange d) :
    IsClosed (range (record (𝕜 := 𝕜) d)) := by
  refine IsSeqClosed.isClosed fun x p hx hp ↦ ?_
  choose g hg using hx
  have ht : Tendsto (fun n ↦ record d (g n)) atTop (𝓝 p) :=
    hp.congr fun n ↦ (hg n).symm
  obtain ⟨a, ha⟩ := exists_limit_of_dense (g := g) hd
    (by rintro _ ⟨i, rfl⟩; exact (tendsto_pi_nhds.mp ht.fst_nhds i).cauchySeq)
    (by rintro _ ⟨i, rfl⟩; exact (tendsto_pi_nhds.mp ht.snd_nhds i).cauchySeq)
  exact ⟨a, tendsto_nhds_unique (((continuous_record d).tendsto _).comp ha) ht⟩

scoped instance [CompleteSpace E] [SeparableSpace E] : PolishSpace (E ≃ₗᵢ[𝕜] E) := by
  have hd := denseRange_denseSeq E
  have he : IsClosedEmbedding (record (𝕜 := 𝕜) (denseSeq E)) :=
    ⟨record_embedding hd, record_closed hd⟩
  exact he.polishSpace

end TopologyByExample.Banach.Oscillation.Strong
