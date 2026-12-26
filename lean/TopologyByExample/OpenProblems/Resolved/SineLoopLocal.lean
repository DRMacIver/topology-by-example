/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SineLoopCells
public import TopologyByExample.OpenProblems.Resolved.HyperspaceLocal
import TopologyByExample.OpenProblems.Resolved.SineLoopList
import TopologyByExample.OpenProblems.Resolved.NiceSets
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import Mathlib.Analysis.Convex.Topology
import Mathlib.Tactic

/-!
# Local properties of the hyperspace of the sine loop

The hyperspace of subcontinua of the sine loop is connected im kleinen at each subcontinuum which is
not contained in the bar. The sine loop is not locally connected. If a part of the bar is not a
point and not the bar, then it is the limit of arcs of the ray which cannot be joined with a part of
the bar by a small connected set in the hyperspace.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.SineLoop

open Hyperspaces

theorem convex_pray (N : ℝ) : Convex ℝ {p : ℝ × ℝ | (0 ≤ p.1 ∧ p.1 ≤ N) ∧ p.1 ≤ p.2 ∧ p.2 ≤ 1} := by
  rintro ⟨a, b⟩ ⟨⟨h1, h2⟩, h3, h4⟩ ⟨a', b'⟩ ⟨⟨h1', h2'⟩, h3', h4'⟩ s t hs ht hst
  simp only [mem_ofPred_eq, Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul] at *
  have k : t = 1 - s := by linarith
  subst k
  refine ⟨⟨by positivity, ?_⟩, ?_, ?_⟩ <;> nlinarith

theorem convex_ptwo : Convex ℝ PTwo := by
  rintro ⟨a, b⟩ ⟨h1, h2, h3⟩ ⟨a', b'⟩ ⟨h1', h2', h3'⟩ s t hs ht hst
  simp only [PTwo, mem_ofPred_eq, Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul] at *
  have k : t = 1 - s := by linarith
  subst k
  refine ⟨by positivity, ?_, ?_⟩ <;> nlinarith

theorem convex_pext : Convex ℝ PExt := by
  have : PExt = Icc (-1 : ℝ) 0 ×ˢ Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1 := rfl
  rw [this]
  exact (convex_Icc _ _).prod ((convex_Icc _ _).prod (convex_Icc _ _))

theorem phi_eq_iff {β γ : ℝ} (hβ : β ∈ Ioo (0 : ℝ) 1) (h : At γ (phi β)) : γ = β :=
  ((at_iff ⟨hβ.1.le, hβ.2⟩ _).2 rfl).eq h hβ.1 hβ.2

