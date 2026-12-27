/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Basic
public import TopologyByExample.Theorems.Banach.Reflexivity.LindelofProduct
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.UniformSpace.UniformApproximation

/-!
# Countable powers of weak spaces

Suppose a Banach space has a norm-dense weakly σ-compact subset. The weak
space is a continuous image of a closed subspace of the countable power
of that subset. Thus all its countable powers are Lindelöf. We code points
by sequences of approximations with a fixed rate of convergence in norm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Metric Function

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [CompleteSpace E]

private noncomputable def errorBound (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

private theorem errorBound_tendsto : Tendsto errorBound atTop (𝓝 0) :=
  tendsto_one_div_add_atTop_nhds_zero_nat

private theorem exists_limit (u : ℕ → E)
    (h : ∀ m n, dist (u m) (u n) ≤ errorBound m + errorBound n) :
    ∃ x, ∀ n, dist x (u n) ≤ errorBound n := by
  have hc : CauchySeq u := by
    refine Metric.cauchySeq_iff.mpr fun ε hε ↦ ?_
    obtain ⟨N, hN⟩ := eventually_atTop.mp (errorBound_tendsto.eventually
      (gt_mem_nhds (half_pos hε)))
    exact ⟨N, fun m hm n hn ↦ (h m n).trans_lt
      ((add_lt_add (hN m hm) (hN n hn)).trans_eq (add_halves ε))⟩
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete hc
  refine ⟨x, fun n ↦ ?_⟩
  simpa only [zero_add] using le_of_tendsto_of_tendsto'
    (hx.dist (tendsto_const_nhds (x := u n))) (errorBound_tendsto.add_const (errorBound n))
    (fun m ↦ h m n)

variable [NormedSpace ℝ E]

/-- Any norm-dense weakly continuous map from Y into a Banach space exhibits
the weak space as an image of a closed subspace of the sequence space over Y. -/
theorem exists_closed_sequence_weak_surjection {Y : Type*} [TopologicalSpace Y]
    (p : Y → E) (hp : Continuous fun y ↦ toWeakSpace ℝ E (p y)) (hd : DenseRange p) :
    ∃ (C : Set (ℕ → Y)) (_ : IsClosed C) (f : C → WeakSpace ℝ E),
      Continuous f ∧ Surjective f := by
  let C : Set (ℕ → Y) :=
    {u | ∀ m n, dist (p (u m)) (p (u n)) ≤ errorBound m + errorBound n}
  have hc : IsClosed C := by
    simp only [C, ofPred_forall]
    refine isClosed_iInter fun m ↦ isClosed_iInter fun n ↦ ?_
    let r := errorBound m + errorBound n
    have he : {u : ℕ → Y | dist (p (u m)) (p (u n)) ≤ r} =
        (fun u : ℕ → Y ↦ toWeakSpace ℝ E (p (u m)) - toWeakSpace ℝ E (p (u n))) ⁻¹'
          (toWeakSpace ℝ E '' closedBall 0 r) := by
      ext u
      rw [mem_ofPred, mem_preimage, ← map_sub, (toWeakSpace ℝ E).injective.mem_set_image,
        mem_closedBall_zero_iff, dist_eq_norm]
    rw [he]
    exact (isClosed_weak_image isClosed_closedBall (convex_closedBall 0 r)).preimage
      ((hp.comp (continuous_apply m)).sub (hp.comp (continuous_apply n)))
  choose x hx using fun u : C ↦ exists_limit (fun n ↦ p (u.val n)) u.property
  refine ⟨C, hc, fun u ↦ toWeakSpace ℝ E (x u), ?_, ?_⟩
  · refine WeakSpace.continuous_of_continuous_eval fun φ ↦
      continuous_of_uniform_approx_of_continuous fun W hW ↦ ?_
    obtain ⟨ε, hε, hδ⟩ := Metric.mem_uniformity_dist.mp hW
    have ht : Tendsto (fun n ↦ ‖φ‖ * errorBound n) atTop (𝓝 0) := by
      simpa only [mul_zero] using errorBound_tendsto.const_mul ‖φ‖
    obtain ⟨n, hn⟩ := (ht.eventually (gt_mem_nhds hε)).exists
    refine ⟨fun u ↦ φ (p (u.val n)), ?_, fun u ↦ hδ ?_⟩
    · have he : Continuous fun y : WeakSpace ℝ E ↦ WeakSpace.pairing ℝ E y φ := by fun_prop
      exact he.comp (hp.comp ((continuous_apply n).comp continuous_subtypeVal))
    · change dist (φ (x u)) (φ (p (u.val n))) < ε
      rw [dist_eq_norm, ← map_sub]
      exact (φ.le_opNorm_of_le (by rw [← dist_eq_norm]; exact hx u n)).trans_lt hn
  · intro y
    obtain ⟨z, rfl⟩ := (toWeakSpace ℝ E).surjective y
    choose u hu using fun n ↦ Metric.denseRange_iff.mp hd z (errorBound n)
      (by unfold errorBound; positivity)
    have hm : u ∈ C := fun m n ↦ (dist_triangle_left _ _ z).trans
      (add_le_add (hu m).le (hu n).le)
    refine ⟨⟨u, hm⟩, congrArg (toWeakSpace ℝ E) (dist_le_zero.mp ?_)⟩
    apply ge_of_tendsto' (show Tendsto (fun n ↦ errorBound n + errorBound n) atTop (𝓝 0) by
      simpa only [zero_add] using errorBound_tendsto.add errorBound_tendsto)
    exact fun n ↦ (dist_triangle_right _ _ (p (u n))).trans (add_le_add (hx _ n) (hu n).le)

/-- In a Banach space with a norm-dense weakly σ-compact subset, all countable
powers of the weak space are Lindelöf. -/
theorem lindelofSpace_pi_weak_of_dense_sigmaCompact {s : Set E}
    (hd : Dense s) (hs : IsSigmaCompact (toWeakSpace ℝ E '' s)) (ι : Type*) [Countable ι] :
    LindelofSpace (ι → WeakSpace ℝ E) := by
  let Y := toWeakSpace ℝ E '' s
  let p (y : Y) := (toWeakSpace ℝ E).symm y.val
  have hc : Continuous fun y ↦ toWeakSpace ℝ E (p y) := by
    simpa only [p, LinearEquiv.apply_symm_apply] using (continuous_subtypeVal (p := (· ∈ Y)))
  have hr : DenseRange p := by
    apply hd.mono
    exact fun x hx ↦ ⟨⟨_, mem_image_of_mem _ hx⟩, (toWeakSpace ℝ E).symm_apply_apply x⟩
  have : SigmaCompactSpace Y := isSigmaCompact_iff_sigmaCompactSpace.mp hs
  obtain ⟨_, hc', _, hf, hf'⟩ := exists_closed_sequence_weak_surjection p hc hr
  exact lindelofSpace_powers_of_closed_sequence_image hc' hf hf' ι

end TopologyByExample.Banach
