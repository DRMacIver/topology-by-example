/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.Instances.NNReal.Lemmas
import Mathlib.Tactic

/-!
# Compactifications of a ray

A path `γ : [0, ∞) → E` in a metric space whose distance to a compact set `P` tends to zero, and
which comes back near every point of `P` again and again, gives a compactification of the ray
with remainder `P`: the graph of `γ` over the numbers `-1 / (1 + t)`, together with `P` at
height zero. A homeomorphism between two spaces of this kind maps the ray onto the ray if `P`
has two points, since the points of the ray are those with small connected neighbourhoods.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

open scoped NNReal

namespace TopologyByExample.OpenProblems.Resolved.RaySpaces

/-! ### Paths through sequences -/

/-- A path which runs along segments through the points of a sequence. -/
public theorem exists_path {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (v : ℕ → E) :
    ∃ γ : ℝ≥0 → E, Continuous γ ∧ (∀ k : ℕ, γ k = v k) ∧
      ∀ t, dist (γ t) (v ⌊t⌋₊) ≤ dist (v ⌊t⌋₊) (v (⌊t⌋₊ + 1)) := by
  let g (k : ℕ) (t : ℝ≥0) : E := v k + ((t : ℝ) - k) • (v (k + 1) - v k)
  have hg (k : ℕ) : Continuous (g k) := by fun_prop
  let γ (t : ℝ≥0) : E := g ⌊t⌋₊ t
  have h0 (k : ℕ) : γ k = v k := by simp [γ, g]
  have hγ (k : ℕ) {t : ℝ≥0} (ht : t ∈ Icc (k : ℝ≥0) (k + 1)) : γ t = g k t := by
    rcases ht.2.lt_or_eq with h | rfl
    · have : ⌊t⌋₊ = k := (Nat.floor_eq_iff zero_le).2 ⟨ht.1, h⟩
      simp only [γ, this]
    · have := h0 (k + 1)
      push_cast at this
      rw [this]; simp [g]
  refine ⟨γ, ?_, h0, fun t ↦ ?_⟩
  · refine LocallyFinite.continuous (f := fun k : ℕ ↦ Icc (k : ℝ≥0) (k + 1)) (fun t ↦ ?_) ?_
      (fun k ↦ isClosed_Icc) fun k ↦ (hg k).continuousOn.congr fun t ht ↦ hγ k ht
    · obtain ⟨N, hN⟩ := exists_nat_gt t
      refine ⟨Iio (N : ℝ≥0), Iio_mem_nhds hN, (finite_Iio N).subset ?_⟩
      rintro k ⟨s, hs, hs'⟩
      exact_mod_cast hs.1.trans_lt hs'
    · refine eq_univ_of_forall fun t ↦ mem_iUnion.2 ⟨⌊t⌋₊, Nat.floor_le zero_le, ?_⟩
      exact (Nat.lt_floor_add_one t).le
  · have h1 : (⌊t⌋₊ : ℝ) ≤ t := by exact_mod_cast Nat.floor_le (zero_le : 0 ≤ t)
    have h2 : (t : ℝ) < ⌊t⌋₊ + 1 := by exact_mod_cast Nat.lt_floor_add_one t
    rw [dist_eq_norm, dist_comm, dist_eq_norm]
    change ‖v _ + _ - v _‖ ≤ _
    rw [add_sub_cancel_left, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by linarith)]
    exact mul_le_of_le_one_left (norm_nonneg _) (by linarith)

/-! ### The compactification -/

variable {E : Type*} [MetricSpace E]

/-- The embedded ray: the path with an additional coordinate which increases to zero. -/
@[expose] public noncomputable def ray (γ : ℝ≥0 → E) (t : ℝ≥0) : E × ℝ :=
  (γ t, -(1 / (1 + (t : ℝ))))

/-- The ray together with its remainder `P`. -/
@[expose] public noncomputable def space (P : Set E) (γ : ℝ≥0 → E) : Set (E × ℝ) :=
  P ×ˢ {0} ∪ range (ray γ)

