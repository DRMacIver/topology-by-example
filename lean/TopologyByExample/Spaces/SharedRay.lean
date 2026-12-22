/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CoherentTotallyDisconnected
public import TopologyByExample.Theorems.LocalProperties

/-!
# Two arcs sharing a ray

A closed ray oscillates towards two disjoint arcs, with a different oscillation for each. Together
with either arc the ray is an open compact Hausdorff subspace. The whole space is compact, locally
compact, locally Hausdorff and semiregular, and all its retracts are closed, but it is neither
Hausdorff nor coherent.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped NNReal

namespace TopologyByExample.SharedRay

/-- The closed interval used for both arcs. -/
abbrev Arc := Icc (-1 : ℝ) 1

/-- The points of a ray and of two arcs. -/
inductive Space
  /-- A point of the ray. -/
  | ray (t : ℝ≥0)
  /-- A point of one of the two arcs. -/
  | arc (b : Bool) (j : Arc)

open Space

/-- The coordinate of a point of the ray that determines its position near an arc: twice the sine
or twice the cosine, truncated to the interval. -/
noncomputable def wave (b : Bool) (t : ℝ≥0) : Arc :=
  projIcc (-1) 1 (by norm_num) (2 * if b then Real.sin t else Real.cos t)

theorem continuous_wave (b : Bool) : Continuous (wave b) := by
  unfold wave
  cases b <;> exact continuous_projIcc.comp (by
    simp only [ite_true, Bool.false_eq_true, ite_false]
    fun_prop)

/-- An end of the arc. -/
def pole (s : Bool) : Arc := if s then ⟨1, by norm_num⟩ else ⟨-1, by norm_num⟩

/-- The neighbourhood filter of a point of an arc. -/
noncomputable def near (b : Bool) (j : Arc) : Filter Space :=
  map (arc b) (𝓝 j) ⊔ map ray (atTop ⊓ comap (wave b) (𝓝 j))

