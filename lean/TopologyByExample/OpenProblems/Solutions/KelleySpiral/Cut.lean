/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.KelleySpiral.Defs

/-!
# The cut lemma for the circle `R`

A closed preconnected subset `K` of the doubled spiral continuum `X` that meets the circle
`R = {s = 0}` but does not contain all of it lies inside `R`. The proofs of the property of
Kelley in the cited papers (Charatonik and Charatonik 2008; Castañeda-Alvarado and Vidal-Escobar
2017) treat points of `R` in the two cases `R ⊆ K` and `K ⊊ R`; this lemma is what reduces our
proof to the same two cases. The argument here is our own, and is not claimed as new.

The argument: pick a point `p ∈ R ∖ K` and a ball of radius `r` around it missing `K`, and an angle
`w` close to the angle of `p` whose lifts are not integers. For each large integer `k` with
`c = 1/(w + k)` small, the only points of `X` at height `s = c` or `s = -c` lie on the two spirals
at the angle `w` (the circles `R_n` sit at heights `1/n`, which `c` is not), so they lie in the
ball, hence outside `K`. The set `s(K)` of heights is a preconnected subset of `ℝ` containing `0`
and missing `±c` for arbitrarily small `c`, so it is `{0}`.

This file also collects small facts about the circle `ℝ/ℤ` and the classification of the points of
`X` with `|s| < 1` used in the companion file on Kelley's condition at points of `R`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.KelleySpiral

namespace Cut

/-- The height coordinate is continuous. -/
lemma continuous_sc : Continuous sc := continuous_snd.comp continuous_subtypeVal

/-- The angle coordinate is continuous. -/
lemma continuous_ang : Continuous ang := continuous_fst.comp continuous_subtypeVal

/-- Adding an integer does not change a point of the circle. -/
lemma coe_add_int (t : ℝ) (k : ℤ) : ((t + k : ℝ) : UnitAddCircle) = t := by
  simp

/-- The distance on the circle is at most the distance of any lifts. -/
lemma dist_coe_le (a b : ℝ) : dist (a : UnitAddCircle) (b : UnitAddCircle) ≤ |a - b| := by
  rw [dist_eq_norm, ← AddCircle.coe_sub, UnitAddCircle.norm_eq]
  simpa using round_le (a - b) 0

/-- Two points of the circle at distance `< δ` have lifts differing by an integer up to `δ`. -/
lemma exists_int_of_dist_lt {a b δ : ℝ} (h : dist (a : UnitAddCircle) (b : UnitAddCircle) < δ) :
    ∃ k : ℤ, |a - k - b| < δ := by
  rw [dist_eq_norm, ← AddCircle.coe_sub, UnitAddCircle.norm_eq] at h
  exact ⟨round (a - b), by rwa [sub_right_comm]⟩

/-- Distance in `X` in coordinates. -/
lemma dist_X_eq (p q : X) :
    dist p q = max (dist p.val.1 q.val.1) (dist p.val.2 q.val.2) := by
  rw [Subtype.dist_eq, Prod.dist_eq]

/-- The heights of two points of `X` differ by at most their distance. -/
lemma abs_sc_sub_le_dist (p q : X) : |sc p - sc q| ≤ dist p q := by
  rw [dist_X_eq, ← Real.dist_eq]
  exact le_max_right _ _

/-- A point of `X` with `|s| < 1` lies in the first copy `Y`. -/
lemma inY_of_abs_lt {p : X} (h : |sc p| < 1) : InY p.val := by
  have hs := abs_lt.mp h
  simp only [sc] at hs
  rcases (p.property : InY p.val ∨ InLam p.val ∨ InY (tau p.val)) with hY | hL | hT
  · exact hY
  · exact absurd hL.2.1 (by linarith)
  · exfalso
    simp only [InY, tau] at hT
    rcases hT with h0 | ⟨_, h1, _⟩ | ⟨_, h2, _⟩ <;> linarith

/-- Points of `X` at height `±1/(w + k)`, with `w` not an integer, lie at the angle `w`. -/
lemma ang_eq_of_abs_sc {w : ℝ} (hw : ∀ n : ℤ, w ≠ n) {k : ℤ} (hk : 1 < w + k) {z : X}
    (hz : |sc z| = 1 / (w + k)) : ang z = (w : UnitAddCircle) := by
  have hpos : 0 < w + k := by linarith
  have hc1 : 1 / (w + k) < 1 := by rw [div_lt_one hpos]; exact hk
  have hc0 : 0 < 1 / (w + k) := by positivity
  have hY := inY_of_abs_lt (p := z) (by rw [hz]; exact hc1)
  simp only [sc] at hz
  rcases hY with h0 | ⟨hs0, _, hθ | ⟨n, hn⟩⟩ | ⟨_, hs0, hθ⟩
  · rw [h0, abs_zero] at hz; linarith
  · rw [abs_of_pos hs0] at hz
    have : 1 / z.val.2 = w + k := by rw [hz]; field_simp
    simp only [ang, hθ, this, coe_add_int]
  · exfalso
    rw [abs_of_pos hs0] at hz
    have : 1 / z.val.2 = w + k := by rw [hz]; field_simp
    rw [this] at hn
    exact hw (n - k) (by push_cast; linarith)
  · rw [abs_of_neg hs0] at hz
    have : -1 / z.val.2 = w + k := by
      rw [div_eq_iff hs0.ne, ← neg_eq_iff_eq_neg.mpr hz.symm]; field_simp
    simp only [ang, hθ, this, coe_add_int]

