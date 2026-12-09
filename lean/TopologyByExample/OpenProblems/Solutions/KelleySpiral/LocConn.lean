/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.KelleySpiral.Defs

/-!
# The doubled spiral continuum is connected im kleinen off the limit circles

Let `x` be a point of the continuum `X` of `KelleySpiral.Defs` whose radial coordinate `s` satisfies
`s ≠ 0` and `s ≤ 2`, so that `x` lies in the first copy off the limit circle `R`, or on the lower
half of the joining segment `Λ`. We show that `X` is connected im kleinen at `x`: every point `y`
close enough to `x` lies, together with `x`, in a compact connected subset of `X` contained in a
prescribed ball about `x`. As a consequence, the metric form of Kelley's condition holds at `x`
for every subcontinuum `K ∋ x`, with the witness `K ∪ C`.

This is the easy case of the proof that `X` has the property of Kelley, in the papers of
J. J. Charatonik and W. J. Charatonik, *Property of Kelley for the Cartesian products and
hyperspaces*, Proc. Amer. Math. Soc. 136 (2008) 341–346, Theorem 1, and of E. Castañeda-Alvarado
and I. Vidal-Escobar, *Property of being semi-Kelley for the cartesian products and hyperspaces*,
Comment. Math. Univ. Carolin. 58 (2017) 359–369, Theorem 2.2 (1), where it is handled by local
connectedness of `X` at such points. The argument written out here is ours and is not claimed as
new.

Near `x`, the space `X` is covered by at most three pieces through `x`, each the image of an
interval under a parametrization: the inner spiral (parameter `-1/s`), the outer spiral
(parameter `1/s`), a circle `R_n` (parameter a lift of the angle) and the segment `Λ` (parameter
`s`). A point `y` of `X` near `x` lies on one of these pieces with parameter near that of `x`, and
the image of the parameter interval between them is the required small continuum. Points of `X`
of other kinds are excluded near `x`: the outer spiral approaches `R_n` only near its junction
point `q_n`, the circles `R_m` have isolated radii, and `Λ` lies on the angle `0`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open TopologyByExample.OpenProblems.Solutions.WijsmanBaire

namespace TopologyByExample.OpenProblems.Solutions.KelleySpiral

namespace LocConn

/-- `x` and `y` lie in a compact connected subset of `X` inside the ball of radius `ε` about
`x`. -/
def SmallConn (x y : X) (ε : ℝ) : Prop :=
  ∃ C : Set X, IsCompact C ∧ IsConnected C ∧ x ∈ C ∧ y ∈ C ∧ C ⊆ ball x ε

/-- The distance in `X` controls the distances of the two coordinates. -/
theorem dist_lt {x y : X} {δ : ℝ} (h : dist x y < δ) :
    dist (ang x) (ang y) < δ ∧ |sc x - sc y| < δ := by
  have e : dist x y = max (dist (ang x) (ang y)) (dist (sc x) (sc y)) := by
    rw [Subtype.dist_eq, Prod.dist_eq]; rfl
  rw [e, max_lt_iff, Real.dist_eq] at h
  exact h

/-- Points of the second copy have radial coordinate at least `3`. -/
theorem three_le_of_inY_tau {p : E} (h : InY (tau p)) : 3 ≤ p.2 := by
  unfold InY tau at h
  rcases h with h | ⟨h1, h2, -⟩ | ⟨h1, h2, -⟩ <;> dsimp only at * <;> linarith

/-- Points of the first copy have radial coordinate at most `1`. -/
theorem le_one_of_inY {p : E} (h : InY p) : p.2 ≤ 1 := by
  rcases h with h | ⟨-, h, -⟩ | ⟨-, h, -⟩ <;> linarith

/-- On the unit circle, the distance of two angles is at most the distance of their lifts. -/
theorem dist_coe_le (a b : ℝ) : dist (a : UnitAddCircle) (b : UnitAddCircle) ≤ |a - b| := by
  rw [dist_eq_norm, ← AddCircle.coe_sub, UnitAddCircle.norm_eq]
  simpa using round_le (a - b) 0

