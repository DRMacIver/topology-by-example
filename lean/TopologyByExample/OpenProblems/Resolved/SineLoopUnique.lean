/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SineLoopPoints
import all TopologyByExample.OpenProblems.Resolved.SineLoopCells
import TopologyByExample.OpenProblems.Resolved.SineLoopList
import TopologyByExample.OpenProblems.Resolved.NiceSets
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import Mathlib.Analysis.Convex.Topology
import Mathlib.Tactic

/-!
# The sine loop is determined by its hyperspace of subcontinua

A continuum `Y` whose hyperspace of subcontinua is homeomorphic to that of the sine loop is
homeomorphic to a subcontinuum of the sine loop, and the homeomorphism of the hyperspaces can be
chosen such that it fixes the points of this subcontinuum. We exclude the proper subcontinua: those
which do not contain a final part of the ray are locally connected, and the others are excluded by
the three-cells in the hyperspaces.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.SineLoop

open Hyperspaces

/-- A continuous injection of the hyperspace onto the hyperspace of a subcontinuum `A` which fixes
the points of `A`. -/
structure Fixing (A : Set Loop) (H : SubcontinuumHyperspace Loop → SubcontinuumHyperspace Loop) :
    Prop where
  continuous : Continuous H
  injective : Function.Injective H
  subset : ∀ K, (H K).val.val ⊆ A
  fix : ∀ x ∈ A, H (sing x) = sing x
  surj : ∀ L : SubcontinuumHyperspace Loop, L.val.val ⊆ A → ∃ K, H K = L

theorem mem_type {L : SubcontinuumHyperspace Loop} (h : (∀ x ∈ L.val.val, At 1 x) ∨
    ∀ x ∈ L.val.val, ¬ At 1 x) : L ∈ cSeg '' PSeg ∨
      ∃ p : ℝ × ℝ, 0 < p.1 ∧ p.1 ≤ p.2 ∧ p.2 < 1 ∧ L = cRay p := by
  have h0 : ∀ β : ℝ, β ∈ Ioo (0 : ℝ) 1 → ∀ s, phi β ∈ L.val.val → bar s ∈ L.val.val → False := by
    intro β hβ s h1 h2
    rcases h with h | h
    · exact not_at_one hβ (h _ h1)
    · exact h _ h2 (at_one_bar s)
  rcases cases_hyper L with ⟨p, hp, rfl⟩ | ⟨p, h4, h5, h6, rfl⟩ | ⟨p, hp, h4, h5, rfl⟩ |
    ⟨p, h4, h5, h6, rfl⟩ | h1
  · exact Or.inl ⟨p, hp, rfl⟩
  · exact Or.inr ⟨p, h4, h5, h6, rfl⟩
  · rw [cExt_val hp] at h0
    exact (h0 p.2.2 ⟨h4, h5⟩ 0 (Or.inr (mem_ray ⟨h4.le, h5⟩ ⟨h4.le, le_rfl⟩))
      (Or.inl (bar_mem_seg ⟨by norm_num, zero_le_one⟩ ⟨hp.1.2, hp.2.1.1⟩))).elim
  · rw [cTwo_val ⟨h4, h5.le, h6.le⟩] at h0
    exact (h0 p.2 ⟨h4.trans_lt h5, h6⟩ 0 (Or.inr (mem_ray ⟨h4.trans h5.le, h6⟩ ⟨le_rfl, h6.le⟩))
      (Or.inr ⟨1, ⟨h6.le, le_rfl⟩, at_one_bar 0⟩)).elim
  · rw [h1] at h0
    exact (h0 (1 / 2) (by norm_num) 0 (mem_univ _) (mem_univ _)).elim

theorem cExt_zero : cExt (0, 0, 0) = sing (bar 0) := by
  have hp : ((0 : ℝ), (0 : ℝ), (0 : ℝ)) ∈ PExt :=
    ⟨⟨by norm_num, le_rfl⟩, ⟨le_rfl, zero_le_one⟩, le_rfl, zero_le_one⟩
  refine ext_val ?_
  rw [cExt_val hp]
  have h0 : height (bar 0) = 0 := height_bar ⟨by norm_num, zero_le_one⟩
  refine subset_antisymm ?_ (singleton_subset_iff.2 (Or.inl (bar_mem_seg ⟨by norm_num,
    zero_le_one⟩ ⟨le_rfl, le_rfl⟩)))
  rintro x (hx | ⟨β, hβ, hx⟩)
  · exact eq_of_height hx.1 (at_one_bar 0) (h0.symm ▸ le_antisymm hx.2.2 hx.2.1)
  · have h1 : β = 0 := le_antisymm hβ.2 hβ.1
    subst h1
    exact ((at_iff ⟨le_rfl, one_pos⟩ x).1 hx).trans phi_zero

