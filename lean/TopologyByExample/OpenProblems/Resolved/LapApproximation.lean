/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Topology.Order.Lattice
import Mathlib.Tactic

/-!
# Approximating interval functions by open maps

A continuous function `h` on the unit interval all of whose sufficiently prominent local maxima
are close to `1`, and whose sufficiently prominent local minima are close to `0`, is uniformly
close to an open map of the interval onto itself. The open map is built lap by lap, each lap going
from a point where `h` is almost `1` to the next point where `h` is almost `0`, or conversely.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.LapApproximation

/-- The function `g` maps small neighbourhoods in `[c, d]` onto neighbourhoods in `[0, 1]`. -/
@[expose] public def LocOnto (g : ℝ → ℝ) (c d : ℝ) : Prop :=
  ∀ t ∈ Icc c d, ∀ ε > 0, ∃ δ > 0, ∀ y ∈ Icc (0 : ℝ) 1, |y - g t| < δ →
    ∃ s ∈ Icc c d, |s - t| < ε ∧ g s = y

/-- The function `g` is an open approximation of `h` on `[c, d]` with error at most `κ`. -/
public structure Good (h : ℝ → ℝ) (κ c d : ℝ) (g : ℝ → ℝ) : Prop where
  cont : ContinuousOn g (Icc c d)
  maps : MapsTo g (Icc c d) (Icc 0 1)
  onto : LocOnto g c d
  close : ∀ t ∈ Icc c d, |g t - h t| ≤ κ

/-- Prominent local maxima of `h` have values close to `1`. -/
@[expose] public def Peaks (η : ℝ) (h : ℝ → ℝ) : Prop :=
  ∀ u v w, 0 ≤ u → u ≤ v → v ≤ w → w ≤ 1 → (∀ t ∈ Icc u w, h t ≤ h v) →
    (u = 0 ∨ h u < h v - 4 * η) → (w = 1 ∨ h w < h v - 4 * η) → 1 - η < h v

private theorem Good.flip {h g : ℝ → ℝ} {κ c d : ℝ} (hg : Good (fun t ↦ 1 - h t) κ c d g) :
    Good h κ c d fun t ↦ 1 - g t where
  cont := continuousOn_const.sub hg.cont
  maps t ht := ⟨by linarith [(hg.maps ht).2], by linarith [(hg.maps ht).1]⟩
  onto t ht ε hε := by
    obtain ⟨δ, hδ, H⟩ := hg.onto t ht ε hε
    refine ⟨δ, hδ, fun y hy hyt ↦ ?_⟩
    obtain ⟨s, hs, hst, hsy⟩ := H (1 - y) ⟨by linarith [hy.2], by linarith [hy.1]⟩ (by
      rw [abs_sub_comm]; convert! hyt using 2; ring)
    exact ⟨s, hs, hst, by change 1 - g s = y; rw [hsy]; ring⟩
  close t ht := by
    have := hg.close t ht
    rw [abs_sub_comm]; convert! this using 2; ring

