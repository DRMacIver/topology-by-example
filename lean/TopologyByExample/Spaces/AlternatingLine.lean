/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Connectedness.Bundle12
import Mathlib.Topology.Order.Separable
import Mathlib.Topology.Order.LeftRightNhds

/-!
# Alternating isolated points and open intervals

Following the idea of Example 2.5 of Piotr Pikul's *Locally Ordered
Topological Spaces*, attach a negative ray at a common accumulation point
of isolated points and intervals. No order on a neighbourhood can keep
both types of points on the side opposite the ray.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.AlternatingLine

/-- Positive isolated points of the subspace. -/
def dot (n : ℕ) : ℝ := (1 / 4 : ℝ) ^ n

/-- The positive open intervals. -/
def bands : Set ℝ := ⋃ n, Ioo (2 * dot n) (3 * dot n)

/-- The negative ray through zero and the two alternating families. -/
def carrier : Set ℝ := Iic 0 ∪ range dot ∪ bands

/-- The subspace topology on this subset of the real line. -/
abbrev Space := ↥carrier

private theorem zero_mem : 0 ∈ carrier := Or.inl (Or.inl le_rfl)

instance : Nontrivial Space :=
  ⟨⟨0, zero_mem⟩, ⟨-1, Or.inl (Or.inl (by norm_num))⟩, by
    intro he
    have := congrArg Subtype.val he
    norm_num at this⟩

/-- The inclusion into the real line. -/
theorem embedding : EmbeddableInRealLine Space := ⟨Subtype.val, IsEmbedding.subtypeVal⟩

private theorem pos (n) : 0 < dot n := by unfold dot; positivity

private theorem separated {n m : ℕ} (h : n < m) : 4 * dot m ≤ dot n := by
  have h' : dot m ≤ dot (n + 1) :=
    pow_le_pow_of_le_one (by norm_num : (0 : ℝ) ≤ 1/4) (by norm_num) h
  have he : dot (n + 1) = dot n * (1/4) := pow_succ _ _
  linarith