/-- The ray as a map to the compactification. -/
@[expose] public noncomputable def toSpace (P : Set E) (γ : ℝ≥0 → E) (t : ℝ≥0) : space P γ :=
  ⟨ray γ t, Or.inr ⟨t, rfl⟩⟩

/-- The path `γ` approaches `P` and comes back near every point of `P`. -/
public structure Winds (P : Set E) (γ : ℝ≥0 → E) : Prop where
  /-- The path is continuous. -/
  continuous : Continuous γ
  /-- The remainder is compact. -/
  isCompact : IsCompact P
  /-- The remainder is not empty. -/
  nonempty : P.Nonempty
  /-- The path approaches the remainder. -/
  tendsto : Tendsto (fun t ↦ Metric.infDist (γ t) P) atTop (𝓝 0)
  /-- The path comes back near every point of the remainder. -/
  frequently : ∀ q ∈ P, ∀ δ > 0, ∃ᶠ t in atTop, dist (γ t) q < δ

private theorem height_neg (t : ℝ≥0) : -(1 / (1 + (t : ℝ))) < 0 := by
  have := t.coe_nonneg
  exact neg_neg_of_pos (by positivity)

private theorem isEmbedding_height : IsEmbedding fun t : ℝ≥0 ↦ -(1 / (1 + (t : ℝ))) := by
  refine StrictMono.isEmbedding_of_ordConnected (fun s t h ↦ ?_) (hc := ⟨?_⟩)
  · have h' : (s : ℝ) < t := h
    have := s.coe_nonneg
    exact neg_lt_neg (one_div_lt_one_div_of_lt (by positivity) (by linarith))
  · rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ u hu
    have hs := s.coe_nonneg
    have hu0 : 0 < -u := by linarith [hu.2, height_neg t]
    have h1 : -u ≤ 1 := by
      have : 1 / (1 + (s : ℝ)) ≤ 1 := (div_le_one (by positivity)).2 (by linarith)
      linarith [hu.1]
    refine ⟨⟨1 / -u - 1, by rw [sub_nonneg, le_div_iff₀ hu0]; linarith⟩, ?_⟩
    change -(1 / (1 + (1 / -u - 1))) = u
    rw [add_sub_cancel, one_div_one_div, neg_neg]

private theorem tendsto_height :
    Tendsto (fun t : ℝ≥0 ↦ -(1 / (1 + (t : ℝ)))) atTop (𝓝 0) := by
  have h : Tendsto (fun t : ℝ≥0 ↦ 1 + (t : ℝ)) atTop atTop :=
    tendsto_atTop_add_const_left _ _ (NNReal.tendsto_coe_atTop.2 tendsto_id)
  have := (h.inv_tendsto_atTop).neg
  rw [neg_zero] at this
  exact this.congr fun t ↦ by simp

namespace Winds

variable {P : Set E} {γ : ℝ≥0 → E} (W : Winds P γ)

include W

private theorem continuous_ray : Continuous (ray γ) :=
  W.continuous.prodMk isEmbedding_height.continuous

