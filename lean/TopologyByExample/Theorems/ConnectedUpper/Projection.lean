/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedUpper.Section
public import TopologyByExample.Spaces.ClopenTransversalSeed
import Mathlib.Tactic.Linarith

/-!
# Openness of the horizontal projection on the upper strip

A rectangle in the upper domain can lose all surviving heights only at
a jump at least as wide as the chosen vertical interval. The jump widths
form a summable family, leaving just finitely many such coordinates.
The section theorem therefore applies to this projection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.ConnectedUpper

open Conj5ThinSeed ClopenTransversalSeed Conj5CantorCenters

/-- The open upper part of the full seed, omitting the boundary ports. -/
abbrev Upper := ↥(data.strip ∩ data.upperDomain)

instance : PolishSpace Upper := by
  have : PolishSpace Horizontal := isClosed_cantorSet.polishSpace
  exact (data.isGδ_strip.inter data.isOpen_upperDomain.isGδ).polishSpace

/-- Horizontal projection with domain in the open upper region. -/
def horizontal (x : Upper) : Horizontal := x.val.1

lemma continuous_horizontal : Continuous horizontal :=
  continuous_fst.comp continuous_subtypeVal

/-- The upper part includes openly into the unthinned seed. -/
def inclusion (x : Upper) : Space := ⟨x.val, .inr x.property⟩

lemma inclusion_range : range inclusion = (Subtype.val : Space → Ambient) ⁻¹' data.upperDomain := by
  refine Subset.antisymm ?_ (fun x hx ↦ ⟨⟨x.val, carrier_subset_strip x.property, hx⟩, rfl⟩)
  rintro _ ⟨x, rfl⟩
  exact x.property.2