/-- Every angle has a lift whose distance from a given real number is the distance of the
angles. -/
theorem exists_lift (θ : UnitAddCircle) (a : ℝ) :
    ∃ t : ℝ, (t : UnitAddCircle) = θ ∧ |t - a| = dist θ (a : UnitAddCircle) := by
  obtain ⟨u, hu⟩ := QuotientAddGroup.mk_surjective (θ - (a : UnitAddCircle))
  have hu' : (u : UnitAddCircle) = θ - (a : UnitAddCircle) := hu
  have h0 : (((round u : ℤ) : ℝ) : UnitAddCircle) = 0 :=
    (AddCircle.coe_eq_zero_iff 1).2 ⟨round u, by simp⟩
  refine ⟨a + (u - round u), ?_, ?_⟩
  · rw [AddCircle.coe_add, AddCircle.coe_sub, h0, sub_zero, hu', add_sub_cancel]
  · rw [dist_eq_norm, ← hu', UnitAddCircle.norm_eq, add_sub_cancel_left]

/-- An image of an interval lying in `X` yields small connected sets: if `x = γ tₓ`, then for
`t` near `tₓ` the point `γ t` lies with `x` in a small compact connected subset of `X`. -/
theorem piece {γ : ℝ → E} {J : Set ℝ} (hγ : ContinuousOn γ J) (hJ : J.OrdConnected)
    (hX : ∀ t ∈ J, γ t ∈ XSet) {x : X} {tx : ℝ} (htx : tx ∈ J) (hx : x.val = γ tx)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ η > 0, ∀ t ∈ J, |t - tx| < η → ∀ y : X, y.val = γ t → SmallConn x y ε := by
  obtain ⟨η, hη, h⟩ := Metric.continuousWithinAt_iff.mp (hγ tx htx) ε hε
  refine ⟨η, hη, fun t ht hlt y hy => ?_⟩
  have hsJ : uIcc tx t ⊆ J := hJ.uIcc_subset htx ht
  have himg : Subtype.val '' (Subtype.val ⁻¹' (γ '' uIcc tx t) : Set X) = γ '' uIcc tx t := by
    rw [Subtype.image_preimage_coe]
    refine inter_eq_right.mpr ?_
    rintro _ ⟨u, hu, rfl⟩
    exact hX u (hsJ hu)
  have hcont : ContinuousOn γ (uIcc tx t) := hγ.mono hsJ
  have hxC : x ∈ (Subtype.val ⁻¹' (γ '' uIcc tx t) : Set X) := ⟨tx, left_mem_uIcc, hx.symm⟩
  refine ⟨Subtype.val ⁻¹' (γ '' uIcc tx t), ?_, ⟨⟨x, hxC⟩, ?_⟩, hxC,
    ⟨t, right_mem_uIcc, hy.symm⟩, ?_⟩
  · rw [Topology.IsInducing.subtypeVal.isCompact_iff, himg]
    exact isCompact_uIcc.image_of_continuousOn hcont
  · rw [← Topology.IsInducing.subtypeVal.isPreconnected_image, himg]
    exact isPreconnected_uIcc.image _ hcont
  · rintro z ⟨u, hu, hz⟩
    rw [mem_ball, Subtype.dist_eq, ← hz, hx]
    exact h (hsJ hu) (by rw [Real.dist_eq]; exact (abs_sub_left_of_mem_uIcc hu).trans_lt hlt)

/-- Points of the outer spiral lie in `X`. -/
theorem outer_mem {φ : ℝ} (h : φ ∈ Ici (1 : ℝ)) : outer φ ∈ XSet := by
  have h1 : (1 : ℝ) ≤ φ := h
  refine Or.inl (Or.inr (Or.inl ⟨by simp only [outer]; positivity, ?_, Or.inl ?_⟩))
  · simp only [outer]
    rw [div_le_one (by linarith)]
    exact h1
  · simp [outer]

/-- Points of the inner spiral lie in `X`. -/
theorem inner_mem {φ : ℝ} (h : φ ∈ Ici (1 : ℝ)) : inner φ ∈ XSet := by
  have h1 : (1 : ℝ) ≤ φ := h
  have hφ : φ ≠ 0 := by positivity
  refine Or.inl (Or.inr (Or.inr ⟨?_, ?_, ?_⟩)) <;> simp only [inner]
  · rw [le_div_iff₀ (by linarith)]; linarith
  · exact div_neg_of_neg_of_pos (by norm_num) (by linarith)
  · congr 1; field_simp

/-- The circles `R_n` lie in `X`. -/
theorem circ_mem {c : ℝ} (h0 : 0 < c) (h1 : c ≤ 1) (hn : ∃ n : ℕ, 1 / c = n) (t : ℝ) :
    circ c t ∈ XSet :=
  Or.inl (Or.inr (Or.inl ⟨h0, h1, Or.inr hn⟩))

/-- The segment `Λ` lies in `X`. -/
theorem lam_mem {t : ℝ} (h : t ∈ Icc (1 : ℝ) 3) : ((0 : UnitAddCircle), t) ∈ XSet :=
  Or.inr (Or.inl ⟨rfl, h.1, h.2⟩)

/-- The outer spiral is continuous on `[1, ∞)`. -/
theorem continuousOn_outer : ContinuousOn outer (Ici 1) :=
  (AddCircle.continuous_mk' (1 : ℝ)).continuousOn.prodMk
    (continuousOn_const.div continuousOn_id fun φ (hφ : (1 : ℝ) ≤ φ) => by positivity)

/-- The inner spiral is continuous on `[1, ∞)`. -/
theorem continuousOn_inner : ContinuousOn inner (Ici 1) :=
  (AddCircle.continuous_mk' (1 : ℝ)).continuousOn.prodMk
    (continuousOn_const.div continuousOn_id fun φ (hφ : (1 : ℝ) ≤ φ) => by positivity)

/-- A point with angle `1/s` is the point of the outer spiral with parameter `1/s`. -/
theorem val_eq_outer {p : X} (hθ : ang p = ((1 / sc p : ℝ) : UnitAddCircle)) :
    p.val = outer (1 / sc p) :=
  Prod.ext hθ (by simp only [outer, one_div_one_div]; rfl)

/-- A point with angle `-1/s` is the point of the inner spiral with parameter `-1/s`. -/
theorem val_eq_inner {p : X} (hθ : ang p = ((-1 / sc p : ℝ) : UnitAddCircle)) :
    p.val = inner (-1 / sc p) :=
  Prod.ext hθ (by simp only [inner]; field_simp; rfl)

/-- A point with negative radial coordinate lies on the inner spiral. -/
theorem of_sc_neg {p : X} (h : sc p < 0) :
    -1 ≤ sc p ∧ ang p = ((-1 / sc p : ℝ) : UnitAddCircle) := by
  have hs : p.val.2 < 0 := h
  rcases p.property with hY | hL | hT
  · rcases hY with h' | ⟨h', -⟩ | ⟨h1, -, h3⟩
    · exact absurd h' hs.ne
    · exact absurd h' (not_lt.2 hs.le)
    · exact ⟨h1, h3⟩
  · exact absurd hL.2.1 (by linarith)
  · exact absurd (three_le_of_inY_tau hT) (by linarith)

/-- `-1/s ≥ 1` for `-1 ≤ s < 0`. -/
theorem one_le_neg_one_div {s : ℝ} (h1 : -1 ≤ s) (h0 : s < 0) : -1 / s ∈ Ici (1 : ℝ) := by
  rw [mem_Ici, le_div_iff_of_neg h0]; linarith

/-- `1/s ≥ 1` for `0 < s ≤ 1`. -/
theorem one_le_one_div {s : ℝ} (h0 : 0 < s) (h1 : s ≤ 1) : 1 / s ∈ Ici (1 : ℝ) := by
  rw [mem_Ici, le_div_iff₀ h0]; linarith

/-- Two natural numbers at distance less than `1` are equal. -/
theorem nat_eq_of_abs_lt {m n : ℕ} (h : |(m : ℝ) - n| < 1) : m = n := by
  rw [abs_sub_lt_iff] at h
  rcases lt_trichotomy m n with hmn | rfl | hmn
  · have : (m : ℝ) + 1 ≤ n := by exact_mod_cast hmn
    linarith
  · rfl
  · have : (n : ℝ) + 1 ≤ m := by exact_mod_cast hmn
    linarith

/-- A nonnegative real number which is not a natural number is at positive distance from all
natural numbers. -/
theorem exists_gap {v : ℝ} (hv : 0 ≤ v) (hn : ¬ ∃ n : ℕ, v = n) :
    ∃ r > 0, ∀ m : ℕ, r ≤ |(m : ℝ) - v| := by
  have hle : (⌊v⌋₊ : ℝ) ≤ v := Nat.floor_le hv
  have hlt : v < ⌊v⌋₊ + 1 := Nat.lt_floor_add_one v
  have hne : (⌊v⌋₊ : ℝ) < v := lt_of_le_of_ne hle fun h => hn ⟨_, h.symm⟩
  refine ⟨min (v - ⌊v⌋₊) (⌊v⌋₊ + 1 - v), lt_min (by linarith) (by linarith), fun m => ?_⟩
  rcases le_or_gt m ⌊v⌋₊ with hm | hm
  · have : (m : ℝ) ≤ ⌊v⌋₊ := by exact_mod_cast hm
    have := neg_abs_le ((m : ℝ) - v)
    exact (min_le_left _ _).trans (by linarith)
  · have : (⌊v⌋₊ : ℝ) + 1 ≤ m := by exact_mod_cast hm
    have := le_abs_self ((m : ℝ) - v)
    exact (min_le_right _ _).trans (by linarith)

/-- The map `s ↦ 1/s` is continuous at `s₀ ≠ 0`, in the metric form. -/
theorem one_div_close {s₀ : ℝ} (h : s₀ ≠ 0) {η : ℝ} (hη : 0 < η) :
    ∃ δ > 0, ∀ s : ℝ, |s₀ - s| < δ → |1 / s - 1 / s₀| < η := by
  obtain ⟨δ, hδ, hd⟩ := Metric.continuousAt_iff.mp
    (continuousAt_const.div continuousAt_id h : ContinuousAt (fun s : ℝ => 1 / s) s₀) η hη
  refine ⟨δ, hδ, fun s hs => ?_⟩
  have := hd (x := s) (by rw [Real.dist_eq, abs_sub_comm]; exact hs)
  rwa [Real.dist_eq] at this

/-- Case of the inner spiral: `s < 0`. -/
theorem case_neg {x : X} (h0 : sc x < 0) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ y : X, dist x y < δ → SmallConn x y ε := by
  obtain ⟨hs1, hθ⟩ := of_sc_neg h0
  obtain ⟨η, hη, hP⟩ := piece continuousOn_inner ordConnected_Ici (fun t ht => inner_mem ht)
    (one_le_neg_one_div hs1 h0) (val_eq_inner hθ) hε
  obtain ⟨δ, hδ, hd⟩ := one_div_close h0.ne hη
  refine ⟨min δ (-sc x), lt_min hδ (by linarith), fun y hy => ?_⟩
  have hs := (dist_lt hy).2
  have hs1 : |sc x - sc y| < δ := hs.trans_le (min_le_left _ _)
  have hs2 : |sc x - sc y| < -sc x := hs.trans_le (min_le_right _ _)
  rw [abs_sub_lt_iff] at hs2
  have hy0 : sc y < 0 := by linarith
  obtain ⟨hys1, hyθ⟩ := of_sc_neg hy0
  refine hP _ (one_le_neg_one_div hys1 hy0) ?_ y (val_eq_inner hyθ)
  have := hd _ hs1
  rw [neg_div, neg_div (sc x), neg_sub_neg, abs_sub_comm]
  exact this

/-- Points of `X` near a point with `0 < s ≤ 1` lying on the outer spiral. -/
theorem kind_outer {x : X} (h0 : 0 < sc x) (h1 : sc x ≤ 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ y : X, dist x y < δ → 0 < sc y → sc y ≤ 1 →
      ang y = ((1 / sc y : ℝ) : UnitAddCircle) → SmallConn x y ε := by
  by_cases hθ : ang x = ((1 / sc x : ℝ) : UnitAddCircle)
  · obtain ⟨η, hη, hP⟩ := piece continuousOn_outer ordConnected_Ici (fun t ht => outer_mem ht)
      (one_le_one_div h0 h1) (val_eq_outer hθ) hε
    obtain ⟨δ, hδ, hd⟩ := one_div_close h0.ne' hη
    exact ⟨δ, hδ, fun y hy hy0 hy1 hyθ =>
      hP _ (one_le_one_div hy0 hy1) (hd _ (dist_lt hy).2) y (val_eq_outer hyθ)⟩
  · set d := dist (ang x) ((1 / sc x : ℝ) : UnitAddCircle)
    have hd0 : 0 < d := dist_pos.2 hθ
    obtain ⟨δ, hδ, hd⟩ := one_div_close h0.ne' (half_pos hd0)
    refine ⟨min δ (d / 2), lt_min hδ (half_pos hd0), fun y hy _ _ hyθ => absurd ?_ (lt_irrefl d)⟩
    obtain ⟨ha, hs⟩ := dist_lt hy
    have e1 : dist (ang x) (ang y) < d / 2 := ha.trans_le (min_le_right _ _)
    have e2 := hd _ (hs.trans_le (min_le_left _ _))
    calc d ≤ dist (ang x) (ang y) + dist (ang y) ((1 / sc x : ℝ) : UnitAddCircle) :=
          dist_triangle _ _ _
      _ ≤ dist (ang x) (ang y) + |1 / sc y - 1 / sc x| := by
          rw [hyθ]; gcongr; exact dist_coe_le _ _
      _ < d := by linarith

/-- Points of `X` near a point with `0 < s ≤ 1` lying on a circle `R_m`. -/
theorem kind_circ {x : X} (h0 : 0 < sc x) (h1 : sc x ≤ 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ y : X, dist x y < δ → (∃ m : ℕ, 1 / sc y = m) → SmallConn x y ε := by
  by_cases hn : ∃ n : ℕ, 1 / sc x = n
  · obtain ⟨tx, htx⟩ := QuotientAddGroup.mk_surjective (ang x)
    have htx' : (tx : UnitAddCircle) = ang x := htx
    obtain ⟨η, hη, hP⟩ := piece (γ := circ (sc x)) (J := univ)
      ((AddCircle.continuous_mk' (1 : ℝ)).prodMk continuous_const).continuousOn
      ordConnected_univ (fun t _ => circ_mem h0 h1 hn t) (mem_univ tx)
      (Prod.ext htx'.symm rfl) hε
    obtain ⟨δ, hδ, hd⟩ := one_div_close h0.ne' (by norm_num : (0 : ℝ) < 1)
    refine ⟨min δ η, lt_min hδ hη, fun y hy ⟨m, hm⟩ => ?_⟩
    obtain ⟨ha, hs⟩ := dist_lt hy
    obtain ⟨n, hn⟩ := hn
    have hmn : m = n := by
      have := hd _ (hs.trans_le (min_le_left _ _))
      rw [hm, hn] at this
      exact nat_eq_of_abs_lt this
    have hsy : sc y = sc x := by
      have h' : 1 / sc y = 1 / sc x := by rw [hm, hn, hmn]
      simpa using h'
    obtain ⟨t, ht, htd⟩ := exists_lift (ang y) tx
    refine hP t (mem_univ _) ?_ y (Prod.ext ht.symm hsy)
    rw [htd, htx', dist_comm]
    exact ha.trans_le (min_le_right _ _)
  · obtain ⟨r, hr, hgap⟩ := exists_gap (by positivity) hn
    obtain ⟨δ, hδ, hd⟩ := one_div_close h0.ne' hr
    refine ⟨δ, hδ, fun y hy ⟨m, hm⟩ => absurd (hgap m) (not_le.2 ?_)⟩
    have := hd _ (dist_lt hy).2
    rwa [hm] at this

/-- Points of `X` near a point with `0 < s ≤ 1` lying on the segment `Λ`. -/
theorem kind_lam {x : X} (h1 : sc x ≤ 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ y : X, dist x y < δ → ang y = 0 → 1 ≤ sc y → sc y ≤ 3 →
      SmallConn x y ε := by
  by_cases hx : sc x = 1 ∧ ang x = 0
  · obtain ⟨η, hη, hP⟩ := piece (γ := fun t => ((0 : UnitAddCircle), t)) (J := Icc 1 3)
      (by fun_prop) ordConnected_Icc (fun t ht => lam_mem ht)
      (⟨le_rfl, by norm_num⟩ : (1 : ℝ) ∈ Icc 1 3) (Prod.ext hx.2 hx.1) hε
    refine ⟨η, hη, fun y hy hya hy1 hy3 => hP (sc y) ⟨hy1, hy3⟩ ?_ y (Prod.ext hya rfl)⟩
    rw [← hx.1, abs_sub_comm]
    exact (dist_lt hy).2
  · rcases lt_or_eq_of_le h1 with hlt | heq
    · refine ⟨1 - sc x, by linarith, fun y hy _ hy1 _ => absurd (dist_lt hy).2 ?_⟩
      rw [not_lt, abs_sub_comm]
      exact (le_abs_self _).trans' (by linarith)
    · have hθ : ang x ≠ 0 := fun h => hx ⟨heq, h⟩
      refine ⟨dist (ang x) 0, dist_pos.2 hθ, fun y hy hya _ _ => absurd (dist_lt hy).1 ?_⟩
      rw [hya]
      exact lt_irrefl _

/-- Case of the first copy off the inner spiral: `0 < s ≤ 1`. -/
theorem case_pos {x : X} (h0 : 0 < sc x) (h1 : sc x ≤ 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ y : X, dist x y < δ → SmallConn x y ε := by
  obtain ⟨δ₁, hδ₁, H₁⟩ := kind_outer h0 h1 hε
  obtain ⟨δ₂, hδ₂, H₂⟩ := kind_circ h0 h1 hε
  obtain ⟨δ₃, hδ₃, H₃⟩ := kind_lam h1 hε
  refine ⟨min (min δ₁ δ₂) (min δ₃ (min (sc x) 1)),
    lt_min (lt_min hδ₁ hδ₂) (lt_min hδ₃ (lt_min h0 one_pos)), fun y hy => ?_⟩
  simp only [lt_min_iff] at hy
  obtain ⟨⟨hy₁, hy₂⟩, hy₃, hy₄, hy₅⟩ := hy
  have hs4 := (dist_lt hy₄).2
  have hs5 := (dist_lt hy₅).2
  rw [abs_sub_lt_iff] at hs4 hs5
  have hy0 : 0 < sc y := by linarith
  have hy2 : sc y < 3 := by linarith
  rcases y.property with hY | hL | hT
  · rcases hY with h | ⟨-, hy1, h | h⟩ | ⟨-, h, -⟩
    · exact absurd h hy0.ne'
    · exact H₁ y hy₁ hy0 hy1 h
    · exact H₂ y hy₂ h
    · exact absurd h (not_lt.2 hy0.le)
  · exact H₃ y hy₃ hL.1 hL.2.1 hL.2.2
  · exact absurd (three_le_of_inY_tau hT) (not_le.2 hy2)

/-- A point with `1 < s < 3` lies on the segment `Λ`. -/
theorem inLam_of {p : X} (h1 : 1 < sc p) (h3 : sc p < 3) : InLam p.val := by
  rcases p.property with hY | hL | hT
  · exact absurd (le_one_of_inY hY) (not_le.2 h1)
  · exact hL
  · exact absurd (three_le_of_inY_tau hT) (not_le.2 h3)

/-- Case of the lower half of the segment `Λ`: `1 < s ≤ 2`. -/
theorem case_lam {x : X} (h1 : 1 < sc x) (h2 : sc x ≤ 2) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ y : X, dist x y < δ → SmallConn x y ε := by
  have hxL := inLam_of h1 (by linarith)
  obtain ⟨η, hη, hP⟩ := piece (γ := fun t => ((0 : UnitAddCircle), t)) (J := Icc 1 3)
    (by fun_prop) ordConnected_Icc (fun t ht => lam_mem ht)
    (⟨h1.le, by linarith⟩ : sc x ∈ Icc 1 3) (Prod.ext hxL.1 rfl) hε
  refine ⟨min η (min (sc x - 1) 1), lt_min hη (lt_min (by linarith) one_pos), fun y hy => ?_⟩
  simp only [lt_min_iff] at hy
  obtain ⟨hy₁, hy₂, hy₃⟩ := hy
  have hs2 := (dist_lt hy₂).2
  have hs3 := (dist_lt hy₃).2
  rw [abs_sub_lt_iff] at hs2 hs3
  have hyL := inLam_of (p := y) (by linarith) (by linarith)
  refine hP (sc y) ⟨hyL.2.1, hyL.2.2⟩ ?_ y (Prod.ext hyL.1 rfl)
  rw [abs_sub_comm]
  exact (dist_lt hy₁).2

end LocConn

open LocConn in
/-- X is connected im kleinen at every point with `s ≠ 0` and `s ≤ 2` (i.e. off the circle R, in
the first copy or on the lower half of Λ). -/
theorem exists_small_connected {x : X} (h0 : sc x ≠ 0) (h2 : sc x ≤ 2) :
    ∀ ε > 0, ∃ δ > 0, ∀ y : X, dist x y < δ →
      ∃ C : Set X, IsCompact C ∧ IsConnected C ∧ x ∈ C ∧ y ∈ C ∧ C ⊆ ball x ε := by
  intro ε hε
  rcases lt_or_gt_of_ne h0 with hn | hp
  · exact case_neg hn hε
  · rcases le_or_gt (sc x) 1 with h1 | h1
    · exact case_pos hp h1 hε
    · exact case_lam h1 h2 hε

/-- Hence Kelley's condition (metric form) at such points: `L = K ∪ C`. -/
theorem metricKelleyAt_of_sc_ne_zero {K : Set X} (hKc : IsClosed K) (hK : IsConnected K)
    {x : X} (hx : x ∈ K) (h0 : sc x ≠ 0) (h2 : sc x ≤ 2) : MetricKelleyAt x K := by
  intro ε hε
  obtain ⟨δ, hδ, H⟩ := exists_small_connected h0 h2 ε hε
  refine ⟨δ, hδ, fun y hy => ?_⟩
  obtain ⟨C, hCc, hCconn, hxC, hyC, hCb⟩ := H y hy
  refine ⟨K ∪ C, hKc.union hCc.isClosed, IsConnected.union ⟨x, hx, hxC⟩ hK hCconn,
    Or.inr hyC, union_subset (self_subset_thickening hε K)
      (fun z hz => mem_thickening_iff.2 ⟨x, hx, hCb hz⟩), ?_⟩
  exact subset_union_left.trans (self_subset_thickening hε _)

end TopologyByExample.OpenProblems.Solutions.KelleySpiral
