/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0328.Construction

/-!
# The topology of the field `K`

`K` carries the topology induced by the ring embedding `e : K → ℝ × ℂ` of
`TopologyByExample.OpenProblems.Solutions.TbeOp0328.Construction`. This file proves that `K` is
a Hausdorff field with continuous addition, negation and multiplication and with inversion
continuous away from `0`; that it is totally disconnected (the real coordinate is injective and
its image misses the dense set `c₀ + ℚ`); and that it is not zero-dimensional (no clopen
neighbourhood of `0` lies inside the preimage of the unit ball, because `e (K)` meets the boundary
of every open `V ∋ 0` inside the unit ball and `ℝ × ℂ` is completely normal).

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean; the separation step via complete normality of
`ℝ × ℂ` (instead of explicit distance functions) is the agents' simplification. Not claimed as new;
not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0328

/-- The topology on `K` induced by `e`. -/
noncomputable instance : TopologicalSpace K := TopologicalSpace.induced e inferInstance

/-- The topology of `K` is induced by `e`. -/
theorem isInducing_e : IsInducing e := ⟨rfl⟩

/-- The embedding `e` is continuous. -/
theorem continuous_e : Continuous e := isInducing_e.continuous

/-- The real embedding `σ` is continuous. -/
theorem continuous_σ : Continuous σ := continuous_fst.comp continuous_e

/-- The complex embedding `τ` is continuous. -/
theorem continuous_τ : Continuous τ := continuous_snd.comp continuous_e

/-- The embedding `e` is injective. -/
theorem e_injective : Function.Injective e := fun _ _ h => σ.injective (congrArg Prod.fst h)

instance : T2Space K := (IsEmbedding.mk isInducing_e e_injective).t2Space

/-- Addition on `K` is continuous. -/
theorem continuous_add_K : Continuous (fun p : K × K => p.1 + p.2) := by
  rw [isInducing_e.continuous_iff]
  have : (e ∘ fun p : K × K => p.1 + p.2) = fun p => e p.1 + e p.2 := by
    funext p; simp
  rw [this]
  exact (continuous_e.comp continuous_fst).add (continuous_e.comp continuous_snd)

/-- Negation on `K` is continuous. -/
theorem continuous_neg_K : Continuous (fun x : K => -x) := by
  rw [isInducing_e.continuous_iff]
  have : (e ∘ fun x : K => -x) = fun x => -e x := by
    funext x; simp
  rw [this]
  exact continuous_e.neg

/-- Multiplication on `K` is continuous. -/
theorem continuous_mul_K : Continuous (fun p : K × K => p.1 * p.2) := by
  rw [isInducing_e.continuous_iff]
  have : (e ∘ fun p : K × K => p.1 * p.2) = fun p => e p.1 * e p.2 := by
    funext p; simp
  rw [this]
  exact (continuous_e.comp continuous_fst).mul (continuous_e.comp continuous_snd)

/-- Inversion on `K` is continuous on the nonzero elements. -/
theorem continuousOn_inv_K : ContinuousOn (fun x : K => x⁻¹) {x : K | x ≠ 0} := by
  rw [isInducing_e.continuousOn_iff]
  have : (e ∘ fun x : K => x⁻¹) = fun x => ((σ x)⁻¹, (τ x)⁻¹) := by
    funext x; simp [e]
  rw [this]
  refine ContinuousOn.prodMk ?_ ?_
  · exact continuous_σ.continuousOn.inv₀ fun x hx => (map_ne_zero σ).mpr hx
  · exact continuous_τ.continuousOn.inv₀ fun x hx => (map_ne_zero τ).mpr hx

/-- No value of `σ` lies in `c₀ + ℚ`. -/
theorem σ_ne_c_add (k : K) (r : ℚ) : σ k ≠ c₀ + r := by
  intro h
  apply σ_ne_c (k - r)
  rw [map_sub, h, map_ratCast]
  ring

