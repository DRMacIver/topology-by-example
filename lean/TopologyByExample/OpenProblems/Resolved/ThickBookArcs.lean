/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ThickBook
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
public import Mathlib.LinearAlgebra.AffineSpace.FiniteDimensional

/-!
# Arcs in the coarse book

Let `x` be a point of a page that does not belong to a small set. The points `z` such that the
segment from `x` to `z` meets the small set lie in countably many planes through `x`. So two points
outside a small set are joined by an arc that consists of two segments and avoids the small set.
The union of two segments carries its usual topology in the coarse book, because all its closed
subsets are small. Hence all open sets are arc-connected.

Countably many small sets do not cover the book. Therefore each point-finite family of nonempty open
sets is finite. The tips of the pages show that the coarse book is not countably metacompact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Filter Topology MeasureTheory
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.ThickBook

/-! ### Generic points -/

/-- The plane through three points. -/
@[expose] def plane {V : Type*} [AddCommGroup V] [Module ℝ V] (x a b : V) : AffineSubspace ℝ V :=
  affineSpan ℝ (range ![x, a, b])

theorem plane_ne_top (x a b : E) : plane x a b ≠ ⊤ := by
  intro h
  have h1 : Module.finrank ℝ (vectorSpan ℝ (range ![x, a, b])) ≤ 2 :=
    finrank_vectorSpan_range_le ℝ _ (by simp)
  rw [← direction_affineSpan] at h1
  have h2 : (affineSpan ℝ (range ![x, a, b])).direction = ⊤ := by
    rw [show affineSpan ℝ (range ![x, a, b]) = ⊤ from h, AffineSubspace.direction_top]
  rw [h2, finrank_top] at h1
  simp at h1

theorem mem_plane (x a b : E) (i : Fin 3) : ![x, a, b] i ∈ plane x a b :=
  subset_affineSpan ℝ _ (mem_range_self i)

theorem line_le_plane (x a b : E) : line[ℝ, a, b] ≤ plane x a b := by
  refine affineSpan_le.mpr ?_
  rintro _ (rfl | rfl)
  · exact mem_plane x _ b 1
  · exact mem_plane x a _ 2

/-- The points of the common face in a plane through a point outside this face. -/
@[expose] def trace (S : AffineSubspace ℝ E) : AffineSubspace ℝ (ℝ × ℝ) :=
  S.comap (LinearMap.inl ℝ (ℝ × ℝ) ℝ).toAffineMap

theorem mem_trace {S : AffineSubspace ℝ E} {w : ℝ × ℝ} : w ∈ trace S ↔ ((w, 0) : E) ∈ S :=
  Iff.rfl