/-- The first exceptional case: the initial part of the ray is missing. -/
theorem not_fixing_tail {b : ℝ} (hb0 : 0 < b) (hb1 : b < 1)
    {H : SubcontinuumHyperspace Loop → SubcontinuumHyperspace Loop}
    (hH : Fixing (ray 0 0 ∪ ray b 1) H) : False := by
  have hbar : ∀ x : Loop, At 1 x → x ∈ ray 0 0 ∪ ray b 1 := fun x hx ↦
    Or.inr ⟨1, ⟨hb1.le, le_rfl⟩, hx⟩
  let 𝒪 : Set (SubcontinuumHyperspace Loop) := {L | L.val.val ⊆ {x | height x < 1}}
  have h𝒪 : IsOpen 𝒪 := (isOpen_subset (isOpen_lt continuous_height continuous_const)).preimage
    continuous_subtypeVal
  have h1 : H ⁻¹' 𝒪 ∈ 𝓝 (cExt (0, 0, 0)) := by
    refine (h𝒪.preimage hH.continuous).mem_nhds ?_
    change H (cExt (0, 0, 0)) ∈ 𝒪
    rw [cExt_zero, hH.fix _ (hbar _ (at_one_bar 0))]
    refine singleton_subset_iff.2 (?_ : height (bar 0) < 1)
    rw [height_bar ⟨by norm_num, zero_le_one⟩]
    exact one_pos
  obtain ⟨f, hf, hfi, h2⟩ := exists_three le_rfl (show (0 : ℝ) < 1 / 2 by norm_num) (by norm_num)
    ⟨le_rfl, by norm_num⟩ h1
  refine not_injective_three (hH.continuous.comp hf) (fun x ↦ mem_type ?_)
    (hH.injective.comp hfi)
  set L := H (f x) with hL
  have h3 : L.val.val ⊆ {x | height x < 1} := (h2 x).1
  have h4 : L.val.val ⊆ ray 0 0 ∪ ray b 1 := hH.subset _
  by_contra! hn
  obtain ⟨⟨y, hy, hy1⟩, z, hz, hz1⟩ := hn
  obtain ⟨β, hβ⟩ := exists_at y
  have hβ1 : β < 1 := hβ.mem.2.lt_of_ne fun h ↦ hy1 (h ▸ hβ)
  have hyβ : y = phi β := (at_iff ⟨hβ.mem.1, hβ1⟩ y).1 hβ
  have hβ0 : 0 < β := hβ.mem.1.lt_of_ne fun h ↦ hy1 (by
    rw [hyβ, ← h, phi_zero]
    exact at_one_bar 0)
  obtain ⟨u, v, hu, -, huv, hv, hwu, -, -, -⟩ := exists_sweep hβ1 (c := 1) (d := 1) (by norm_num)
    le_rfl le_rfl
  have hc : phi (b / 2) ∉ L.val.val := by
    intro h5
    have h6 : b / 2 ∈ Ioo (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
    rcases h4 h5 with h7 | h7
    · linarith [((phi_mem_ray_iff h6).1 h7).2]
    · linarith [((phi_mem_ray_iff h6).1 h7).1]
  have hd : phi u ∉ L.val.val := by
    intro h5
    have h6 : height (phi u) < 1 := h3 h5
    rw [height_phi ⟨(hβ0.trans hu).le, huv.trans_lt hv⟩, hwu] at h6
    exact lt_irrefl _ h6
  have hβb : b / 2 < β := by
    rcases h4 (hyβ ▸ hy) with h7 | h7
    · linarith [((phi_mem_ray_iff ⟨hβ0, hβ1⟩).1 h7).2]
    · linarith [((phi_mem_ray_iff ⟨hβ0, hβ1⟩).1 h7).1]
  obtain ⟨γ, hγ, h8⟩ := trap L.property.isPreconnected (by linarith) (huv.trans_lt hv) hc hd
    ⟨hβb, hu⟩ (hyβ ▸ hy) z hz
  exact not_at_one ⟨by linarith [hγ.1], hγ.2.trans (huv.trans_lt hv)⟩ (h8 ▸ hz1)

/-- The second exceptional case: an inner arc of the ray is missing. -/
theorem not_fixing_two {a b : ℝ} (ha : 0 < a) (hab : a < b) (hb1 : b < 1)
    {H : SubcontinuumHyperspace Loop → SubcontinuumHyperspace Loop}
    (hH : Fixing (ray 0 a ∪ ray b 1) H) : False := by
  have ha1 : a < 1 := hab.trans hb1
  obtain ⟨t₁, hat, htb⟩ := exists_between hab
  have ht0 : 0 < t₁ := ha.trans hat
  have ht1 : t₁ < 1 := htb.trans hb1
  have hbar : ∀ x : Loop, At 1 x → x ∈ ray 0 a ∪ ray b 1 := fun x hx ↦
    Or.inr ⟨1, ⟨hb1.le, le_rfl⟩, hx⟩
  let O : Set Loop := {x | ∃ γ ∈ Ioo 0 t₁, x = phi γ}
  have hO : IsOpen O := isOpen_ray le_rfl ht1.le
  let 𝒪 : Set (SubcontinuumHyperspace Loop) := {L | L.val.val ⊆ O}
  have h𝒪 : IsOpen 𝒪 := (isOpen_subset hO).preimage continuous_subtypeVal
  let 𝒞 : Set (SubcontinuumHyperspace Loop) := {L | L.val.val ⊆ ray 0 t₁}
  have h𝒞 : IsClosed 𝒞 := (isClosed_subset (isClosed_ray 0 t₁)).preimage continuous_subtypeVal
  have h𝒪𝒞 : 𝒪 ⊆ 𝒞 := by
    intro L hL x hx
    obtain ⟨γ, hγ, rfl⟩ := hL hx
    exact mem_ray ⟨hγ.1.le, hγ.2.trans ht1⟩ ⟨hγ.1.le, hγ.2.le⟩
  let P : Set (SubcontinuumHyperspace Loop) := (fun t ↦ H (sing (phi t))) '' Icc a b
  have hP : IsPreconnected P := isPreconnected_Icc.image _
    (hH.continuous.comp_continuousOn (continuous_sing.comp_continuousOn
    (continuousOn_phi.mono fun t (ht : t ∈ Icc a b) ↦ (ht.2.trans_lt hb1 : t < 1))))
  have hphia : phi a ∈ ray 0 a ∪ ray b 1 := Or.inl (mem_ray ⟨ha.le, ha1⟩ ⟨ha.le, le_rfl⟩)
  have hphib : phi b ∈ ray 0 a ∪ ray b 1 :=
    Or.inr (mem_ray ⟨(ha.trans hab).le, hb1⟩ ⟨le_rfl, hb1.le⟩)
  obtain ⟨t, ht, htC, htO⟩ : ∃ t ∈ Icc a b, H (sing (phi t)) ∈ 𝒞 ∧ H (sing (phi t)) ∉ 𝒪 := by
    by_contra! hn
    have h1 : P ⊆ 𝒪 ∪ 𝒞ᶜ := by
      rintro _ ⟨t, ht, rfl⟩
      by_cases h2 : H (sing (phi t)) ∈ 𝒞
      · exact Or.inl (hn t ht h2)
      · exact Or.inr h2
    have h2 := hP.subset_left_of_subset_union h𝒪 h𝒞.isOpen_compl
      (disjoint_compl_right_iff_subset.2 h𝒪𝒞) h1 ⟨_, ⟨a, ⟨le_rfl, hab.le⟩, rfl⟩, by
        dsimp only
        rw [hH.fix _ hphia]
        exact singleton_subset_iff.2 ⟨a, ⟨ha, hat⟩, rfl⟩⟩
    have h3 : H (sing (phi b)) ∈ 𝒞 := h𝒪𝒞 (h2 ⟨b, ⟨hab.le, le_rfl⟩, rfl⟩)
    rw [hH.fix _ hphib] at h3
    have h4 := (phi_mem_ray_iff ⟨ha.trans hab, hb1⟩).1 (h3 rfl)
    exact absurd htb h4.2.not_gt
  have ht01 : t ∈ Ioo (0 : ℝ) 1 := ⟨ha.trans_le ht.1, ht.2.trans_lt hb1⟩
  -- the set where the path leaves the arcs of the initial part
  obtain ⟨s, hs0, hsa, hs⟩ : ∃ s, 0 < s ∧ s ≤ a ∧ H (sing (phi t)) = cExt (0, 0, s) := by
    set L := H (sing (phi t)) with hL
    have h1 : L.val.val ⊆ ray 0 a := by
      intro x hx
      rcases hH.subset _ hx with h2 | ⟨γ, hγ, h2⟩
      · exact h2
      · obtain ⟨δ, hδ, h3⟩ := htC hx
        have hδ1 : δ < 1 := hδ.2.trans_lt ht1
        rcases hδ.1.eq_or_lt with rfl | h4
        · exact ⟨0, ⟨le_rfl, ha.le⟩, h3⟩
        · have h5 := h3.eq h2 h4 hδ1
          linarith [hγ.1, hδ.2]
    have h0L : bar 0 ∈ L.val.val := by
      obtain ⟨x, hx, hxO⟩ := not_subset.1 htO
      obtain ⟨δ, hδ, h3⟩ := h1 hx
      have hδ1 : δ < 1 := hδ.2.trans_lt ha1
      have h4 := (at_iff ⟨hδ.1, hδ1⟩ x).1 h3
      rcases hδ.1.eq_or_lt with rfl | h5
      · rwa [← phi_zero, ← h4]
      · exact absurd ⟨δ, ⟨h5, hδ.2.trans_lt hat⟩, h4⟩ hxO
    have hzero : ∀ x ∈ L.val.val, At 1 x → x = bar 0 := fun x hx hx1 ↦
      eq_bar_zero ha1 (h1 hx) hx1
    have hbar1 : bar 1 ∉ L.val.val := fun h ↦ by
      have h2 := congrArg height (hzero _ h (at_one_bar 1))
      rw [height_bar ⟨by norm_num, le_rfl⟩, height_bar ⟨by norm_num, zero_le_one⟩] at h2
      exact one_ne_zero h2
    have hseg : ∀ c d : ℝ, -1 ≤ c → c ≤ d → d ≤ 1 → seg c d ⊆ L.val.val → c = 0 ∧ d = 0 := by
      intro c d h2 h3 h4 h5
      have h6 : c ∈ Icc (-1 : ℝ) 1 := ⟨h2, h3.trans h4⟩
      have h7 : d ∈ Icc (-1 : ℝ) 1 := ⟨h2.trans h3, h4⟩
      have h8 := congrArg height (hzero _ (h5 (bar_mem_seg h6 ⟨le_rfl, h3⟩)) (at_one_bar c))
      have h9 := congrArg height (hzero _ (h5 (bar_mem_seg h7 ⟨h3, le_rfl⟩)) (at_one_bar d))
      rw [height_bar h6, height_bar ⟨by norm_num, zero_le_one⟩] at h8
      rw [height_bar h7, height_bar ⟨by norm_num, zero_le_one⟩] at h9
      exact ⟨h8, h9⟩
    rcases cases_hyper L with ⟨p, hp, h2⟩ | ⟨p, h4, h5, h6, h2⟩ | ⟨⟨c, d, s⟩, hp, h4, h5, h2⟩ |
      ⟨p, h4, h5, h6, h2⟩ | h2
    · exfalso
      have h3 : ∀ x ∈ L.val.val, At 1 x := by
        rw [h2, cSeg_val hp]
        exact fun x hx ↦ hx.1
      have h4 : L = sing (bar 0) := ext_val (subset_antisymm (fun x hx ↦ hzero x hx (h3 x hx))
        (singleton_subset_iff.2 h0L))
      have h5 : phi t = bar 0 := sing_injective (hH.injective (h4.trans
        (hH.fix _ (hbar _ (at_one_bar 0))).symm))
      exact not_at_one ht01 (h5 ▸ at_one_bar 0)
    · exfalso
      rw [h2, cRay_val ⟨h4.le, h5, h6.le, h5.trans_lt h6⟩] at h0L
      obtain ⟨δ, hδ, h7⟩ := h0L
      have h8 : δ ∈ Ioo (0 : ℝ) 1 := ⟨h4.trans_le hδ.1, hδ.2.trans_lt h6⟩
      exact not_at_one h8 ((at_iff ⟨h8.1.le, h8.2⟩ _).1 h7 ▸ at_one_bar 0)
    · have h7 := cExt_val hp
      dsimp only at h4 h5 h7
      rw [← h2] at h7
      obtain ⟨rfl, rfl⟩ := hseg c d hp.1.1 (hp.1.2.trans hp.2.1.1) hp.2.1.2
        (h7 ▸ subset_union_left)
      refine ⟨s, h4, ?_, h2⟩
      exact ((phi_mem_ray_iff ⟨h4, h5⟩).1 (h1 (h7.symm.subset (Or.inr (mem_ray ⟨h4.le, h5⟩
        ⟨h4.le, le_rfl⟩))))).2
    · refine absurd ?_ hbar1
      rw [h2, cTwo_val ⟨h4, h5.le, h6.le⟩]
      exact Or.inr ⟨1, ⟨h6.le, le_rfl⟩, at_one_bar 1⟩
    · exact absurd (h2 ▸ mem_univ _) hbar1
  -- the three-cells close to this set
  let 𝒦 : Set (SubcontinuumHyperspace Loop) :=
    {K | K.val.val ⊆ {x | ∃ γ ∈ Ioo (0 : ℝ) 1, x = phi γ}}
  have h𝒦 : IsOpen 𝒦 := (isOpen_subset (isOpen_ray le_rfl le_rfl)).preimage continuous_subtypeVal
  have h1 : (H '' 𝒦ᶜ)ᶜ ∈ 𝓝 (cExt (0, 0, s)) := by
    refine ((h𝒦.isClosed_compl.isCompact.image hH.continuous).isClosed.isOpen_compl).mem_nhds ?_
    rintro ⟨K, hK, h2⟩
    rw [← hs] at h2
    exact hK (hH.injective h2 ▸ singleton_subset_iff.2 ⟨t, ht01, rfl⟩)
  obtain ⟨f, hf, hfi, h2⟩ := exists_three le_rfl hs0 (hsa.trans_lt ha1) ⟨hs0.le, le_rfl⟩ h1
  have h3 : ∀ x, ∃ K, H K = f x := by
    intro x
    obtain ⟨-, p, hp, hps, h4⟩ := h2 x
    refine hH.surj _ ?_
    rw [h4, cExt_val hp]
    rintro z (hz | ⟨γ, hγ, hz⟩)
    · exact hbar z hz.1
    · exact Or.inl ⟨γ, ⟨hγ.1, (hγ.2.trans hps.2).trans hsa⟩, hz⟩
  choose k hk using h3
  have he : IsClosedEmbedding H := hH.continuous.isClosedEmbedding hH.injective
  have hkc : Continuous k := he.isEmbedding.continuous_iff.2 (hf.congr fun x ↦ (hk x).symm)
  refine not_injective_three hkc (fun x ↦ mem_type (Or.inr fun z hz ↦ ?_)) fun x y hxy ↦
    hfi (by rw [← hk x, ← hk y, hxy])
  have h4 : k x ∈ 𝒦 := by
    by_contra hn
    exact (h2 x).1 ⟨k x, hn, hk x⟩
  obtain ⟨γ, hγ, rfl⟩ := h4 hz
  exact not_at_one hγ

theorem nice_seg {c d : ℝ} (hc : -1 ≤ c) (hd : d ≤ 1) : Nice (seg c d) := by
  rw [seg_eq hc hd]
  exact nice_image isCompact_Icc (convex_Icc c d) continuous_bar.continuousOn

theorem nice_ray {a b : ℝ} (ha : 0 ≤ a) (hb : b < 1) : Nice (ray a b) := by
  rw [ray_eq ha hb]
  exact nice_image isCompact_Icc (convex_Icc a b)
    (continuousOn_phi.mono fun t (ht : t ∈ Icc a b) ↦ (ht.2.trans_lt hb : t < 1))

variable {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [TopologicalSpace.MetrizableSpace Y]
  [ConnectedSpace Y] [Nontrivial Y]

omit [ConnectedSpace Y] [Nontrivial Y] in
theorem not_nice (h : SubcontinuumHyperspace Loop ≃ₜ SubcontinuumHyperspace Y) {ι : Y → Loop}
    (hι : Continuous ι) (hi : Function.Injective ι) (hn : Nice (range ι)) : False := by
  have he : IsEmbedding ι := (hι.isClosedEmbedding hi).isEmbedding
  have h1 : LocallyConnectedSpace Y := by
    refine locallyConnectedSpace_of_imKleinen fun y U hU ↦ ?_
    rw [he.isInducing.nhds_eq_comap] at hU
    obtain ⟨U', hU', h2⟩ := hU
    obtain ⟨V, hVU, hVι, hV, hVc, hyV⟩ := hn.2 (ι y) (mem_range_self y) U' hU'
    refine ⟨ι ⁻¹' V, (preimage_mono hVU).trans h2, ?_, ?_, hyV⟩
    · obtain ⟨W, hW, hyW, hWV⟩ := mem_nhdsWithin.1 hV
      exact mem_of_superset ((hW.preimage hι).mem_nhds hyW) fun z hz ↦ hWV ⟨hz, mem_range_self z⟩
    · refine he.isInducing.isPreconnected_image.1 ?_
      rwa [image_preimage_eq_of_subset hVι]
  refine not_locallyConnectedSpace_loop (locallyConnectedSpace_of_imKleinen fun x ↦ ?_)
  refine imKleinen_of_sing ?_
  have h2 := (imKleinen_hyperspace (h (sing x))).map h.symm
  rwa [h.symm_apply_apply] at h2

/-- The sine loop is determined by its hyperspace of subcontinua. -/
public theorem nonempty_homeomorph_loop
    (h : SubcontinuumHyperspace Loop ≃ₜ SubcontinuumHyperspace Y) : Nonempty (Y ≃ₜ Loop) := by
  choose ι hι using exists_sing h
  have hιc : Continuous ι := by
    refine (continuous_sing.isClosedEmbedding sing_injective).isEmbedding.continuous_iff.2 ?_
    exact (h.symm.continuous.comp continuous_sing).congr hι
  have hιi : Function.Injective ι := fun x y hxy ↦
    sing_injective (h.symm.injective ((hι x).trans ((congrArg sing hxy).trans (hι y).symm)))
  let g : VietorisHyperspace Y → VietorisHyperspace Loop := fun F ↦
    ⟨ι '' F.val, (F.property.1.isCompact.image hιc).isClosed, F.property.2.image ι⟩
  have hg : Continuous g := continuous_of_image hιc fun F ↦ rfl
  let J : SubcontinuumHyperspace Y → SubcontinuumHyperspace Loop := fun L ↦
    ⟨g L.val, L.property.image ι hιc.continuousOn⟩
  have hJ : Continuous J := Continuous.subtype_mk (hg.comp continuous_subtypeVal) _
  have hJi : Function.Injective J := fun L M hLM ↦ ext_val (hιi.image_injective
    (congrArg (fun K : SubcontinuumHyperspace Loop ↦ K.val.val) hLM))
  have hH : Fixing (range ι) (J ∘ h) := by
    refine ⟨hJ.comp h.continuous, hJi.comp h.injective, fun K ↦ image_subset_range _ _, ?_, ?_⟩
    · rintro _ ⟨y, rfl⟩
      rw [Function.comp_apply, ← hι y, h.apply_symm_apply, hι y]
      exact ext_val (image_singleton)
    · intro L hL
      have hc : IsConnected (ι ⁻¹' L.val.val) := by
        refine ⟨?_, (hιc.isClosedEmbedding hιi).isInducing.isPreconnected_image.1 ?_⟩
        · obtain ⟨x, hx⟩ := L.property.nonempty
          obtain ⟨y, rfl⟩ := hL hx
          exact ⟨y, hx⟩
        · rw [image_preimage_eq_of_subset hL]
          exact L.property.isPreconnected
      let D : SubcontinuumHyperspace Y :=
        ⟨⟨ι ⁻¹' L.val.val, L.val.property.1.preimage hιc, hc.nonempty⟩, hc⟩
      exact ⟨h.symm D, (congrArg J (h.apply_symm_apply D)).trans
        (ext_val (image_preimage_eq_of_subset hL))⟩
  have hs : range ι = univ := by
    rcases cases_continuum (isCompact_range hιc).isClosed (isConnected_range hιc) with
      ⟨c, d, h1, -, h3, h4⟩ | ⟨a, b, h1, -, h3, h4⟩ | ⟨c, d, b, h1, -, -, h2, -, h3, h4⟩ |
      ⟨a, b, h1, h2, h3, h4⟩
    · exact (not_nice h hιc hιi (h4 ▸ nice_seg h1 h3)).elim
    · exact (not_nice h hιc hιi (h4 ▸ nice_ray h1.le h3)).elim
    · exact (not_nice h hιc hιi (h4 ▸ (nice_seg h1 h2).union (nice_ray le_rfl h3))).elim
    · rcases h2.eq_or_lt with rfl | h2
      · rw [h4, two_self]
      rw [h4] at hH
      rcases h1.eq_or_lt with rfl | h1
      · exact (not_fixing_tail h2 h3 hH).elim
      · exact (not_fixing_two h1 h2 h3 hH).elim
  exact ⟨Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective ι ⟨hιi, range_eq_univ.1 hs⟩) hιc⟩

end TopologyByExample.OpenProblems.Resolved.SineLoop