/-- Near any real number there is a real number that is not an integer. -/
lemma exists_not_int_near (t : ℝ) {r : ℝ} (hr : 0 < r) :
    ∃ w : ℝ, (∀ n : ℤ, w ≠ n) ∧ |w - t| < r := by
  by_cases ht : ∃ m : ℤ, t = m
  · obtain ⟨m, rfl⟩ := ht
    set d := min r 1 / 2 with hd
    have hd0 : 0 < d := by positivity
    have hd1 : d < 1 := by
      have : min r 1 ≤ 1 := min_le_right _ _
      linarith
    have hdr : d < r := by
      have : min r 1 ≤ r := min_le_left _ _
      linarith
    refine ⟨m + d, fun n hn => ?_, by rw [add_sub_cancel_left, abs_of_pos hd0]; exact hdr⟩
    have h1 : ((0 : ℤ) : ℝ) < ((n - m : ℤ) : ℝ) := by push_cast; linarith
    have h2 : ((n - m : ℤ) : ℝ) < ((1 : ℤ) : ℝ) := by push_cast; linarith
    have h1' := Int.cast_lt.mp h1
    have h2' := Int.cast_lt.mp h2
    omega
  · push Not at ht
    exact ⟨t, ht, by rw [sub_self, abs_zero]; exact hr⟩

/-- For `w` and positive `r`, `u`, there is an integer `k` with `1 < w + k` and
`1/(w + k) < min r u`. -/
lemma exists_int_small (w : ℝ) {r u : ℝ} (hr : 0 < r) (hu : 0 < u) :
    ∃ k : ℤ, 1 < w + k ∧ 1 / (w + k) < r ∧ 1 / (w + k) < u := by
  obtain ⟨k, hk⟩ := exists_int_gt (1 / r + 1 / u + 1 + |w|)
  have hw := neg_abs_le w
  have h1r : 0 < 1 / r := by positivity
  have h1u : 0 < 1 / u := by positivity
  have hpos : 0 < w + k := by linarith
  refine ⟨k, by linarith, ?_, ?_⟩
  · rw [div_lt_iff₀ hpos]
    calc (1 : ℝ) = r * (1 / r) := by field_simp
      _ < r * (w + k) := by gcongr; linarith
  · rw [div_lt_iff₀ hpos]
    calc (1 : ℝ) = u * (1 / u) := by field_simp
      _ < u * (w + k) := by gcongr; linarith

end Cut

open Cut in
/-- Lemma C (the cut lemma): a closed preconnected subset of `X` meeting the circle `R` and not
containing all of it lies inside `R`. -/
theorem subset_R_of_not_R_subset {K : Set X} (hKc : IsClosed K) (hK : IsPreconnected K)
    {x : X} (hx : x ∈ K) (hx0 : sc x = 0) (hR : ¬ {p : X | sc p = 0} ⊆ K) :
    K ⊆ {p : X | sc p = 0} := by
  obtain ⟨p, hp0, hpK⟩ := Set.not_subset.mp hR
  have hp0 : sc p = 0 := hp0
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hKc.isOpen_compl p hpK
  obtain ⟨t₀, ht₀⟩ := QuotientAddGroup.mk_surjective (ang p)
  obtain ⟨w, hw, hwt⟩ := exists_not_int_near t₀ hr
  -- points of `X` at height `±1/(w + k)` with `1/(w + k) < r` are in the ball, so not in `K`
  have key : ∀ z : X, ∀ k : ℤ, 1 < w + k → 1 / (w + k) < r → |sc z| = 1 / (w + k) →
      z ∉ K := by
    intro z k hk hkr hz hzK
    apply hball _ hzK
    rw [mem_ball, dist_X_eq]
    have hang := ang_eq_of_abs_sc hw hk hz
    simp only [ang] at hang
    rw [hang, show p.val.1 = ang p from rfl, ← ht₀]
    refine max_lt (lt_of_le_of_lt (dist_coe_le _ _) hwt) ?_
    rw [Real.dist_eq, show p.val.2 = sc p from rfl, hp0, sub_zero]
    exact hz ▸ hkr
  have hpc : IsPreconnected (sc '' K) := hK.image _ continuous_sc.continuousOn
  intro z hz
  change sc z = 0
  by_contra hne
  have habs : 0 < |sc z| := abs_pos.mpr hne
  obtain ⟨k, hk1, hkr, hku⟩ := exists_int_small w hr habs
  have hc0 : 0 < 1 / (w + k) := by
    have : 0 < w + k := by linarith
    positivity
  rcases lt_or_gt_of_ne hne with hneg | hpos
  · rw [abs_of_neg hneg] at hku
    obtain ⟨z', hz'K, hz'⟩ : -(1 / (w + k)) ∈ sc '' K :=
      hpc.Icc_subset (mem_image_of_mem sc hz) (mem_image_of_mem sc hx)
        ⟨by linarith, by rw [hx0]; linarith⟩
    exact key z' k hk1 hkr (by rw [hz', abs_neg, abs_of_pos hc0]) hz'K
  · rw [abs_of_pos hpos] at hku
    obtain ⟨z', hz'K, hz'⟩ : 1 / (w + k) ∈ sc '' K :=
      hpc.Icc_subset (mem_image_of_mem sc hx) (mem_image_of_mem sc hz)
        ⟨by rw [hx0]; linarith, by linarith⟩
    exact key z' k hk1 hkr (by rw [hz', abs_of_pos hc0]) hz'K

end TopologyByExample.OpenProblems.Solutions.KelleySpiral
