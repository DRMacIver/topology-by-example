/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RationalRows
public import TopologyByExample.Theorems.NetworkHemicompact
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.TinyBundle015

/-!
# A countable k-network for the rationals with an endpoint for rows

Near the irrational limit of a row a compact set contains no points outside the row. So a compact
set is covered by finitely many rational intervals, final segments of rows and singletons, all
inside a given open neighbourhood. If the space were k-Menger, it would therefore be hemicompact,
which the first countability of the rationals rules out.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.RationalRows

/-- The limits of the rows are distinct. -/
theorem limit_injective : Function.Injective limit := by
  refine StrictAnti.injective fun m n h ↦ ((limit_lt n).trans_le ?_).trans (lt_limit m)
  have : (m : ℝ) + 1 ≤ n := by exact_mod_cast h
  exact one_div_le_one_div_of_le (by positivity) (by linarith)

/-- Near the limit of a row, a compact set contains only points of the row. -/
theorem exists_near_limit {K : Set RationalRows} (hK : IsCompact K) (n : ℕ) :
    ∃ δ > 0, ∀ q : ℚ, rat q ∈ K → |(q : ℝ) - limit n| < δ → ∃ k, q = row n k := by
  by_contra! h
  choose q hqK hq hrow using fun j : ℕ ↦ h (1 / ((j : ℝ) + 1)) (by positivity)
  have ht : Tendsto (fun j ↦ (q j : ℝ)) atTop (𝓝 (limit n)) :=
    tendsto_iff_dist_tendsto_zero.mpr (squeeze_zero (fun _ ↦ dist_nonneg)
      (fun j ↦ (hq j).le) tendsto_one_div_add_atTop_nhds_zero_nat)
  let T (J : ℕ) : Set ℝ := insert (limit n) (range fun j ↦ (q (j + J) : ℝ))
  have hT (J : ℕ) : IsClosed (T J) :=
    (ht.comp (tendsto_add_atTop_nat J)).isCompact_insert_range.isClosed
  let C (J : ℕ) : Set ℚ := {x | ∃ j, x = q (j + J)}
  have hCT (J : ℕ) : C J = Rat.cast ⁻¹' T J := by
    ext x
    refine ⟨fun ⟨j, hj⟩ ↦ Or.inr ⟨j, congrArg Rat.cast hj.symm⟩, ?_⟩
    rintro (hx | ⟨j, hj⟩)
    · exact absurd ⟨x, hx⟩ (irrational_limit n)
    · exact ⟨j, Rat.cast_injective hj.symm⟩
  have hc (J : ℕ) : IsClosed (rat '' C J) := by
    refine isClosed_image_rat (hCT J ▸ (hT J).preimage Rat.continuous_coe_real) fun m ↦ ?_
    by_cases hm : m = n
    · subst hm
      exact Eventually.of_forall fun k ⟨j, hj⟩ ↦ hrow _ k hj.symm
    · refine eventually_row_notMem (hT J) (fun x hx ↦ (hCT J ▸ hx : x ∈ Rat.cast ⁻¹' T J)) ?_
      rintro (h | ⟨j, hj⟩)
      · exact hm (limit_injective h)
      · exact irrational_limit m ⟨_, hj⟩
  have hsub (J : ℕ) : rat '' C J ⊆ K := by
    rintro _ ⟨_, ⟨j, rfl⟩, rfl⟩
    exact hqK _
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun J ↦ rat '' C J) (fun J ↦ image_mono fun x ⟨j, hj⟩ ↦
      ⟨j + 1, hj.trans (congrArg q (by omega))⟩)
    (fun J ↦ ⟨_, _, ⟨0, rfl⟩, rfl⟩) (hK.of_isClosed_subset (hc 0) (hsub 0)) hc
  obtain ⟨x, -, rfl⟩ := mem_iInter.mp hp 0
  refine irrational_limit n ⟨x, ?_⟩
  refine tendsto_nhds_unique (tendsto_const_nhds.congr fun _ ↦ rfl) (l := atTop (α := ℕ))
    (tendsto_iff_dist_tendsto_zero.mpr (squeeze_zero (fun _ ↦ dist_nonneg)
      (fun J ↦ ?_) (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))))
  obtain ⟨_, ⟨j, rfl⟩, hj⟩ := mem_iInter.mp hp J
  rw [← rat_injective hj]
  exact (hq _).le.trans (one_div_le_one_div_of_le (by positivity) (by push_cast; linarith))