/-- `K` is totally disconnected. -/
theorem totallyDisconnected_K : TotallyDisconnectedSpace K := by
  refine ⟨fun t _ ht x hx y hy => ?_⟩
  by_contra hxy
  have hpre := ht.image σ continuous_σ.continuousOn
  have key : ∀ u ∈ t, ∀ v ∈ t, σ u < σ v → False := by
    intro u hu v hv huv
    obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (sub_lt_sub_right huv c₀)
    have hmem : c₀ + r ∈ σ '' t :=
      hpre.Icc_subset (mem_image_of_mem σ hu) (mem_image_of_mem σ hv)
        ⟨by linarith, by linarith⟩
    obtain ⟨k, -, hk⟩ := hmem
    exact σ_ne_c_add k r hk
  rcases lt_or_gt_of_ne (fun h => hxy (σ.injective h)) with h | h
  · exact key x hx y hy h
  · exact key y hy x hx h

/-- The image under `e` of a closed set of `K` has closure disjoint from the image of its
complement. -/
theorem disjoint_closure_image {B : Set K} (hB : IsClosed B) :
    Disjoint (closure (e '' B)) (e '' Bᶜ) := by
  obtain ⟨F, hF, rfl⟩ := isInducing_e.isClosed_iff.mp hB
  have hsub : closure (e '' (e ⁻¹' F)) ⊆ F :=
    closure_minimal (image_preimage_subset e F) hF
  refine Set.disjoint_left.mpr fun p hp hq => ?_
  obtain ⟨y, hy, rfl⟩ := hq
  exact hy (hsub hp)

/-- `K` is not zero-dimensional: no clopen neighbourhood of `0` lies inside the preimage
of the unit ball of `ℝ × ℂ`. -/
theorem not_zeroDimensional_K : ¬ ZeroDimensionalSpace K := by
  intro hZ
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen] at hZ
  have hN : e ⁻¹' Metric.ball 0 1 ∈ 𝓝 (0 : K) :=
    continuous_e.continuousAt.preimage_mem_nhds (by
      rw [map_zero]; exact Metric.ball_mem_nhds 0 one_pos)
  obtain ⟨A, hA, h0A, hAN⟩ := hZ.mem_nhds_iff.mp hN
  have h1 : Disjoint (closure (e '' A)) (e '' Aᶜ) := disjoint_closure_image hA.isClosed
  have h2 : Disjoint (e '' A) (closure (e '' Aᶜ)) := by
    have := disjoint_closure_image hA.isOpen.isClosed_compl
    rw [compl_compl] at this
    exact this.symm
  obtain ⟨O, W, hO, hW, hAO, hAW, hOW⟩ :=
    separatedNhds_iff_disjoint.mpr (CompletelyNormalSpace.completely_normal h1 h2)
  have hV : IsOpen (O ∩ Metric.ball 0 1) := hO.inter Metric.isOpen_ball
  have h0 : (0 : ℝ × ℂ) ∈ O ∩ Metric.ball 0 1 :=
    ⟨hAO ⟨0, h0A, map_zero e⟩, Metric.mem_ball_self one_pos⟩
  obtain ⟨α, hα⟩ := U_surjective ⟨O ∩ Metric.ball 0 1, hV, h0, inter_subset_right⟩
  have hfr := (pt_spec α).1
  rw [hα] at hfr
  set k := algebraMap (MvPolynomial Idx ℚ) K (MvPolynomial.X α)
  rw [← e_X α] at hfr
  change e k ∈ frontier (O ∩ Metric.ball 0 1) at hfr
  rw [hV.frontier_eq] at hfr
  by_cases hk : k ∈ A
  · exact hfr.2 ⟨hAO ⟨k, hk, rfl⟩, hAN hk⟩
  · have hd : Disjoint (closure (O ∩ Metric.ball 0 1)) W :=
      (hOW.mono_left inter_subset_left).closure_left hW
    exact Set.disjoint_left.mp hd hfr.1 (hAW ⟨k, hk, rfl⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0328