private theorem around (n) {t} (ht : t ∈ carrier)
    (h : t ∈ Ioo (7 * dot n / 8) (3 * dot n / 2)) : t = dot n := by
  have hn := pos n
  rcases ht with (h' | ⟨m, rfl⟩) | ht
  · exact (not_le.mpr (by linarith [h.1] : 0 < t) h').elim
  · rcases lt_trichotomy m n with hl | rfl | hl
    · linarith [h.2, separated hl]
    · rfl
    linarith [h.1, separated hl]
  obtain ⟨m, hm⟩ := mem_iUnion.mp ht
  rcases lt_trichotomy m n with hl | rfl | hl
  · linarith [h.2, hm.1, separated hl]
  · linarith [h.2, hm.1]
  linarith [h.1, hm.2, separated hl]

private theorem dot_limit : Tendsto dot atTop (𝓝 0) :=
  tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1/4) (by norm_num)

private theorem band_near {V : Set ℝ} (hv : V ∈ 𝓝 0) : ∃ t ∈ V, t ∈ bands ∧ 0 < t := by
  have h : Tendsto (fun n ↦ 5 / 2 * dot n) atTop (𝓝 0) := by
    simpa using dot_limit.const_mul (5 / 2)
  obtain ⟨n, hn⟩ := (h.eventually hv).exists
  have := pos n
  exact ⟨_, hn, mem_iUnion.mpr ⟨n, by constructor <;> linarith⟩, by linarith⟩

private theorem band_not_dot {t} (ht : t ∈ bands) : t ∉ range dot := by
  obtain ⟨m, hm⟩ := mem_iUnion.mp ht
  rintro ⟨n, rfl⟩
  have := pos n
  rcases lt_trichotomy m n with hl | rfl | hl
  · linarith [hm.1, separated hl]
  · linarith [hm.1]
  linarith [hm.2, separated hl]

variable {Y : Type*} [TopologicalSpace Y] {g : Y → ℝ} {o : Y}

private theorem around_zero (he : IsEmbedding g) (ho : g o = 0) {U : Set Y} (hu : U ∈ 𝓝 o) :
    ∃ V ∈ 𝓝 (0 : ℝ), g ⁻¹' V ⊆ U := by
  rw [he.isInducing.nhds_eq_comap, ho] at hu
  exact hu

private theorem isolated (he : IsEmbedding g) (hr : range g ⊆ carrier)
    {x : Y} (hx : g x ∈ range dot) : IsOpen ({x} : Set Y) := by
  obtain ⟨n, hn⟩ := hx
  have := pos n
  apply he.isInducing.isOpen_iff.mpr
  refine ⟨_, isOpen_Ioo (a := 7 * dot n / 8) (b := 3 * dot n / 2), ?_⟩
  ext y
  constructor
  · exact fun hy ↦ he.injective ((around n (hr (mem_range_self y)) hy).trans hn)
  rintro (rfl : y = x)
  change g y ∈ Ioo _ _
  rw [← hn]
  constructor <;> linarith

variable [LinearOrder Y] [OrderTopology Y]

private theorem segment (he : IsEmbedding g) {a b : ℝ} (hs : Icc a b ⊆ range g)
    {x y z : Y} (hx : g x ∈ Icc a b) (hy : g y ∈ Icc a b)
    (hxz : x ≤ z) (hzy : z ≤ y) : g z ∈ Icc a b := by
  have hc : IsPreconnected (g ⁻¹' Icc a b) := by
    rw [← he.isInducing.isPreconnected_image, image_preimage_eq_of_subset hs]
    exact isPreconnected_Icc
  exact hc.Icc_subset hx hy ⟨hxz, hzy⟩

private theorem no_last (he : IsEmbedding g) {x : Y} (h : range g ∈ 𝓝 (g x))
    {W : Set Y} (hw : W ∈ 𝓝 x) : ∃ y ∈ W, x < y := by
  by_contra! hn
  rw [he.isInducing.nhds_eq_comap] at hw
  obtain ⟨V, hv, hs⟩ := hw
  obtain ⟨a, b, ⟨hax, hxb⟩, hab⟩ := mem_nhds_iff_exists_Ioo_subset.mp (inter_mem h hv)
  obtain ⟨l, hl, hl'⟩ := exists_between hax
  obtain ⟨r, hr, hr'⟩ := exists_between hxb
  obtain ⟨u, hu⟩ := (hab ⟨hl, hl'.trans hxb⟩).1
  obtain ⟨v, hv'⟩ := (hab ⟨hax.trans hr, hr'⟩).1
  subst l r
  have u_le := hn u (hs (hab ⟨hl, hl'.trans hxb⟩).2)
  have v_le := hn v (hs (hab ⟨hax.trans hr, hr'⟩).2)
  rcases le_total u v with h | h
  · have hsub : Icc (g u) (g x) ⊆ range g :=
      fun _ hz ↦ (hab ⟨hl.trans_le hz.1, hz.2.trans_lt hxb⟩).1
    exact hr.not_ge (segment he hsub (left_mem_Icc.mpr hl'.le)
      (right_mem_Icc.mpr hl'.le) h v_le).2
  have hsub : Icc (g x) (g v) ⊆ range g :=
    fun _ hz ↦ (hab ⟨hax.trans_le hz.1, hz.2.trans_lt hr'⟩).1
  exact hl'.not_ge (segment he hsub (right_mem_Icc.mpr hr.le)
    (left_mem_Icc.mpr hr.le) h u_le).1

private theorem few (he : IsEmbedding g) (ho : g o = 0) {z s : Y} (hz : o < z) :
    {x ∈ Icc z s | g x ∈ range dot}.Finite := by
  obtain ⟨V, hv, hs⟩ := around_zero he ho (isOpen_Iio.mem_nhds hz)
  obtain ⟨N, hn⟩ := eventually_atTop.mp (dot_limit.eventually hv)
  apply (((finite_lt_nat N).image dot).preimage he.injective.injOn).subset
  rintro x ⟨hx, n, h⟩
  refine ⟨n, show n < N from lt_of_not_ge fun hh ↦ ?_, h⟩
  exact hx.1.not_gt (hs (show g x ∈ V by rw [← h]; exact hn _ hh))

private theorem impossible (he : IsEmbedding g) (ho : g o = 0) (hr : range g ⊆ carrier)
    {V : Set ℝ} (hv : IsOpen V) (hv' : 0 ∈ V) (hsub : V ∩ carrier ⊆ range g)
    {a : Y} (ha : a < o) (ha' : g a < 0) (hseg : Icc (g a) 0 ⊆ range g) : False := by
  obtain ⟨W, ⟨⟨hw, hconv⟩, how⟩, hW⟩ := (nhds_basis_isOpen_ordConnected o).mem_iff.mp
    (((hv.preimage he.continuous).inter (isOpen_Ioi (a := a))).mem_nhds
      (show o ∈ g ⁻¹' V ∩ Ioi a from ⟨show g o ∈ V from ho.symm ▸ hv', ha⟩))
  have above (x) (hx : x ∈ W) (hp : 0 < g x) : o < x := by
    by_contra! h
    exact hp.not_ge (segment he hseg (left_mem_Icc.mpr ha'.le)
      (show g o ∈ Icc (g a) 0 by rw [ho]; exact right_mem_Icc.mpr ha'.le)
      (show a < x from (hW hx).2).le h).2
  have cover (U : Set Y) (hu : U ∈ 𝓝 o) :
      ∃ T ∈ 𝓝 (0 : ℝ), ∀ t ∈ T, t ∈ carrier → ∃ y ∈ U, g y = t := by
    obtain ⟨A, hA, hA'⟩ := around_zero he ho hu
    refine ⟨_, inter_mem (hv.mem_nhds hv') hA, fun t ht ht' ↦ ?_⟩
    obtain ⟨y, hy⟩ := hsub ⟨ht.1, ht'⟩
    exact ⟨y, hA' (show g y ∈ A from hy.symm ▸ ht.2), hy⟩
  obtain ⟨A, hA, hA'⟩ := cover W (hw.mem_nhds how)
  obtain ⟨n, hn⟩ := (dot_limit.eventually hA).exists
  obtain ⟨s, hs, hgs⟩ := hA' _ hn (Or.inl (Or.inr (mem_range_self n)))
  have hos := above s hs (hgs.symm ▸ pos n)
  obtain ⟨B, hB, hB'⟩ := cover (W ∩ Iio s) ((hw.inter isOpen_Iio).mem_nhds ⟨how, hos⟩)
  obtain ⟨r, hrB, hband, hrpos⟩ := band_near hB
  obtain ⟨z, ⟨hz, hzs⟩, hgz⟩ := hB' _ hrB (Or.inr hband)
  have hoz := above z hz (hgz.symm ▸ hrpos)
  obtain ⟨t, ⟨⟨hzt, hts⟩, ht⟩, hfirst⟩ := (few he ho hoz).exists_minimal
    ⟨s, ⟨(show z < s from hzs).le, le_rfl⟩, n, hgs.symm⟩
  have hzt' : z < t :=
    lt_of_le_of_ne hzt fun heq ↦ band_not_dot hband (hgz ▸ (heq.symm ▸ ht : g z ∈ range dot))
  obtain ⟨p, hpt, hgap⟩ := (nhdsLT_basis_of_exists_lt ⟨z, hzt'⟩).mem_iff.mp
    (mem_nhdsWithin_of_mem_nhds ((isolated he hr ht).mem_nhds (mem_singleton t)))
  have last (x) (hx : x < t) : x ≤ p := by
    by_contra! h
    exact hx.ne (hgap ⟨h, hx⟩)
  have hzp := last z hzt'
  have hp : p ∈ W := hconv.out hz hs ⟨hzp, hpt.le.trans hts⟩
  have hp0 : g p ≠ 0 := fun h ↦ (hoz.trans_le hzp).ne' (he.injective (h.trans ho.symm))
  have hpn : g p ∉ range dot :=
    fun h ↦ hpt.not_ge (hfirst ⟨⟨hzp, hpt.le.trans hts⟩, h⟩ hpt.le)
  have hint : carrier ∈ 𝓝 (g p) := by
    rcases hr (mem_range_self p) with (h | h) | h
    · exact mem_of_superset (isOpen_Iio.mem_nhds (lt_of_le_of_ne h hp0))
        (fun _ h ↦ Or.inl (Or.inl (le_of_lt h)))
    · exact (hpn h).elim
    exact mem_of_superset ((isOpen_iUnion fun _ ↦ isOpen_Ioo).mem_nhds h) subset_union_right
  obtain ⟨y, hy, hpy⟩ := no_last he
    (mem_of_superset (inter_mem (hv.mem_nhds (hW hp).1) hint) hsub)
    (isOpen_Iio.mem_nhds hpt)
  exact hpy.not_ge (last y hy)

omit [LinearOrder Y] [OrderTopology Y] in
private theorem forbid (he : IsEmbedding g) (ho : g o = 0) (hr : range g ⊆ carrier)
    {V : Set ℝ} (hv : V ∈ 𝓝 0) (hsub : V ∩ carrier ⊆ range g)
    (ord : LinearOrder Y) (hord : @OrderTopology Y _ ord.toPreorder) : False := by
  obtain ⟨l, r, ⟨hl, hr'⟩, hh⟩ := mem_nhds_iff_exists_Ioo_subset.mp hv
  obtain ⟨s, hs, hs'⟩ := exists_between hl
  have hseg : Icc s 0 ⊆ range g := by
    intro t ht
    exact hsub ⟨hh ⟨hs.trans_le ht.1, ht.2.trans_lt hr'⟩, Or.inl (Or.inl ht.2)⟩
  have sub : Ioo l r ∩ carrier ⊆ range g := (inter_subset_inter_left _ hh).trans hsub
  obtain ⟨a, ha⟩ := hseg (left_mem_Icc.mpr hs'.le)
  subst s
  rcases lt_or_gt_of_ne (show a ≠ o from fun h ↦ hs'.ne ((congrArg g h).trans ho)) with h | h
  · exact impossible he ho hr isOpen_Ioo ⟨hl, hr'⟩ sub h hs' hseg
  exact impossible (Y := Yᵒᵈ) (g := g) he ho hr isOpen_Ioo ⟨hl, hr'⟩ sub h hs' hseg

/-- The origin has no linearly orderable neighbourhood. -/
theorem not_locallyOrderable : ¬ LocallyOrderableSpace Space := by
  intro h
  obtain ⟨U, hu, ord, hord⟩ := h.out ⟨0, zero_mem⟩
  have hh := mem_of_mem_nhds hu
  rw [IsInducing.subtypeVal.nhds_eq_comap] at hu
  obtain ⟨V, hv, hsub⟩ := hu
  let g : U → ℝ := fun x ↦ x.val.val
  refine forbid (g := g) (o := ⟨_, hh⟩)
    (IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal) rfl ?_ hv ?_ ord hord
  · exact range_subset_iff.mpr fun x ↦ x.val.property
  intro t ht
  exact ⟨⟨⟨t, ht.2⟩, hsub ht.1⟩, rfl⟩

end TopologyByExample.AlternatingLine
