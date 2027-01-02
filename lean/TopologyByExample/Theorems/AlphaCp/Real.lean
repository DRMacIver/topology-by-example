/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCp.Targets
import all TopologyByExample.Theorems.AlphaInjection
import Mathlib.Topology.Algebra.GroupWithZero

/-!
# The two tests at zero in Cₚ(X, ℝ)

Taking rescaled copies of a single pointwise null sequence suffices.
The first test at zero gives a rate on the whole sequence, the
second gives a rate on a subsequence. In turn these suffice at
every point for every pseudometrizable target.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.PointwiseFunctionSpace

open Alpha SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

/-- The zero function with the topology of pointwise convergence. -/
@[expose] noncomputable def origin (X : Type*) [TopologicalSpace X] :
    PointwiseFunctionSpace X ℝ :=
  ⟨ContinuousMap.const X 0⟩

private theorem rescale (f : ℕ → C(X, ℝ)) (hf : ∀ x, Tendsto (fun j ↦ f j x) atTop (𝓝 0)) :
    ∃ s : ℕ → ℕ → PointwiseFunctionSpace X ℝ, (∀ i, Tendsto (s i) atTop (𝓝 (origin X))) ∧
      ∀ x, ∃ U ∈ 𝓝 (origin X), ∀ i j, s i j ∈ U → |f j x| ≤ accuracy i := by
  let s (i j : ℕ) : PointwiseFunctionSpace X ℝ :=
    ⟨⟨fun x ↦ f j x / accuracy i, (f j).continuous.div_const _⟩⟩
  refine ⟨s, fun i ↦ isEmbedding_toFun.tendsto_nhds_iff.mpr
    (tendsto_pi_nhds.mpr fun x ↦ ?_), fun x ↦ ?_⟩
  · change Tendsto (fun j ↦ f j x / accuracy i) atTop (𝓝 0)
    simpa only [zero_div] using (hf x).div_const (accuracy i)
  have hc : Continuous (fun g : PointwiseFunctionSpace X ℝ ↦ |g.toFun x|) :=
    ((continuous_apply x).comp isEmbedding_toFun.continuous).abs
  have h0 : |(origin X).toFun x| < 1 := abs_zero.trans_lt zero_lt_one
  refine ⟨_, hc.continuousAt.preimage_mem_nhds (gt_mem_nhds h0), fun i j hj ↦ ?_⟩
  change |f j x / accuracy i| < 1 at hj
  rw [abs_div, abs_of_pos (accuracy_pos _), div_lt_iff₀ (accuracy_pos _), one_mul] at hj
  exact hj.le

/-- α₁ just at zero implies the QN property of the domain. -/
theorem qn_of_one_at_zero (h : Selects .one (origin X)) : QN X := by
  intro f hf
  obtain ⟨s, hs, hu⟩ := rescale f hf
  obtain ⟨d, hd⟩ := h.uniform hs
  refine QuasiNull.of_cutoffs accuracy_pos accuracy_tendsto (d := d) fun x ↦ ?_
  obtain ⟨U, hU, he⟩ := hu x
  exact (hd U hU).mono fun i hi j hj ↦ he _ _ (hi j hj)

/-- α₂ just at zero implies the wQN property of the domain. -/
theorem wqn_of_two_at_zero (h : Selects .two (origin X)) : wQN X := by
  intro f hf
  obtain ⟨s, hs, hu⟩ := rescale f hf
  obtain ⟨g, hg⟩ := two_iff_diagonal.mp h (fun i j ↦ s i (j + i))
    (fun i ↦ (hs i).comp (tendsto_add_atTop_nat i))
  let u (i) := g i + i
  have ht : Tendsto u atTop atTop := tendsto_atTop_mono (fun _ ↦ Nat.le_add_left _ _) tendsto_id
  obtain ⟨φ, hφ, hi⟩ := strictMono_subseq_of_tendsto_atTop ht
  refine ⟨_, hi, accuracy ∘ φ, fun _ ↦ accuracy_pos _,
    accuracy_tendsto.comp hφ.tendsto_atTop, fun x ↦ ?_⟩
  obtain ⟨U, hU, he⟩ := hu x
  exact (hφ.tendsto_atTop.eventually (hg.eventually hU)).mono fun i hm ↦ he _ _ hm

/-- The real-valued function space has α₁ exactly on QN domains. -/
theorem one_iff_qn : Space .one (PointwiseFunctionSpace X ℝ) ↔ QN X :=
  ⟨fun h ↦ qn_of_one_at_zero (h.out _), one_of_qn⟩

/-- The real-valued function space has α₂ exactly on wQN domains. -/
theorem two_iff_wqn : Space .two (PointwiseFunctionSpace X ℝ) ↔ wQN X :=
  ⟨fun h ↦ wqn_of_two_at_zero (h.out _), two_of_wqn⟩

end TopologyByExample.PointwiseFunctionSpace
