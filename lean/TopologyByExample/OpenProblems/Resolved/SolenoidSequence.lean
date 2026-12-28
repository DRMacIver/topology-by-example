/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.SolenoidRules
public import TopologyByExample.OpenProblems.Resolved.CharacterLimits
public import TopologyByExample.OpenProblems.RecentProgress3Part1
import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Sequential completeness of the group of tuples

Countably many rules can be refined simultaneously. On any one cell
every possible label occurs, so the character limit theorem supplies a
new rule for any pointwise sequential limit.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Solenoid

/-- Admissible tuples form a sequentially closed subgroup of the product. -/
theorem limit_tuples (u : ℕ → J → W) (hu : ∀ n, u n ∈ tuples)
    {x : J → W} (ht : Tendsto u atTop (𝓝 x)) : x ∈ tuples := by
  choose B hB h using (show ∀ n, ∃ B : Set ℝ, B.Countable ∧ Rules B (u n) from hu)
  let D := ⋃ n, B n
  have hD : D.Countable := countable_iUnion hB
  refine ⟨D, hD, fun σ ↦ ?_⟩
  choose j hj he using all_labels hD σ
  choose b f hf hr using fun n ↦ ((h n).mono (subset_iUnion B n)) σ
  let g : P → T := fun p ↦ ev 1 (x (j p)).a
  have ha (k : J) : Tendsto (fun n ↦ ev 1 (u n k).a) atTop (𝓝 (ev 1 (x k).a)) :=
    (((ev_cont 1).comp cont_a).tendsto (x k)).comp (tendsto_pi_nhds.mp ht k)
  have hs (k : J) : Tendsto (fun n ↦ (u n k).s) atTop (𝓝 (x k).s) :=
    (cont_s.tendsto (x k)).comp (tendsto_pi_nhds.mp ht k)
  have hg (p : P) : Tendsto (fun n ↦ f n p) atTop (𝓝 (g p)) := by
    apply (ha (j p)).congr'
    exact Eventually.of_forall fun n ↦ ((hr n _ (hj p)).2).trans (congrArg (f n) (he p))
  obtain ⟨φ, hφ, hp⟩ := limit_character f hf g hg
  refine ⟨(x (j 0)).s, φ, hφ, fun k hk ↦ ⟨?_, ?_⟩⟩
  · apply tendsto_nhds_unique (hs k)
    apply (hs (j 0)).congr'
    exact Eventually.of_forall fun n ↦ ((hr n _ (hj 0)).1).trans (hr n k hk).1.symm
  · rw [hp]
    apply tendsto_nhds_unique (ha k)
    apply (hg k.label).congr'
    exact Eventually.of_forall fun n ↦ (hr n k hk).2.symm

/-- Every two-sided Cauchy sequence converges. In fact the left Cauchy
condition alone suffices. -/
theorem seq_complete : RecentProgress3Part1.IsSequentiallyCompleteGroup H := by
  refine ⟨inferInstance, inferInstance, fun s hs ↦ ?_⟩
  let u := obs ∘ s
  obtain ⟨x, _, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt u (by simp)
  have ht : Tendsto u atTop (𝓝 x) := by
    refine tendsto_def.mpr fun U hU ↦ ?_
    have h : {p : (J → W) × (J → W) | p.1 * p.2 ∈ U} ∈ 𝓝 (x, 1) :=
      continuous_mul.continuousAt.preimage_mem_nhds (by simpa only [mul_one] using hU)
    obtain ⟨V, hv, R, ht, hvr⟩ := mem_nhds_prod_iff.mp h
    obtain ⟨O, ho, hop, h1⟩ := mem_nhds_iff.mp ht
    obtain ⟨N, hN⟩ := hs (obs ⁻¹' O) (hop.preimage obs_emb.continuous) h1
    obtain ⟨m, hm, hms⟩ := frequently_atTop.mp (hx.frequently hv) N
    refine mem_atTop_sets.mpr ⟨N, fun n hn ↦ ?_⟩
    have hm' : u m * ((u m)⁻¹ * u n) ∈ U :=
      @hvr (u m, (u m)⁻¹ * u n) ⟨hms, ho (hN m hm n hn).1⟩
    simpa only [mem_preimage, mul_inv_cancel_left] using hm'
  exact ⟨mkH x (limit_tuples u (fun n ↦ obs_mem (s n)) ht),
    obs_emb.tendsto_nhds_iff.mpr ht⟩

end TopologyByExample.OpenProblems.Resolved.Solenoid
