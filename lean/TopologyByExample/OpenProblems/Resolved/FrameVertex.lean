/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FrameSizes
public import TopologyByExample.OpenProblems.Resolved.VertexChoice
import TopologyByExample.OpenProblems.Resolved.ContinuumSizes
import TopologyByExample.OpenProblems.Resolved.FrameCuts
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import Mathlib.Tactic.Linarith

/-!
# Coordinates for the subcontinua near a ramification point

Let a frame at a point `v` and a first point map be given. The extents in the branches and the
least heights are coordinates for the subcontinua whose first point is near `v`. The subcontinua
which contain `v` can be changed in each branch separately, so the extents can be prescribed
near such a subcontinuum.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.StarFrames.Frame

open OpenProblems Resolved ContinuumSizes StarCube VertexChoice

variable {L X : Type*} [TopologicalSpace X] (F : Frame L X)

/-- The subcontinua whose first point is near the ramification point. -/
@[expose] def near (s₀ : SubcontinuumHyperspace X → X) : Set (SubcontinuumHyperspace X) :=
  {K | ∀ i, F.ht i (s₀ K) ≤ 1}

variable [CompactSpace X] [T2Space X]

/-- The least heights. -/
@[expose] noncomputable def low (K : SubcontinuumHyperspace X) (i : L) : ℝ := F.lo i K.val

/-- The extents in the branches. -/
@[expose] noncomputable def coord [DecidableEq L] [PreconnectedSpace X]
    (w : VietorisHyperspace X → ℝ) (r : L) (K : SubcontinuumHyperspace X) (i : L) : ℝ :=
  if i = r then F.hi r K.val else F.extent w i K.val

variable {F} {r : L} {s₀ : SubcontinuumHyperspace X → X}

omit [T2Space X] in
theorem _root_.TopologyByExample.StarFrames.First.lo_eq (hs : First F r s₀)
    (K : SubcontinuumHyperspace X) {j : L} (hj : j ≠ r) :
    F.lo j K.val = F.ht j (s₀ K) :=
  F.lo_eq (hs.branch K j hj) ⟨_, hs.mem K, rfl⟩

omit [T2Space X] in
theorem _root_.TopologyByExample.StarFrames.First.hi_eq (hs : First F r s₀)
    (K : SubcontinuumHyperspace X) :
    F.hi r K.val = F.ht r (s₀ K) := F.hi_eq (hs.root K) ⟨_, hs.mem K, rfl⟩

omit [T2Space X] in
/-- The ramification point lies in a subcontinuum whose least heights are zero. -/
theorem _root_.TopologyByExample.StarFrames.First.vertex_mem (hs : First F r s₀)
    {K : SubcontinuumHyperspace X}
    (h : ∀ i, F.lo i K.val = 0) : F.vertex ∈ K.val.val := by
  have h1 : ∀ j, j ≠ r → F.ht j (s₀ K) = 0 := fun j hj ↦ (hs.lo_eq K hj).symm.trans (h j)
  rcases (F.ht_nonneg r (s₀ K)).eq_or_lt with h2 | h2
  · rw [← F.eq_vertex (s₀ K) fun j ↦ ?_]
    · exact hs.mem K
    · by_cases hj : j = r
      · rw [hj, h2]
      · exact h1 j hj
  · obtain ⟨p, hp, hpe⟩ := F.exists_lo K.val r
    rw [h r] at hpe
    rw [← F.leg_zero r]
    exact F.leg_mem K.val.property.1 K.property.isPreconnected hp (hs.mem K) le_rfl hpe.le h2.le
      (hpe.trans_lt h2) (by norm_num)

omit [T2Space X] in
theorem hi_eq_zero_of_lo {K : SubcontinuumHyperspace X} {i j : L} (h : 0 < F.lo j K.val)
    (hij : i ≠ j) : F.hi i K.val = 0 := by
  obtain ⟨p, hp, hpe⟩ := F.exists_hi K.val i
  rw [← hpe]
  exact F.disj j i p hij.symm (h.trans_le (F.lo_le_ht hp j))

omit [T2Space X] in
theorem lo_eq_zero_of_hi {K : VietorisHyperspace X} {i : L} (h : F.hi i K = 0) :
    F.lo i K = 0 :=
  le_antisymm ((F.lo_le_hi K i).trans_eq h) (F.lo_nonneg K i)