theorem trace_ne_top {S : AffineSubspace ℝ E} (hS : S ≠ ⊤) {x : E} (hx : x ∈ S) (hx' : x.2 ≠ 0) :
    trace S ≠ ⊤ := by
  intro h
  have h1 (w : ℝ × ℝ) : ((w, 0) : E) ∈ S := mem_trace.mp (h ▸ AffineSubspace.mem_top ℝ _ w)
  refine hS (eq_top_iff.mpr fun p _ ↦ ?_)
  have h2 := S.smul_vsub_vadd_mem (p.2 / x.2) hx (h1 x.1) (h1 p.1)
  convert h2 using 1
  refine Prod.ext ?_ ?_
  · simp
  · simp [hx']

/-- Countably many proper affine subspaces do not cover a nonempty open set. -/
theorem exists_generic {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [MeasurableSpace V]
    [BorelSpace V] [FiniteDimensional ℝ V] (μ : Measure V) [μ.IsAddHaarMeasure]
    {ι : Type*} {C : Set ι} (hC : C.Countable) (S : ι → AffineSubspace ℝ V)
    (hS : ∀ i ∈ C, S i ≠ ⊤) {U : Set V} (hU : IsOpen U) (hU' : U.Nonempty) :
    ∃ z ∈ U, ∀ i ∈ C, z ∉ S i := by
  have h1 : ∀ᵐ z ∂μ, ∀ i ∈ C, z ∉ S i := by
    refine (ae_ball_iff hC).mpr fun i hi ↦ ?_
    exact measure_eq_zero_iff_ae_notMem.mp (Measure.addHaar_affineSubspace μ (S i) (hS i hi))
  obtain ⟨z, hz, hz'⟩ := (Measure.dense_of_ae h1).inter_open_nonempty U hU hU'
  exact ⟨z, hz, hz'⟩

/-! ### Segments that avoid a small set -/

theorem convex_cube : Convex ℝ cube :=
  ((convex_Icc _ _).prod (convex_Icc _ _)).prod (convex_Icc _ _)

theorem lineMap_mem {x z : E} (hx : x ∈ cube) (hz : z ∈ cube) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    AffineMap.lineMap x z t ∈ cube :=
  convex_cube.lineMap_mem hx hz ht

theorem avoid {F : Set Book} {C : Set (ℕ × E × E)}
    (hC : ∀ z ∈ F, ∃ c ∈ C, ∃ p ∈ cube, p ∈ line[ℝ, c.2.1, c.2.2] ∧ page c.1 p = z)
    {m : ℕ} {x z : E} (hx : x ∈ cube) (hz : z ∈ cube) (hxF : page m x ∉ F)
    (h : ∀ c ∈ C, z ∉ plane x c.2.1 c.2.2) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    page m (AffineMap.lineMap x z t) ∉ F := by
  intro hF
  obtain ⟨c, hc, p, hp, hpc, h1⟩ := hC _ hF
  obtain ⟨rfl, -⟩ := page_eq hp (lineMap_mem hx hz ht) h1
  have ht0 : t ≠ 0 := by
    rintro rfl
    rw [AffineMap.lineMap_apply_zero] at hF
    exact hxF hF
  have hxp : x ∈ plane x c.2.1 c.2.2 := mem_plane x _ _ 0
  have h2 := (plane x c.2.1 c.2.2).smul_vsub_vadd_mem t⁻¹ (line_le_plane x _ _ hpc) hxp hxp
  refine h c hc ?_
  convert h2 using 1
  rw [AffineMap.lineMap_apply, vadd_vsub, smul_smul, inv_mul_cancel₀ ht0, one_smul, vsub_vadd]

/-! ### Arcs of two segments -/

/-- Two consecutive segments. -/
@[expose] def bent (m k : ℕ) (x z y : E) (t : I) : Book :=
  if (t : ℝ) ≤ 1 / 2 then page m (AffineMap.lineMap x z (2 * (t : ℝ)))
  else page k (AffineMap.lineMap z y (2 * (t : ℝ) - 1))

theorem continuous_bent {m k : ℕ} {x z y : E} (h : page m z = page k z) :
    Continuous (bent m k x z y) := by
  refine Continuous.if_le ?_ ?_ continuous_subtypeVal continuous_const fun t ht ↦ ?_
  · exact (continuous_page m).comp (AffineMap.lineMap_continuous.comp (by fun_prop))
  · exact (continuous_page k).comp (AffineMap.lineMap_continuous.comp (by fun_prop))
  · rw [ht]
    norm_num
    exact h

theorem bent_mem {m k : ℕ} {x z y : E} (t : I) :
    (∃ s ∈ Icc (0 : ℝ) 1, bent m k x z y t = page m (AffineMap.lineMap x z s)) ∨
      ∃ s ∈ Icc (0 : ℝ) 1, bent m k x z y t = page k (AffineMap.lineMap y z s) := by
  have h1 := t.property.1
  have h2 := t.property.2
  by_cases ht : (t : ℝ) ≤ 1 / 2
  · exact Or.inl ⟨2 * t, ⟨by linarith, by linarith⟩, ite_eq_left ht⟩
  · refine Or.inr ⟨1 - (2 * t - 1), ⟨by linarith, by linarith⟩, ?_⟩
    rw [AffineMap.lineMap_apply_one_sub]
    exact ite_eq_right ht

theorem bent_injective {m k : ℕ} {x z y : E} (hx : x ∈ cube) (hz : z ∈ cube) (hy : y ∈ cube)
    (hxz : x ≠ z) (hzy : z ≠ y) (h : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Ioc (0 : ℝ) 1,
      page m (AffineMap.lineMap x z s) ≠ page k (AffineMap.lineMap z y t)) :
    Function.Injective (bent m k x z y) := by
  intro s t hst
  have h1 := s.property.1
  have h2 := s.property.2
  have h3 := t.property.1
  have h4 := t.property.2
  by_cases hs : (s : ℝ) ≤ 1 / 2 <;> by_cases ht : (t : ℝ) ≤ 1 / 2
  · rw [bent, bent, ite_eq_left hs, ite_eq_left ht] at hst
    have h5 := (page_eq (lineMap_mem hx hz ⟨by linarith, by linarith⟩)
      (lineMap_mem hx hz ⟨by linarith, by linarith⟩) hst).1
    exact Subtype.ext (by linarith [AffineMap.lineMap_injective ℝ hxz h5])
  · rw [bent, bent, ite_eq_left hs, ite_eq_right ht] at hst
    exact absurd hst (h _ ⟨by linarith, by linarith⟩ _ ⟨by linarith, by linarith⟩)
  · rw [bent, bent, ite_eq_right hs, ite_eq_left ht] at hst
    exact absurd hst.symm (h _ ⟨by linarith, by linarith⟩ _ ⟨by linarith, by linarith⟩)
  · rw [bent, bent, ite_eq_right hs, ite_eq_right ht] at hst
    have h5 := (page_eq (lineMap_mem hz hy ⟨by linarith, by linarith⟩)
      (lineMap_mem hz hy ⟨by linarith, by linarith⟩) hst).1
    exact Subtype.ext (by linarith [AffineMap.lineMap_injective ℝ hzy h5])

/-- All closed parts of two segments are small. -/
theorem small_image {m k : ℕ} {x z y : E} (hx : x ∈ cube) (hz : z ∈ cube) (hy : y ∈ cube)
    (h : Continuous (bent m k x z y)) {A : Set I} (hA : IsClosed A) :
    Small (bent m k x z y '' A) := by
  refine ⟨(hA.isCompact.image h).isClosed, {(m, x, z), (k, y, z)}, by simp, ?_⟩
  rintro _ ⟨t, -, rfl⟩
  rcases bent_mem (m := m) (k := k) (x := x) (z := z) (y := y) t with ⟨s, hs, h1⟩ | ⟨s, hs, h1⟩
  · exact ⟨_, mem_insert _ _, _, lineMap_mem hx hz hs, AffineMap.lineMap_mem_affineSpan_pair _ _ _,
      h1.symm⟩
  · exact ⟨_, mem_insert_of_mem _ rfl, _, lineMap_mem hy hz hs,
      AffineMap.lineMap_mem_affineSpan_pair _ _ _, h1.symm⟩

/-- The interior of the cube. -/
@[expose] def inside : Set E := (Ioo 0 1 ×ˢ Ioo 0 1) ×ˢ Ioo 0 1

theorem isOpen_inside : IsOpen inside := (isOpen_Ioo.prod isOpen_Ioo).prod isOpen_Ioo

theorem inside_nonempty : inside.Nonempty :=
  ⟨((1 / 2, 1 / 2), 1 / 2), by constructor <;> [constructor; skip] <;> constructor <;> norm_num⟩

theorem inside_subset : inside ⊆ cube :=
  prod_mono (prod_mono Ioo_subset_Icc_self Ioo_subset_Icc_self) Ioo_subset_Icc_self

/-- Points outside a small set are the ends of an arc of two segments outside this set. -/
theorem exists_bent {F : Set Book} (hF : Small F) {u v : Book} (hu : u ∉ F) (hv : v ∉ F)
    (huv : u ≠ v) : ∃ m k x z y, x ∈ cube ∧ z ∈ cube ∧ y ∈ cube ∧ page m x = u ∧ page k y = v ∧
      Continuous (bent m k x z y) ∧ Function.Injective (bent m k x z y) ∧
      ∀ t, bent m k x z y t ∉ F := by
  obtain ⟨-, C, hC, hF⟩ := hF
  have key {m k : ℕ} {x z y : E} (hx : x ∈ cube) (hz : z ∈ cube) (hy : y ∈ cube)
      (hxF : page m x ∉ F) (hyF : page k y ∉ F) (h1 : ∀ c ∈ C, z ∉ plane x c.2.1 c.2.2)
      (h2 : ∀ c ∈ C, z ∉ plane y c.2.1 c.2.2) (t : I) : bent m k x z y t ∉ F := by
    rcases bent_mem (m := m) (k := k) (x := x) (z := z) (y := y) t with ⟨s, hs, h⟩ | ⟨s, hs, h⟩
    · rw [h]
      exact avoid hF hx hz hxF h1 hs
    · rw [h]
      exact avoid hF hy hz hyF h2 hs
  have same {m : ℕ} {x y : E} (hx : x ∈ cube) (hy : y ∈ cube) (hxF : page m x ∉ F)
      (hyF : page m y ∉ F) (hxy : x ≠ y) : ∃ z ∈ cube, Continuous (bent m m x z y) ∧
        Function.Injective (bent m m x z y) ∧ ∀ t, bent m m x z y t ∉ F := by
    obtain ⟨z, hz, h1⟩ := exists_generic ((volume.prod volume).prod volume : Measure E)
      (C := insert (Sum.inr ()) (Sum.inl '' (C ×ˢ {x, y})))
      (((hC.prod (toFinite {x, y}).countable).image _).insert _)
      (fun i : ((ℕ × E × E) × E) ⊕ Unit ↦ i.elim (fun c ↦ plane c.2 c.1.2.1 c.1.2.2)
        fun _ ↦ plane x x y)
      (by rintro (c | _) - <;> exact plane_ne_top _ _ _) isOpen_inside inside_nonempty
    have h2 : z ∉ line[ℝ, x, y] := fun h ↦
      h1 _ (mem_insert _ _) (line_le_plane x x y h)
    refine ⟨z, inside_subset hz, continuous_bent rfl, bent_injective hx (inside_subset hz) hy ?_ ?_
      fun s hs t ht h ↦ ?_, key hx (inside_subset hz) hy hxF hyF (fun c hc ↦ ?_) fun c hc ↦ ?_⟩
    · rintro rfl
      exact h2 (left_mem_affineSpan_pair ℝ _ _)
    · rintro rfl
      exact h2 (right_mem_affineSpan_pair ℝ _ _)
    · have h3 := (page_eq (lineMap_mem hx (inside_subset hz) hs)
        (lineMap_mem (inside_subset hz) hy ⟨ht.1.le, ht.2⟩) h).1
      rw [AffineMap.lineMap_apply_module, AffineMap.lineMap_apply_module] at h3
      have h4 : (s - 1 + t) • z = t • y - (1 - s) • x := by
        have h5 : (s - 1 + t) • z = ((1 - s) • x + s • z) - ((1 - t) • z + t • y) +
            (t • y - (1 - s) • x) := by module
        rw [h5, h3, sub_self, zero_add]
      by_cases h5 : s - 1 + t = 0
      · have h6 : 1 - s = t := by linarith
        rw [h5, zero_smul, h6, ← smul_sub] at h4
        exact hxy (sub_eq_zero.mp ((smul_eq_zero.mp h4.symm).resolve_left ht.1.ne')).symm
      · refine h2 ?_
        have h6 : z = AffineMap.lineMap x y (t / (s - 1 + t)) := by
          rw [AffineMap.lineMap_apply_module]
          have h7 : 1 - t / (s - 1 + t) = - (1 - s) / (s - 1 + t) := by
            field_simp
            ring
          rw [h7, ← inv_smul_smul₀ h5 z, h4, div_eq_inv_mul, div_eq_inv_mul]
          module
        rw [h6]
        exact AffineMap.lineMap_mem_affineSpan_pair _ _ _
    · exact h1 (Sum.inl (c, x)) (mem_insert_of_mem _ ⟨(c, x), ⟨hc, by simp⟩, rfl⟩)
    · exact h1 (Sum.inl (c, y)) (mem_insert_of_mem _ ⟨(c, y), ⟨hc, by simp⟩, rfl⟩)
  obtain ⟨m, x, hx, rfl⟩ := exists_page u
  obtain ⟨k, y, hy, rfl⟩ := exists_page v
  have page_zero {p : E} (hp : p.2 = 0) (i j : ℕ) : page i p = page j p := by
    rw [page, page, hp, projIcc_left]
    exact Prod.ext rfl ((CWStar.spoke_zero i).trans (CWStar.spoke_zero j).symm)
  by_cases hx0 : x.2 = 0
  · obtain ⟨z, hz, h1, h2, h3⟩ := same (m := k) hx hy (page_zero hx0 m k ▸ hu) hv fun h ↦
      huv (h ▸ page_zero hx0 m k)
    exact ⟨k, k, x, z, y, hx, hz, hy, page_zero hx0 k m, rfl, h1, h2, h3⟩
  by_cases hy0 : y.2 = 0
  · obtain ⟨z, hz, h1, h2, h3⟩ := same (m := m) hx hy hu (page_zero hy0 k m ▸ hv) fun h ↦
      huv (h ▸ page_zero hy0 m k)
    exact ⟨m, m, x, z, y, hx, hz, hy, rfl, page_zero hy0 m k, h1, h2, h3⟩
  by_cases hmk : m = k
  · subst hmk
    obtain ⟨z, hz, h1, h2, h3⟩ := same hx hy hu hv fun h ↦ huv (h ▸ rfl)
    exact ⟨m, m, x, z, y, hx, hz, hy, rfl, rfl, h1, h2, h3⟩
  obtain ⟨w, hw, h1⟩ := exists_generic (volume.prod volume : Measure (ℝ × ℝ)) (C := C ×ˢ {x, y})
    (hC.prod (toFinite {x, y}).countable) (fun c ↦ trace (plane c.2 c.1.2.1 c.1.2.2))
    (by
      rintro ⟨c, p⟩ ⟨-, hp⟩
      refine trace_ne_top (plane_ne_top _ _ _) (mem_plane p _ _ 0) ?_
      rcases hp with rfl | rfl
      · exact hx0
      · exact hy0)
    (isOpen_Ioo.prod isOpen_Ioo) (U := Ioo (0 : ℝ) 1 ×ˢ Ioo (0 : ℝ) 1)
    ⟨(1 / 2, 1 / 2), by constructor <;> constructor <;> norm_num⟩
  have hz : ((w, 0) : E) ∈ cube :=
    ⟨⟨Ioo_subset_Icc_self hw.1, Ioo_subset_Icc_self hw.2⟩, le_rfl, zero_le_one⟩
  have hy1 : 0 < y.2 := lt_of_le_of_ne hy.2.1 (Ne.symm hy0)
  refine ⟨m, k, x, (w, 0), y, hx, hz, hy, rfl, rfl, continuous_bent (page_zero rfl m k),
    bent_injective hx hz hy (fun h ↦ hx0 (h ▸ rfl)) (fun h ↦ hy0 (h ▸ rfl)) fun s hs t ht h ↦ ?_,
    key hx hz hy hu hv (fun c hc h ↦ h1 (c, x) ⟨hc, by simp⟩ h) fun c hc h ↦
      h1 (c, y) ⟨hc, by simp⟩ h⟩
  obtain ⟨h2, h3⟩ := page_eq (lineMap_mem hx hz hs) (lineMap_mem hz hy ⟨ht.1.le, ht.2⟩) h
  have h4 := h3.resolve_left hmk
  rw [h2, AffineMap.lineMap_apply_module] at h4
  have h5 : (1 - t) * 0 + t * y.2 = 0 := h4
  have h6 := mul_pos ht.1 hy1
  linarith

/-! ### The answer -/

theorem arcConnected {V : Set Coarse} (hV : IsOpen V) : ArcConnectedSpace V := by
  refine ⟨fun u v huv ↦ ?_⟩
  have h0 : Small (toCoarse ⁻¹' Vᶜ) := by
    refine (isClosed_iff.mp hV.isClosed_compl).resolve_left fun h ↦ ?_
    exact (h.symm.subset (mem_univ (u.val : Book))) u.property
  obtain ⟨m, k, x, z, y, hx, hz, hy, h1, h2, h3, h4, h5⟩ := exists_bent h0 (u := u.val) (v := v.val)
    (fun h ↦ h u.property) (fun h ↦ h v.property) fun h ↦ huv (Subtype.ext h)
  have h6 (t : I) : toCoarse (bent m k x z y t) ∈ V := not_not.mp (h5 t)
  have h7 : IsClosedEmbedding fun t ↦ toCoarse (bent m k x z y t) :=
    .of_continuous_injective_isClosedMap (continuous_toCoarse.comp h3) h4 fun A hA ↦
      isClosed_iff.mpr (Or.inr (small_image hx hz hy h3 hA))
  refine ⟨⟨⟨fun t ↦ ⟨_, h6 t⟩, h7.continuous.subtype_mk _⟩, Subtype.ext ?_, Subtype.ext ?_⟩,
    h7.isEmbedding.codRestrict V h6⟩
  · change bent m k x z y 0 = _
    rw [← h1, bent, ite_eq_left (by norm_num)]
    simp
  · change bent m k x z y 1 = _
    rw [← h2, bent, ite_eq_right (by norm_num)]
    norm_num

theorem locallyArcConnected : LocallyArcConnectedSpace Coarse :=
  ⟨fun _ U hU hx ↦ ⟨U, hU, hx, Subset.rfl, arcConnected hU⟩⟩

/-- Countably many nonempty open sets have a common point. -/
theorem exists_common {S : ℕ → Set Coarse} (hS : ∀ n, IsOpen (S n)) (hS' : ∀ n, (S n).Nonempty) :
    ∃ x, ∀ n, x ∈ S n := by
  have h1 (n : ℕ) : Small (toCoarse ⁻¹' (S n)ᶜ) := by
    refine (isClosed_iff.mp (hS n).isClosed_compl).resolve_left fun h ↦ ?_
    obtain ⟨x, hx⟩ := hS' n
    exact (h.symm.subset (mem_univ (x : Book))) hx
  choose _ C hC hCS using h1
  obtain ⟨p, hp, h2⟩ := exists_generic ((volume.prod volume).prod volume : Measure E)
    (countable_iUnion hC) (fun c ↦ plane c.2.1 c.2.1 c.2.2)
    (fun _ _ ↦ plane_ne_top _ _ _) isOpen_inside inside_nonempty
  refine ⟨toCoarse (page 0 p), fun n ↦ ?_⟩
  by_contra h
  obtain ⟨c, hc, q, hq, hqc, h3⟩ := hCS n (page 0 p) h
  obtain ⟨rfl, -⟩ := page_eq hq (inside_subset hp) h3
  exact h2 c (mem_iUnion.mpr ⟨n, hc⟩) (line_le_plane _ _ _ hqc)

/-- The tips of the pages from a given one on. -/
@[expose] def tips (n : ℕ) : Set Coarse := {x | ∃ m ≥ n, x = toCoarse (page m ((0, 0), 1))}

theorem tip_mem : (((0, 0), 1) : E) ∈ cube := by
  constructor <;> [constructor; skip] <;> constructor <;> norm_num

theorem isClosed_tips (n : ℕ) : IsClosed (tips n) := by
  refine isClosed_iff.mpr (Or.inr (small_of_countable ?_ ?_))
  · have h1 : toCoarse ⁻¹' tips n = {(0, 0)} ×ˢ {s | ∃ m ≥ n, s = CWStar.spoke m 1} := by
      ext z
      have h2 (m : ℕ) : page m ((0, 0), 1) = ((0, 0), CWStar.spoke m 1) := by
        rw [page, projIcc_left, projIcc_right]
        rfl
      constructor
      · rintro ⟨m, hm, h⟩
        have h : z = page m ((0, 0), 1) := h
        rw [h, h2]
        exact ⟨rfl, m, hm, rfl⟩
      · rintro ⟨h, m, hm, h'⟩
        exact ⟨m, hm, (Prod.ext (mem_singleton_iff.mp h) h' : z = _).trans (h2 m).symm⟩
    rw [h1]
    refine isClosed_singleton.prod ((CWStar.isClosed_iff _).mpr fun i ↦ ?_)
    have h3 : CWStar.spoke i ⁻¹' {s | ∃ m ≥ n, s = CWStar.spoke m 1} = {t | t = 1 ∧ n ≤ i} := by
      ext t
      constructor
      · rintro ⟨m, hm, h⟩
        obtain ⟨rfl, h4⟩ := spoke_eq h
        exact ⟨rfl, h4.resolve_right one_ne_zero ▸ hm⟩
      · rintro ⟨rfl, h⟩
        exact ⟨i, h, rfl⟩
    rw [h3]
    refine Set.Finite.isClosed ((finite_singleton (1 : I)).subset ?_)
    rintro t ⟨h, -⟩
    exact h
  · refine (countable_range fun m ↦ page m ((0, 0), 1)).mono ?_
    rintro _ ⟨m, -, h⟩
    exact ⟨m, h.symm⟩

theorem not_countablyMetacompact : ¬ CountablyMetacompactSpace Coarse := by
  intro h
  obtain ⟨V, h1, h2, h3, h4⟩ := h.pointFinite_refinement (range fun n ↦ (tips n)ᶜ)
    (countable_range _) (by rintro _ ⟨n, rfl⟩; exact (isClosed_tips n).isOpen_compl) (by
      refine eq_univ_of_forall fun x ↦ ?_
      by_cases hx : x ∈ tips 0
      · obtain ⟨m, -, rfl⟩ := hx
        refine ⟨_, ⟨m + 1, rfl⟩, ?_⟩
        rintro ⟨k, hk, h⟩
        rcases (page_eq tip_mem tip_mem h).2 with h | h
        · omega
        · exact one_ne_zero h
      · exact ⟨_, ⟨0, rfl⟩, hx⟩)
  -- there are only finitely many nonempty members
  have h5 : {v : V | v.val.Nonempty}.Finite := by
    by_contra h5
    have h6 : Infinite {v : V | v.val.Nonempty} := infinite_coe_iff.mpr h5
    let e := Infinite.natEmbedding {v : V | v.val.Nonempty}
    obtain ⟨x, hx⟩ := exists_common (S := fun n ↦ (e n).val.val)
      (fun n ↦ h1 _ (e n).val.property) fun n ↦ (e n).property
    refine infinite_range_of_injective (Subtype.val_injective.comp e.injective)
      ((h3 x).subset ?_)
    rintro _ ⟨n, rfl⟩
    exact hx n
  choose u hu hvu using h4
  have h7 (v : V) : ∃ n, v.val ⊆ (tips n)ᶜ := by
    obtain ⟨n, hn⟩ := hu v.val v.property
    exact ⟨n, by
      have := hvu v.val v.property
      rwa [← hn] at this⟩
  choose N hN using h7
  obtain ⟨M, hM⟩ := (h5.image N).bddAbove
  obtain ⟨v, hv, hx⟩ := h2.symm.subset (mem_univ (toCoarse (page M ((0, 0), 1))))
  exact hN ⟨v, hv⟩ hx ⟨M, hM ⟨⟨v, hv⟩, ⟨_, hx⟩, rfl⟩, rfl⟩

/-- **TBE-OP-11235.** There is a space with the fixed-point property that is locally arc-connected
and not countably metacompact. -/
theorem op11235 : FrontierMined.Curated100Frontier11235 :=
  ⟨Coarse, inferInstance, fixedPointProperty, locallyArcConnected, not_countablyMetacompact⟩

end TopologyByExample.OpenProblems.Resolved.ThickBook
