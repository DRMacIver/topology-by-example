/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.StarFrames
import TopologyByExample.OpenProblems.Resolved.ContinuumSizes
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The extent of a subcontinuum in a branch

Let a frame at a point `v` be given. The span of a closed set in a branch is its part in this
branch together with the segment from `v` to it. The extent in a branch combines the largest
height and a strictly monotone size of the span. Near a subcontinuum of the branch which contains
`v`, the extent takes all values which are near its value there.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.StarFrames.Frame

open OpenProblems Resolved ContinuumSizes

variable {L X : Type*} [TopologicalSpace X] (F : Frame L X)

/-- The largest height in a branch. -/
noncomputable def hi (i : L) (K : VietorisHyperspace X) : ℝ := sSup (F.ht i '' K.val)

/-- The least height in a branch. -/
noncomputable def lo (i : L) (K : VietorisHyperspace X) : ℝ := sInf (F.ht i '' K.val)

section Heights

variable [CompactSpace X]

theorem ht_le_hi {K : VietorisHyperspace X} {p : X} (hp : p ∈ K.val) (i : L) :
    F.ht i p ≤ F.hi i K :=
  le_csSup (bddAbove_image (F.continuous_ht i) _) (mem_image_of_mem _ hp)

theorem lo_le_ht {K : VietorisHyperspace X} {p : X} (hp : p ∈ K.val) (i : L) :
    F.lo i K ≤ F.ht i p :=
  csInf_le (bddBelow_image (F.continuous_ht i) _) (mem_image_of_mem _ hp)

theorem exists_hi (K : VietorisHyperspace X) (i : L) : ∃ p ∈ K.val, F.ht i p = F.hi i K :=
  exists_eq_sSup (F.continuous_ht i) K

theorem exists_lo (K : VietorisHyperspace X) (i : L) : ∃ p ∈ K.val, F.ht i p = F.lo i K :=
  exists_eq_sInf (F.continuous_ht i) K

theorem continuous_hi (i : L) : Continuous (F.hi i) := continuous_sSup (F.continuous_ht i)

theorem continuous_lo (i : L) : Continuous (F.lo i) := continuous_sInf (F.continuous_ht i)