/-- Local connectedness of the hyperspace away from the bar. -/
public theorem imKleinen_loop {K : SubcontinuumHyperspace Loop} (h : ¬ ∀ x ∈ K.val.val, At 1 x) :
    ImKleinen K := by
  push Not at h
  obtain ⟨x, hx, hx1⟩ := h
  obtain ⟨β, hβ⟩ := exists_at x
  have hβ1 : β < 1 := hβ.mem.2.lt_of_ne fun h ↦ hx1 (h ▸ hβ)
  have hxβ : x = phi β := (at_iff ⟨hβ.mem.1, hβ1⟩ x).1 hβ
  have hβ0 : 0 < β := hβ.mem.1.lt_of_ne fun h ↦ hx1 (by
    rw [hxβ, ← h, phi_zero]
    exact at_one_bar 0)
  obtain ⟨N, hN, hN1⟩ := exists_between hβ1
  let P : Set (ℝ × ℝ) := {p | (0 ≤ p.1 ∧ p.1 ≤ N) ∧ p.1 ≤ p.2 ∧ p.2 ≤ 1}
  have hP : IsCompact P := by
    refine (isCompact_Icc.prod isCompact_Icc : IsCompact (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1))
      |>.of_isClosed_subset ?_ fun p hp ↦ ⟨⟨hp.1.1, hp.2.1.trans hp.2.2⟩, hp.1.1.trans hp.2.1,
        hp.2.2⟩
    exact ((isClosed_le continuous_const continuous_fst).inter
      (isClosed_le continuous_fst continuous_const)).inter
      ((isClosed_le continuous_fst continuous_snd).inter
      (isClosed_le continuous_snd continuous_const))
  have hP2 : IsCompact PTwo :=
    (isCompact_Icc.prod isCompact_Icc : IsCompact (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1))
      |>.of_isClosed_subset isClosed_ptwo fun p hp ↦ ⟨⟨hp.1, hp.2.1.trans hp.2.2⟩,
        hp.1.trans hp.2.1, hp.2.2⟩
  have hPR : P ⊆ PRay := fun p hp ↦ ⟨hp.1.1, hp.2.1, hp.2.2, hp.1.2.trans_lt hN1⟩
  have hnice : Nice (cRay '' P ∪ (cExt '' PExt ∪ cTwo '' PTwo)) :=
    (nice_image hP (convex_pray N) (continuousOn_cRay.mono hPR)).union
      ((nice_image isCompact_pext convex_pext continuousOn_cExt).union
      (nice_image hP2 convex_ptwo continuousOn_cTwo))
  have hmem : cRay '' P ∪ (cExt '' PExt ∪ cTwo '' PTwo) ∈ 𝓝 K := by
    have h1 : {L : SubcontinuumHyperspace Loop | (L.val.val ∩
        {x | ∃ γ ∈ Ioo 0 N, x = phi γ}).Nonempty} ∈ 𝓝 K :=
      ((isOpen_meets (isOpen_ray le_rfl hN1.le)).preimage continuous_subtypeVal).mem_nhds
        ⟨x, hx, β, ⟨hβ0, hN⟩, hxβ⟩
    refine mem_of_superset h1 ?_
    rintro L ⟨_, hyL, γ, hγ, rfl⟩
    have hγ1 : γ ∈ Ioo (0 : ℝ) 1 := ⟨hγ.1, hγ.2.trans hN1⟩
    rcases cases_hyper L with ⟨p, hp, rfl⟩ | ⟨p, h4, h5, h6, rfl⟩ | ⟨p, hp, h4, h5, rfl⟩ |
      ⟨p, h4, h5, h6, rfl⟩ | h
    · rw [cSeg_val hp] at hyL
      exact absurd hyL.1 (not_at_one hγ1)
    · rw [cRay_val ⟨h4.le, h5, h6.le, h5.trans_lt h6⟩] at hyL
      have h7 := (phi_mem_ray_iff hγ1).1 hyL
      exact Or.inl ⟨p, ⟨⟨h4.le, h7.1.trans hγ.2.le⟩, h5, h6.le⟩, rfl⟩
    · exact Or.inr (Or.inl ⟨p, hp, rfl⟩)
    · exact Or.inr (Or.inr ⟨p, ⟨h4, h5.le, h6.le⟩, rfl⟩)
    · have h7 : ((0 : ℝ), (0 : ℝ)) ∈ PTwo := ⟨le_rfl, le_rfl, zero_le_one⟩
      refine Or.inr (Or.inr ⟨(0, 0), h7, ext_val ?_⟩)
      rw [h, cTwo_val h7]
      refine eq_univ_of_forall fun z ↦ ?_
      obtain ⟨δ, hδ⟩ := exists_at z
      exact Or.inr ⟨δ, hδ.mem, hδ⟩
  intro U hU
  obtain ⟨V, h1, -, h2, h3, h4⟩ := hnice.2 K (mem_of_mem_nhds hmem) U hU
  refine ⟨V, h1, ?_, h3, h4⟩
  rwa [nhdsWithin_eq_nhds.2 hmem] at h2