private theorem Good.glue {h g g₁ g₂ : ℝ → ℝ} {κ c z d : ℝ} (hcz : c ≤ z) (hzd : z ≤ d)
    (h1 : Good h κ c z g₁) (h2 : Good h κ z d g₂) (e1 : EqOn g g₁ (Icc c z))
    (e2 : EqOn g g₂ (Icc z d)) : Good h κ c d g := by
  have hsplit {t : ℝ} (ht : t ∈ Icc c d) : t ∈ Icc c z ∨ t ∈ Icc z d :=
    (le_total t z).imp (fun h ↦ ⟨ht.1, h⟩) fun h ↦ ⟨h, ht.2⟩
  refine ⟨?_, fun t ht ↦ ?_, fun t ht ε hε ↦ ?_, fun t ht ↦ ?_⟩
  · rw [← Icc_union_Icc_eq_Icc hcz hzd]
    exact (h1.cont.congr e1).union_of_isClosed (h2.cont.congr e2) isClosed_Icc isClosed_Icc
  · rcases hsplit ht with h | h
    · rw [e1 h]; exact h1.maps h
    · rw [e2 h]; exact h2.maps h
  · rcases hsplit ht with h | h
    · obtain ⟨δ, hδ, H⟩ := h1.onto t h ε hε
      refine ⟨δ, hδ, fun y hy hyt ↦ ?_⟩
      rw [e1 h] at hyt
      obtain ⟨s, hs, hst, hsy⟩ := H y hy hyt
      exact ⟨s, ⟨hs.1, hs.2.trans hzd⟩, hst, (e1 hs).trans hsy⟩
    · obtain ⟨δ, hδ, H⟩ := h2.onto t h ε hε
      refine ⟨δ, hδ, fun y hy hyt ↦ ?_⟩
      rw [e2 h] at hyt
      obtain ⟨s, hs, hst, hsy⟩ := H y hy hyt
      exact ⟨s, ⟨hcz.trans hs.1, hs.2⟩, hst, (e2 hs).trans hsy⟩
  · rcases hsplit ht with h | h
    · rw [e1 h]; exact h1.close t h
    · rw [e2 h]; exact h2.close t h

