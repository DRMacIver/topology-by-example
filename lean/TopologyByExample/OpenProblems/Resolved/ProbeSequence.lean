/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProbeGroup
import Mathlib.Tactic.Abel

/-!
# Sequential completeness of the Heisenberg group

On a Cauchy sequence, the columns eventually agree. Once they agree
the central coordinate of a left difference is just the ordinary
central difference, so the central coordinates eventually agree too.
The row converges by completeness of the lattice.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Probe

private def LeftCauchy (u : ℕ → G) : Prop :=
  ∀ U : Set G, IsOpen U → (1 : G) ∈ U →
    ∃ N : ℕ, ∀ m ≥ N, ∀ n ≥ N, (u m)⁻¹ * u n ∈ U

private theorem stable {Y : Type} [TopologicalSpace Y] [Zero Y] (f : G → Y)
    (hf : Continuous f) (h1 : f 1 = 0)
    (hzero : ∀ v : ℕ → Y, Tendsto v atTop (𝓝 0) → ∀ᶠ n in atTop, v n = 0)
    {u : ℕ → G} (hu : LeftCauchy u) (N : ℕ)
    (h : ∀ m ≥ N, ∀ n ≥ N, f ((u m)⁻¹ * u n) = 0 → f (u m) = f (u n)) :
    ∃ y : Y, ∀ᶠ n in atTop, f (u n) = y := by
  by_contra hn
  have hk (k : ℕ) : ∃ j, max k N ≤ j ∧ f (u j) ≠ f (u (max k N)) := by
    by_contra! he
    exact hn ⟨_, eventually_atTop.mpr ⟨_, he⟩⟩
  choose j hj hne using hk
  let v (k : ℕ) := (u (j k))⁻¹ * u (max k N)
  have hv : Tendsto v atTop (𝓝 1) := by
    refine tendsto_def.mpr fun U hU ↦ ?_
    obtain ⟨O, hsub, ho, h1⟩ := mem_nhds_iff.mp hU
    obtain ⟨i, hi⟩ := hu O ho h1
    refine mem_atTop_sets.mpr ⟨i, fun k hki ↦ ?_⟩
    exact hsub (hi _ ((hki.trans (le_max_left k N)).trans (hj k))
      _ (hki.trans (le_max_left k N)))
  have ht := (hf.tendsto 1).comp hv
  rw [h1] at ht
  obtain ⟨k, he⟩ := (hzero _ ht).exists
  exact hne k (h _ ((le_max_right k N).trans (hj k)) _ (le_max_right k N) he)

private theorem cauchy_row {u : ℕ → G} (hu : LeftCauchy u) : CauchySeq (G.x ∘ u) := by
  refine Metric.cauchySeq_iff.mpr fun ε hε ↦ ?_
  obtain ⟨N, h⟩ := hu (G.x ⁻¹' Metric.ball 0 ε)
    (Metric.isOpen_ball.preimage cont_x) (Metric.mem_ball_self hε)
  refine ⟨N, fun m hm n hn ↦ ?_⟩
  have he : dist (-(u n).x + (u m).x) 0 < ε := h n hn m hm
  rw [dist_zero_right, neg_add_eq_sub] at he
  exact (dist_eq_norm ..).trans_lt he

/-- Left Cauchy sequences converge. -/
theorem seq_complete : RecentProgress3Part1.IsSequentiallyCompleteGroup G := by
  refine ⟨inferInstance, inferInstance, fun u h ↦ ?_⟩
  have hu : LeftCauchy u := by
    intro U ho h1
    obtain ⟨N, hn⟩ := h U ho h1
    exact ⟨N, fun m hm n hk ↦ (hn m hm n hk).1⟩
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete (cauchy_row hu)
  obtain ⟨y, hy⟩ := stable G.y cont_y rfl (fun _ ↦ eventually_zero_F) hu 0
    (fun _ _ _ _ h ↦ (neg_add_eq_zero.mp h))
  obtain ⟨N, hn⟩ := eventually_atTop.mp hy
  obtain ⟨z, hz⟩ := stable G.z cont_z rfl (fun _ ↦ eventually_zero_Z) hu N (by
    intro m hm n hk he
    change -(u m).z + pair (u m).x (u m).y + (u n).z + pair (-(u m).x) (u n).y = 0 at he
    rw [hn m hm, hn n hk, pair_neg] at he
    apply neg_add_eq_zero.mp
    calc
      _ = -(u m).z + pair (u m).x y + (u n).z + -pair (u m).x y := by abel
      _ = 0 := he)
  exact ⟨⟨x, y, z⟩, emb.tendsto_nhds_iff.mpr (hx.prodMk_nhds
    ((tendsto_const_nhds.congr' (hy.mono fun _ e ↦ e.symm)).prodMk_nhds
      (tendsto_const_nhds.congr' (hz.mono fun _ e ↦ e.symm))))⟩

end TopologyByExample.OpenProblems.Resolved.Probe
