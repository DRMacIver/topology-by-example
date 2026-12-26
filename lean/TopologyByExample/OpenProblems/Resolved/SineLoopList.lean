/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SineLoopContinua
import Mathlib.Tactic

/-!
# The list of the subcontinua of the sine loop

Every subcontinuum of the sine loop is a part of the bar, an arc of the open ray, the union of a
part of the bar around the middle point with an arc of the ray, or the union of the bar with an
initial and a final part of the ray.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.SineLoop

variable {K : Set Loop}

theorem eq_seg (hK : IsClosed K) (hKc : IsConnected K) (h : ∀ x ∈ K, At 1 x) :
    ∃ c d, -1 ≤ c ∧ c ≤ d ∧ d ≤ 1 ∧ K = seg c d := by
  have h1 : IsCompact (height '' K) := hK.isCompact.image continuous_height
  have h2 : IsConnected (height '' K) := hKc.image _ continuous_height.continuousOn
  obtain ⟨c, d, hcd⟩ : ∃ c d, height '' K = Icc c d :=
    ⟨_, _, eq_Icc_of_connected_compact h2 h1⟩
  have h3 : c ≤ d := nonempty_Icc.1 (hcd ▸ h2.nonempty)
  have h4 : ∀ s ∈ Icc c d, s ∈ Icc (-1 : ℝ) 1 := by
    intro s hs
    rw [← hcd] at hs
    obtain ⟨x, -, rfl⟩ := hs
    exact height_mem x
  refine ⟨c, d, (h4 c ⟨le_rfl, h3⟩).1, h3, (h4 d ⟨h3, le_rfl⟩).2, ?_⟩
  ext x
  constructor
  · exact fun hx ↦ ⟨h x hx, hcd ▸ mem_image_of_mem _ hx⟩
  · rintro ⟨hx, hx'⟩
    rw [← hcd] at hx'
    obtain ⟨y, hy, hxy⟩ := hx'
    rwa [← eq_of_height (h y hy) hx hxy]