/-- The sine loop is not locally connected. -/
public theorem not_locallyConnectedSpace_loop : ¬ LocallyConnectedSpace Loop := by
  intro h
  have hU : IsOpen {x : Loop | 0 < height x} := isOpen_lt continuous_const continuous_height
  have h1 : (1 : ℝ) ∈ Icc (-1 : ℝ) 1 := ⟨by norm_num, le_rfl⟩
  have hx : bar 1 ∈ {x : Loop | 0 < height x} := by
    change 0 < height (bar 1)
    rw [height_bar h1]
    exact one_pos
  obtain ⟨β, hβ, hβC⟩ := exists_phi_mem (hU.connectedComponentIn (x := bar 1)) (at_one_bar 1)
    (mem_connectedComponentIn hx) zero_lt_one
  have hβ0 : 0 < β := (le_max_left _ _).trans_lt hβ.1
  obtain ⟨u, v, hu, -, huv, hv, hwu, -, -, -⟩ := exists_sweep hβ.2 (c := 0) (d := 0) (by norm_num)
    le_rfl zero_le_one
  have h2 : phi 0 ∉ connectedComponentIn {x : Loop | 0 < height x} (bar 1) := fun h2 ↦ by
    have h3 : 0 < height (phi 0) := connectedComponentIn_subset _ _ h2
    rw [phi_zero, height_bar ⟨by norm_num, zero_le_one⟩] at h3
    exact lt_irrefl _ h3
  have h3 : phi u ∉ connectedComponentIn {x : Loop | 0 < height x} (bar 1) := fun h2 ↦ by
    have h3 : 0 < height (phi u) := connectedComponentIn_subset _ _ h2
    rw [height_phi ⟨(hβ0.trans hu).le, huv.trans_lt hv⟩, hwu] at h3
    exact lt_irrefl _ h3
  obtain ⟨γ, hγ, h4⟩ := trap isPreconnected_connectedComponentIn le_rfl (huv.trans_lt hv) h2 h3
    ⟨hβ0, hu⟩ hβC _ (mem_connectedComponentIn hx)
  exact not_at_one ⟨hγ.1, hγ.2.trans (huv.trans_lt hv)⟩ (h4 ▸ at_one_bar 1)

/-- Arcs of the ray which converge to a part of the bar. -/
theorem exists_arc_near {p : ℝ × ℝ} (hp : p ∈ PSeg) {𝒰 : Set (SubcontinuumHyperspace Loop)}
    (h𝒰 : 𝒰 ∈ 𝓝 (cSeg p)) {a : ℝ} (ha : a < 1) : ∃ q : ℝ × ℝ, a < q.1 ∧ 0 < q.1 ∧ q.1 ≤ q.2 ∧
      q.2 < 1 ∧ cRay q ∈ 𝒰 := by
  obtain ⟨c, d⟩ := p
  have hs : ∀ b : ℝ, ∃ q : ℝ × ℝ, b < 1 → b < q.1 ∧ 0 < q.1 ∧ q.1 ≤ q.2 ∧ q.2 < 1 ∧
      wave q.1 = c ∧ wave q.2 = d ∧ ∀ β ∈ Icc q.1 q.2, wave β ∈ Icc c d := by
    intro b
    by_cases hb : b < 1
    · obtain ⟨u, v, h1, h2, h3, h4, h5, h6, h7, -⟩ := exists_sweep hb hp.1 hp.2.1 hp.2.2
      exact ⟨(u, v), fun _ ↦ ⟨h1, h2, h3, h4, h5, h6, h7⟩⟩
    · exact ⟨0, fun h ↦ absurd h hb⟩
  choose q hq using hs
  have hval : ∀ b < 1, (cRay (q b)).val.val = ray (q b).1 (q b).2 := fun b hb ↦ by
    obtain ⟨h1, h2, h3, h4, -⟩ := hq b hb
    exact cRay_val ⟨h2.le, h3, h4.le, h3.trans_lt h4⟩
  have hlate : ∀ b < 1, ∀ᶠ b' in 𝓝[<] (1 : ℝ), b < b' ∧ b' < 1 := fun b hb ↦
    Ioo_mem_nhdsLT hb
  have key : Tendsto (fun b ↦ cRay (q b)) (𝓝[<] 1) (𝓝 (cSeg (c, d))) := by
    refine tendsto_subtype_rng.2 (TopologicalSpace.tendsto_nhds_generateFrom_iff.2 ?_)
    rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩) h
    · change (cSeg (c, d)).val.val ⊆ U at h
      rw [cSeg_val hp] at h
      obtain ⟨a', ha', ha0, h1⟩ := exists_late hU fun s hs ↦
        h (bar_mem_seg ⟨hp.1.trans hs.1, hs.2.trans hp.2.2⟩ hs)
      filter_upwards [hlate a' ha'] with b hb
      change (cRay (q b)).val.val ⊆ U
      obtain ⟨h2, h3, h4, h5, -, -, h6⟩ := hq b hb.2
      rw [hval b hb.2]
      rintro x ⟨β, hβ, hx⟩
      have h7 : β < 1 := hβ.2.trans_lt h5
      rw [(at_iff ⟨h3.le.trans hβ.1, h7⟩ x).1 hx]
      exact h1 β ⟨hb.1.trans (h2.trans_le hβ.1), h7⟩ (h6 β hβ)
    · change ((cSeg (c, d)).val.val ∩ U).Nonempty at h
      rw [cSeg_val hp] at h
      obtain ⟨x, ⟨hx1, hx⟩, hxU⟩ := h
      obtain ⟨a', ha', ha0, h1⟩ := exists_late (c := height x) (d := height x) hU fun s hs ↦ by
        rw [le_antisymm hs.2 hs.1, ← (at_one_iff x).1 hx1]
        exact hxU
      filter_upwards [hlate a' ha'] with b hb
      change ((cRay (q b)).val.val ∩ U).Nonempty
      obtain ⟨h2, h3, h4, h5, h6, h7, -⟩ := hq b hb.2
      rw [hval b hb.2]
      have h8 : ContinuousOn wave (Icc (q b).1 (q b).2) := by
        refine (continuous_height.comp_continuousOn (continuousOn_phi.mono
          fun β (hβ : β ∈ Icc (q b).1 (q b).2) ↦ (hβ.2.trans_lt h5 : β < 1))).congr fun β hβ ↦ ?_
        exact (height_phi ⟨h3.le.trans hβ.1, hβ.2.trans_lt h5⟩).symm
      obtain ⟨β, hβ, h9⟩ := intermediate_value_Icc h4 h8 (by rwa [h6, h7])
      have h10 : β < 1 := hβ.2.trans_lt h5
      exact ⟨phi β, mem_ray ⟨h3.le.trans hβ.1, h10⟩ hβ,
        h1 β ⟨hb.1.trans (h2.trans_le hβ.1), h10⟩ (h9 ▸ ⟨le_rfl, le_rfl⟩)⟩
  obtain ⟨b, h1, h2⟩ := ((key.eventually h𝒰).and (hlate a ha)).exists
  obtain ⟨h3, h4, h5, h6, -⟩ := hq b h2.2
  exact ⟨q b, h2.1.trans h3, h4, h5, h6, h1⟩

