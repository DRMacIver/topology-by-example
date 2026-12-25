/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Resolved.TieLimit
import Mathlib.Tactic

/-!
# A minimal monotone map onto an interval from a continuum which is not irreducible

Mohler and Ward asked in the Houston Problem Book (Problem 101) whether a metric continuum `M` is
irreducible if it has a monotone map onto `[0, 1]` which is not monotone and onto on any proper
closed subset. The answer is negative; it was given by P. Minc (*Topology and its Applications*
157 (2010), 2136–2140). The example here is built independently of that paper. It is a limit of
arcs with ties: an arc carries a nowhere monotone function `φ`, and at every stage the points with
nearly the same value of `φ` are tied together by short sets on which `φ` still oscillates. In the
limit the fibres of the time function are connected and no proper closed subset has this property,
while the arc with two fibres is a proper subcontinuum through any two given points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.MinimalMonotone

open NowhereMonotone TieStage TieLimit

/-- A connected set of times has a connected preimage under a monotone map of a closed set. -/
private theorem isPreconnected_of_isMonotoneMap {M : Set Seq} (hM : IsCompact M) {f : Seq → ℝ}
    {D : Set M} (hD : IsClosed D) (g : D → unitInterval) (hg : IsMonotoneMap g)
    (hgf : ∀ d, (g d : ℝ) = f d.val.val) {c e : ℝ} (hc : 0 ≤ c) (hce : c ≤ e) (he : e ≤ 1) :
    IsPreconnected (Subtype.val '' D ∩ f ⁻¹' Icc c e) := by
  have : CompactSpace M := isCompact_iff_compactSpace.1 hM
  have : CompactSpace D := isCompact_iff_compactSpace.1 hD.isCompact
  have h1 : IsConnected (g ⁻¹' Icc ⟨c, hc, hce.trans he⟩ ⟨e, hc.trans hce, he⟩) :=
    (hg.1.isClosedMap.isQuotientMap hg.1 hg.2.1).isCoinducing.isConnected_preimage_of_isClosed
      hg.2.2 isClosed_Icc ⟨⟨_, left_mem_Icc.2 hce⟩, isPreconnected_Icc⟩
  convert! (h1.isPreconnected.image Subtype.val continuous_subtypeVal.continuousOn).image
    Subtype.val continuous_subtypeVal.continuousOn using 1
  ext x
  constructor
  · rintro ⟨⟨y, hy, rfl⟩, h⟩
    refine ⟨y, ⟨⟨y, hy⟩, ?_, rfl⟩, rfl⟩
    have h2 := hgf ⟨y, hy⟩
    exact ⟨show c ≤ (g ⟨y, hy⟩ : ℝ) from h2 ▸ h.1, show (g ⟨y, hy⟩ : ℝ) ≤ e from h2 ▸ h.2⟩
  · rintro ⟨_, ⟨y, h, rfl⟩, rfl⟩
    refine ⟨⟨_, y.property, rfl⟩, ?_⟩
    have h2 := hgf y
    exact ⟨show c ≤ f y.val.val from h2 ▸ h.1, show f y.val.val ≤ e from h2 ▸ h.2⟩

/-- Three disjoint intervals: one of them misses two given numbers. -/
private theorem exists_interval (u v : ℝ) :
    ∃ a b : ℝ, 0 ≤ a ∧ a < b ∧ b ≤ 1 ∧ u ∉ Icc a b ∧ v ∉ Icc a b := by
  by_contra! h
  have h1 := h 0 (1 / 5) (by norm_num) (by norm_num) (by norm_num)
  have h2 := h (2 / 5) (3 / 5) (by norm_num) (by norm_num) (by norm_num)
  have h3 := h (4 / 5) 1 (by norm_num) (by norm_num) (by norm_num)
  simp only [mem_Icc] at h1 h2 h3
  by_cases u1 : 0 ≤ u ∧ u ≤ 1 / 5
  · have := h2 (by intro h; linarith [u1.2, h.1])
    have := h3 (by intro h; linarith [u1.2, h.1])
    linarith [this.1, (h2 (by intro h; linarith [u1.2, h.1])).2]
  · have hv := h1 u1
    by_cases u2 : 2 / 5 ≤ u ∧ u ≤ 3 / 5
    · have := h3 (by intro h; linarith [u2.2, h.1])
      linarith [this.1, hv.2]
    · linarith [(h2 u2).1, hv.2]

/-- Houston Problem 101 has a negative answer: a metric continuum with a monotone map onto
`[0, 1]` which is minimal in the sense that no proper closed subset is mapped monotonically onto
`[0, 1]` need not be irreducible. -/
public theorem op3614 :
    ¬ HoustonAndNadlerContinua.MohlerWardMinimalMonotoneToIntervalIrreducible := by
  intro H
  obtain ⟨φ, M, f, hφ, hd, h01, hM, hf, hf01, harc, hcon, hmin⟩ := exists_limit_space
  have hcs : CompactSpace M := isCompact_iff_compactSpace.1 hM
  have honto {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : ∃ s ∈ Icc (0 : ℝ) 1, φ s = t := by
    rwa [← h01] at ht
  have hMc : IsPreconnected M := by
    have := hcon 0 1
    rwa [inter_eq_left.2 hf01] at this
  have h0 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  have h1 : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
  have hne : M.Nonempty := ⟨_, (harc 0 h0).1⟩
  have hnt : Nontrivial M := by
    obtain ⟨s, hs, hs'⟩ := honto h0
    obtain ⟨t, ht, ht'⟩ := honto h1
    refine ⟨⟨_, (harc s hs).1⟩, ⟨_, (harc t ht).1⟩, fun h ↦ ?_⟩
    have := congrArg (fun x : M ↦ f x) h
    simp only [(harc s hs).2, (harc t ht).2, hs', ht'] at this
    exact zero_ne_one this
  let F : M → unitInterval := fun x ↦ ⟨f x, hf01 x.property⟩
  have hF : Continuous F := (continuousOn_iff_continuous_domRestrict.1 hf).subtype_mk _
  have hFs : Function.Surjective F := fun t ↦ by
    obtain ⟨s, hs, hs'⟩ := honto t.property
    exact ⟨⟨_, (harc s hs).1⟩, Subtype.ext ((harc s hs).2.trans hs')⟩
  have hmono : IsMonotoneMap F := by
    refine ⟨hF, hFs, fun t ↦ ⟨hFs t, ?_⟩⟩
    rw [← IsInducing.subtypeVal.isPreconnected_image]
    convert! hcon t t using 1
    ext x
    rw [Icc_self]
    exact ⟨by rintro ⟨y, hy, rfl⟩; exact ⟨y.property, congrArg Subtype.val hy⟩,
      fun h ↦ ⟨⟨x, h.1⟩, Subtype.ext h.2, rfl⟩⟩
  obtain ⟨p, q, -, hirr⟩ := H M F ⟨⟨hnt, hcs, isConnected_iff_connectedSpace.1 ⟨hne, hMc⟩,
    inferInstance⟩, inferInstance⟩ hmono fun D hD hDne hDs hDm ↦ hDne <| by
      have key := hmin (Subtype.val '' D) (by rintro _ ⟨x, -, rfl⟩; exact x.property)
        (hD.isCompact.image continuous_subtypeVal).isClosed
        (fun c e hc hce he ↦ isPreconnected_of_isMonotoneMap hM hD _ hDm (fun _ ↦ rfl) hc hce he)
        (fun t ht ↦ by
          obtain ⟨x, hx, hxt⟩ : (⟨t, ht⟩ : unitInterval) ∈ F '' D := hDs ▸ mem_univ _
          exact ⟨x, ⟨x, hx, rfl⟩, congrArg Subtype.val hxt⟩)
      refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨y, hy, hyx⟩ : x.val ∈ Subtype.val '' D := by
        rw [key]; exact x.property
      rwa [Subtype.ext hyx] at hy
  -- the arc with two fibres
  let A : Set Seq := arc φ '' Icc 0 1
  have hAM : A ⊆ M := by rintro _ ⟨s, hs, rfl⟩; exact (harc s hs).1
  have hA : IsPreconnected A := isPreconnected_Icc.image _ (continuous_arc hφ).continuousOn
  let B (x : M) : Set Seq := M ∩ f ⁻¹' Icc (f x) (f x)
  have hBcl (x : M) : IsClosed (B x) :=
    hf.preimage_isClosed_of_isClosed hM.isClosed isClosed_Icc
  have hB (x : M) : ∃ z ∈ A, z ∈ B x := by
    obtain ⟨s, hs, hs'⟩ := honto (hf01 x.property)
    refine ⟨_, ⟨s, hs, rfl⟩, (harc s hs).1, ?_⟩
    change f (arc φ s) ∈ Icc (f x) (f x)
    rw [(harc s hs).2, hs']; exact ⟨le_rfl, le_rfl⟩
  let K : Set Seq := (A ∪ B p) ∪ B q
  have hKM : K ⊆ M := union_subset (union_subset hAM inter_subset_left) inter_subset_left
  have hKc : IsPreconnected K := by
    obtain ⟨z, hz, hz'⟩ := hB p
    obtain ⟨w, hw, hw'⟩ := hB q
    exact (hA.union z hz hz' (hcon _ _)).union w (Or.inl hw) hw' (hcon _ _)
  have hKcl : IsClosed K :=
    (((isCompact_Icc.image (continuous_arc hφ)).isClosed).union (hBcl p)).union (hBcl q)
  have hKu := hirr (Subtype.val ⁻¹' K) (hKcl.preimage continuous_subtypeVal).isCompact
    ⟨⟨p, Or.inl (Or.inr ⟨p.property, le_rfl, le_rfl⟩)⟩, by
      rw [← IsInducing.subtypeVal.isPreconnected_image, image_preimage_eq_of_subset
        (by rwa [Subtype.range_coe])]
      exact hKc⟩ (by
      rintro x (rfl | rfl)
      · exact Or.inl (Or.inr ⟨x.property, le_rfl, le_rfl⟩)
      · exact Or.inr ⟨x.property, le_rfl, le_rfl⟩)
  obtain ⟨a, b, ha, hab, hb, hpab, hqab⟩ := exists_interval (f p) (f q)
  obtain ⟨η, hη, Hs⟩ := exists_no_section hφ hd hab
  refine Hs M f (fun x ↦ (x 0).1) (by fun_prop) (fun x hx ↦ ?_) (fun c e _ _ _ ↦ hcon c e)
    fun t ht ↦ ?_
  · have hxA : x ∈ A := by
      have hxK : (⟨x, hx.1⟩ : M) ∈ Subtype.val ⁻¹' K := hKu ▸ mem_univ _
      rcases hxK with (h | h) | h
      · exact h
      · exact absurd (le_antisymm h.2.2 h.2.1 ▸ hx.2) hpab
      · exact absurd (le_antisymm h.2.2 h.2.1 ▸ hx.2) hqab
    obtain ⟨s, hs, rfl⟩ := hxA
    refine ⟨hs, ?_⟩
    change |φ s - f (arc φ s)| ≤ η
    rw [(harc s hs).2, sub_self, abs_zero]; exact hη.le
  · obtain ⟨s, hs, hs'⟩ := honto ⟨ha.trans ht.1, ht.2.trans hb⟩
    exact ⟨_, (harc s hs).1, (harc s hs).2.trans hs'⟩

end TopologyByExample.OpenProblems.Resolved.MinimalMonotone