private theorem locOnto_of_strictAntiOn {g : ℝ → ℝ} {c d : ℝ} (hg : ContinuousOn g (Icc c d))
    (ha : StrictAntiOn g (Icc c d)) (hc : g c = 1) (hd : g d = 0) : LocOnto g c d := by
  intro t ht ε hε
  have hcd : c ≤ d := ht.1.trans ht.2
  let s₁ := max c (t - ε / 2)
  let s₂ := min d (t + ε / 2)
  have h1t : s₁ ≤ t := max_le ht.1 (by linarith)
  have h2t : t ≤ s₂ := le_min ht.2 (by linarith)
  have hs1 : s₁ ∈ Icc c d := ⟨le_max_left _ _, h1t.trans ht.2⟩
  have hs2 : s₂ ∈ Icc c d := ⟨ht.1.trans h2t, min_le_left _ _⟩
  obtain ⟨δ₁, hδ₁, H1⟩ : ∃ δ > 0, ∀ y ∈ Icc (0 : ℝ) 1, |y - g t| < δ → y ≤ g s₁ := by
    rcases h1t.lt_or_eq with h | h
    · refine ⟨g s₁ - g t, sub_pos.2 (ha hs1 ht h), fun y _ hy' ↦ ?_⟩
      linarith [(abs_lt.1 hy').2]
    · have : s₁ = c := by
        rcases max_choice c (t - ε / 2) with h' | h'
        · exact h'
        · exact absurd (h'.symm.trans h) (by linarith)
      exact ⟨1, one_pos, fun y hy _ ↦ by rw [this, hc]; exact hy.2⟩
  obtain ⟨δ₂, hδ₂, H2⟩ : ∃ δ > 0, ∀ y ∈ Icc (0 : ℝ) 1, |y - g t| < δ → g s₂ ≤ y := by
    rcases h2t.lt_or_eq with h | h
    · refine ⟨g t - g s₂, sub_pos.2 (ha ht hs2 h), fun y _ hy' ↦ ?_⟩
      linarith [(abs_lt.1 hy').1]
    · have : s₂ = d := by
        rcases min_choice d (t + ε / 2) with h' | h'
        · exact h'
        · exact absurd (h.trans h') (by linarith)
      exact ⟨1, one_pos, fun y hy _ ↦ by rw [this, hd]; exact hy.1⟩
  refine ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun y hy hyt ↦ ?_⟩
  obtain ⟨s, hs, hsy⟩ := intermediate_value_Icc' (h1t.trans h2t)
    (hg.mono (Icc_subset_Icc hs1.1 hs2.2))
    ⟨H2 y hy (hyt.trans_le (min_le_right _ _)), H1 y hy (hyt.trans_le (min_le_left _ _))⟩
  refine ⟨s, ⟨hs1.1.trans hs.1, hs.2.trans hs2.2⟩, abs_lt.2 ⟨?_, ?_⟩, hsy⟩
  · linarith [hs.1, le_max_right c (t - ε / 2)]
  · linarith [hs.2, min_le_right d (t + ε / 2)]

/-- A lap: an almost decreasing function which is almost `1` at the left end and almost `0` at the
right end is close to a decreasing homeomorphism onto `[0, 1]`. -/
private theorem exists_lap {h : ℝ → ℝ} (hh : Continuous h) {η c d : ℝ} (hη : 0 < η)
    (hη' : η ≤ 1 / 20) (h01 : ∀ t, h t ∈ Icc (0 : ℝ) 1) (hcd : c < d)
    (hdec : ∀ r ∈ Icc c d, ∀ s ∈ Icc r d, h s ≤ h r + 6 * η) (hc : 1 - 8 * η ≤ h c)
    (hd : h d ≤ 6 * η) : ∃ g, Good h (15 * η) c d g ∧ g c = 1 ∧ g d = 0 := by
  let k (r : ℝ) : ℝ := sInf ((fun s ↦ h (c + s * (r - c))) '' Icc 0 1)
  have hk : Continuous k := isCompact_Icc.continuous_sInf
    (f := fun r s ↦ h (c + s * (r - c)))
    (hh.comp (by fun_prop : Continuous fun p : ℝ × ℝ ↦ c + p.2 * (p.1 - c)))
  have hcpt (r : ℝ) : IsCompact ((fun s ↦ h (c + s * (r - c))) '' Icc (0 : ℝ) 1) :=
    isCompact_Icc.image (by fun_prop)
  have k1 {r r' : ℝ} (hr : r' ∈ Icc c r) : k r ≤ h r' := by
    refine csInf_le (hcpt r).bddBelow ?_
    rcases (hr.1.trans hr.2).eq_or_lt with h' | h'
    · exact ⟨0, by simp, by simp [le_antisymm hr.1 (hr.2.trans h'.ge)]⟩
    · have h' : 0 < r - c := sub_pos.2 h'
      refine ⟨(r' - c) / (r - c), ⟨div_nonneg (sub_nonneg.2 hr.1) h'.le,
        (div_le_one h').2 (by linarith [hr.2])⟩, ?_⟩
      change h (c + (r' - c) / (r - c) * (r - c)) = h r'
      rw [div_mul_cancel₀ _ h'.ne', add_sub_cancel]
  have k2 {r : ℝ} (hr : c ≤ r) : ∃ r' ∈ Icc c r, k r = h r' := by
    obtain ⟨s, hs, hs'⟩ := (hcpt r).sInf_mem ((nonempty_Icc.2 zero_le_one).image _)
    exact ⟨c + s * (r - c), ⟨by nlinarith [hs.1], by nlinarith [hs.2]⟩, hs'.symm⟩
  have hkc : k c = h c := by
    obtain ⟨r', hr', e⟩ := k2 le_rfl
    rw [e, le_antisymm hr'.2 hr'.1]
  have hkanti : AntitoneOn k (Icc c d) := fun r hr s hs hrs ↦ by
    obtain ⟨r', hr', e⟩ := k2 hr.1
    rw [e]; exact k1 ⟨hr'.1, hr'.2.trans hrs⟩
  have hkh {r : ℝ} (hr : r ∈ Icc c d) : k r ≤ h r ∧ h r ≤ k r + 6 * η := by
    refine ⟨k1 ⟨hr.1, le_rfl⟩, ?_⟩
    obtain ⟨r', hr', e⟩ := k2 hr.1
    rw [e]; exact hdec r' ⟨hr'.1, hr'.2.trans hr.2⟩ r ⟨hr'.2, hr.2⟩
  have hcm : c ∈ Icc c d := ⟨le_rfl, hcd.le⟩
  have hdm : d ∈ Icc c d := ⟨hcd.le, le_rfl⟩
  have hp0 : 0 ≤ k d := by obtain ⟨r', -, e⟩ := k2 hcd.le; rw [e]; exact (h01 r').1
  have hp1 : k d ≤ 6 * η := (hkh hdm).1.trans hd
  have hq0 : 1 - 8 * η ≤ k c := hkc ▸ hc
  have hq1 : k c ≤ 1 := hkc ▸ (h01 c).2
  have hpq : 0 < k c - k d := by linarith
  have hdc : 0 < d - c := sub_pos.2 hcd
  let A (r : ℝ) : ℝ := (k r - k d) / (k c - k d)
  let B (r : ℝ) : ℝ := (d - r) / (d - c)
  have hA {r : ℝ} (hr : r ∈ Icc c d) : 0 ≤ A r ∧ A r ≤ 1 ∧ |A r - k r| ≤ 8 * η := by
    have h1 := hkanti hr hdm hr.2
    have h2 := hkanti hcm hr hr.1
    have h3 : 0 ≤ A r := div_nonneg (by linarith) hpq.le
    have h4 : A r ≤ 1 := (div_le_one hpq).2 (by linarith)
    have h5 : k r = k d + A r * (k c - k d) := by
      change k r = k d + (k r - k d) / (k c - k d) * (k c - k d)
      rw [div_mul_cancel₀ _ hpq.ne']; ring
    refine ⟨h3, h4, ?_⟩
    have h6 : A r - k r = A r * (1 - k c) - (1 - A r) * k d := by linear_combination -h5
    have h7 : A r * (1 - k c) ≤ 1 * (8 * η) :=
      mul_le_mul h4 (by linarith) (by linarith) zero_le_one
    have h8 : (1 - A r) * k d ≤ 1 * (6 * η) :=
      mul_le_mul (by linarith) hp1 hp0 zero_le_one
    have h9 : 0 ≤ A r * (1 - k c) := mul_nonneg h3 (by linarith)
    have h10 : 0 ≤ (1 - A r) * k d := mul_nonneg (by linarith) hp0
    rw [h6, abs_le]; constructor <;> linarith
  have hB {r : ℝ} (hr : r ∈ Icc c d) : 0 ≤ B r ∧ B r ≤ 1 :=
    ⟨div_nonneg (by linarith [hr.2]) hdc.le, (div_le_one hdc).2 (by linarith [hr.1])⟩
  let g (r : ℝ) : ℝ := (1 - η) * A r + η * B r
  have hgcont : Continuous g := by
    have hAc : Continuous A := (hk.sub continuous_const).div_const _
    have hBc : Continuous B := (continuous_const.sub continuous_id).div_const _
    exact (continuous_const.mul hAc).add (continuous_const.mul hBc)
  have hganti : StrictAntiOn g (Icc c d) := fun r hr s hs hrs ↦ by
    have h1 : A s ≤ A r :=
      div_le_div_of_nonneg_right (by linarith [hkanti hr hs hrs.le]) hpq.le
    have h2 : B s < B r := div_lt_div_of_pos_right (by linarith) hdc
    have h3 : (1 - η) * A s ≤ (1 - η) * A r := mul_le_mul_of_nonneg_left h1 (by linarith)
    have h4 : η * B s < η * B r := mul_lt_mul_of_pos_left h2 hη
    change (1 - η) * A s + η * B s < (1 - η) * A r + η * B r
    linarith
  have hgc : g c = 1 := by
    change (1 - η) * ((k c - k d) / (k c - k d)) + η * ((d - c) / (d - c)) = 1
    rw [div_self hpq.ne', div_self hdc.ne']; ring
  have hgd : g d = 0 := by
    change (1 - η) * ((k d - k d) / (k c - k d)) + η * ((d - d) / (d - c)) = 0
    simp
  refine ⟨g, ⟨hgcont.continuousOn, fun r hr ↦ ⟨?_, ?_⟩,
    locOnto_of_strictAntiOn hgcont.continuousOn hganti hgc hgd, fun r hr ↦ ?_⟩, hgc, hgd⟩
  · rw [← hgd]; exact hganti.antitoneOn hr hdm hr.2
  · rw [← hgc]; exact hganti.antitoneOn hcm hr hr.1
  · obtain ⟨h1, h2, h3⟩ := hA hr
    obtain ⟨h4, h5⟩ := hB hr
    obtain ⟨h6, h7⟩ := hkh hr
    have h8 : g r - h r = (A r - k r) + (k r - h r) + η * (B r - A r) := by
      change (1 - η) * A r + η * B r - h r = _; ring
    have h9 : |η * (B r - A r)| ≤ η * 1 := by
      rw [abs_mul, abs_of_pos hη]
      exact mul_le_mul_of_nonneg_left (abs_le.2 ⟨by linarith, by linarith⟩) hη.le
    have h10 := abs_le.1 h3
    have h11 := abs_le.1 h9
    rw [h8, abs_le]; constructor <;> linarith [h10.1, h10.2, h11.1, h11.2]

/-- The standing assumptions on `h`. -/
private structure Hyp (η δ : ℝ) (h : ℝ → ℝ) : Prop where
  cont : Continuous h
  mem : ∀ t, h t ∈ Icc (0 : ℝ) 1
  peaks : Peaks η h
  troughs : Peaks η fun t ↦ 1 - h t
  modulus : ∀ x ∈ Icc (0 : ℝ) 1, ∀ y ∈ Icc (0 : ℝ) 1, |x - y| ≤ δ → |h x - h y| ≤ 1 / 2

private theorem Hyp.flip {η δ : ℝ} {h : ℝ → ℝ} (H : Hyp η δ h) : Hyp η δ fun t ↦ 1 - h t where
  cont := continuous_const.sub H.cont
  mem t := ⟨by linarith [(H.mem t).2], by linarith [(H.mem t).1]⟩
  peaks := H.troughs
  troughs := by simpa using H.peaks
  modulus x hx y hy hxy := by
    have := H.modulus x hx y hy hxy
    rw [abs_sub_comm]; convert! this using 2; ring

private theorem dec_first {η δ : ℝ} {h : ℝ → ℝ} (H : Hyp η δ h) (hη : 0 < η) {c z : ℝ}
    (hc0 : 0 ≤ c) (hz1 : z ≤ 1) (hc : c = 0 ∨ 1 - 2 * η ≤ h c) (hz : h z ≤ 2 * η)
    (hfirst : ∀ t ∈ Icc c z, h t ≤ 2 * η → z ≤ t) :
    ∀ r ∈ Icc c z, ∀ s ∈ Icc r z, h s ≤ h r + 6 * η := by
  intro r hr s hs
  by_contra! hlt
  obtain ⟨v, hv, hmin⟩ := isCompact_Icc.exists_isMinOn (nonempty_Icc.2 (hr.1.trans hs.1))
    H.cont.continuousOn
  have hvr : h v ≤ h r := hmin ⟨hr.1, hs.1⟩
  have h1 := (H.mem s).2
  have h2 := (H.mem v).1
  have := H.troughs c v s hc0 hv.1 hv.2 (hs.2.trans hz1) (fun t ht ↦ by
    have : h v ≤ h t := hmin ht
    linarith) (hc.imp_right fun h ↦ by linarith) (Or.inr (by linarith))
  have hzv := hfirst v ⟨hv.1, hv.2.trans hs.2⟩ (by linarith)
  have : s = z := le_antisymm hs.2 (hzv.trans hv.2)
  rw [this] at hlt
  linarith [(H.mem r).1]

private theorem small_last {η δ : ℝ} {h : ℝ → ℝ} (H : Hyp η δ h) (hη : 0 < η) {z : ℝ}
    (hz0 : 0 ≤ z) (hz : h z ≤ 2 * η) (hlast : ∀ t ∈ Icc z 1, h t < 1 - 2 * η) :
    ∀ s ∈ Icc z 1, h s ≤ 6 * η := by
  intro s hs
  obtain ⟨v, hv, hmax⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.2 (hs.1.trans hs.2))
    H.cont.continuousOn
  by_contra! hlt
  have hsv : h s ≤ h v := hmax hs
  have := H.peaks z v 1 hz0 hv.1 hv.2 le_rfl (fun t ht ↦ hmax ht) (Or.inr (by linarith))
    (Or.inl rfl)
  linarith [hlast v hv]

private theorem exists_good_aux {η δ : ℝ} (hη : 0 < η) (hη' : η ≤ 1 / 20) (n : ℕ) :
    ∀ (h : ℝ → ℝ) (c : ℝ), Hyp η δ h → 0 ≤ c → 1 - c ≤ n * δ →
      (c = 0 ∨ 1 - 2 * η ≤ h c) →
      (∃ p ∈ Icc c 1, 1 - 2 * η ≤ h p ∧ ∀ q ∈ Icc c 1, h q ≤ 2 * η → p < q) →
      (∃ q ∈ Icc c 1, h q ≤ 2 * η) → ∃ g, Good h (15 * η) c 1 g ∧ g c = 1 := by
  induction n with
  | zero =>
    rintro h c - - hc - ⟨p, hp, -, hpq⟩ ⟨q, hq, hq'⟩
    have := hpq q hq hq'
    simp only [Nat.cast_zero, zero_mul] at hc
    linarith [hp.1, hq.2]
  | succ n ih =>
    rintro h c H hc0 hcn hc ⟨p, hp, hph, hpq⟩ ⟨q, hq, hq'⟩
    obtain ⟨z, ⟨hz, hzl⟩, hzmin⟩ := (isCompact_Icc.inter_right
      (isClosed_le H.cont (continuous_const (y := 2 * η)))).exists_isLeast
      (s := Icc c 1 ∩ {t | h t ≤ 2 * η}) ⟨q, hq, hq'⟩
    have hzl : h z ≤ 2 * η := hzl
    have hfirst (t : ℝ) (ht : t ∈ Icc c z) (h : h t ≤ 2 * η) : z ≤ t :=
      hzmin ⟨⟨ht.1, ht.2.trans hz.2⟩, h⟩
    have hpz : p < z := hpq z hz hzl
    have hcz : c < z := hp.1.trans_lt hpz
    have hz0 : 0 ≤ z := hc0.trans hcz.le
    have hdec := dec_first H hη hc0 hz.2 hc hzl hfirst
    have hhc : 1 - 8 * η ≤ h c := by
      linarith [hdec c ⟨le_rfl, hcz.le⟩ p ⟨hp.1, hpz.le⟩]
    by_cases hhigh : ∃ q ∈ Icc z 1, 1 - 2 * η ≤ h q
    · obtain ⟨q', hq'z, hq'h⟩ := hhigh
      have hstep : δ < z - p := by
        by_contra! hle
        have := H.modulus z ⟨hz0, hz.2⟩ p ⟨hc0.trans hp.1, hp.2⟩ (by
          rwa [abs_of_pos (sub_pos.2 hpz)])
        linarith [(abs_le.1 this).1]
      obtain ⟨g₂, hg₂, hg₂z⟩ := ih (fun t ↦ 1 - h t) z H.flip hz0 (by
          push_cast at hcn; linarith [hp.1]) (Or.inr (by linarith))
        ⟨z, ⟨le_rfl, hz.2⟩, by linarith, fun q hq hq' ↦ hq.1.lt_of_ne fun e ↦ by
          subst e; linarith⟩ ⟨q', hq'z, by linarith⟩
      obtain ⟨g₁, hg₁, hg₁c, hg₁z⟩ := exists_lap H.cont hη hη' H.mem hcz hdec hhc (by linarith)
      refine ⟨fun t ↦ if t ≤ z then g₁ t else 1 - g₂ t,
        hg₁.glue hcz.le hz.2 hg₂.flip (fun t ht ↦ ite_eq_left ht.2) fun t ht ↦ ?_,
        (ite_eq_left hcz.le).trans hg₁c⟩
      rcases ht.1.eq_or_lt with h | h
      · subst h; simp [hg₁z, hg₂z]
      · exact ite_eq_right (not_le.2 h)
    · push Not at hhigh
      have hsmall := small_last H hη hz0 hzl hhigh
      obtain ⟨g, hg, hgc, -⟩ := exists_lap H.cont hη hη' H.mem (hcz.trans_le hz.2)
        (fun r hr s hs ↦ by
          rcases le_total s z with h | h
          · exact hdec r ⟨hr.1, hs.1.trans h⟩ s ⟨hs.1, h⟩
          · linarith [hsmall s ⟨h, hs.2⟩, (H.mem r).1]) hhc (hsmall 1 ⟨hz.2, le_rfl⟩)
      exact ⟨g, hg, hgc⟩

/-- A function on the unit interval whose prominent maxima are almost `1` and whose prominent
minima are almost `0`, and which takes values of both kinds, is close to an open map. -/
public theorem exists_good {η : ℝ} (hη : 0 < η) (hη' : η ≤ 1 / 20) {h : ℝ → ℝ} (hh : Continuous h)
    (h01 : ∀ t, h t ∈ Icc (0 : ℝ) 1) (hp : Peaks η h) (ht : Peaks η fun t ↦ 1 - h t)
    (hlow : ∃ q ∈ Icc (0 : ℝ) 1, h q ≤ 2 * η) (hhigh : ∃ q ∈ Icc (0 : ℝ) 1, 1 - 2 * η ≤ h q) :
    ∃ g, Good h (15 * η) 0 1 g := by
  obtain ⟨δ, hδ, hδ'⟩ := Metric.uniformContinuousOn_iff_le.1
    (isCompact_Icc.uniformContinuousOn_of_continuous hh.continuousOn) (1 / 2) (by norm_num)
  obtain ⟨n, hn⟩ := exists_nat_ge (1 / δ)
  have H : Hyp η δ h := ⟨hh, h01, hp, ht, hδ'⟩
  have hn : (1 : ℝ) - 0 ≤ n * δ := by rw [sub_zero]; exact (div_le_iff₀ hδ).1 hn
  obtain ⟨z, ⟨hz, hzl⟩, hzmin⟩ := (isCompact_Icc.inter_right
    (isClosed_le hh (continuous_const (y := 2 * η)))).exists_isLeast
    (s := Icc 0 1 ∩ {t | h t ≤ 2 * η}) hlow
  obtain ⟨y, ⟨hy, hyh⟩, hymin⟩ := (isCompact_Icc.inter_right
    (isClosed_le (continuous_const (y := 1 - 2 * η)) hh)).exists_isLeast
    (s := Icc 0 1 ∩ {t | 1 - 2 * η ≤ h t}) hhigh
  have hzl : h z ≤ 2 * η := hzl
  have hyh : 1 - 2 * η ≤ h y := hyh
  rcases lt_trichotomy y z with hyz | rfl | hyz
  · obtain ⟨g, hg, -⟩ := exists_good_aux hη hη' n h 0 H le_rfl hn (Or.inl rfl)
      ⟨y, hy, hyh, fun q hq hq' ↦ hyz.trans_le (hzmin ⟨hq, hq'⟩)⟩ ⟨z, hz, hzl⟩
    exact ⟨g, hg⟩
  · linarith
  · obtain ⟨g, hg, -⟩ := exists_good_aux hη hη' n _ 0 H.flip le_rfl hn (Or.inl rfl)
      ⟨z, hz, by linarith, fun q hq hq' ↦ hyz.trans_le (hymin ⟨hq, by
        change 1 - 2 * η ≤ h q; linarith⟩)⟩ ⟨y, hy, by linarith⟩
    exact ⟨_, hg.flip⟩

end TopologyByExample.OpenProblems.Resolved.LapApproximation