theorem span_of_mem {K : VietorisHyperspace X} (hv : F.vertex ∈ K.val) (i : L) :
    (F.span i K).val = F.ret i '' K.val := by
  refine Subset.antisymm ?_ subset_union_left
  rintro _ (h | ⟨s, hs, rfl⟩)
  · exact h
  · rw [F.lo_eq_zero hv, Icc_self] at hs
    obtain rfl : s = 0 := hs
    exact ⟨_, hv, by rw [F.leg_zero, F.ret_of_eq_zero (F.ht_vertex i)]⟩

theorem extent_congr [PreconnectedSpace X] (w : VietorisHyperspace X → ℝ) {i : L}
    {K K' : VietorisHyperspace X} (h : F.hi i K = F.hi i K') (h' : F.span i K = F.span i K') :
    F.extent w i K = F.extent w i K' := by
  unfold extent
  rw [h, h']

variable [DecidableEq L] [PreconnectedSpace X] {w : VietorisHyperspace X → ℝ}

theorem coord_root (K : SubcontinuumHyperspace X) : F.coord w r K r = F.hi r K.val :=
  ite_eq_left rfl

theorem coord_branch (K : SubcontinuumHyperspace X) {i : L} (hi : i ≠ r) :
    F.coord w r K i = F.extent w i K.val := ite_eq_right hi

section Moves

variable (hs : First F r s₀) (hwc : Continuous w) (hw : ∀ K L, K.val ⊂ L.val → w K < w L)

include hs hw

private theorem coord_le {K : SubcontinuumHyperspace X} (hK : K ∈ F.near s₀) (i : L) :
    F.coord w r K i ≤ F.hi i K.val ∧ F.coord w r K i ∈ Icc (0 : ℝ) 1 := by
  by_cases hi : i = r
  · subst hi
    rw [coord_root]
    exact ⟨le_rfl, F.hi_nonneg _ _, hs.hi_eq K ▸ hK i⟩
  · rw [coord_branch K hi]
    exact ⟨(F.extent_le hw i _).trans (by linarith [F.hi_nonneg K.val i]),
      F.extent_nonneg hw i _, F.extent_le_one hw i _⟩

omit hs in
private theorem hi_eq_zero_of_coord {K : SubcontinuumHyperspace X} {i : L}
    (h : F.coord w r K i = 0) : F.hi i K.val = 0 := by
  by_cases hi : i = r
  · subst hi
    rwa [coord_root] at h
  · rw [coord_branch K hi] at h
    exact F.hi_eq_zero_of_extent hw h

omit hs hw in
private theorem coord_eq_zero {K : SubcontinuumHyperspace X} {i : L} (h : F.hi i K.val = 0) :
    F.coord w r K i = 0 := by
  by_cases hi : i = r
  · subst hi
    rwa [coord_root]
  · rw [coord_branch K hi]
    exact F.extent_eq_zero h

private theorem mem_of_vertex {K : SubcontinuumHyperspace X} (hK : K ∈ F.near s₀)
    (hv : F.vertex ∈ K.val.val) (i : L) {h : ℝ} (hh : h ∈ Icc 0 (F.coord w r K i)) :
    F.leg i h ∈ K.val.val := by
  obtain ⟨h1, h2⟩ := coord_le hs hw hK i
  obtain ⟨q, hq, hqe⟩ := F.exists_hi K.val i
  rcases (F.hi_nonneg K.val i).eq_or_lt with h3 | h3
  · obtain rfl : h = 0 := le_antisymm (hh.2.trans (h1.trans_eq h3.symm)) hh.1
    rwa [F.leg_zero]
  · refine F.leg_mem K.val.property.1 K.property.isPreconnected hv hq hh.1 ?_ ?_ ?_ ?_
    · exact (F.ht_vertex i).trans_le hh.1
    · exact (hh.2.trans h1).trans_eq hqe.symm
    · rwa [F.ht_vertex, hqe]
    · linarith [hh.2, h2.2]

private theorem move_branch {K : SubcontinuumHyperspace X} {j : L} (hj : j ≠ r)
    (hn : K.val.val.Nontrivial) (hz : ∀ i, i ≠ j → F.coord w r K i = 0 ∧ F.low K i = 0)
    (ha : F.low K j < 1) {𝒩 : Set (SubcontinuumHyperspace X)} (h𝒩 : 𝒩 ∈ 𝓝 K) :
    ∀ᶠ s in 𝓝 (F.low K j), 0 ≤ s → ∃ K' ∈ 𝒩, K' ∈ F.near s₀ ∧ F.coord w r K' = F.coord w r K ∧
      F.low K' = Pi.single j s := by
  have h0 (i : L) (hi : i ≠ j) : F.hi i K.val = 0 := hi_eq_zero_of_coord hw (hz i hi).1
  have hKj (p : X) (hp : p ∈ K.val.val) (i : L) (hi : i ≠ j) : F.ht i p = 0 :=
    le_antisymm ((F.ht_le_hi hp i).trans_eq (h0 i hi)) (F.ht_nonneg i p)
  have ha' : F.lo j K.val < 1 := ha
  have hlt := F.lo_lt_hi hn (by linarith) hKj
  obtain ⟨κ, hκ, hκK, hκt⟩ := F.exists_cuts (by linarith) hKj
  have h1 : κ ⁻¹' 𝒩 ∈ 𝓝 (F.lo j K.val) := hκ.continuousAt (hκK.symm ▸ h𝒩)
  filter_upwards [h1, gt_mem_nhds hlt, gt_mem_nhds ha] with s hs1 hs2 hs3 hs0
  obtain ⟨h2, h3, h4, h5⟩ := hκt s hs0 (by linarith) hs2.le
  have h6 (i : L) (hi : i ≠ j) : F.hi i (κ s).val = 0 := by
    obtain ⟨p, hp, hpe⟩ := F.exists_hi (κ s).val i
    rw [← hpe, h2 p hp i hi]
  refine ⟨κ s, hs1, fun i ↦ ?_, funext fun i ↦ ?_, funext fun i ↦ ?_⟩
  · by_cases hi : i = j
    · subst hi
      rw [← hs.lo_eq _ hj, h3]
      exact hs3.le
    · rw [h2 _ (hs.mem _) i hi]
      exact zero_le_one
  · by_cases hi : i = j
    · subst hi
      rw [coord_branch _ hj, coord_branch _ hj]
      exact extent_congr w h4 h5
    · rw [(hz i hi).1, coord_eq_zero (h6 i hi)]
  · by_cases hi : i = j
    · subst hi
      rw [Pi.single_eq_same]
      exact h3
    · rw [Pi.single_eq_of_ne hi]
      exact lo_eq_zero_of_hi (h6 i hi)

omit hw in
private theorem move_root {K : SubcontinuumHyperspace X} (hK : K ∈ F.near s₀)
    (hb : 0 < F.low K r) (hn : K.val.val.Nontrivial) : F.low K r < F.coord w r K r ∧
      (F.coord w r K r < 1 → ∀ 𝒩 ∈ 𝓝 K, ∀ᶠ s in 𝓝 (0 : ℝ), ∃ K' ∈ 𝒩, K' ∈ F.near s₀ ∧
        F.coord w r K' = Pi.single r (F.coord w r K r + s) ∧
          F.low K' = Pi.single r (F.low K r + s)) := by
  rw [coord_root]
  have hb' : 0 < F.lo r K.val := hb
  change F.lo r K.val < _ ∧ (_ → ∀ 𝒩 ∈ 𝓝 K, ∀ᶠ s in 𝓝 (0 : ℝ), ∃ K' ∈ 𝒩, K' ∈ F.near s₀ ∧
    _ ∧ F.low K' = Pi.single r (F.lo r K.val + s))
  have hhi : F.hi r K.val ≤ 1 := (hs.hi_eq K).trans_le (hK r)
  have hKr (p : X) (hp : p ∈ K.val.val) (i : L) (hi : i ≠ r) : F.ht i p = 0 :=
    F.disj r i p hi.symm (hb'.trans_le (F.lo_le_ht hp r))
  have hlt := F.lo_lt_hi hn (by linarith [F.lo_le_hi K.val r]) hKr
  refine ⟨hlt, fun h1 𝒩 h𝒩 ↦ ?_⟩
  have hf : Continuous fun s ↦ max 0 (F.lo r K.val + s) := by fun_prop
  have hg : Continuous fun s ↦ max (max 0 (F.lo r K.val + s)) (F.hi r K.val + s) := by fun_prop
  let κ (s : ℝ) : SubcontinuumHyperspace X :=
    ⟨⟨F.leg r '' Icc (max 0 (F.lo r K.val + s)) (max (max 0 (F.lo r K.val + s)) (F.hi r K.val + s)),
      (isCompact_Icc.image (F.continuous_leg r)).isClosed,
      (nonempty_Icc.mpr (le_max_left _ _)).image _⟩,
      (nonempty_Icc.mpr (le_max_left _ _)).image _,
      isPreconnected_Icc.image _ (F.continuous_leg r).continuousOn⟩
  have hκ : Continuous κ := Continuous.subtype_mk (continuous_segment (F.continuous_leg r) hf hg
    (fun _ ↦ le_max_left _ _) fun _ ↦ rfl) _
  have hval {s : ℝ} (hs0 : 0 ≤ F.lo r K.val + s) :
      (κ s).val.val = F.leg r '' Icc (F.lo r K.val + s) (F.hi r K.val + s) := by
    change F.leg r '' Icc (max 0 (F.lo r K.val + s))
      (max (max 0 (F.lo r K.val + s)) (F.hi r K.val + s)) = _
    rw [max_eq_right hs0, max_eq_right (by linarith : F.lo r K.val + s ≤ F.hi r K.val + s)]
  have hκ0 : κ 0 = K := by
    refine Subtype.ext (Subtype.ext ?_)
    rw [hval (by linarith), add_zero, add_zero]
    refine Subset.antisymm ?_ fun p hp ↦ ⟨F.ht r p, ⟨F.lo_le_ht hp r, F.ht_le_hi hp r⟩,
      F.leg_ht' (by linarith [F.ht_le_hi hp r]) (hKr p hp)⟩
    rintro _ ⟨s, hs, rfl⟩
    obtain ⟨p, hp, hpe⟩ := F.exists_lo K.val r
    obtain ⟨q, hq, hqe⟩ := F.exists_hi K.val r
    exact F.leg_mem K.val.property.1 K.property.isPreconnected hp hq (by linarith [hs.1])
      (hpe.trans_le hs.1) (hs.2.trans_eq hqe.symm) (by rwa [hpe, hqe]) (by linarith [hs.2])
  have h2 : κ ⁻¹' 𝒩 ∈ 𝓝 (0 : ℝ) := hκ.continuousAt (hκ0.symm ▸ h𝒩)
  filter_upwards [h2, Ioo_mem_nhds (neg_lt_zero.mpr hb') (sub_pos.mpr h1)] with s hs1 hs2
  have h3 : 0 ≤ F.lo r K.val + s := by linarith [hs2.1]
  have h4 : F.hi r K.val + s ≤ 1 := by linarith [hs2.2]
  have h5 {t : ℝ} (ht : t ∈ Icc (F.lo r K.val + s) (F.hi r K.val + s)) : F.ht r (F.leg r t) = t :=
    F.ht_leg r t (h3.trans ht.1) (by linarith [ht.2])
  have hlo : F.lo r (κ s).val = F.lo r K.val + s := by
    refine F.lo_eq ?_ ⟨F.leg r (F.lo r K.val + s), ?_, h5 ⟨le_rfl, by linarith⟩⟩
    · rw [hval h3]
      rintro _ ⟨t, ht, rfl⟩
      rw [h5 ht]
      exact ht.1
    · rw [hval h3]
      exact mem_image_of_mem _ ⟨le_rfl, by linarith⟩
  have hhi' : F.hi r (κ s).val = F.hi r K.val + s := by
    refine F.hi_eq ?_ ⟨F.leg r (F.hi r K.val + s), ?_, h5 ⟨by linarith, le_rfl⟩⟩
    · rw [hval h3]
      rintro _ ⟨t, ht, rfl⟩
      rw [h5 ht]
      exact ht.2
    · rw [hval h3]
      exact mem_image_of_mem _ ⟨by linarith, le_rfl⟩
  have h6 (i : L) (hi : i ≠ r) : F.hi i (κ s).val = 0 := by
    obtain ⟨p, hp, hpe⟩ := F.exists_hi (κ s).val i
    rw [hval h3] at hp
    obtain ⟨t, ht, rfl⟩ := hp
    rw [← hpe, F.ht_leg_of_ne hi.symm (h3.trans ht.1) (by linarith [ht.2])]
  refine ⟨κ s, hs1, fun i ↦ ?_, funext fun i ↦ ?_, funext fun i ↦ ?_⟩
  · by_cases hi : i = r
    · subst hi
      rw [← hs.hi_eq, hhi']
      exact h4
    · exact (F.ht_le_hi (hs.mem _) i).trans ((h6 i hi).trans_le zero_le_one)
  · by_cases hi : i = r
    · subst hi
      rw [Pi.single_eq_same, coord_root, hhi']
    · rw [Pi.single_eq_of_ne hi, coord_eq_zero (h6 i hi)]
  · by_cases hi : i = r
    · subst hi
      rw [Pi.single_eq_same]
      exact hlo
    · rw [Pi.single_eq_of_ne hi]
      exact lo_eq_zero_of_hi (h6 i hi)

include hwc

private theorem move_zero [Finite L] {K : SubcontinuumHyperspace X} (hK : K ∈ F.near s₀)
    (hv : F.vertex ∈ K.val.val) {𝒩 : Set (SubcontinuumHyperspace X)} (h𝒩 : 𝒩 ∈ 𝓝 K) :
    ∃ D ∈ 𝓝 (F.coord w r K), ∀ y ∈ D, y ∈ cube L →
      ∃ K' ∈ 𝒩, K' ∈ F.near s₀ ∧ F.low K' = 0 ∧ F.coord w r K' = y := by
  have hhi : F.hi r K.val ≤ 1 := (hs.hi_eq K).trans_le (hK r)
  -- the segment in the branch of the root
  let seg (s : ℝ) : SubcontinuumHyperspace X :=
    ⟨⟨F.leg r '' Icc 0 (max 0 s), (isCompact_Icc.image (F.continuous_leg r)).isClosed,
      (nonempty_Icc.mpr (le_max_left _ _)).image _⟩,
      (nonempty_Icc.mpr (le_max_left _ _)).image _,
      isPreconnected_Icc.image _ (F.continuous_leg r).continuousOn⟩
  have hseg : Continuous seg := Continuous.subtype_mk (continuous_segment (F.continuous_leg r)
    continuous_const (by fun_prop) (fun _ ↦ le_max_left _ _) fun _ ↦ rfl) _
  have hvseg (s : ℝ) : F.vertex ∈ (seg s).val.val := ⟨0, ⟨le_rfl, le_max_left _ _⟩, F.leg_zero r⟩
  -- the parts in the branches
  let C (i : L) : SubcontinuumHyperspace X :=
    if i = r then seg (F.hi r K.val) else map (F.continuous_ret i) K
  have hCr : C r = seg (F.hi r K.val) := ite_eq_left rfl
  have hCi {i : L} (hi : i ≠ r) : C i = map (F.continuous_ret i) K := ite_eq_right hi
  let Θ (E : L → VietorisHyperspace X) : VietorisHyperspace X :=
    ⟨⋃ i, (E i).val, isClosed_iUnion_of_finite fun i ↦ (E i).property.1,
      nonempty_iUnion.mpr ⟨r, (E r).property.2⟩⟩
  have hΘ : Continuous Θ := continuous_iUnion (f := fun i (E : L → VietorisHyperspace X) ↦ E i)
    (fun i ↦ continuous_apply i) fun E ↦ rfl
  have hΘK : Θ (fun i ↦ (C i).val) = K.val := by
    refine Subtype.ext (Subset.antisymm (iUnion_subset fun i ↦ ?_) fun p hp ↦ ?_)
    · change (C i).val.val ⊆ K.val.val
      by_cases hi : i = r
      · subst hi
        rw [hCr]
        rintro _ ⟨s, hs', rfl⟩
        rw [max_eq_right (F.hi_nonneg _ _)] at hs'
        refine mem_of_vertex hs hw hK hv i (w := w) ?_
        rwa [coord_root]
      · rw [hCi hi]
        rintro _ ⟨p, hp, rfl⟩
        rcases (F.ht_nonneg i p).eq_or_lt with h1 | h1
        · rwa [F.ret_of_eq_zero h1.symm]
        · rwa [F.ret_of_pos h1]
    · refine mem_iUnion.mpr ?_
      by_cases h1 : ∃ i, i ≠ r ∧ 0 < F.ht i p
      · obtain ⟨i, hi, hip⟩ := h1
        refine ⟨i, ?_⟩
        change p ∈ (C i).val.val
        rw [hCi hi]
        exact ⟨p, hp, F.ret_of_pos hip⟩
      · push Not at h1
        refine ⟨r, ?_⟩
        change p ∈ (C r).val.val
        rw [hCr]
        have h2 := F.ht_le_hi hp r
        refine ⟨F.ht r p, ⟨F.ht_nonneg r p, le_max_of_le_right h2⟩, F.leg_ht' (by linarith) ?_⟩
        exact fun j hj ↦ le_antisymm (h1 j hj) (F.ht_nonneg j p)
  -- neighbourhoods of the parts
  obtain ⟨𝒰, h𝒰, h𝒰𝒩⟩ := mem_nhds_induced Subtype.val K 𝒩 |>.mp h𝒩
  have h1 : Θ ⁻¹' 𝒰 ∈ 𝓝 fun i ↦ (C i).val := hΘ.continuousAt (hΘK.symm ▸ h𝒰)
  rw [nhds_pi, Filter.mem_pi'] at h1
  obtain ⟨I, 𝒲, h𝒲, hI⟩ := h1
  have h2 (i : L) : Subtype.val ⁻¹' 𝒲 i ∈ 𝓝 (C i) :=
    continuous_subtypeVal.continuousAt (h𝒲 i)
  have hvC (i : L) (hi : i ≠ r) : F.vertex ∈ (C i).val.val := by
    rw [hCi hi]
    exact ⟨_, hv, F.ret_of_eq_zero (F.ht_vertex i)⟩
  have hCw (i : L) (hi : i ≠ r) : (C i).val.val ⊆ (F.whole i).val.val := by
    rw [hCi hi]
    rintro _ ⟨p, -, rfl⟩
    exact ⟨p, rfl⟩
  have hCe (i : L) (hi : i ≠ r) : F.extent w i (C i).val = F.coord w r K i := by
    rw [coord_branch K hi]
    refine extent_congr w ?_ ?_
    · obtain ⟨p, hp, hpe⟩ := F.exists_hi K.val i
      rw [hCi hi]
      refine F.hi_eq ?_ ⟨F.ret i p, ⟨p, hp, rfl⟩, by rw [F.ht_ret, hpe]⟩
      rintro _ ⟨q, hq, rfl⟩
      rw [F.ht_ret]
      exact F.ht_le_hi hq i
    · rw [F.span_eq_self (hvC i hi) (hCw i hi), hCi hi]
      exact Subtype.ext (span_of_mem hv i).symm
  have h3 : ∀ᶠ y in 𝓝 (F.coord w r K), (∀ i, i ≠ r → 0 ≤ y i → y i ≤ 1 →
      ∃ E : SubcontinuumHyperspace X, E.val ∈ 𝒲 i ∧ F.vertex ∈ E.val.val ∧
        E.val.val ⊆ (F.whole i).val.val ∧ F.extent w i E.val = y i) ∧ (seg (y r)).val ∈ 𝒲 r := by
    refine (eventually_all.mpr fun i ↦ ?_).and ?_
    · by_cases hi : i = r
      · exact .of_forall fun y hi' ↦ (hi' hi).elim
      · have h4 := F.eventually_extent_eq hw hwc (hvC i hi) (hCw i hi) (h2 i)
        rw [hCe i hi] at h4
        filter_upwards [((continuous_apply i).tendsto (F.coord w r K)).eventually h4]
          with y hy _ using hy
    · have h5 : Tendsto (fun y : L → ℝ ↦ seg (y r)) (𝓝 (F.coord w r K)) (𝓝 (C r)) :=
        (hseg.comp (continuous_apply r)).tendsto' _ _ (by rw [Function.comp_apply, coord_root, hCr])
      exact h5.eventually (h2 r)
  refine ⟨_, h3, fun y hy hyc ↦ ?_⟩
  obtain ⟨hy1, hy2⟩ := hy
  have : Nonempty (SubcontinuumHyperspace X) := ⟨K⟩
  choose! E hE1 hE2 hE3 hE4 using fun i hi ↦ hy1 i hi (hyc i).1 (hyc i).2
  let G (i : L) : SubcontinuumHyperspace X := if i = r then seg (y r) else E i
  have hGr : G r = seg (y r) := ite_eq_left rfl
  have hGi {i : L} (hi : i ≠ r) : G i = E i := ite_eq_right hi
  have hvG (i : L) : F.vertex ∈ (G i).val.val := by
    by_cases hi : i = r
    · rw [hi, hGr]
      exact hvseg _
    · rw [hGi hi]
      exact hE2 i hi
  have hGw (i : L) : (G i).val.val ⊆ (F.whole i).val.val := by
    by_cases hi : i = r
    · rw [hi, hGr]
      rintro _ ⟨s, hs', rfl⟩
      rw [max_eq_right (hyc r).1] at hs'
      exact F.mem_whole.mpr fun j hj ↦ F.ht_leg_of_ne hj.symm hs'.1 (by linarith [hs'.2, (hyc r).2])
    · rw [hGi hi]
      exact hE3 i hi
  let K' : SubcontinuumHyperspace X := ⟨Θ fun i ↦ (G i).val, ⟨F.vertex, mem_iUnion.mpr ⟨r, hvG r⟩⟩,
    isPreconnected_iUnion ⟨F.vertex, mem_iInter.mpr hvG⟩ fun i ↦ (G i).property.isPreconnected⟩
  have hvK' : F.vertex ∈ K'.val.val := mem_iUnion.mpr ⟨r, hvG r⟩
  have hret (i : L) : F.ret i '' K'.val.val = (G i).val.val := by
    refine Subset.antisymm ?_ fun p hp ↦ ⟨p, mem_iUnion.mpr ⟨i, hp⟩,
      F.ret_eq_self (F.mem_whole.mp (hGw i hp))⟩
    rintro _ ⟨p, hp, rfl⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp hp
    by_cases hij : i = j
    · subst hij
      rwa [F.ret_eq_self (F.mem_whole.mp (hGw i hj))]
    · rw [F.ret_of_eq_zero (F.mem_whole.mp (hGw j hj) i hij)]
      exact hvG i
  have hhi' (i : L) : F.hi i K'.val = F.hi i (G i).val := by
    obtain ⟨p, hp, hpe⟩ := F.exists_hi (G i).val i
    refine F.hi_eq (fun q hq ↦ ?_) ⟨p, mem_iUnion.mpr ⟨i, hp⟩, hpe⟩
    rw [← F.ht_ret i q]
    exact F.ht_le_hi ((hret i).subset (mem_image_of_mem _ hq)) i
  have hhir : F.hi r K'.val = y r := by
    have h4 {s : ℝ} (hs' : s ∈ Icc 0 (y r)) : F.ht r (F.leg r s) = s :=
      F.ht_leg r s hs'.1 (by linarith [hs'.2, (hyc r).2])
    rw [hhi', hGr]
    refine F.hi_eq ?_ ⟨F.leg r (y r), ⟨y r, ⟨(hyc r).1, le_max_right _ _⟩, rfl⟩,
      h4 ⟨(hyc r).1, le_rfl⟩⟩
    rintro _ ⟨s, hs', rfl⟩
    rw [max_eq_right (hyc r).1] at hs'
    rw [h4 hs']
    exact hs'.2
  refine ⟨K', h𝒰𝒩 (hI fun i _ ↦ ?_), fun i ↦ ?_, funext fun i ↦ F.lo_eq_zero hvK' i,
    funext fun i ↦ ?_⟩
  · by_cases hi : i = r
    · subst hi
      rw [hGr]
      exact hy2
    · rw [hGi hi]
      exact hE1 i hi
  · by_cases hi : i = r
    · subst hi
      rw [← hs.hi_eq, hhir]
      exact (hyc i).2
    · refine (hs.branch K' i hi _ hvK').trans ?_
      rw [F.ht_vertex]
      exact zero_le_one
  · by_cases hi : i = r
    · subst hi
      rw [coord_root, hhir]
    · rw [coord_branch _ hi, ← hE4 i hi, ← hGi hi]
      refine extent_congr w (hhi' i) ?_
      rw [F.span_eq_self (hvG i) (hGw i)]
      exact Subtype.ext ((span_of_mem hvK' i).trans (hret i))

/-- The extents and the least heights are coordinates for the subcontinua whose first point is
near the ramification point. -/
theorem _root_.TopologyByExample.StarFrames.First.vertex [Finite L] :
    Vertex r F.leg (F.near s₀) (F.coord w r) F.low := by
  have : Nonempty L := ⟨r⟩
  have hlo (K : SubcontinuumHyperspace X) (i : L) : F.low K i = F.lo i K.val := rfl
  have hzero {K : SubcontinuumHyperspace X} (h : F.low K = 0) : F.vertex ∈ K.val.val :=
    hs.vertex_mem fun i ↦ congrFun h i
  refine
    { continuous_leg := F.continuous_leg
      leg_zero := fun i j ↦ (F.leg_zero i).trans (F.leg_zero j).symm
      inj := fun i j s hs t ht h ↦ F.inj ⟨hs.1, by linarith [hs.2]⟩ ⟨ht.1, by linarith [ht.2]⟩ h
      isOpen_star := F.isOpen_star
      continuousOn_x := (continuous_pi fun i ↦ ?_).continuousOn
      continuousOn_a := (continuous_pi fun i ↦
        (F.continuous_lo i).comp continuous_subtypeVal).continuousOn
      x_mem := fun K hK i ↦ (coord_le hs hw hK i).2
      a_mem := fun K hK i ↦ ⟨F.lo_nonneg _ _, ?_⟩
      kinds := fun K hK ↦ ?_
      mem_zero := fun K hK h i s hsi ↦ mem_of_vertex hs hw hK (hzero h) i hsi
      mem_root := fun K hK h ↦ ?_
      mem_branch := fun K hK j hj h ↦ ?_
      move_zero := fun K hK h 𝒩 h𝒩 ↦ move_zero hs hwc hw hK (hzero h) h𝒩
      move_root := fun K hK h hn ↦ move_root hs hK h hn
      move_branch := fun K hK j hj hn hz ha 𝒩 h𝒩 ↦ move_branch hs hw hj hn hz ha h𝒩 }
  · by_cases hi : i = r
    · subst hi
      simp only [coord_root]
      exact (F.continuous_hi i).comp continuous_subtypeVal
    · simp only [coord_branch _ hi]
      exact (F.continuous_extent hwc i).comp continuous_subtypeVal
  · by_cases hi : i = r
    · subst hi
      exact (F.lo_le_hi _ _).trans ((hs.hi_eq K).trans_le (hK i))
    · exact (hs.lo_eq K hi).trans_le (hK i)
  · by_cases h : ∃ j, 0 < F.lo j K.val
    · obtain ⟨j, hj⟩ := h
      exact .inr ⟨j, hj, fun i hi ↦ ⟨coord_eq_zero (hi_eq_zero_of_lo hj hi),
        lo_eq_zero_of_hi (hi_eq_zero_of_lo hj hi)⟩⟩
    · push Not at h
      exact .inl (funext fun j ↦ le_antisymm (h j) (F.lo_nonneg _ _))
  · rw [hlo] at h ⊢
    rw [coord_root]
    refine ⟨F.lo_le_hi _ _, fun s hsr ↦ ?_⟩
    have h1 : F.hi r K.val ≤ 1 := (hs.hi_eq K).trans_le (hK r)
    obtain ⟨p, hp, hpe⟩ := F.exists_lo K.val r
    obtain ⟨q, hq, hqe⟩ := F.exists_hi K.val r
    rcases (F.lo_le_hi K.val r).eq_or_lt with h2 | h2
    · obtain rfl : s = F.lo r K.val := le_antisymm (hsr.2.trans h2.symm.le) hsr.1
      rw [← hpe, F.leg_ht r p (hpe ▸ h) (by linarith)]
      exact hp
    · exact F.leg_mem K.val.property.1 K.property.isPreconnected hp hq (h.le.trans hsr.1)
        (hpe.trans_le hsr.1) (hsr.2.trans_eq hqe.symm) (by rwa [hpe, hqe]) (by linarith [hsr.2])
  · rw [hlo] at h ⊢
    have h1 : F.lo j K.val ≤ 1 := (hs.lo_eq K hj).trans_le (hK j)
    obtain ⟨p, hp, hpe⟩ := F.exists_lo K.val j
    have h2 : F.leg j (F.lo j K.val) ∈ K.val.val := by
      rw [← hpe, F.leg_ht j p (hpe ▸ h) (by linarith)]
      exact hp
    refine ⟨h2, fun h3 s hsj ↦ ?_⟩
    rw [coord_branch K hj] at h3
    have h4 := F.extent_le hw j K.val
    obtain ⟨q, hq, hqe⟩ := F.exists_hi K.val j
    rcases hsj.1.eq_or_lt with h5 | h5
    · rwa [← h5]
    · exact F.leg_mem K.val.property.1 K.property.isPreconnected hp hq (h.le.trans hsj.1)
        (hpe.trans_le hsj.1) (by linarith [hsj.2]) (by linarith [hsj.2]) (by linarith [hsj.2])

end Moves

end TopologyByExample.StarFrames.Frame
