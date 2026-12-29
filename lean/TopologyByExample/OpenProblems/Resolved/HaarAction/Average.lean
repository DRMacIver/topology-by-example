/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.HaarAction.Cuts
import Mathlib.Tactic

/-!
# Averaging with the closed subgraph

The two closed sections only overlap on a null set. Their measures
inside a compact set are complementary, which gives continuity.
Changes on translating the argument are small uniformly in X.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology MeasureTheory
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.HaarAction

open Opit2Ch38To55 MeasureTheory.Measure

variable {G H X : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [Group H] [TopologicalSpace H] [TopologicalSpace X]
  {j : G →* H} {act : G → X → X} {f : X → ℝ}

theorem trace_le (he : IsEmbedding j) (ha : IsGAction act) (hf : Continuous f)
    {g : G} {t : Line} {x : X} (h : (j g, t) ∈ slice (cut j act f (· ≤ ·)) x) :
    t.toAdd ≤ f (act g⁻¹ x) :=
  cut_trace he (R := (· ≤ ·)) (isClosed_le (continuous_toAdd.comp continuous_fst.snd)
    (hf.comp (ha.1.comp ((continuous_inv.comp continuous_fst.fst).prodMk continuous_snd)))) h

theorem trace_ge (he : IsEmbedding j) (ha : IsGAction act) (hf : Continuous f)
    {g : G} {t : Line} {x : X} (h : (j g, t) ∈ slice (cut j act f (· ≥ ·)) x) :
    f (act g⁻¹ x) ≤ t.toAdd :=
  cut_trace he (R := (· ≥ ·)) (isClosed_le
    (hf.comp (ha.1.comp ((continuous_inv.comp continuous_fst.fst).prodMk continuous_snd)))
    (continuous_toAdd.comp continuous_fst.snd)) h

variable [IsTopologicalGroup H] [T2Space H] [LocallyCompactSpace H]
  [MeasurableSpace (H × Line)] [BorelSpace (H × Line)]
  (μ : Measure (H × Line)) [IsHaarMeasure μ] [Regular μ] {K : Set (H × Line)}

theorem score_ruc (he : IsEmbedding j) (hj : Thick j) (ha : IsGAction act)
    (hf : Continuous f) (hk : IsCompact K) :
    IsRUCGFunc act (score μ K (cut j act f (· ≤ ·))) := by
  let A := cut j act f (· ≤ ·)
  let B := cut j act f (· ≥ ·)
  have hc : IsClosed A := isClosed_closure
  have hd : IsClosed B := isClosed_closure
  refine ⟨score_continuous μ hk hc hd (covers hj act f) ?_, ⟨μ.real K, ?_⟩, ?_⟩
  · intro x
    refine graph_null μ hj ((hk.inter_right (slice_closed hc x)).inter
      (hk.inter_right (slice_closed hd x))) ?_
    intro g s t hs ht
    apply Multiplicative.toAdd.injective
    exact le_antisymm ((trace_le he ha hf hs.1.2).trans (trace_ge he ha hf ht.2.2))
      ((trace_le he ha hf ht.1.2).trans (trace_ge he ha hf hs.2.2))
  · intro x
    unfold score
    rw [abs_of_nonneg measureReal_nonneg]
    exact measureReal_mono inter_subset_left hk.measure_lt_top.ne
  · intro ε hε
    have ht : Tendsto (fun g ↦ (j g, (1 : Line))) (𝓝 1) (𝓝 1) := by
      have e : (1 : H × Line) = (1, 1) := rfl
      simpa [e] using (he.continuous.prodMk (continuous_const (y := (1 : Line)))).tendsto 1
    obtain ⟨U, hu, ho, h1⟩ := mem_nhds_iff.mp
      (ht.eventually (score_small μ (A := A) hk hε))
    exact ⟨U, ho, h1, fun g hg x ↦ hu hg x _ (cut_moves j ha f _ g x)⟩

end TopologyByExample.OpenProblems.Resolved.HaarAction