/-- The space is compact. -/
public theorem isCompact_space : IsCompact (space P γ) := by
  refine isCompact_iff_ultrafilter_le_nhds.2 fun U hU ↦ ?_
  rcases Ultrafilter.union_mem_iff.1 (le_principal_iff.1 hU) with h | h
  · obtain ⟨z, hz, hUz⟩ := isCompact_iff_ultrafilter_le_nhds.1
      (W.isCompact.prod isCompact_singleton) U (le_principal_iff.2 h)
    exact ⟨z, Or.inl hz, hUz⟩
  -- an ultrafilter on the ray
  obtain ⟨V, rfl⟩ : ∃ V : Ultrafilter ℝ≥0, V.map (ray γ) = U := by
    have : NeBot (comap (ray γ) U) := comap_neBot_iff.2 fun t ht ↦ by
      obtain ⟨_, h1, ⟨s, rfl⟩⟩ := U.nonempty_of_mem (inter_mem ht h)
      exact ⟨s, h1⟩
    refine ⟨Ultrafilter.of (comap (ray γ) U), Ultrafilter.coe_le_coe.1 ?_⟩
    exact (Filter.map_mono (Ultrafilter.of_le _)).trans map_comap_le
  by_cases hN : ∃ N : ℝ≥0, Iic N ∈ V
  · obtain ⟨N, hN⟩ := hN
    have h0 : IsCompact (Iic N) := by rw [← Icc_bot]; exact isCompact_Icc
    obtain ⟨t, -, ht⟩ := isCompact_iff_ultrafilter_le_nhds.1 h0 V (le_principal_iff.2 hN)
    exact ⟨_, Or.inr ⟨t, rfl⟩, (W.continuous_ray.tendsto t).mono_left ht⟩
  · push Not at hN
    have hV : (V : Filter ℝ≥0) ≤ atTop := by
      refine le_iInf fun N ↦ le_principal_iff.2 ?_
      filter_upwards [Ultrafilter.compl_mem_iff_notMem.2 (hN N)] with t ht
      exact (not_le.1 ht).le
    choose π hπ hπ' using fun t ↦ W.isCompact.exists_infDist_eq_dist W.nonempty (γ t)
    obtain ⟨q, hq, hVq⟩ := isCompact_iff_ultrafilter_le_nhds.1 W.isCompact (V.map π)
      (le_principal_iff.2 (Filter.mem_map.2 (univ_mem' hπ)))
    have h1 : Tendsto γ V (𝓝 q) := by
      have h2 : Tendsto (fun t ↦ dist (π t) (γ t)) V (𝓝 0) :=
        (W.tendsto.mono_left hV).congr fun t ↦ by rw [hπ', dist_comm]
      exact (tendsto_iff_of_dist h2).1 hVq
    exact ⟨(q, 0), Or.inl ⟨hq, rfl⟩, h1.prodMk_nhds (tendsto_height.mono_left hV)⟩

/-- The ray is embedded. -/
public theorem isEmbedding_toSpace : IsEmbedding (toSpace P γ) := by
  refine IsEmbedding.of_comp (W.continuous_ray.subtype_mk _)
    (continuous_snd.comp continuous_subtypeVal) (g := fun z : space P γ ↦ z.val.2) ?_
  exact isEmbedding_height

omit [MetricSpace E] W in
/-- The points of the ray are those of negative height. -/
private theorem mem_range_iff {z : space P γ} : z ∈ range (toSpace P γ) ↔ z.val.2 < 0 := by
  constructor
  · rintro ⟨t, rfl⟩; exact height_neg t
  · obtain ⟨z, hz | ⟨t, rfl⟩⟩ := z
    · intro h
      exact absurd (show z.2 = 0 from hz.2) (ne_of_lt h)
    · exact fun _ ↦ ⟨t, rfl⟩

omit W in
/-- The ray is open. -/
public theorem isOpen_range : IsOpen (range (toSpace P γ)) := by
  have : range (toSpace P γ) = (fun z : space P γ ↦ z.val.2) ⁻¹' Iio 0 := by
    ext z; exact mem_range_iff
  rw [this]
  exact isOpen_Iio.preimage (continuous_snd.comp continuous_subtypeVal)

omit [MetricSpace E] W in
/-- The points off the ray are the points of the remainder. -/
public theorem notMem_range_iff {z : space P γ} :
    z ∉ range (toSpace P γ) ↔ z.val.1 ∈ P ∧ z.val.2 = 0 := by
  constructor
  · obtain ⟨z, hz | hz⟩ := z
    · exact fun _ ↦ hz
    · exact fun h ↦ absurd (by obtain ⟨t, rfl⟩ := hz; exact ⟨t, rfl⟩) h
  · intro h h'
    exact absurd h.2 (mem_range_iff.1 h').ne

/-- The ray is dense. -/
public theorem dense_range : Dense (range (toSpace P γ)) := by
  intro z
  by_cases hz : z ∈ range (toSpace P γ)
  · exact subset_closure hz
  obtain ⟨h1, h2⟩ := notMem_range_iff.1 hz
  refine Metric.mem_closure_iff.2 fun δ hδ ↦ ?_
  obtain ⟨t, ht, ht'⟩ := ((W.frequently _ h1 δ hδ).and_eventually
    (tendsto_height.eventually (Metric.ball_mem_nhds 0 hδ))).exists
  refine ⟨_, ⟨t, rfl⟩, ?_⟩
  rw [dist_comm]
  change max (dist (γ t) z.val.1) (dist _ z.val.2) < δ
  rw [h2]; exact max_lt ht ht'

/-- The space is connected. -/
public theorem connectedSpace : ConnectedSpace (space P γ) := by
  have : ConnectedSpace ℝ≥0 := { toNonempty := ⟨0⟩ }
  refine connectedSpace_iff_univ.2 ?_
  rw [← W.dense_range.closure_eq]
  exact (isConnected_range W.isEmbedding_toSpace.continuous).closure

omit W in
/-- The remainder is a copy of `P`. -/
public theorem nonempty_homeomorph : Nonempty (((range (toSpace P γ))ᶜ : Set (space P γ)) ≃ₜ P) :=
  ⟨{ toFun := fun z ↦ ⟨z.val.val.1, (notMem_range_iff.1 z.property).1⟩
     invFun := fun q ↦ ⟨⟨(q.val, 0), Or.inl ⟨q.property, rfl⟩⟩,
       notMem_range_iff.2 ⟨q.property, rfl⟩⟩
     left_inv := fun z ↦ Subtype.ext (Subtype.ext
       (Prod.ext rfl (notMem_range_iff.1 z.property).2.symm))
     right_inv := fun q ↦ rfl
     continuous_toFun := by fun_prop
     continuous_invFun := by fun_prop }⟩

end Winds

/-! ### Homeomorphisms -/

/-- Points with small connected neighbourhoods. -/
private def Good {Y : Type*} [TopologicalSpace Y] (y : Y) : Prop :=
  ∀ U ∈ 𝓝 y, ∃ C ∈ 𝓝 y, C ⊆ U ∧ IsPreconnected C

private theorem Good.map {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z] (h : Y ≃ₜ Z)
    {y : Y} (hy : Good y) : Good (h y) := fun U hU ↦ by
  obtain ⟨C, hC, hCU, hc⟩ := hy (h ⁻¹' U) (h.continuous.continuousAt hU)
  exact ⟨h '' C, h.isOpenMap.image_mem_nhds hC, image_subset_iff.2 hCU,
    hc.image _ h.continuous.continuousOn⟩

private theorem Winds.good_iff {P : Set E} {γ : ℝ≥0 → E} (W : Winds P γ) (hP : P.Nontrivial)
    {z : space P γ} : Good z ↔ z ∈ range (toSpace P γ) := by
  have hemb : IsOpenEmbedding (toSpace P γ) := ⟨W.isEmbedding_toSpace, Winds.isOpen_range⟩
  constructor
  · intro hz
    by_contra hzr
    obtain ⟨hq, -⟩ := Winds.notMem_range_iff.1 hzr
    obtain ⟨r, hr, hrq⟩ := hP.exists_ne z.val.1
    have hd : 0 < dist r z.val.1 / 2 := half_pos (dist_pos.2 hrq)
    obtain ⟨C, hC, hCU, hc⟩ := hz {w | dist w.val.1 z.val.1 < dist r z.val.1 / 2}
      ((isOpen_lt (by fun_prop) continuous_const).mem_nhds
        (show dist z.val.1 z.val.1 < _ by rwa [dist_self]))
    obtain ⟨_, ⟨s, rfl⟩, hsC⟩ := W.dense_range.inter_nhds_nonempty hC
    obtain ⟨t, ht, hst⟩ := ((W.frequently r hr _ hd).and_eventually (eventually_gt_atTop s)).exists
    have htC : toSpace P γ t ∉ C := fun h ↦ by
      have h1 : dist (γ t) z.val.1 < _ := hCU h
      have := dist_triangle_left r z.val.1 (γ t)
      linarith
    have hcl : IsClosed (toSpace P γ '' Iic t) := by
      rw [← Icc_bot]; exact (isCompact_Icc.image hemb.continuous).isClosed
    have hsub := hc.subset_left_of_subset_union (hemb.isOpenMap _ isOpen_Iio) hcl.isOpen_compl
      (disjoint_compl_right.mono_left (image_mono Iio_subset_Iic_self)) (fun w hw ↦ by
        by_cases h : w ∈ toSpace P γ '' Iic t
        · obtain ⟨u, hu, rfl⟩ := h
          have hut : u ≠ t := by rintro rfl; exact htC hw
          have hlt : u < t := (mem_Iic.1 hu).lt_of_ne hut
          exact Or.inl ⟨u, hlt, rfl⟩
        · exact Or.inr h) ⟨_, hsC, s, hst, rfl⟩
    obtain ⟨u, -, hu⟩ := hsub (mem_of_mem_nhds hC)
    exact hzr ⟨u, hu⟩
  · rintro ⟨t, rfl⟩ U hU
    obtain ⟨b, c, -, h1, h2⟩ := exists_Icc_mem_subset_of_mem_nhds (hemb.continuous.continuousAt hU)
    exact ⟨_, hemb.isOpenMap.image_mem_nhds h1, image_subset_iff.2 h2,
      isPreconnected_Icc.image _ hemb.continuous.continuousOn⟩

/-- A homeomorphism between two compactifications of the ray with nondegenerate remainders is an
increasing change of time on the rays. -/
public theorem exists_orderIso {P Q : Set E} {γ δ : ℝ≥0 → E} (W : Winds P γ) (V : Winds Q δ)
    (hP : P.Nontrivial) (hQ : Q.Nontrivial) (h : space P γ ≃ₜ space Q δ) :
    ∃ θ : ℝ≥0 ≃o ℝ≥0, ∀ t, h (toSpace P γ t) = toSpace Q δ (θ t) := by
  have h1 (t : ℝ≥0) : ∃ s, toSpace Q δ s = h (toSpace P γ t) :=
    (V.good_iff hQ).1 (((W.good_iff hP).2 ⟨t, rfl⟩).map h)
  choose θ hθ using h1
  have hc : Continuous θ := V.isEmbedding_toSpace.continuous_iff.2 <| by
    rw [show toSpace Q δ ∘ θ = h ∘ toSpace P γ from funext hθ]
    exact h.continuous.comp W.isEmbedding_toSpace.continuous
  have hi : Function.Injective θ := fun s t hst ↦
    W.isEmbedding_toSpace.injective (h.injective (by rw [← hθ, ← hθ, hst]))
  have hs : Function.Surjective θ := fun s ↦ by
    obtain ⟨t, ht⟩ := (W.good_iff hP).1 (((V.good_iff hQ).2 ⟨s, rfl⟩).map h.symm)
    exact ⟨t, V.isEmbedding_toSpace.injective (by rw [hθ, ht, h.apply_symm_apply])⟩
  rcases hc.strictMono_of_inj hi with hm | hm
  · exact ⟨hm.orderIsoOfSurjective θ hs, fun t ↦ (hθ t).symm⟩
  · obtain ⟨t, ht⟩ := hs (θ 0 + 1)
    have h2 := hm.antitone (zero_le : 0 ≤ t)
    rw [ht] at h2
    exact absurd h2 (not_le.2 (lt_add_one _))

end TopologyByExample.OpenProblems.Resolved.RaySpaces