/-- The parameters of the points of a closed set. -/
theorem isCompact_params (hK : IsClosed K) : IsCompact {β | ∃ x ∈ K, At β x} := by
  have h1 : IsCompact ({p : ℝ × Loop | At p.1 p.2} ∩ Prod.snd ⁻¹' K) := by
    refine (isCompact_Icc (a := (0 : ℝ)) (b := 1)).prod isCompact_univ |>.of_isClosed_subset
      (isClosed_at.inter (hK.preimage continuous_snd)) fun p hp ↦ ⟨hp.1.mem, mem_univ _⟩
  convert! h1.image continuous_fst using 1
  ext β
  exact ⟨fun ⟨x, h, h'⟩ ↦ ⟨(β, x), ⟨h', h⟩, rfl⟩, fun ⟨⟨γ, x⟩, ⟨h', h⟩, hy⟩ ↦ ⟨x, h, hy ▸ h'⟩⟩

theorem eq_ray (hK : IsClosed K) (hKc : IsConnected K) (h : ∀ x ∈ K, ¬ At 1 x) :
    ∃ a b, 0 < a ∧ a ≤ b ∧ b < 1 ∧ K = ray a b := by
  have h0 : ∀ β x, x ∈ K → At β x → 0 < β ∧ β < 1 := by
    intro β x hx hβ
    have h1 : β < 1 := hβ.mem.2.lt_of_ne fun h1 ↦ h x hx (h1 ▸ hβ)
    refine ⟨hβ.mem.1.lt_of_ne fun h2 ↦ h x hx ?_, h1⟩
    rw [(at_iff ⟨hβ.mem.1, h1⟩ x).1 hβ, ← h2, phi_zero]
    exact at_one_bar 0
  have hT := isCompact_params hK
  have hTn : {β | ∃ x ∈ K, At β x}.Nonempty := by
    obtain ⟨x, hx⟩ := hKc.nonempty
    obtain ⟨β, hβ⟩ := exists_at x
    exact ⟨β, x, hx, hβ⟩
  obtain ⟨a, ⟨x, hx, hax⟩, ha⟩ := hT.exists_isLeast hTn
  obtain ⟨b, ⟨y, hy, hby⟩, hb⟩ := hT.exists_isGreatest hTn
  obtain ⟨ha0, ha1⟩ := h0 a x hx hax
  obtain ⟨hb0, hb1⟩ := h0 b y hy hby
  refine ⟨a, b, ha0, ha ⟨y, hy, hby⟩, hb1, subset_antisymm (fun z hz ↦ ?_) ?_⟩
  · obtain ⟨β, hβ⟩ := exists_at z
    exact ⟨β, ⟨ha ⟨z, hz, hβ⟩, hb ⟨z, hz, hβ⟩⟩, hβ⟩
  · rintro z ⟨γ, hγ, hz⟩
    by_contra hn
    have hγ1 : γ ∈ Ico (0 : ℝ) 1 := ⟨ha0.le.trans hγ.1, hγ.2.trans_lt hb1⟩
    rw [(at_iff hγ1 z).1 hz] at hn
    rw [(at_iff ⟨ha0.le, ha1⟩ x).1 hax] at hx
    rw [(at_iff ⟨hb0.le, hb1⟩ y).1 hby] at hy
    have h1 : a < γ := hγ.1.lt_of_ne fun h ↦ hn (h ▸ hx)
    have h2 : γ < b := hγ.2.lt_of_ne fun h ↦ hn (h ▸ hy)
    have h3 := hKc.isPreconnected.subset_left_of_subset_union (isOpen_ray le_rfl hγ1.2.le)
      (isOpen_ray hγ1.1 le_rfl) ?_ ?_ ⟨_, hx, a, ⟨ha0, h1⟩, rfl⟩
    · obtain ⟨β, hβ, h4⟩ := h3 hy
      have h5 : At β (phi b) := (at_iff ⟨hβ.1.le, hβ.2.trans hγ1.2⟩ _).2 h4
      have h6 := h5.eq ((at_iff ⟨hb0.le, hb1⟩ _).2 rfl) hβ.1 (hβ.2.trans hγ1.2)
      linarith [hβ.2]
    · refine disjoint_left.2 ?_
      rintro _ ⟨β, hβ, rfl⟩ ⟨β', hβ', h4⟩
      have h5 : At β' (phi β) := (at_iff ⟨hγ1.1.trans hβ'.1.le, hβ'.2⟩ _).2 h4
      have h6 := h5.eq ((at_iff ⟨hβ.1.le, hβ.2.trans hγ1.2⟩ _).2 rfl) (hγ1.1.trans_lt hβ'.1) hβ'.2
      linarith [hβ.2, hβ'.1]
    · intro w hw
      obtain ⟨β, hβ⟩ := exists_at w
      obtain ⟨h4, h5⟩ := h0 β w hw hβ
      have h6 : w = phi β := (at_iff ⟨h4.le, h5⟩ w).1 hβ
      rcases lt_trichotomy β γ with h7 | rfl | h7
      · exact Or.inl ⟨β, ⟨h4, h7⟩, h6⟩
      · exact absurd (h6 ▸ hw) hn
      · exact Or.inr ⟨β, ⟨h7, h5⟩, h6⟩

/-- With a point of the ray, a connected set which meets the bar contains one of the two parts of
the ray which end there. -/
theorem below_or_above (hKc : IsPreconnected K) (h : ∃ x ∈ K, At 1 x) {β : ℝ}
    (hβK : phi β ∈ K) :
    (∀ γ ∈ Ioc 0 β, phi γ ∈ K) ∨ ∀ γ ∈ Ico β 1, phi γ ∈ K := by
  by_contra! hn
  obtain ⟨⟨u, hu, huK⟩, v, hv, hvK⟩ := hn
  obtain ⟨x, hx, hx1⟩ := h
  obtain ⟨γ, hγ, rfl⟩ := trap hKc hu.1.le hv.2 huK hvK ⟨hu.2.lt_of_ne fun h ↦ huK (h ▸ hβK),
    hv.1.lt_of_ne fun h ↦ hvK (h ▸ hβK)⟩ hβK x hx
  exact not_at_one ⟨hu.1.trans hγ.1, hγ.2.trans hv.2⟩ hx1

/-- A closed set which contains a final part of the ray contains the bar. -/
public theorem bar_subset (hK : IsClosed K) {β : ℝ} (hβ : β < 1)
    (h : ∀ γ ∈ Ico β 1, phi γ ∈ K) {x : Loop} (hx : At 1 x) : x ∈ K := by
  rw [← hK.closure_eq]
  refine mem_closure_iff.2 fun O hO hxO ↦ ?_
  obtain ⟨γ, hγ, h2⟩ := exists_phi_mem hO hx hxO hβ
  exact ⟨_, h2, h γ ⟨((le_max_right _ _).trans_lt hγ.1).le, hγ.2⟩⟩

theorem isCompact_part (hK : IsClosed K) {a b : ℝ} (hb : b < 1) :
    IsCompact (Icc a b ∩ phi ⁻¹' K) :=
  (isCompact_Icc).of_isClosed_subset ((continuousOn_phi.mono fun x (h : x ∈ Icc a b) ↦
    (h.2.trans_lt hb : x < 1)).preimage_isClosed_of_isClosed isClosed_Icc hK) inter_subset_left

theorem eq_two (hK : IsClosed K) (hKc : IsConnected K) {β : ℝ} (hβ : β ∈ Ioo (0 : ℝ) 1)
    (h : ∀ γ ∈ Ico β 1, phi γ ∈ K) :
    ∃ a b, 0 ≤ a ∧ a ≤ b ∧ b < 1 ∧ K = ray 0 a ∪ ray b 1 := by
  have hR : ∀ x, At 1 x → x ∈ K := fun x hx ↦ bar_subset hK hβ.2 h hx
  have h0 : phi 0 ∈ K := hR _ (phi_zero ▸ at_one_bar 0)
  by_cases hall : ∀ γ ∈ Ioo (0 : ℝ) 1, phi γ ∈ K
  · refine ⟨0, 0, le_rfl, le_rfl, one_pos, subset_antisymm (fun x _ ↦ ?_) ?_⟩
    · obtain ⟨γ, hγ⟩ := exists_at x
      exact Or.inr ⟨γ, hγ.mem, hγ⟩
    · have : ∀ x, x ∈ K := by
        intro x
        obtain ⟨γ, hγ⟩ := exists_at x
        rcases hγ.mem.2.eq_or_lt with rfl | h1
        · exact hR x hγ
        rcases hγ.mem.1.eq_or_lt with rfl | h2
        · rwa [(at_iff ⟨le_rfl, h1⟩ x).1 hγ]
        · rw [(at_iff ⟨h2.le, h1⟩ x).1 hγ]
          exact hall γ ⟨h2, h1⟩
      exact fun x _ ↦ this x
  · push Not at hall
    obtain ⟨g, hg, hgK⟩ := hall
    have hgβ : g < β := lt_of_not_ge fun h1 ↦ hgK (h g ⟨h1, hg.2⟩)
    obtain ⟨a, ha, ha'⟩ := (isCompact_part hK (a := 0) hg.2).exists_isGreatest
      ⟨0, ⟨le_rfl, hg.1.le⟩, h0⟩
    obtain ⟨b, hb, hb'⟩ := (isCompact_part hK (a := g) hβ.2).exists_isLeast
      ⟨β, ⟨hgβ.le, le_rfl⟩, h β ⟨le_rfl, hβ.2⟩⟩
    have hag : a < g := ha.1.2.lt_of_ne fun h ↦ hgK (h ▸ ha.2)
    have hgb : g < b := hb.1.1.lt_of_ne fun h ↦ hgK (h ▸ hb.2)
    have hb1 : b < 1 := hb.1.2.trans_lt hβ.2
    refine ⟨a, b, ha.1.1, (hag.trans hgb).le, hb1, subset_antisymm (fun x hx ↦ ?_) ?_⟩
    · obtain ⟨γ, hγ⟩ := exists_at x
      rcases hγ.mem.2.eq_or_lt with rfl | h1
      · exact Or.inr ⟨1, ⟨hb1.le, le_rfl⟩, hγ⟩
      have h2 : phi γ ∈ K := (at_iff ⟨hγ.mem.1, h1⟩ x).1 hγ ▸ hx
      rcases le_total γ g with h3 | h3
      · exact Or.inl ⟨γ, ⟨hγ.mem.1, ha' ⟨⟨hγ.mem.1, h3⟩, h2⟩⟩, hγ⟩
      · refine Or.inr ⟨γ, ⟨?_, h1.le⟩, hγ⟩
        rcases le_total γ β with h4 | h4
        · exact hb' ⟨⟨h3, h4⟩, h2⟩
        · exact hb.1.2.trans h4
    · have hbar : ∃ x ∈ K, At 1 x := ⟨phi 0, h0, phi_zero ▸ at_one_bar 0⟩
      rintro x (⟨γ, hγ, hx⟩ | ⟨γ, hγ, hx⟩)
      · have h1 : γ < 1 := (hγ.2.trans_lt hag).trans hg.2
        rw [(at_iff ⟨hγ.1, h1⟩ x).1 hx]
        rcases hγ.1.eq_or_lt with rfl | h2
        · exact h0
        rcases below_or_above hKc.isPreconnected hbar ha.2 with h3 | h3
        · exact h3 γ ⟨h2, hγ.2⟩
        · exact absurd (h3 g ⟨hag.le, hg.2⟩) hgK
      · rcases hγ.2.eq_or_lt with rfl | h1
        · exact hR x hx
        have h2 : 0 < b := hg.1.trans hgb
        rw [(at_iff ⟨h2.le.trans hγ.1, h1⟩ x).1 hx]
        rcases below_or_above hKc.isPreconnected hbar hb.2 with h3 | h3
        · exact absurd (h3 g ⟨hg.1, hgb.le⟩) hgK
        · exact h3 γ ⟨hγ.1, h1⟩

theorem eq_ext (hK : IsClosed K) (hKc : IsConnected K) {β : ℝ} (hβ : β ∈ Ioo (0 : ℝ) 1)
    (hβK : phi β ∈ K) (hbar : ∃ x ∈ K, At 1 x)
    (h : ∀ β' ∈ Ioo (0 : ℝ) 1, ∃ γ ∈ Ico β' 1, phi γ ∉ K) :
    ∃ c d b, -1 ≤ c ∧ c ≤ 0 ∧ 0 ≤ d ∧ d ≤ 1 ∧ 0 < b ∧ b < 1 ∧ K = seg c d ∪ ray 0 b := by
  have hlow : ∀ β' ∈ Ioo (0 : ℝ) 1, phi β' ∈ K → ∀ γ ∈ Ioc 0 β', phi γ ∈ K := by
    intro β' h1 h2
    refine (below_or_above hKc.isPreconnected hbar h2).resolve_right fun h3 ↦ ?_
    obtain ⟨γ, hγ, hγK⟩ := h β' h1
    exact hγK (h3 γ hγ)
  have h0 : phi 0 ∈ K := by
    have h1 : (0 : ℝ) ∈ closure (Ioc 0 β) := by
      rw [closure_Ioc hβ.1.ne]
      exact ⟨le_rfl, hβ.1.le⟩
    have h2 := ((continuousOn_phi 0 one_pos).mono (fun γ hγ ↦ hγ.2.trans_lt hβ.2 :
      Ioc 0 β ⊆ Iio 1)).mem_closure_image h1
    rw [← hK.closure_eq]
    exact closure_mono (image_subset_iff.2 (hlow β hβ hβK)) h2
  obtain ⟨g, hg, hgK⟩ := h β hβ
  have hg0 : 0 < g := hβ.1.trans_le hg.1
  obtain ⟨b, hb, hb'⟩ := (isCompact_part hK (a := 0) hg.2).exists_isGreatest
    ⟨β, ⟨hβ.1.le, hg.1⟩, hβK⟩
  have hb0 : 0 < b := hβ.1.trans_le (hb' ⟨⟨hβ.1.le, hg.1⟩, hβK⟩)
  have hb1 : b < 1 := hb.1.2.trans_lt hg.2
  have hray : ∀ x ∈ K, At 1 x ∨ x ∈ ray 0 b := by
    intro x hx
    obtain ⟨γ, hγ⟩ := exists_at x
    rcases hγ.mem.2.eq_or_lt with rfl | h1
    · exact Or.inl hγ
    have h3 : phi γ ∈ K := (at_iff ⟨hγ.mem.1, h1⟩ x).1 hγ ▸ hx
    exact Or.inr ⟨γ, ⟨hγ.mem.1, hb' ⟨⟨hγ.mem.1, le_of_not_gt fun h2 ↦
      hgK (hlow γ ⟨hg0.trans h2, h1⟩ h3 g ⟨hg0, h2.le⟩)⟩, h3⟩⟩, hγ⟩
  have hray' : ray 0 b ⊆ K := by
    rintro x ⟨γ, hγ, hx⟩
    rw [(at_iff ⟨hγ.1, hγ.2.trans_lt hb1⟩ x).1 hx]
    rcases hγ.1.eq_or_lt with rfl | h2
    · exact h0
    · exact hlow b ⟨hb0, hb1⟩ hb.2 γ ⟨h2, hγ.2⟩
  have hmid : ∀ x ∈ ray 0 b, At 1 x → x = bar 0 := by
    rintro x ⟨γ, hγ, hx⟩ hx1
    rcases hγ.1.eq_or_lt with rfl | h2
    · rw [← phi_zero, (at_iff ⟨le_rfl, one_pos⟩ x).1 hx]
    · exact absurd ((at_iff ⟨h2.le, hγ.2.trans_lt hb1⟩ x).1 hx ▸ hx1)
        (not_at_one ⟨h2, hγ.2.trans_lt hb1⟩)
  have hb0h : height (bar 0) = 0 := height_bar ⟨by norm_num, zero_le_one⟩
  -- the part in the bar
  have hKR : IsClosed (K ∩ {x | At 1 x}) := hK.inter
    (isClosed_at.preimage (f := fun x : Loop ↦ ((1 : ℝ), x)) (by fun_prop))
  have hcp : IsCompact (height '' (K ∩ {x | At 1 x})) := hKR.isCompact.image continuous_height
  have hne : (0 : ℝ) ∈ height '' (K ∩ {x | At 1 x}) :=
    ⟨bar 0, ⟨phi_zero ▸ h0, at_one_bar 0⟩, hb0h⟩
  obtain ⟨c, hc, hc'⟩ := hcp.exists_isLeast ⟨0, hne⟩
  obtain ⟨d, hd, hd'⟩ := hcp.exists_isGreatest ⟨0, hne⟩
  have hc1 : -1 ≤ c := by
    obtain ⟨x, -, rfl⟩ := hc
    exact (height_mem x).1
  have hd1 : d ≤ 1 := by
    obtain ⟨x, -, rfl⟩ := hd
    exact (height_mem x).2
  have hcut : ∀ (A B : Set ℝ), IsClosed A → IsClosed B → A ∪ B = univ → (0 : ℝ) ∉ A →
      (∃ x ∈ K, At 1 x ∧ height x ∈ A) → ∃ x ∈ K, At 1 x ∧ height x ∈ A ∩ B := by
    intro A B hA hB hAB h0A ⟨x, hx, hx1, hxA⟩
    have h1 : IsClosed ({x | At 1 x} : Set Loop) :=
      isClosed_at.preimage (f := fun x : Loop ↦ ((1 : ℝ), x)) (by fun_prop)
    have h2 : K ⊆ ({x | At 1 x} ∩ height ⁻¹' A) ∪ ({x | At 1 x} ∩ height ⁻¹' B ∪ ray 0 b) := by
      intro y hy
      rcases hray y hy with h2 | h2
      · rcases (hAB ▸ mem_univ (height y) : height y ∈ A ∪ B) with h3 | h3
        · exact Or.inl ⟨h2, h3⟩
        · exact Or.inr (Or.inl ⟨h2, h3⟩)
      · exact Or.inr (Or.inr h2)
    obtain ⟨y, hy, ⟨hy1, hyA⟩, hy'⟩ := isPreconnected_closed_iff.1 hKc.isPreconnected _ _
      (h1.inter (hA.preimage continuous_height))
      ((h1.inter (hB.preimage continuous_height)).union (isClosed_ray 0 b)) h2
      ⟨x, hx, hx1, hxA⟩ ⟨phi 0, h0, Or.inr (mem_ray ⟨le_rfl, one_pos⟩ ⟨le_rfl, hb0.le⟩)⟩
    rcases hy' with ⟨-, hyB⟩ | hy'
    · exact ⟨y, hy, hy1, hyA, hyB⟩
    · rw [hmid y hy' hy1] at hyA
      exact absurd (hb0h ▸ hyA : (0 : ℝ) ∈ A) h0A
  refine ⟨c, d, b, hc1, hc' hne, hd' hne, hd1, hb0, hb1, subset_antisymm (fun x hx ↦ ?_) ?_⟩
  · exact (hray x hx).imp (fun h1 ↦ ⟨h1, hc' ⟨x, ⟨hx, h1⟩, rfl⟩, hd' ⟨x, ⟨hx, h1⟩, rfl⟩⟩) id
  · refine union_subset (fun x hx ↦ ?_) hray'
    suffices ∃ y ∈ K, At 1 y ∧ height y = height x by
      obtain ⟨y, hy, hy1, h1⟩ := this
      rwa [← eq_of_height hy1 hx.1 h1]
    rcases lt_trichotomy (height x) 0 with h1 | h1 | h1
    · obtain ⟨y, ⟨hy, hy1⟩, h2⟩ := hc
      obtain ⟨z, hz, hz1, h3⟩ := hcut (Iic (height x)) (Ici (height x)) isClosed_Iic isClosed_Ici
        Iic_union_Ici (not_le.2 h1) ⟨y, hy, hy1, h2 ▸ hx.2.1⟩
      exact ⟨z, hz, hz1, le_antisymm h3.1 h3.2⟩
    · obtain ⟨y, ⟨hy, hy1⟩, h2⟩ := hne
      exact ⟨y, hy, hy1, h2.trans h1.symm⟩
    · obtain ⟨y, ⟨hy, hy1⟩, h2⟩ := hd
      obtain ⟨z, hz, hz1, h3⟩ := hcut (Ici (height x)) (Iic (height x)) isClosed_Ici isClosed_Iic
        Ici_union_Iic (not_le.2 h1) ⟨y, hy, hy1, h2 ▸ hx.2.2⟩
      exact ⟨z, hz, hz1, le_antisymm h3.2 h3.1⟩

/-- The list of the subcontinua. -/
public theorem cases_continuum (hK : IsClosed K) (hKc : IsConnected K) :
    (∃ c d, -1 ≤ c ∧ c ≤ d ∧ d ≤ 1 ∧ K = seg c d) ∨
    (∃ a b, 0 < a ∧ a ≤ b ∧ b < 1 ∧ K = ray a b) ∨
    (∃ c d b, -1 ≤ c ∧ c ≤ 0 ∧ 0 ≤ d ∧ d ≤ 1 ∧ 0 < b ∧ b < 1 ∧ K = seg c d ∪ ray 0 b) ∨
    ∃ a b, 0 ≤ a ∧ a ≤ b ∧ b < 1 ∧ K = ray 0 a ∪ ray b 1 := by
  by_cases h1 : ∀ x ∈ K, At 1 x
  · exact Or.inl (eq_seg hK hKc h1)
  by_cases h2 : ∀ x ∈ K, ¬ At 1 x
  · exact Or.inr (Or.inl (eq_ray hK hKc h2))
  push Not at h1 h2
  by_cases h3 : ∃ β ∈ Ioo (0 : ℝ) 1, ∀ γ ∈ Ico β 1, phi γ ∈ K
  · obtain ⟨β, hβ, h⟩ := h3
    exact Or.inr (Or.inr (Or.inr (eq_two hK hKc hβ h)))
  · push Not at h3
    obtain ⟨x, hx, hx1⟩ := h1
    obtain ⟨β, hβ⟩ := exists_at x
    have h4 : β < 1 := hβ.mem.2.lt_of_ne fun h ↦ hx1 (h ▸ hβ)
    have h5 : x = phi β := (at_iff ⟨hβ.mem.1, h4⟩ x).1 hβ
    have h6 : 0 < β := hβ.mem.1.lt_of_ne fun h ↦ hx1 (by
      rw [h5, ← h, phi_zero]
      exact at_one_bar 0)
    exact Or.inr (Or.inr (Or.inl (eq_ext hK hKc ⟨h6, h4⟩ (h5 ▸ hx) h2 h3)))

end TopologyByExample.OpenProblems.Resolved.SineLoop