/-- Rational intervals, singletons and final segments of rows. -/
private noncomputable def network : Set (Set RationalRows) :=
  range (fun p : ℚ × ℚ ↦ rat '' Ioo p.1 p.2) ∪ range (fun x : RationalRows ↦ {x}) ∪
    range fun p : ℕ × ℕ ↦ (fun k ↦ rat (row p.1 k)) '' Ici p.2

/-- A set is good if it is covered inside `U` by finitely many members of the network. -/
private def Good (U A : Set RationalRows) : Prop :=
  ∃ F ⊆ network, F.Finite ∧ A ⊆ ⋃₀ F ∧ ⋃₀ F ⊆ U

private theorem Good.mono {U A B : Set RationalRows} (h : Good U B) (hs : A ⊆ B) : Good U A :=
  let ⟨F, hF, hf, hB, hU⟩ := h
  ⟨F, hF, hf, hs.trans hB, hU⟩

private theorem good_member {U A : Set RationalRows} (hA : A ∈ network) (hU : A ⊆ U) : Good U A :=
  ⟨{A}, singleton_subset_iff.mpr hA, finite_singleton A, (sUnion_singleton A).ge,
    (sUnion_singleton A).le.trans hU⟩

private theorem good_biUnion {ι : Type*} {U : Set RationalRows} {s : Set ι} (hs : s.Finite)
    {A : ι → Set RationalRows} (h : ∀ i ∈ s, Good U (A i)) : Good U (⋃ i ∈ s, A i) := by
  choose! F hF hf hA hU using h
  refine ⟨⋃ i ∈ s, F i, iUnion₂_subset hF, hs.biUnion hf, iUnion₂_subset fun i hi ↦
    (hA i hi).trans (sUnion_mono (subset_biUnion_of_mem hi)), ?_⟩
  refine sUnion_subset fun t ht ↦ ?_
  obtain ⟨i, hi, ht⟩ := mem_iUnion₂.mp ht
  exact (subset_sUnion_of_mem ht).trans (hU i hi)

private theorem Good.union {U A B : Set RationalRows} (hA : Good U A) (hB : Good U B) :
    Good U (A ∪ B) := by
  refine (good_biUnion (finite_univ (α := Bool)) (A := fun b ↦ cond b A B) ?_).mono ?_
  · rintro (_ | _) -
    exacts [hB, hA]
  · exact union_subset (subset_biUnion_of_mem (u := fun b ↦ cond b A B) (mem_univ true))
      (subset_biUnion_of_mem (u := fun b ↦ cond b A B) (mem_univ false))

private theorem good_finite {U A : Set RationalRows} (hA : A.Finite) (hU : A ⊆ U) : Good U A :=
  (good_biUnion hA fun x hx ↦ good_member (Or.inl (Or.inr ⟨x, rfl⟩))
    (singleton_subset_iff.mpr (hU hx))).mono (biUnion_of_singleton A).ge

