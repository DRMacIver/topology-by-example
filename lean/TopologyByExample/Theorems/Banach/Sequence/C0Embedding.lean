/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.C0Map
public import TopologyByExample.Theorems.Banach.Sequence.Comparison
public import TopologyByExample.Theorems.Banach.Sequence.Convergence

/-!
# The mass map is a closed embedding

If a sequence of images converges, the inverse estimates give coordinatewise
convergence of the source even without completeness of the fibres. Control of
the entire ℓ¹ tail by the largest transformed tail coordinate then gives
convergence of the norms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Topology NormedSpace
open scoped lp ZeroAtInfty

namespace TopologyByExample.Banach

open BanachCK

variable {ι V : Type*} [TopologicalSpace ι] [DiscreteTopology ι]
  [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- The total mass is the supremum of the transformed coordinate norms. -/
@[simp]
theorem norm_massMap (x : ℓ¹(ι, V)) : ‖massMap x‖ = ‖x‖ := by
  refine le_antisymm ((C0.norm_le (norm_nonneg _)).mpr fun i ↦ ?_) ?_
  · rw [norm_massMap_apply]
    exact truncatedMass_le_norm _ _
  simpa only [Finset.sum_empty, zero_add] using
    norm_one_le_sum_add x ∅ (norm_nonneg (massMap x)) (fun i _ ↦ by
      rw [← norm_massMap_apply]
      exact C0.norm_apply_le _ _)

/-- Each coordinate norm of the preimage is 2-Lipschitz. -/
theorem dist_norm_apply_le (x y : ℓ¹(ι, V)) (i : ι) :
    dist ‖x i‖ ‖y i‖ ≤ 2 * dist (massMap x) (massMap y) := by
  rw [Real.dist_eq]
  refine abs_norm_apply_sub_le _ _ dist_nonneg (fun j ↦ ?_) i
  rw [← norm_massMap_apply, ← norm_massMap_apply]
  exact (abs_norm_sub_norm_le _ _).trans (by
    rw [← dist_eq_norm]
    exact dist_c0_apply_le _ _ _)

/-- The image determines both the radius and direction of every coordinate. -/
theorem injective_massMap : Function.Injective (massMap (ι := ι) (V := V)) := by
  intro x y h
  refine lp.ext (funext fun i ↦ ?_)
  have hnorm : ‖x i‖ = ‖y i‖ := by
    have hi := dist_norm_apply_le x y i
    rw [h, dist_self, mul_zero] at hi
    exact dist_le_zero.mp hi
  calc
    x i = ‖x i‖ • normalize (massMap x i) := by simp only [normalize_massMap_apply,
      norm_smul_normalize]
    _ = y i := by rw [hnorm, h, normalize_massMap_apply, norm_smul_normalize]

private theorem exists_tendsto_coord {f : ℕ → ℓ¹(ι, V)} {y : C₀(ι, V)}
    (h : Tendsto (massMap ∘ f) atTop (𝓝 y)) (i : ι) :
    ∃ v, Tendsto (fun n ↦ f n i) atTop (𝓝 v) := by
  have hc : CauchySeq (fun n ↦ ‖f n i‖) := by
    refine Metric.cauchySeq_iff.mpr fun ε hε ↦ ?_
    obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.mp h.cauchySeq _ (half_pos hε)
    refine ⟨N, fun m hm n hn ↦ (dist_norm_apply_le (f m) (f n) i).trans_lt ?_⟩
    exact (mul_lt_mul_of_pos_left (hN m hm n hn) (by norm_num : (0 : ℝ) < 2)).trans_eq
      (mul_div_cancel₀ _ two_ne_zero)
  obtain ⟨a, ha⟩ := cauchySeq_tendsto_of_complete hc
  have hi := (tendsto_c0_iff.mp h).1 i
  have hz : y i = 0 → a = 0 := by
    intro hy
    have hu : a ≤ ‖y i‖ := le_of_tendsto_of_tendsto' ha hi.norm fun n ↦ by
      rw [Function.comp_apply, norm_massMap_apply]
      exact norm_apply_le_levelMass _ _
    rw [hy, norm_zero] at hu
    exact hu.antisymm (ge_of_tendsto' ha fun n ↦ norm_nonneg _)
  refine ⟨a • normalize (y i), ?_⟩
  simpa only [Function.comp_apply, normalize_massMap_apply, norm_smul_normalize] using
    tendsto_smul_normalize ha hi hz

private theorem norm_limit_le_norm {f : ℕ → ℓ¹(ι, V)} {x : ℓ¹(ι, V)} {y : C₀(ι, V)}
    (h : Tendsto (massMap ∘ f) atTop (𝓝 y))
    (hc : ∀ i, Tendsto (fun n ↦ f n i) atTop (𝓝 (x i))) : ‖y‖ ≤ ‖x‖ := by
  classical
  refine le_of_forall_pos_le_add fun ε hε ↦ ?_
  let s := (C0.finite_norm_ge y (half_pos hε)).toFinset
  have hs : (∑ i ∈ s, ‖x i‖) ≤ ‖x‖ :=
    sum_le_hasSum _ (fun _ _ ↦ norm_nonneg _) (hasSum_norm_one x)
  refine le_trans ?_ (add_le_add_left hs ε)
  apply le_of_tendsto_of_tendsto h.norm
    ((tendsto_finsetSum s fun i _ ↦ (hc i).norm).add_const ε)
  filter_upwards [Metric.tendsto_nhds.mp h _ (half_pos hε)] with n hn
  rw [Function.comp_apply, norm_massMap]
  refine norm_one_le_sum_add (f n) s hε.le fun i hi ↦ ?_
  have hu : ‖y i‖ < ε / 2 :=
    lt_of_not_ge fun hge ↦ hi (Set.Finite.mem_toFinset _ |>.mpr hge)
  rw [← norm_massMap_apply]
  have hv := (dist_c0_apply_le (massMap (f n)) y i).trans_lt hn
  rw [dist_eq_norm] at hv
  linarith only [hu, hv, norm_sub_norm_le (massMap (f n) i) (y i)]

/-- The mass map is a closed embedding, even for incomplete fibres. -/
theorem isClosedEmbedding_massMap : IsClosedEmbedding (massMap (ι := ι) (V := V)) := by
  refine .of_continuous_injective_isClosedMap continuous_massMap injective_massMap fun s hs ↦
    IsSeqClosed.isClosed fun u y hu hy ↦ ?_
  choose f hf hfu using hu
  have h : Tendsto (massMap ∘ f) atTop (𝓝 y) := (funext hfu : massMap ∘ f = u).symm ▸ hy
  choose x hx using exists_tendsto_coord h
  have hpi : Tendsto (fun n ↦ (f n : ι → V)) atTop (𝓝 x) := tendsto_pi_nhds.mpr hx
  have hb : Bornology.IsBounded (Set.range f) := by
    obtain ⟨C, hC⟩ := h.cauchySeq.isBounded_range.exists_norm_le
    refine isBounded_iff_forall_norm_le.mpr ⟨C, ?_⟩
    rintro _ ⟨n, rfl⟩
    rw [← norm_massMap]
    exact hC _ ⟨n, rfl⟩
  let z : ℓ¹(ι, V) := ⟨x, lp.memℓp_of_tendsto hb hpi⟩
  have hn : Tendsto (fun n ↦ ‖f n‖) atTop (𝓝 ‖y‖) := by
    simpa only [Function.comp_apply, norm_massMap] using h.norm
  have hz : ‖z‖ = ‖y‖ := by
    refine le_antisymm ?_ (norm_limit_le_norm h hx)
    refine le_of_forall_gt_imp_ge_of_dense fun C hC ↦ ?_
    exact lp.norm_le_of_tendsto ((hn.eventually_lt_const hC).mono fun _ h' ↦ h'.le) hpi
  have ht : Tendsto f atTop (𝓝 z) :=
    (tendsto_lp_iff ENNReal.one_ne_top).mpr ⟨hx, hz.symm ▸ hn⟩
  exact ⟨z, hs.mem_of_tendsto ht (Eventually.of_forall hf),
    tendsto_nhds_unique (continuous_massMap.continuousAt.tendsto.comp ht) h⟩

end TopologyByExample.Banach