noncomputable instance : TopologicalSpace Space where
  IsOpen U := IsOpen (ray ⁻¹' U) ∧ ∀ b j, arc b j ∈ U → U ∈ near b j
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ univ_mem⟩
  isOpen_inter _ _ hu hv :=
    ⟨hu.1.inter hv.1, fun b j h ↦ inter_mem (hu.2 b j h.1) (hv.2 b j h.2)⟩
  isOpen_sUnion _ h := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    · rintro b j ⟨U, hu, hj⟩
      exact mem_of_superset ((h U hu).2 b j hj) (subset_sUnion_of_mem hu)

theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ IsOpen (ray ⁻¹' U) ∧ ∀ b j, arc b j ∈ U → U ∈ near b j := Iff.rfl

/-- A part of an arc together with the far points of the ray over it. -/
noncomputable def patch (b : Bool) (n : ℝ≥0) (V : Set Arc) : Set Space :=
  arc b '' V ∪ ray '' (Ioi n ∩ wave b ⁻¹' V)

@[simp] theorem ray_mem_patch {b : Bool} {n t : ℝ≥0} {V : Set Arc} :
    ray t ∈ patch b n V ↔ n < t ∧ wave b t ∈ V := by simp [patch]

@[simp] theorem arc_mem_patch {b c : Bool} {n : ℝ≥0} {j : Arc} {V : Set Arc} :
    arc c j ∈ patch b n V ↔ c = b ∧ j ∈ V := by
  simp only [patch, mem_union, mem_image, arc.injEq, reduceCtorEq, and_false, exists_false,
    or_false]
  grind

theorem patch_mem_near {b : Bool} {j : Arc} (n : ℝ≥0) {V : Set Arc} (h : V ∈ 𝓝 j) :
    patch b n V ∈ near b j := by
  refine mem_sup.mpr ⟨mem_map.mpr ?_, mem_map.mpr ?_⟩
  · filter_upwards [h] with k hk
    simpa using hk
  · filter_upwards [inter_mem_inf (Ioi_mem_atTop n) (preimage_mem_comap h)] with t ht
    simpa using ht

theorem isOpen_patch (b : Bool) (n : ℝ≥0) {V : Set Arc} (h : IsOpen V) :
    IsOpen (patch b n V) := by
  refine isOpen_iff.mpr ⟨?_, fun c j hj ↦ ?_⟩
  · have he : ray ⁻¹' patch b n V = Ioi n ∩ wave b ⁻¹' V := by
      ext t
      simp
    exact he ▸ isOpen_Ioi.inter (h.preimage (continuous_wave b))
  · obtain ⟨rfl, hk⟩ := arc_mem_patch.mp hj
    exact patch_mem_near n (h.mem_nhds hk)

theorem exists_patch {b : Bool} {j : Arc} {U : Set Space} (h : U ∈ near b j) :
    ∃ n, ∃ V, IsOpen V ∧ j ∈ V ∧ patch b n V ⊆ U := by
  obtain ⟨h₁, h₂⟩ := mem_sup.mp h
  obtain ⟨A, ha, B, hb, he⟩ := mem_inf_iff_superset.mp (mem_map.mp h₂)
  obtain ⟨n, hn⟩ := mem_atTop_sets.mp ha
  obtain ⟨C, hc, hB⟩ := mem_comap.mp hb
  obtain ⟨V, hv, ho, hj⟩ := mem_nhds_iff.mp (inter_mem (mem_map.mp h₁) hc)
  refine ⟨n, V, ho, hj, ?_⟩
  rintro (t | ⟨c, k⟩) hx
  · obtain ⟨ht, hw⟩ := ray_mem_patch.mp hx
    exact he ⟨hn t ht.le, hB (hv hw).2⟩
  · obtain ⟨rfl, hk⟩ := arc_mem_patch.mp hx
    exact (hv hk).1

theorem nhds_arc (b : Bool) (j : Arc) : 𝓝 (arc b j) = near b j := by
  refine le_antisymm (fun U h ↦ ?_) fun U h ↦ ?_
  · obtain ⟨n, V, ho, hj, hs⟩ := exists_patch h
    exact mem_of_superset ((isOpen_patch b n ho).mem_nhds (by simpa using hj)) hs
  · obtain ⟨V, hv, ho, hj⟩ := mem_nhds_iff.mp h
    exact mem_of_superset (ho.2 b j hj) hv

theorem patch_mem_nhds {b : Bool} {j : Arc} (n : ℝ≥0) {V : Set Arc} (h : V ∈ 𝓝 j) :
    patch b n V ∈ 𝓝 (arc b j) := nhds_arc b j ▸ patch_mem_near n h

theorem isOpenEmbedding_ray : IsOpenEmbedding ray := by
  refine .of_continuous_injective_isOpenMap ⟨fun U h ↦ h.1⟩ (fun _ _ ↦ ray.inj) fun U h ↦ ?_
  refine isOpen_iff.mpr ⟨by rwa [preimage_image_eq _ fun _ _ ↦ ray.inj], ?_⟩
  rintro b j ⟨t, -, h⟩
  exact (ray_ne_arc h).elim
where
  ray_ne_arc {t : ℝ≥0} {b : Bool} {j : Arc} (h : ray t = arc b j) : False := by cases h

theorem continuous_arc (b : Bool) : Continuous (arc b) :=
  continuous_iff_continuousAt.mpr fun j ↦
    (show map (arc b) (𝓝 j) ≤ near b j from le_sup_left).trans_eq (nhds_arc b j).symm

theorem isClosed_ray_image {C : Set ℝ≥0} (h : IsCompact C) : IsClosed (ray '' C) := by
  have hi := isOpenEmbedding_ray.injective
  refine isOpen_compl_iff.mp (isOpen_iff.mpr ⟨?_, fun b j _ ↦ ?_⟩)
  · rw [preimage_compl, preimage_image_eq _ hi]
    exact h.isClosed.isOpen_compl
  · obtain ⟨n, hn⟩ := h.bddAbove
    refine mem_of_superset (patch_mem_near n univ_mem) ?_
    rintro _ hx ⟨t, ht, rfl⟩
    exact (ray_mem_patch.mp hx).1.not_ge (hn ht)

/-! ### Separation -/

/-- The only pairs of points without disjoint neighbourhoods consist of one point of each arc. -/
theorem disjoint_nhds {x y : Space} (hne : x ≠ y)
    (h : ∀ b j k, ¬(x = arc b j ∧ y = arc (!b) k)) : Disjoint (𝓝 x) (𝓝 y) := by
  have hr (t : ℝ≥0) (b : Bool) (j : Arc) : Disjoint (𝓝 (ray t)) (𝓝 (arc b j)) := by
    refine disjoint_of_disjoint_of_mem (s := ray '' Iio (t + 1)) (t := patch b (t + 1) univ) ?_
      ((isOpenEmbedding_ray.isOpenMap _ isOpen_Iio).mem_nhds ⟨t, by simp, rfl⟩)
      (patch_mem_nhds _ univ_mem)
    refine disjoint_left.mpr ?_
    rintro _ ⟨u, hu, rfl⟩ hv
    exact (ray_mem_patch.mp hv).1.not_gt hu
  rcases x with t | ⟨b, j⟩ <;> rcases y with u | ⟨c, k⟩
  · rw [← isOpenEmbedding_ray.map_nhds_eq, ← isOpenEmbedding_ray.map_nhds_eq,
      disjoint_map isOpenEmbedding_ray.injective]
    exact disjoint_nhds_nhds.mpr fun e ↦ hne (congrArg ray e)
  · exact hr t c k
  · exact (hr u b j).symm
  · obtain rfl : c = b := by
      by_contra hc
      exact h b j k ⟨rfl, by rw [Bool.eq_not_of_ne hc]⟩
    have hjk : j ≠ k := fun e ↦ hne (congrArg _ e)
    obtain ⟨V, W, hv, hw, hj, hk, hd⟩ := t2_separation hjk
    refine disjoint_of_disjoint_of_mem ?_ (patch_mem_nhds 0 (hv.mem_nhds hj))
      (patch_mem_nhds 0 (hw.mem_nhds hk))
    refine disjoint_left.mpr ?_
    rintro (t | ⟨d, l⟩) h₁ h₂
    · exact disjoint_left.mp hd (ray_mem_patch.mp h₁).2 (ray_mem_patch.mp h₂).2
    · exact disjoint_left.mp hd (arc_mem_patch.mp h₁).2 (arc_mem_patch.mp h₂).2

/-- The ray together with one of the arcs. -/
def chart (b : Bool) : Set Space := range ray ∪ range (arc b)

@[simp] theorem ray_mem_chart {b : Bool} {t : ℝ≥0} : ray t ∈ chart b := Or.inl ⟨t, rfl⟩

@[simp] theorem arc_mem_chart {b c : Bool} {j : Arc} : arc c j ∈ chart b ↔ c = b := by
  simp only [chart, mem_union, mem_range, reduceCtorEq, exists_false, false_or, arc.injEq]
  grind

theorem isOpen_chart (b : Bool) : IsOpen (chart b) := by
  refine isOpen_iff.mpr ⟨by convert isOpen_univ; ext; simp, fun c j h ↦ ?_⟩
  obtain rfl := arc_mem_chart.mp h
  refine mem_of_superset (patch_mem_near 0 univ_mem) ?_
  rintro (t | ⟨d, k⟩) hx
  · simp
  · simpa using hx

theorem exists_chart (x : Space) : ∃ b, x ∈ chart b := by
  rcases x with t | ⟨b, j⟩
  · exact ⟨true, by simp⟩
  · exact ⟨b, by simp⟩

theorem t2Space_chart (b : Bool) : T2Space (chart b) := by
  refine t2Space_iff_disjoint_nhds.mpr ?_
  rintro ⟨x, hx⟩ ⟨y, hy⟩ hne
  rw [nhds_subtype, nhds_subtype]
  refine disjoint_comap (disjoint_nhds (fun e ↦ hne (Subtype.ext e)) ?_)
  rintro c j k ⟨rfl, rfl⟩
  rw [arc_mem_chart] at hx hy
  subst hx
  simp at hy

instance : LocallyHausdorffSpace Space where
  out x := by
    obtain ⟨b, hb⟩ := exists_chart x
    exact ⟨chart b, (isOpen_chart b).mem_nhds hb, t2Space_chart b⟩

instance : T1Space Space where
  t1 x := by
    rcases x with t | ⟨b, j⟩
    · simpa using isClosed_ray_image (isCompact_singleton (x := t))
    refine isOpen_compl_iff.mp (isOpen_iff.mpr ⟨?_, fun c k h ↦ ?_⟩)
    · convert isOpen_univ
      ext
      simp
    by_cases hc : c = b
    · subst hc
      refine mem_of_superset (patch_mem_near 0 (isOpen_compl_singleton.mem_nhds
        (show k ∈ {j}ᶜ from fun e ↦ h (congrArg _ e)))) ?_
      rintro _ hx rfl
      exact (arc_mem_patch.mp hx).2 rfl
    · refine mem_of_superset (patch_mem_near 0 univ_mem) ?_
      rintro _ hx rfl
      exact hc (arc_mem_patch.mp hx).1.symm

/-! ### Compactness -/

/-- A closed part of an arc together with the points of a closed final ray over it is compact. -/
theorem isCompact_block (b : Bool) (n : ℝ≥0) {C : Set Arc} (hC : IsClosed C) :
    IsCompact (arc b '' C ∪ ray '' (Ici n ∩ wave b ⁻¹' C)) := by
  refine isCompact_iff_ultrafilter_le_nhds.mpr fun F hF ↦ ?_
  rcases Ultrafilter.union_mem_iff.mp (le_principal_iff.mp hF) with h | h
  · obtain ⟨x, hx, hl⟩ := (hC.isCompact.image (continuous_arc b)).ultrafilter_le_nhds F
      (le_principal_iff.mpr h)
    exact ⟨x, Or.inl hx, hl⟩
  have hr : range ray ∈ F := mem_of_superset h (image_subset_range _ _)
  let G : Ultrafilter ℝ≥0 := F.comap isOpenEmbedding_ray.injective hr
  have hG : map ray (G : Filter ℝ≥0) = F := by
    rw [Ultrafilter.coe_comap, map_comap_of_mem hr]
  have hm : Ici n ∩ wave b ⁻¹' C ∈ G := by
    have : ray ⁻¹' (ray '' (Ici n ∩ wave b ⁻¹' C)) ∈ (G : Filter ℝ≥0) := by
      rw [← mem_map, hG]
      exact h
    rwa [preimage_image_eq _ isOpenEmbedding_ray.injective] at this
  by_cases hb : ∃ m, Iic m ∈ G
  · obtain ⟨m, hm'⟩ := hb
    have hk : IsCompact (Iic m ∩ (Ici n ∩ wave b ⁻¹' C)) := by
      refine IsCompact.inter_right ?_ (isClosed_Ici.inter (hC.preimage (continuous_wave b)))
      exact Icc_bot (a := m) ▸ isCompact_Icc
    obtain ⟨t, ht, hl⟩ := hk.ultrafilter_le_nhds G (le_principal_iff.mpr (inter_mem hm' hm))
    refine ⟨ray t, Or.inr ⟨t, ht.2, rfl⟩, ?_⟩
    rw [← isOpenEmbedding_ray.map_nhds_eq, ← hG]
    exact map_mono hl
  · push Not at hb
    have hw : wave b ⁻¹' C ∈ G := Filter.mem_of_superset hm inter_subset_right
    obtain ⟨j, hj, hl⟩ := hC.isCompact.ultrafilter_le_nhds (G.map (wave b))
      (le_principal_iff.mpr hw)
    refine ⟨arc b j, Or.inl ⟨j, hj, rfl⟩, ?_⟩
    rw [nhds_arc, ← hG]
    refine le_sup_of_le_right (map_mono (le_inf ?_ (map_le_iff_le_comap.mp hl)))
    refine atTop_basis_Ioi.ge_iff.mpr fun m _ ↦ ?_
    rw [← compl_Iic]
    exact Ultrafilter.compl_mem_iff_notMem.mpr (hb m)

theorem isCompact_chart (b : Bool) : IsCompact (chart b) := by
  convert isCompact_block b 0 isClosed_univ using 1
  simp [chart, union_comm]

instance : CompactSpace Space := by
  refine ⟨((isCompact_chart false).union (isCompact_chart true)).of_isClosed_subset
    isClosed_univ fun x _ ↦ ?_⟩
  obtain ⟨_ | _, h⟩ := exists_chart x
  · exact Or.inl h
  · exact Or.inr h

/-- Every neighbourhood of a point of an arc contains a compact neighbourhood of the form used in
`isCompact_block`, with its part in the arc as small as required. -/
theorem exists_block {b : Bool} {j : Arc} {U : Set Space} (h : U ∈ 𝓝 (arc b j)) {W : Set Arc}
    (hW : W ∈ 𝓝 j) : ∃ n, ∃ C, IsClosed C ∧ C ∈ 𝓝 j ∧ C ⊆ W ∧
      arc b '' C ∪ ray '' (Ici n ∩ wave b ⁻¹' C) ⊆ U := by
  obtain ⟨n, V, ho, hj, hs⟩ := exists_patch (nhds_arc b j ▸ h)
  obtain ⟨C, hc, hcl, hC⟩ := exists_mem_nhds_isClosed_subset (inter_mem (ho.mem_nhds hj) hW)
  refine ⟨n + 1, C, hcl, hc, hC.trans inter_subset_right, ?_⟩
  rintro _ (⟨k, hk, rfl⟩ | ⟨t, ht, rfl⟩)
  · exact hs (by simpa using (hC hk).1)
  · exact hs (ray_mem_patch.mpr ⟨(lt_add_one n).trans_le ht.1, (hC ht.2).1⟩)

instance : LocallyCompactSpace Space := by
  refine ⟨fun x U hU ↦ ?_⟩
  rcases x with t | ⟨b, j⟩
  · rw [← isOpenEmbedding_ray.map_nhds_eq] at hU
    obtain ⟨C, hc, hs, hk⟩ := local_compact_nhds (mem_map.mp hU)
    exact ⟨ray '' C, isOpenEmbedding_ray.map_nhds_eq t ▸ image_mem_map hc,
      image_subset_iff.mpr hs, hk.image isOpenEmbedding_ray.continuous⟩
  · obtain ⟨n, C, hcl, hc, -, hs⟩ := exists_block hU univ_mem
    refine ⟨_, mem_of_superset (patch_mem_nhds n hc) ?_, hs, isCompact_block b n hcl⟩
    exact union_subset_union_right _ (image_mono (inter_subset_inter_left _ Ioi_subset_Ici_self))

theorem not_coherentSpace : ¬CoherentSpace Space := by
  intro h
  have hk := h.isCompact_inter _ _ (isCompact_chart false)
    (CoherentTotallyDisconnected.isSaturated_of_t1 _) (isCompact_chart true)
    (CoherentTotallyDisconnected.isSaturated_of_t1 _)
  have he : chart false ∩ chart true = ray '' univ := by
    ext (t | ⟨b, j⟩)
    · simp
    · cases b <;> simp
  rw [he, ← isOpenEmbedding_ray.isInducing.isCompact_iff] at hk
  obtain ⟨n, hn⟩ := hk.bddAbove
  exact (lt_add_one n).not_ge (hn (mem_univ _))

/-! ### The oscillation -/

private theorem exists_turn (a : ℝ) (n : ℝ≥0) :
    ∃ t : ℝ≥0, n < t ∧ Real.cos t = Real.cos a ∧ Real.sin t = Real.sin a := by
  obtain ⟨m, hm⟩ := exists_nat_gt ((n - a) / (2 * Real.pi))
  have hp := Real.pi_pos
  rw [div_lt_iff₀ (by positivity)] at hm
  have hn : (n : ℝ) < a + m * (2 * Real.pi) := by linarith
  refine ⟨⟨_, n.coe_nonneg.trans hn.le⟩, hn, ?_, ?_⟩
  · exact Real.cos_add_nat_mul_two_pi a m
  · exact Real.sin_add_nat_mul_two_pi a m

/-- Arbitrarily far out, one coordinate takes a given value while the other is at a given end. -/
theorem exists_wave (b : Bool) (j : Arc) (s : Bool) (n : ℝ≥0) :
    ∃ t, n < t ∧ wave b t = j ∧ wave (!b) t = pole s := by
  obtain ⟨j, hj⟩ := j
  have hq : (1 : ℝ) ≤ 2 * √(1 - (j / 2) ^ 2) := by
    have : (1 / 2 : ℝ) ≤ √(1 - (j / 2) ^ 2) := Real.le_sqrt_of_sq_le (by nlinarith [hj.1, hj.2])
    linarith
  have hl : -1 ≤ j / 2 := by linarith [hj.1]
  have hu : j / 2 ≤ 1 := by linarith [hj.2]
  have hv : 2 * (j / 2) = j := by ring
  have hp (y : ℝ) (hy : 1 ≤ y) : projIcc (-1 : ℝ) 1 (by norm_num) y = pole true :=
    projIcc_of_right_le _ hy
  have hm (y : ℝ) (hy : y ≤ -1) : projIcc (-1 : ℝ) 1 (by norm_num) y = pole false :=
    projIcc_of_le_left _ hy
  cases b <;> cases s
  · obtain ⟨t, ht, hc, hs⟩ := exists_turn (-Real.arccos (j / 2)) n
    refine ⟨t, ht, ?_, hm _ ?_⟩
    · simp [wave, hc, Real.cos_arccos hl hu, hv, projIcc_of_mem _ hj]
    · simp only [Bool.not_false, ite_true, hs, Real.sin_neg, Real.sin_arccos]
      linarith
  · obtain ⟨t, ht, hc, hs⟩ := exists_turn (Real.arccos (j / 2)) n
    refine ⟨t, ht, ?_, hp _ ?_⟩
    · simp [wave, hc, Real.cos_arccos hl hu, hv, projIcc_of_mem _ hj]
    · simpa only [Bool.not_false, ite_true, hs, Real.sin_arccos] using hq
  · obtain ⟨t, ht, hc, hs⟩ := exists_turn (Real.pi - Real.arcsin (j / 2)) n
    refine ⟨t, ht, ?_, hm _ ?_⟩
    · simp [wave, hs, Real.sin_pi_sub, Real.sin_arcsin hl hu, hv, projIcc_of_mem _ hj]
    · simp only [Bool.not_true, Bool.false_eq_true, ite_false, hc, Real.cos_pi_sub,
        Real.cos_arcsin]
      linarith
  · obtain ⟨t, ht, hc, hs⟩ := exists_turn (Real.arcsin (j / 2)) n
    refine ⟨t, ht, ?_, hp _ ?_⟩
    · simp [wave, hs, Real.sin_arcsin hl hu, hv, projIcc_of_mem _ hj]
    · simpa only [Bool.not_true, Bool.false_eq_true, ite_false, hc, Real.cos_arcsin] using hq

theorem pole_ne : pole true ≠ pole false := by
  intro h
  have := congrArg Subtype.val h
  norm_num [pole] at this

theorem not_t2Space : ¬T2Space Space := by
  intro h
  have hd := disjoint_nhds_nhds.mpr
    (show arc false (pole true) ≠ arc true (pole true) by simp)
  obtain ⟨U, hu, V, hv, hd⟩ := Filter.disjoint_iff.mp hd
  obtain ⟨n, A, -, ha, hA⟩ := exists_patch (nhds_arc _ _ ▸ hu)
  obtain ⟨m, B, -, hb, hB⟩ := exists_patch (nhds_arc _ _ ▸ hv)
  obtain ⟨t, ht, h₁, h₂⟩ := exists_wave false (pole true) true (max n m)
  exact disjoint_left.mp hd (hA (ray_mem_patch.mpr ⟨(le_max_left _ _).trans_lt ht, h₁ ▸ ha⟩))
    (hB (ray_mem_patch.mpr ⟨(le_max_right _ _).trans_lt ht, by simpa [← h₂] using hb⟩))

/-! ### Regular open sets -/

private theorem exists_regular {x : Space} {O : Set Space} (hO : O ∈ 𝓝 x) :
    ∃ U, IsOpen U ∧ x ∈ U ∧ interior (closure U) ⊆ O := by
  rcases x with t | ⟨b, j⟩
  · rw [← isOpenEmbedding_ray.map_nhds_eq] at hO
    obtain ⟨C, hc, hs, hk⟩ := local_compact_nhds (mem_map.mp hO)
    refine ⟨ray '' interior C, isOpenEmbedding_ray.isOpenMap _ isOpen_interior,
      ⟨t, mem_interior_iff_mem_nhds.mpr hc, rfl⟩, interior_subset.trans ?_⟩
    exact (closure_minimal (image_mono interior_subset) (isClosed_ray_image hk)).trans
      (image_subset_iff.mpr hs)
  obtain ⟨n, C, hcl, hc, hb, hs⟩ := exists_block hO (Metric.ball_mem_nhds j one_pos)
  refine ⟨patch b n (interior C), isOpen_patch b n isOpen_interior, ?_, fun y hy ↦ ?_⟩
  · simpa using mem_interior_iff_mem_nhds.mpr hc
  have hr {t : ℝ≥0} (ht : ray t ∈ closure (patch b n (interior C))) :
      t ∈ Ici n ∩ wave b ⁻¹' C := by
    have ht' : t ∈ ray ⁻¹' closure (patch b n (interior C)) := ht
    rw [isOpenEmbedding_ray.isOpenMap.preimage_closure_eq_closure_preimage
      isOpenEmbedding_ray.continuous] at ht'
    refine closure_minimal (fun u hu ↦ ?_)
      (isClosed_Ici.inter (hcl.preimage (continuous_wave b))) ht'
    obtain ⟨h₁, h₂⟩ := ray_mem_patch.mp hu
    exact ⟨h₁.le, (interior_subset h₂ : wave b u ∈ C)⟩
  rcases y with t | ⟨c, k⟩
  · exact hs (Or.inr ⟨t, hr (interior_subset hy), rfl⟩)
  by_cases hcb : c = b
  · subst hcb
    refine hs (Or.inl ⟨k, ?_, rfl⟩)
    by_contra hk
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp (interior_subset hy) _
      (isOpen_patch c 0 hcl.isOpen_compl) (by simpa using hk)
    rcases z with t | ⟨d, l⟩
    · exact (ray_mem_patch.mp hz).2 (interior_subset (ray_mem_patch.mp hz').2)
    · exact (arc_mem_patch.mp hz).2 (interior_subset (arc_mem_patch.mp hz').2)
  · obtain rfl := Bool.eq_not_of_ne hcb
    obtain ⟨m, V, -, hk, hV⟩ :=
      exists_patch (nhds_arc _ _ ▸ isOpen_interior.mem_nhds hy)
    have hp (s : Bool) : pole s ∈ Metric.ball j 1 := by
      obtain ⟨t, ht, h₁, h₂⟩ := exists_wave (!b) k s m
      rw [Bool.not_not] at h₂
      exact hb (h₂ ▸ (hr (interior_subset (hV (ray_mem_patch.mpr ⟨ht, h₁ ▸ hk⟩)))).2)
    have h₁ := hp true
    have h₂ := hp false
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt] at h₁ h₂
    simp only [pole, ite_true, Bool.false_eq_true, ite_false] at h₁ h₂
    linarith [h₁.2, h₂.1]

instance : SemiregularSpace Space := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x O hx ho ↦ ?_)
  obtain ⟨U, hU, hxU, hs⟩ := exists_regular (ho.mem_nhds hx)
  exact ⟨_, interior_closure_idem, interior_maximal subset_closure hU hxU, hs⟩

/-! ### Connectedness and retracts -/

theorem denseRange_ray : DenseRange ray := by
  rintro (t | ⟨b, j⟩)
  · exact subset_closure ⟨t, rfl⟩
  refine mem_closure_iff_nhds.mpr fun U hU ↦ ?_
  obtain ⟨n, V, -, hj, hs⟩ := exists_patch (nhds_arc b j ▸ hU)
  obtain ⟨t, ht, h, -⟩ := exists_wave b j true n
  exact ⟨ray t, hs (ray_mem_patch.mpr ⟨ht, h ▸ hj⟩), t, rfl⟩

instance : ConnectedSpace Space where
  toPreconnectedSpace := denseRange_ray.preconnectedSpace isOpenEmbedding_ray.continuous
  toNonempty := ⟨ray 0⟩

private theorem tail_subset {R : Set Space} (hR : IsPreconnected R) {b : Bool} {j : Arc}
    (hj : arc b j ∈ closure R) {a : ℝ≥0} (ha : ray a ∈ R) {t : ℝ≥0} (ht : a < t) :
    ray t ∈ R := by
  by_contra hn
  have ho : IsOpen (ray '' Iio t) := isOpenEmbedding_ray.isOpenMap _ isOpen_Iio
  have hc : IsOpen (ray '' Iic t)ᶜ :=
    (isClosed_ray_image (Icc_bot (a := t) ▸ isCompact_Icc)).isOpen_compl
  obtain ⟨y, hy, hyR⟩ := mem_closure_iff.mp hj _ hc (by simp)
  have hs : R ⊆ ray '' Iio t ∪ (ray '' Iic t)ᶜ := by
    intro x hx
    by_cases h : x ∈ ray '' Iic t
    · obtain ⟨u, hu, rfl⟩ := h
      exact Or.inl ⟨u, lt_of_le_of_ne hu fun e ↦ hn (NNReal.eq e ▸ hx), rfl⟩
    · exact Or.inr h
  obtain ⟨x, -, ⟨u, hu, rfl⟩, hx⟩ := hR _ _ ho hc hs ⟨_, ha, a, ht, rfl⟩ ⟨y, hyR, hy⟩
  exact hx ⟨u, le_of_lt hu, rfl⟩

theorem closedRetracts : ClosedRetracts Space := by
  refine ⟨fun R r hr hm he ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
  by_contra hn
  have hR : IsPreconnected R := by
    have : range r = R := subset_antisymm (range_subset_iff.mpr hm) fun y hy ↦ ⟨y, he hy⟩
    exact this ▸ isPreconnected_range hr
  have hmeet {U V : Set Space} (hU : U ∈ 𝓝 x) (hV : V ∈ 𝓝 (r x)) : (U ∩ V ∩ R).Nonempty := by
    obtain ⟨y, ⟨hy, hy'⟩, hyR⟩ := mem_closure_iff_nhds.mp hx _
      (inter_mem hU (hr.continuousAt hV))
    exact ⟨y, ⟨hy, by simpa only [mem_preimage, he hyR, id] using hy'⟩, hyR⟩
  have hd : ¬Disjoint (𝓝 x) (𝓝 (r x)) := by
    intro h
    obtain ⟨U, hU, V, hV, h⟩ := Filter.disjoint_iff.mp h
    obtain ⟨y, hy, -⟩ := hmeet hU hV
    exact disjoint_left.mp h hy.1 hy.2
  have hb : ∃ b j k, x = arc b j ∧ r x = arc (!b) k := by
    by_contra! h
    exact hd (disjoint_nhds (fun e ↦ hn (e ▸ hm x)) fun b j k hh ↦ h b j k hh.1 hh.2)
  obtain ⟨b, j, k, rfl, hk⟩ := hb
  obtain ⟨a, ha⟩ : ∃ a, ray a ∈ R := by
    obtain ⟨y, ⟨h₁, h₂⟩, hy⟩ := hmeet ((isOpen_chart b).mem_nhds (by simp))
      ((isOpen_chart (!b)).mem_nhds (by simp [hk]))
    rcases y with a | ⟨c, l⟩
    · exact ⟨a, hy⟩
    · rw [arc_mem_chart] at h₁ h₂
      subst h₁
      simp at h₂
  obtain ⟨s, hs⟩ : ∃ s, pole s ≠ k := by
    by_contra! h
    exact pole_ne ((h true).trans (h false).symm)
  have hW : patch (!b) 0 {pole s}ᶜ ∈ 𝓝 (r (arc b j)) :=
    hk ▸ patch_mem_nhds 0 (isOpen_compl_singleton.mem_nhds hs.symm)
  obtain ⟨n, V, -, hj, hV⟩ := exists_patch (nhds_arc b j ▸ hr.continuousAt hW)
  obtain ⟨t, ht, h₁, h₂⟩ := exists_wave b j s (max a n)
  have htR := tail_subset hR hx ha ((le_max_left _ _).trans_lt ht)
  have hw := hV (ray_mem_patch.mpr ⟨(le_max_right _ _).trans_lt ht, h₁ ▸ hj⟩)
  rw [mem_preimage, he htR] at hw
  exact (ray_mem_patch.mp hw).2 h₂

/-! ### A real function -/

/-- A real function that decreases along the first unit of the ray and vanishes elsewhere. -/
def height : Space → ℝ
  | ray t => max 0 (1 - t)
  | arc _ _ => 0

theorem continuous_height : Continuous height := by
  refine continuous_iff_continuousAt.mpr ?_
  rintro (t | ⟨b, j⟩)
  · refine isOpenEmbedding_ray.continuousAt_iff.mp (Continuous.continuousAt ?_)
    change Continuous fun t : ℝ≥0 ↦ max (0 : ℝ) (1 - t)
    fun_prop
  · refine (continuousAt_const (y := (0 : ℝ))).congr ?_
    filter_upwards [patch_mem_nhds (b := b) (j := j) 1 univ_mem] with y hy
    rcases y with t | ⟨c, k⟩
    · have : (1 : ℝ) < t := (ray_mem_patch.mp hy).1
      exact (max_eq_left (by linarith)).symm
    · rfl

theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace Space := by
  intro h
  have := h.apply_eq_apply ⟨height, continuous_height⟩ (ray 0) (arc true (pole true))
  simp [height] at this

end TopologyByExample.SharedRay