theorem hi_eq {K : VietorisHyperspace X} {i : L} {c : ℝ} (h : ∀ p ∈ K.val, F.ht i p ≤ c)
    (h' : ∃ p ∈ K.val, F.ht i p = c) : F.hi i K = c := by
  obtain ⟨p, hp, hpe⟩ := F.exists_hi K i
  obtain ⟨q, hq, hqe⟩ := h'
  exact le_antisymm (hpe ▸ h p hp) (hqe ▸ F.ht_le_hi hq i)

theorem lo_eq {K : VietorisHyperspace X} {i : L} {c : ℝ} (h : ∀ p ∈ K.val, c ≤ F.ht i p)
    (h' : ∃ p ∈ K.val, F.ht i p = c) : F.lo i K = c := by
  obtain ⟨p, hp, hpe⟩ := F.exists_lo K i
  obtain ⟨q, hq, hqe⟩ := h'
  exact le_antisymm (hqe ▸ F.lo_le_ht hq i) (hpe ▸ h p hp)

theorem lo_nonneg (K : VietorisHyperspace X) (i : L) : 0 ≤ F.lo i K := by
  obtain ⟨p, -, hp⟩ := F.exists_lo K i
  exact hp ▸ F.ht_nonneg i p

theorem hi_nonneg (K : VietorisHyperspace X) (i : L) : 0 ≤ F.hi i K := by
  obtain ⟨p, -, hp⟩ := F.exists_hi K i
  exact hp ▸ F.ht_nonneg i p

theorem hi_le (K : VietorisHyperspace X) (i : L) : F.hi i K ≤ 4 := by
  obtain ⟨p, -, hp⟩ := F.exists_hi K i
  exact hp ▸ F.ht_le i p

theorem lo_le_hi (K : VietorisHyperspace X) (i : L) : F.lo i K ≤ F.hi i K := by
  obtain ⟨p, hp⟩ := K.property.2
  exact (F.lo_le_ht hp i).trans (F.ht_le_hi hp i)

theorem lo_eq_zero {K : VietorisHyperspace X} (h : F.vertex ∈ K.val) (i : L) : F.lo i K = 0 :=
  F.lo_eq (fun p _ ↦ F.ht_nonneg i p) ⟨_, h, F.ht_vertex i⟩

end Heights

variable [CompactSpace X] [T2Space X]

/-- The part of a closed set in a branch with the segment which joins it to the vertex. -/
@[expose] noncomputable def span (i : L) (K : VietorisHyperspace X) : VietorisHyperspace X :=
  ⟨F.ret i '' K.val ∪ F.leg i '' Icc 0 (F.lo i K),
    (((K.property.1.isCompact.image (F.continuous_ret i)).union
      (isCompact_Icc.image (F.continuous_leg i)))).isClosed, (K.property.2.image _).inl⟩

theorem continuous_span (i : L) : Continuous (F.span i) := by
  let f (K : VietorisHyperspace X) : VietorisHyperspace X :=
    ⟨F.ret i '' K.val, (K.property.1.isCompact.image (F.continuous_ret i)).isClosed,
      K.property.2.image _⟩
  let g (K : VietorisHyperspace X) : VietorisHyperspace X :=
    ⟨F.leg i '' Icc 0 (F.lo i K), (isCompact_Icc.image (F.continuous_leg i)).isClosed,
      (nonempty_Icc.mpr (F.lo_nonneg K i)).image _⟩
  exact continuous_union (f := f) (g := g)
    (Hyperspaces.continuous_of_image (F.continuous_ret i) fun K ↦ rfl)
    (continuous_segment (F.continuous_leg i) continuous_const (F.continuous_lo i)
      (fun K ↦ F.lo_nonneg K i) fun K ↦ rfl) fun K ↦ rfl

omit [CompactSpace X] in
/-- The set of the ramification point. -/
@[expose] def base : SubcontinuumHyperspace X :=
  ⟨⟨{F.vertex}, isClosed_singleton, singleton_nonempty _⟩, isConnected_singleton⟩

/-- The whole branch. -/
@[expose] noncomputable def whole [PreconnectedSpace X] (i : L) : SubcontinuumHyperspace X :=
  ⟨⟨range (F.ret i), (isCompact_range (F.continuous_ret i)).isClosed, ⟨_, F.vertex, rfl⟩⟩,
    ⟨_, F.vertex, rfl⟩, isPreconnected_range (F.continuous_ret i)⟩

theorem mem_whole [PreconnectedSpace X] {i : L} {p : X} :
    p ∈ (F.whole i).val.val ↔ ∀ j, j ≠ i → F.ht j p = 0 := by
  constructor
  · rintro ⟨q, rfl⟩ j hj
    exact F.ht_ret_of_ne hj.symm q
  · exact fun h ↦ ⟨p, F.ret_eq_self h⟩

theorem vertex_mem_span {i : L} (K : VietorisHyperspace X) : F.vertex ∈ (F.span i K).val :=
  .inr ⟨0, ⟨le_rfl, F.lo_nonneg K i⟩, F.leg_zero i⟩

theorem span_subset [PreconnectedSpace X] {i : L} (K : VietorisHyperspace X) :
    (F.span i K).val ⊆ (F.whole i).val.val := by
  rintro _ (⟨q, -, rfl⟩ | ⟨s, hs, rfl⟩)
  · exact ⟨q, rfl⟩
  · exact F.mem_whole.mpr fun j hj ↦ F.ht_leg_of_ne hj.symm hs.1
      (hs.2.trans ((F.lo_le_hi K i).trans (F.hi_le K i)))

/-- The span of a subset of a branch which contains the ramification point. -/
theorem span_eq_self [PreconnectedSpace X] {i : L} {K : VietorisHyperspace X}
    (hv : F.vertex ∈ K.val) (h : K.val ⊆ (F.whole i).val.val) : F.span i K = K := by
  refine Subtype.ext (Subset.antisymm ?_ fun p hp ↦ .inl ⟨p, hp, F.ret_eq_self
    (F.mem_whole.mp (h hp))⟩)
  rintro _ (⟨q, hq, rfl⟩ | ⟨s, hs, rfl⟩)
  · rwa [F.ret_eq_self (F.mem_whole.mp (h hq))]
  · rw [F.lo_eq_zero hv, Icc_self] at hs
    obtain rfl : s = 0 := hs
    rwa [F.leg_zero]

/-- The extent in a branch, for a size `w`. -/
@[expose] noncomputable def extent [PreconnectedSpace X] (w : VietorisHyperspace X → ℝ) (i : L)
    (K : VietorisHyperspace X) : ℝ :=
  F.hi i K / 4 * ((1 + (w (F.span i K) - w F.base.val) / (w (F.whole i).val - w F.base.val)) / 2)

section Extent

variable [PreconnectedSpace X] {w : VietorisHyperspace X → ℝ}

theorem continuous_extent (hw : Continuous w) (i : L) : Continuous (F.extent w i) := by
  unfold extent
  exact ((F.continuous_hi i).div_const 4).mul ((continuous_const.add
    (((hw.comp (F.continuous_span i)).sub continuous_const).div_const _)).div_const 2)

variable (hw : ∀ K L, K.val ⊂ L.val → w K < w L)

include hw

omit [CompactSpace X] [T2Space X] [PreconnectedSpace X] in
private theorem size_mono {K L : VietorisHyperspace X} (h : K.val ⊆ L.val) : w K ≤ w L := by
  rcases h.eq_or_ssubset with h1 | h1
  · rw [Subtype.ext h1]
  · exact (hw K L h1).le

private theorem size_lt (i : L) : w F.base.val < w (F.whole i).val := by
  refine hw _ _ (ssubset_iff_of_subset ?_ |>.mpr ⟨F.leg i 1, ?_, ?_⟩)
  · exact singleton_subset_iff.mpr (F.mem_whole.mpr fun j _ ↦ F.ht_vertex j)
  · exact F.mem_whole.mpr fun j hj ↦ F.ht_leg_of_ne hj.symm zero_le_one (by norm_num)
  · intro h1
    have h2 : F.leg i 1 = F.vertex := h1
    have h3 := F.ht_leg i 1 zero_le_one (by norm_num)
    rw [h2, F.ht_vertex] at h3
    exact zero_ne_one h3

private theorem ratio_mem (i : L) (K : VietorisHyperspace X) :
    (w (F.span i K) - w F.base.val) / (w (F.whole i).val - w F.base.val) ∈ Icc (0 : ℝ) 1 := by
  have h1 := F.size_lt hw i
  have h2 := size_mono hw (F.span_subset (i := i) K)
  have h3 : w F.base.val ≤ w (F.span i K) :=
    size_mono hw (singleton_subset_iff.mpr (F.vertex_mem_span K))
  refine ⟨div_nonneg (by linarith) (by linarith), ?_⟩
  rw [div_le_one (by linarith)]
  linarith

theorem extent_nonneg (i : L) (K : VietorisHyperspace X) : 0 ≤ F.extent w i K :=
  mul_nonneg (div_nonneg (F.hi_nonneg K i) (by norm_num))
    (by linarith [(F.ratio_mem hw i K).1])

theorem extent_le (i : L) (K : VietorisHyperspace X) : F.extent w i K ≤ F.hi i K / 4 :=
  mul_le_of_le_one_right (div_nonneg (F.hi_nonneg K i) (by norm_num))
    (by linarith [(F.ratio_mem hw i K).2])

theorem extent_le_one (i : L) (K : VietorisHyperspace X) : F.extent w i K ≤ 1 :=
  (F.extent_le hw i K).trans (by linarith [F.hi_le K i])

theorem hi_eq_zero_of_extent {i : L} {K : VietorisHyperspace X} (h : F.extent w i K = 0) :
    F.hi i K = 0 := by
  rcases mul_eq_zero.mp h with h1 | h1
  · linarith
  · linarith [(F.ratio_mem hw i K).1]

omit hw in
theorem extent_eq_zero {i : L} {K : VietorisHyperspace X} (h : F.hi i K = 0) :
    F.extent w i K = 0 := by
  unfold extent
  rw [h, zero_div, zero_mul]

/-- All values near the extent are attained. -/
theorem eventually_extent_eq (hwc : Continuous w) {i : L} {K : SubcontinuumHyperspace X}
    (hv : F.vertex ∈ K.val.val) (hK : K.val.val ⊆ (F.whole i).val.val)
    {𝒩 : Set (SubcontinuumHyperspace X)} (h𝒩 : 𝒩 ∈ 𝓝 K) :
    ∀ᶠ s in 𝓝 (F.extent w i K.val), 0 ≤ s → s ≤ 1 → ∃ C ∈ 𝒩, F.vertex ∈ C.val.val ∧
      C.val.val ⊆ (F.whole i).val.val ∧ F.extent w i C.val = s := by
  have h0 : F.extent w i F.base.val = 0 :=
    F.extent_eq_zero (F.hi_eq (fun p hp ↦ by rw [show p = F.vertex from hp, F.ht_vertex])
      ⟨_, rfl, F.ht_vertex i⟩)
  have h1 : F.extent w i (F.whole i).val = 1 := by
    have h2 : F.hi i (F.whole i).val = 4 := F.hi_eq (fun p _ ↦ F.ht_le i p) ⟨F.leg i 4,
      F.mem_whole.mpr fun j hj ↦ F.ht_leg_of_ne hj.symm (by norm_num) le_rfl,
      F.ht_leg i 4 (by norm_num) le_rfl⟩
    unfold extent
    rw [h2, F.span_eq_self (F.mem_whole.mpr fun j _ ↦ F.ht_vertex j) subset_rfl,
      div_self (sub_ne_zero.mpr (F.size_lt hw i).ne')]
    norm_num
  have h3 := eventually_exists_eq (A := F.base) (B := F.whole i) (u := fun C ↦ F.extent w i C.val)
    ((F.continuous_extent hwc i).comp continuous_subtypeVal).continuousOn ?_
    (singleton_subset_iff.mpr hv) hK h𝒩
  · rw [h0, h1] at h3
    filter_upwards [h3] with s hs hs0 hs1
    obtain ⟨C, hC, h4, h5, h6⟩ := hs hs0 hs1
    exact ⟨C, hC, h4 rfl, h5, h6⟩
  intro C D hAC hCD hDB
  have hvC : F.vertex ∈ C.val.val := hAC rfl
  have hlt := hw _ _ hCD
  have hlt' := F.size_lt hw i
  have hr := (F.ratio_mem hw i C.val).1
  unfold extent
  unfold extent at *
  rw [F.span_eq_self hvC (hCD.subset.trans hDB), F.span_eq_self (hCD.subset hvC) hDB]
  rw [F.span_eq_self hvC (hCD.subset.trans hDB)] at hr
  obtain ⟨q, hqD, hqC⟩ := exists_of_ssubset hCD
  have hqpos : 0 < F.ht i q := by
    refine (F.ht_nonneg i q).lt_of_ne' fun h ↦ hqC ?_
    rw [F.eq_vertex q fun j ↦ ?_]
    · exact hvC
    · by_cases hj : j = i
      · rw [hj, h]
      · exact F.mem_whole.mp (hDB hqD) j hj
  have hD : 0 < F.hi i D.val := hqpos.trans_le (F.ht_le_hi hqD i)
  have hCDhi : F.hi i C.val ≤ F.hi i D.val := by
    obtain ⟨p, hp, hpe⟩ := F.exists_hi C.val i
    exact hpe ▸ F.ht_le_hi (hCD.subset hp) i
  have hdiv := div_lt_div_of_pos_right (sub_lt_sub_right hlt (w F.base.val)) (sub_pos.mpr hlt')
  calc _ ≤ F.hi i D.val / 4 * ((1 + (w C.val - w F.base.val) /
        (w (F.whole i).val - w F.base.val)) / 2) :=
        mul_le_mul_of_nonneg_right (by linarith) (by linarith)
    _ < _ := mul_lt_mul_of_pos_left (by linarith) (by linarith)

end Extent

end TopologyByExample.StarFrames.Frame