theorem inclusion_open : IsOpenEmbedding inclusion := by
  have he : IsEmbedding inclusion :=
    IsEmbedding.of_comp (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal
      IsEmbedding.subtypeVal
  exact ⟨he, inclusion_range.symm ▸ data.isOpen_upperDomain.preimage continuous_subtypeVal⟩

private lemma upper_point {c : Horizontal} {t : ℝ} (ht : data.upper 0 c < t)
    (hn : t ∉ ⋃ n, {y : ℝ | (c, y) ∈ data.row n}) :
    (c, t) ∈ data.strip ∩ data.upperDomain := by
  refine ⟨fun h ↦ hn ?_, ht⟩
  obtain ⟨n, h, -⟩ := mem_iUnion.mp h
  exact mem_iUnion.mpr ⟨n, h⟩

/-- Every upper fibre contains uncountably many points. -/
theorem uncountable_horizontal (c : Horizontal) : ¬ (horizontal ⁻¹' {c}).Countable := by
  intro h
  apply data.not_countable_vertical_residual c
    (a := data.upper 0 c + 1) (b := data.upper 0 c + 3) (by linarith)
  apply (h.image (fun p : Upper ↦ p.val.2)).mono
  intro t ht
  have hv : data.upper 0 c < t := lt_of_lt_of_le (lt_add_one _) ht.1.1
  exact ⟨⟨(c, t), upper_point hv ht.2⟩, rfl, rfl⟩

theorem onto_horizontal : Surjective horizontal := by
  intro c
  have h : (horizontal ⁻¹' {c}).Nonempty := by
    by_contra hn
    exact uncountable_horizontal c ((not_nonempty_iff_eq_empty.mp hn).symm ▸ countable_empty)
  exact h

/-- Only finitely many horizontal coordinates have any jump as wide as a
given positive number. -/
theorem finite_wide {ε : ℝ} (he : 0 < ε) :
    {c | ∃ n, ε ≤ data.upper n c - data.lower n c}.Finite := by
  obtain ⟨N, hN⟩ := eventually_atTop.1
    (summable_actualWeight.tendsto_atTop_zero.eventually (gt_mem_nhds (half_pos he)))
  refine ((finite_Iio N).image (data.coordinate ∘ Nat.unpair)).subset ?_
  rintro c ⟨n, hn⟩
  have hj : c ∈ range (fun k ↦ data.coordinate (n, k)) := by
    by_contra h
    rw [data.singleton_fiber n c h, sub_self] at hn
    exact he.not_ge hn
  obtain ⟨k, rfl⟩ := hj
  refine ⟨Nat.pair n k, ?_, by rw [comp_apply, Nat.unpair_pair]⟩
  by_contra h
  have hw : actualWeight (Nat.pair n k) < ε / 2 := hN _ (le_of_not_gt h)
  change ε ≤ actualUpper n (centerFamily (n, k)) - actualLower n (centerFamily (n, k)) at hn
  rw [actualUpper_center (n, k), actualLower_center (n, k)] at hn
  dsimp only at hn
  linarith

private lemma residual {a b : ℝ} (hab : a < b) {c : Horizontal}
    (hc : c ∉ {v | ∃ n, b - a ≤ data.upper n v - data.lower n v}) :
    (Icc a b \ ⋃ n, {t : ℝ | (c, t) ∈ data.row n}).Nonempty := by
  by_contra h
  apply not_countable_residual isCompact_Icc isPreconnected_Icc
    (fun hs ↦ hab.ne (hs (left_mem_Icc.mpr hab.le) (right_mem_Icc.mpr hab.le)))
    (fun n ↦ {t : ℝ | (c, t) ∈ data.row n}) _ _ _
    ((not_nonempty_iff_eq_empty.mp h).symm ▸ countable_empty)
  · intro n
    exact (data.compact_band n).isClosed.preimage (continuous_const.prodMk continuous_id)
  · exact fun n m hn ↦ (data.disjoint_band hn).preimage (fun t : ℝ ↦ (c, t))
  · intro n hn
    have ha : (c, a) ∈ data.row n := hn (left_mem_Icc.mpr hab.le)
    have hb : (c, b) ∈ data.row n := hn (right_mem_Icc.mpr hab.le)
    exact hc ⟨n, sub_le_sub hb.2 ha.1⟩

/-- The upper projection is an open map. -/
theorem open_horizontal : IsOpenMap horizontal := by
  intro U hu
  obtain ⟨O, ho, rfl⟩ := isOpen_induced_iff.mp hu
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨⟨⟨c, t⟩, hp⟩, hx, rfl⟩
  obtain ⟨V, W, hv, hw, hcv, htw, hsub⟩ :=
    isOpen_prod_iff.mp (ho.inter data.isOpen_upperDomain) c t ⟨hx, hp.2⟩
  obtain ⟨a, b, ⟨ha, hb⟩, hW⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hw.mem_nhds htw)
  obtain ⟨u, hau, hut⟩ := exists_between ha
  let B := {v | ∃ n, t - u ≤ data.upper n v - data.lower n v}
  have hf : B.Finite := finite_wide (sub_pos.mpr hut)
  have hn : c ∈ (B \ {c})ᶜ := fun h ↦ h.2 rfl
  refine mem_of_superset ((hv.inter (hf.sdiff.isClosed.isOpen_compl)).mem_nhds
    ⟨hcv, hn⟩) ?_
  rintro d ⟨hd, hd'⟩
  by_cases he : d = c
  · subst d
    exact ⟨⟨⟨c, t⟩, hp⟩, hx, rfl⟩
  obtain ⟨z, hz, hr⟩ := residual hut (c := d) (fun h ↦ hd' ⟨h, he⟩)
  have h := hsub (show (d, z) ∈ V ×ˢ W from ⟨hd, hW ⟨hau.trans_le hz.1, hz.2.trans_lt hb⟩⟩)
  exact ⟨⟨(d, z), upper_point h.2 hr⟩, h.1, rfl⟩

/-- An application of the abstract section theorem to the upper projection. -/
theorem exists_upper_section :
    ∃ f : Horizontal → Upper, Continuous f ∧ RightInverse f horizontal := by
  have : CompactSpace Horizontal := isCompact_iff_compactSpace.mp isCompact_cantorSet
  have : ZeroDimensionalSpace Horizontal :=
    (Homeomorph.zeroDimensionalSpace_iff cantorSetHomeomorphNatToBool).mpr inferInstance
  exact exists_section continuous_horizontal open_horizontal onto_horizontal

/-- All of the upper part misses every boundary port. -/
theorem disjoint_marks :
    Disjoint (range inclusion) (range (thinInclusion ∘ data.boundaryPort)) := by
  rw [disjoint_left]
  rintro _ ⟨x, rfl⟩ ⟨k, hk⟩
  have he : data.port (0, k) = x.val := congrArg Subtype.val hk
  have hr : x.val ∈ data.row 0 := he ▸ data.port_mem_row (0, k)
  exact (not_lt_of_ge hr.2) x.property.2

/-- The abstract section theorem gives a compact uncountable clopen transversal
lying entirely above the boundary ports. -/
theorem exists_upper_transversal :
    ∃ K : Set Space, IsCompact K ∧ ¬ K.Countable ∧ Nonempty (Horizontal ≃ₜ K) ∧
      Disjoint K (range (thinInclusion ∘ data.boundaryPort)) ∧
      ∀ U : Set Space, IsClopen U → U.Nonempty → (U ∩ K).Nonempty := by
  obtain ⟨f, hf, hp⟩ := exists_upper_section
  let j := inclusion ∘ f
  have hc : Continuous j := inclusion_open.continuous.comp hf
  have he (c) : projection (j c) = c := hp c
  have hm : IsEmbedding j := IsEmbedding.of_comp hc continuous_projection (by
    rw [show projection ∘ j = id from funext he]
    exact IsEmbedding.id)
  have : CompactSpace Horizontal := isCompact_iff_compactSpace.mp isCompact_cantorSet
  refine ⟨range j, isCompact_range hc, ?_, ⟨hm.toHomeomorph⟩,
    disjoint_marks.mono_left (range_comp_subset_range _ _), ?_⟩
  · intro hk
    obtain ⟨c, -, hn⟩ := exists_cantor_point_avoiding_countable (hk.image projection)
      isOpen_univ ⟨data.coordinate (0, 0), mem_univ _⟩
    exact hn ⟨_, mem_range_self c, he c⟩
  · intro U hu hn
    obtain ⟨x, hx⟩ := hn
    refine ⟨j (projection x), ?_, mem_range_self _⟩
    have h := binary_factor U.boolIndicator ((continuous_boolIndicator_iff_isClopen U).mpr hu)
    apply (U.mem_iff_boolIndicator _).mpr
    rw [h (j _), he, ← h x]
    exact (U.mem_iff_boolIndicator x).mp hx

end TopologyByExample.ConnectedUpper