private theorem good_of_endpoint_notMem {U K : Set RationalRows} (hU : IsOpen U)
    (hK : IsCompact K) (he : endpoint ∉ K) (hKU : K ⊆ U) : Good U K := by
  have hr : rat '' (rat ⁻¹' K) = K := image_preimage_eq_of_subset fun x hx ↦ by
    cases x with
    | rat q => exact mem_range_self q
    | endpoint => exact absurd hx he
  have hc : IsCompact (rat ⁻¹' K) := isOpenEmbedding_rat.isInducing.isCompact_iff.mpr (by rwa [hr])
  have h (x : ℚ) (hx : x ∈ rat ⁻¹' K) : ∃ a b, x ∈ Ioo a b ∧ Ioo a b ⊆ rat ⁻¹' U :=
    mem_nhds_iff_exists_Ioo_subset.mp (hU.1.mem_nhds (hKU hx))
  choose! a b hab hs using h
  obtain ⟨t, ht, hf, hcov⟩ := hc.elim_finite_subcover_image
    (c := fun x ↦ Ioo (a x) (b x)) (fun _ _ ↦ isOpen_Ioo)
    fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, hab x hx⟩
  refine (good_biUnion (A := fun x ↦ rat '' Ioo (a x) (b x)) hf fun x hx ↦
    good_member (Or.inl (Or.inl ⟨(a x, b x), rfl⟩)) (image_subset_iff.mpr (hs x (ht hx)))).mono ?_
  rw [← image_iUnion₂]
  exact hr.ge.trans (image_mono hcov)

private theorem good_near_zero {U K : Set RationalRows} (hU : IsOpen U) (hK : IsCompact K)
    (hKU : K ⊆ U) : ∃ ε > 0, Good U (K ∩ rat '' {q | |(q : ℝ)| < ε}) := by
  by_cases h0 : rat 0 ∈ U
  · obtain ⟨a, b, ⟨ha, hb⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hU.1.mem_nhds h0)
    refine ⟨min (-a) b, by simpa using ⟨ha, hb⟩,
      (good_member (Or.inl (Or.inl ⟨(a, b), rfl⟩)) (image_subset_iff.mpr hs)).mono ?_⟩
    refine inter_subset_right.trans (image_mono fun q hq ↦ ?_)
    obtain ⟨h1, h2⟩ := lt_min_iff.mp (show |(q : ℝ)| < min (-(a : ℝ)) b from hq)
    have h3 := (abs_lt.mp h1).1
    exact ⟨by exact_mod_cast (by linarith : (a : ℝ) < q),
      by exact_mod_cast (abs_lt.mp h2).2⟩
  · have := uniqueSequentialLimits
    have hkc := kcSpace_of_sequentialSpace_uniqueSequentialLimitsSpace (X := RationalRows)
    have hc : IsClosed K := hkc.isClosed_of_isCompact K hK
    obtain ⟨ε, hε, hs⟩ := Metric.isOpen_iff.mp hc.isOpen_compl.1 0 fun h ↦ h0 (hKU h)
    refine ⟨ε, hε, (good_finite finite_empty (empty_subset _)).mono ?_⟩
    rintro _ ⟨hx, q, hq, rfl⟩
    refine hs ?_ hx
    rw [Metric.mem_ball, Rat.dist_eq, Rat.cast_zero, sub_zero]
    exact hq

private theorem good_row {U K : Set RationalRows} (hU : IsOpen U) (he : endpoint ∈ U)
    (hKU : K ⊆ U) (n : ℕ) : Good U (K ∩ range fun k ↦ rat (row n k)) := by
  obtain ⟨m, hm⟩ := eventually_atTop.mp (hU.2 he n)
  refine ((good_member (Or.inr ⟨(n, m), rfl⟩) (image_subset_iff.mpr hm)).union
    (good_finite (((finite_Iio m).image fun k ↦ rat (row n k)).inter_of_right K)
      (inter_subset_left.trans hKU))).mono ?_
  rintro _ ⟨hx, k, rfl⟩
  rcases le_or_gt m k with h | h
  · exact Or.inl ⟨k, h, rfl⟩
  · exact Or.inr ⟨hx, k, h, rfl⟩

private theorem good_of_isCompact {U K : Set RationalRows} (hU : IsOpen U) (hK : IsCompact K)
    (hKU : K ⊆ U) : Good U K := by
  by_cases he : endpoint ∈ K
  swap
  · exact good_of_endpoint_notMem hU hK he hKU
  obtain ⟨ε, hε, hzero⟩ := good_near_zero hU hK hKU
  choose δ hδ hrow using exists_near_limit hK
  obtain ⟨M, hM⟩ := exists_nat_one_div_lt hε
  let T : Set ℝ := {x | ε ≤ |x| ∧ ∀ n ∈ Iio M, δ n ≤ |x - limit n|}
  have hT : IsClosed T := by
    have : T = {x : ℝ | ε ≤ |x|} ∩ ⋂ n ∈ Iio M, {x : ℝ | δ n ≤ |x - limit n|} := by
      ext x
      simp [T]
    rw [this]
    exact (isClosed_le continuous_const continuous_abs).inter
      (isClosed_biInter fun n _ ↦ isClosed_le continuous_const (by fun_prop))
  have hP : IsClosed (rat '' (Rat.cast ⁻¹' T)) := by
    refine isClosed_image_rat (hT.preimage Rat.continuous_coe_real) fun n ↦
      eventually_row_notMem hT (fun _ h ↦ h) fun ⟨h, h'⟩ ↦ ?_
    rcases lt_or_ge n M with hn | hn
    · have := h' n hn
      rw [sub_self, abs_zero] at this
      exact (hδ n).not_ge this
    · rw [abs_of_pos ((by positivity : (0 : ℝ) < 1 / (n + 2)).trans (lt_limit n))] at h
      have : (M : ℝ) ≤ n := by exact_mod_cast hn
      exact (((limit_lt n).trans_le (one_div_le_one_div_of_le (by positivity)
        (by linarith))).trans hM).not_ge h
  have hrest := good_of_endpoint_notMem hU (hK.inter_right hP) (fun ⟨_, _, _, h⟩ ↦ nomatch h)
    (inter_subset_left.trans hKU)
  refine (((good_finite (finite_singleton endpoint)
    (singleton_subset_iff.mpr (hKU he))).union hzero).union
      ((good_biUnion (finite_Iio M) fun n _ ↦ good_row hU (hKU he) hKU n).union hrest)).mono ?_
  rintro (q | _) hx
  swap
  · exact Or.inl (Or.inl rfl)
  by_cases h0 : |(q : ℝ)| < ε
  · exact Or.inl (Or.inr ⟨hx, q, h0, rfl⟩)
  refine Or.inr ?_
  by_cases hn : ∃ n ∈ Iio M, |(q : ℝ) - limit n| < δ n
  · obtain ⟨n, hn, h⟩ := hn
    obtain ⟨k, rfl⟩ := hrow n q hx h
    exact Or.inl (mem_iUnion₂.mpr ⟨n, hn, hx, k, rfl⟩)
  · push Not at hn
    exact Or.inr ⟨hx, q, ⟨not_lt.mp h0, hn⟩, rfl⟩

/-- The space has a countable k-network. -/
theorem countableKNetwork : CountableKNetwork RationalRows :=
  ⟨network, ((countable_range _).union (countable_range _)).union (countable_range _),
    fun _ hK _ hU h ↦ good_of_isCompact hU hK h⟩

/-- No sequence of compact sets absorbs all compact sets. -/
theorem not_hemicompact : ¬CompactTests.Hemicompact RationalRows := by
  intro h
  obtain ⟨K, hK, hall⟩ := h.out
  have hx (j : ℕ) : ∃ x ∈ Metric.ball (0 : ℚ) (1 / (j + 1)), rat x ∉ K j := by
    by_contra! hs
    have ho := isOpenEmbedding_rat.isOpenMap _
      (Metric.isOpen_ball (x := (0 : ℚ)) (ε := 1 / ((j : ℝ) + 1)))
    have hi := interior_maximal (image_subset_iff.mpr hs) ho
    rw [nowhereLocallyCompactSpace.out _ (hK j)] at hi
    exact hi ⟨0, Metric.mem_ball_self (by positivity), rfl⟩
  choose x hx hxK using hx
  have ht : Tendsto x atTop (𝓝 0) := tendsto_iff_dist_tendsto_zero.mpr
    (squeeze_zero (fun _ ↦ dist_nonneg) (fun j ↦ (Metric.mem_ball.mp (hx j)).le)
      tendsto_one_div_add_atTop_nhds_zero_nat)
  obtain ⟨m, hm⟩ := hall _ (ht.isCompact_insert_range.image isOpenEmbedding_rat.continuous)
  exact hxK m (hm ⟨_, Or.inr (mem_range_self m), rfl⟩)

open CoverGames in
/-- The space is not k-Menger. -/
theorem not_kMenger : ¬Wins .compact .fin .sequence RationalRows := fun h ↦
  have := countableKNetwork
  not_hemicompact (hemi_of_countableKNetwork h)

end TopologyByExample.RationalRows