/-- Small connected sets do not join late arcs of the ray with parts of the bar. -/
public theorem bar_limit {p : ℝ × ℝ} (hp : p ∈ PSeg) (h1 : p.1 < p.2) (h2 : p ≠ (-1, 1)) :
    ∃ 𝒩 ∈ 𝓝 (cSeg p), (∀ L ∈ 𝒩, L.val.val.Nontrivial) ∧ ∀ 𝒰 ∈ 𝓝 (cSeg p), ∃ E ∈ 𝒰,
      ∀ 𝒞 ⊆ 𝒩, IsPreconnected 𝒞 → E ∈ 𝒞 → ∀ L ∈ 𝒞, ∀ x ∈ L.val.val, ¬ At 1 x := by
  obtain ⟨c, d⟩ := p
  dsimp only at h1
  obtain ⟨S, s₀, hs₀, hS, hS₀, hcdS⟩ : ∃ (S : Set ℝ) (s₀ : ℝ), s₀ ∈ Icc (-1 : ℝ) 1 ∧ IsOpen S ∧
      s₀ ∉ S ∧ Icc c d ⊆ S := by
    by_cases hd : d < 1
    · exact ⟨Iio ((d + 1) / 2), (d + 1) / 2, ⟨by linarith [hp.1], by linarith⟩, isOpen_Iio,
        lt_irrefl _, fun s hs ↦ show s < _ by linarith [hs.2]⟩
    · have hd1 : d = 1 := le_antisymm hp.2.2 (not_lt.1 hd)
      have hc : -1 < c := lt_of_le_of_ne hp.1 fun h ↦ h2 (Prod.ext h.symm hd1)
      exact ⟨Ioi ((c - 1) / 2), (c - 1) / 2, ⟨by linarith, by linarith⟩, isOpen_Ioi,
        lt_irrefl _, fun s hs ↦ show _ < s by linarith [hs.1]⟩
  have hc1 : c ∈ Icc (-1 : ℝ) 1 := ⟨hp.1, h1.le.trans hp.2.2⟩
  have hd1 : d ∈ Icc (-1 : ℝ) 1 := ⟨hp.1.trans h1.le, hp.2.2⟩
  obtain ⟨m, hm1, hm2⟩ := exists_between h1
  let A : Set Loop := height ⁻¹' S
  have hA : IsOpen A := hS.preimage continuous_height
  let 𝒩 : Set (SubcontinuumHyperspace Loop) := {L | L.val.val ⊆ A} ∩
    ({L | (L.val.val ∩ height ⁻¹' Iio m).Nonempty} ∩ {L | (L.val.val ∩ height ⁻¹' Ioi m).Nonempty})
  refine ⟨𝒩, ?_, ?_, fun 𝒰 h𝒰 ↦ ?_⟩
  · refine inter_mem (((isOpen_subset hA).preimage continuous_subtypeVal).mem_nhds ?_) (inter_mem
      (((isOpen_meets (isOpen_Iio.preimage continuous_height)).preimage
      continuous_subtypeVal).mem_nhds ?_) (((isOpen_meets (isOpen_Ioi.preimage
      continuous_height)).preimage continuous_subtypeVal).mem_nhds ?_))
    · change (cSeg (c, d)).val.val ⊆ A
      rw [cSeg_val hp]
      exact fun x hx ↦ hcdS hx.2
    · change ((cSeg (c, d)).val.val ∩ _).Nonempty
      rw [cSeg_val hp]
      exact ⟨bar c, bar_mem_seg hc1 ⟨le_rfl, h1.le⟩,
        show height (bar c) < m by rwa [height_bar hc1]⟩
    · change ((cSeg (c, d)).val.val ∩ _).Nonempty
      rw [cSeg_val hp]
      exact ⟨bar d, bar_mem_seg hd1 ⟨h1.le, le_rfl⟩,
        show m < height (bar d) by rwa [height_bar hd1]⟩
  · rintro L ⟨-, ⟨x, hx, hxm⟩, y, hy, hym⟩
    exact ⟨x, hx, y, hy, fun h ↦ lt_irrefl _ ((h ▸ hxm : height y < m).trans hym)⟩
  · obtain ⟨a, v₀, -, ha0, ha1, haw, hav, -⟩ := exists_sweep zero_lt_one hs₀.1 le_rfl hs₀.2
    have ha2 : a < 1 := ha1.trans_lt haw
    obtain ⟨q, h3, h4, h5, h6, h7⟩ := exists_arc_near hp h𝒰 ha2
    refine ⟨cRay q, h7, fun 𝒞 h𝒞 h𝒞c hE L hL x hx hx1 ↦ ?_⟩
    obtain ⟨u, v, hu, -, huv, hv, hwu, -, -, -⟩ := exists_sweep (h5.trans_lt h6) hs₀.1 le_rfl hs₀.2
    have hQ := isPreconnected_union h𝒞c
    have hQA : ∀ z ∈ ⋃ M ∈ 𝒞, M.val.val, height z ∈ S := by
      intro z hz
      obtain ⟨M, hM, hz⟩ := mem_iUnion₂.1 hz
      exact (h𝒞 hM).1 hz
    have hout : ∀ w ∈ Ico (0 : ℝ) 1, wave w = s₀ → phi w ∉ ⋃ M ∈ 𝒞, M.val.val := by
      intro w hw hw0 h8
      have h9 := hQA _ h8
      rw [height_phi hw, hw0] at h9
      exact hS₀ h9
    have hu1 : u < 1 := huv.trans_lt hv
    obtain ⟨γ, hγ, h8⟩ := trap hQ ha0.le hu1 (hout a ⟨ha0.le, ha2⟩ hav)
      (hout u ⟨(h4.trans hu).le, hu1⟩ hwu) ⟨h3, hu⟩ (mem_biUnion hE (by
        rw [cRay_val ⟨h4.le, h5, h6.le, h5.trans_lt h6⟩]
        exact mem_ray ⟨h4.le, h5.trans_lt h6⟩ ⟨le_rfl, h5⟩)) x (mem_biUnion hL hx)
    exact not_at_one ⟨ha0.trans hγ.1, hγ.2.trans hu1⟩ (h8 ▸ hx1)

end TopologyByExample.OpenProblems.Resolved.SineLoop
