/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import Mathlib.Data.Fintype.Order
import Mathlib.Order.CompleteLatticeIntervals
import TopologyByExample.Spaces.DoubleArrow

/-!
# TBE-OP-1450: the double arrow does not embed in `C_p(Y)` for Lindelöf `Y`

Sakai (1992). We refute `CountablyTightEmbedsInCpOfLindelof` with the double arrow space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1450

open TopologyByExample TopologyByExample.OpenProblems.TkachukCpOpenProblems

section General

variable {D : Type} [CompleteLinearOrder D] [TopologicalSpace D] [OrderTopology D]

/-- In a complete linear order, a continuous `g` which maps `[c, d]` into `A0 ∪ A1`, with `g c ∈ A0`
and `g d ∈ A1`, has a jump `a ⋖ b` in `[c, d]` with `g a ∈ A0`, `g b ∈ A1`. -/
theorem exists_jump (g : D → ℝ) (hg : Continuous g) {A0 A1 : Set ℝ} (h0 : IsClosed A0)
    (h1 : IsClosed A1) (hdisj : Disjoint A0 A1) {c d : D} (hcd : c ≤ d)
    (hall : ∀ p ∈ Icc c d, g p ∈ A0 ∪ A1) (hc : g c ∈ A0) (hd : g d ∈ A1) :
    ∃ a b, a ⋖ b ∧ c ≤ a ∧ b ≤ d ∧ g a ∈ A0 ∧ g b ∈ A1 := by
  set K := Icc c d ∩ g ⁻¹' A1 with hK
  have hKc : IsClosed K := isClosed_Icc.inter (h1.preimage hg)
  have hKne : K.Nonempty := ⟨d, ⟨hcd, le_rfl⟩, hd⟩
  set b := sInf K
  have hbK : b ∈ K := hKc.sInf_mem hKne
  have hcb : c < b := by
    refine lt_of_le_of_ne hbK.1.1 ?_
    intro h
    have : g b ∈ A0 := h ▸ hc
    exact hdisj.ne_of_mem this hbK.2 rfl
  set L := Icc c b ∩ g ⁻¹' A0
  have hLc : IsClosed L := isClosed_Icc.inter (h0.preimage hg)
  have hLne : L.Nonempty := ⟨c, ⟨le_rfl, hcb.le⟩, hc⟩
  set a := sSup L
  have haL : a ∈ L := hLc.sSup_mem hLne
  have hab : a < b := by
    refine lt_of_le_of_ne haL.1.2 ?_
    intro h
    exact hdisj.ne_of_mem haL.2 (h ▸ hbK.2) rfl
  refine ⟨a, b, ⟨hab, fun z haz hzb ↦ ?_⟩, haL.1.1, hbK.1.2, haL.2, hbK.2⟩
  have hzcd : z ∈ Icc c d := ⟨haL.1.1.trans haz.le, hzb.le.trans hbK.1.2⟩
  have hzK : z ∉ K := fun hz ↦ (csInf_le (OrderBot.bddBelow K) hz).not_gt hzb
  have hz0 : g z ∈ A0 := by
    rcases hall z hzcd with h | h
    · exact h
    · exact absurd ⟨hzcd, h⟩ hzK
  have : z ≤ a := le_sSup ⟨⟨hzcd.1, hzb.le⟩, hz0⟩
  exact this.not_gt haz

omit [TopologicalSpace D] [OrderTopology D] in
/-- The jump is determined. -/
theorem jump_unique (F : D → ℝ) {A0 A1 : Set ℝ} {c d a b a' b' : D} (hab : a ⋖ b)
    (hab' : a' ⋖ b') (hca : c ≤ a) (hbd : b ≤ d)
    (hF0 : ∀ p ∈ Icc c a', F p ∈ A0) (hF1 : ∀ p ∈ Icc b' d, F p ∈ A1)
    (ha : F a ∉ A1) (hb : F b ∉ A0) : a = a' := by
  have ha'b : a' < b := by
    by_contra h
    exact hb (hF0 b ⟨hca.trans hab.1.le, not_lt.1 h⟩)
  have ha'a : a' ≤ a := hab.le_of_lt ha'b
  rcases ha'a.lt_or_eq with h | h
  · have : b' ≤ a := hab'.ge_of_gt h
    exact absurd (hF1 a ⟨this, hab.1.le.trans hbd⟩) ha
  · exact h.symm

end General

/-- First countable spaces are countably tight. -/
theorem countablyTight_of_firstCountable {X : Type} [TopologicalSpace X]
    [FirstCountableTopology X] : CountablyTightSpace X :=
  ⟨fun A x hx ↦ by
    obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.1 hx
    exact ⟨range u, range_subset_iff.2 hu, countable_range u,
      mem_closure_of_tendsto hlim (Eventually.of_forall fun n ↦ mem_range_self n)⟩⟩

namespace DA

open DoubleArrow

theorem exists_between_lower {x : unitInterval} (hx : 0 < x) {l : DoubleArrow}
    (hl : l < lower x hx) : ∃ z, l < z ∧ z < lower x hx := by
  induction l using DoubleArrow.induction with
  | lower y hy =>
    obtain ⟨w, hyw, hwx⟩ := exists_between (lower_lt_lower.1 hl)
    exact ⟨lower w (hy.trans hyw), lower_lt_lower.2 hyw, lower_lt_lower.2 hwx⟩
  | upper y hy =>
    obtain ⟨w, hyw, hwx⟩ := exists_between (upper_lt_lower.1 hl)
    exact ⟨lower w (unitInterval.nonneg'.trans_lt hyw), upper_lt_lower.2 hyw,
      lower_lt_lower.2 hwx⟩

theorem exists_between_upper {x : unitInterval} (hx : x < 1) {u : DoubleArrow}
    (hu : upper x hx < u) : ∃ z, upper x hx < z ∧ z < u := by
  induction u using DoubleArrow.induction with
  | lower y hy =>
    obtain ⟨w, hxw, hwy⟩ := exists_between (upper_lt_lower.1 hu)
    exact ⟨upper w (hwy.trans_le unitInterval.le_one'), upper_lt_upper.2 hxw,
      upper_lt_lower.2 hwy⟩
  | upper y hy =>
    obtain ⟨w, hxw, hwy⟩ := exists_between (upper_lt_upper.1 hu)
    exact ⟨upper w (hwy.trans hy), upper_lt_upper.2 hxw, upper_lt_upper.2 hwy⟩

/-- The set of `x ∈ (0, 1)` is uncountable. -/
theorem not_countable_Ioo : ¬ {x : unitInterval | 0 < x ∧ x < 1}.Countable := by
  intro h
  have hu : (univ : Set unitInterval).Countable := by
    refine ((h.union ((countable_singleton (1 : unitInterval)).insert 0))).mono fun x _ ↦ ?_
    rcases (unitInterval.nonneg' (t := x)).lt_or_eq with h0 | rfl
    · rcases (unitInterval.le_one' (t := x)).lt_or_eq with h1 | rfl
      · exact .inl ⟨h0, h1⟩
      · exact .inr (.inr rfl)
    · exact .inr (.inl rfl)
  have := countable_proj_preimage hu
  rw [preimage_univ, countable_univ_iff] at this
  exact DoubleArrow.not_countable this

end DA

/-- Countable family of pairs of closed rays. -/
def Pairs : Set (Set ℝ × Set ℝ) :=
  range (fun rs : ℚ × ℚ ↦ (Iic (rs.1 : ℝ), Ici (rs.2 : ℝ))) ∪
    range (fun rs : ℚ × ℚ ↦ (Ici (rs.2 : ℝ), Iic (rs.1 : ℝ)))

theorem countable_pairs : Pairs.Countable :=
  (countable_range _).union (countable_range _)

theorem exists_pair_lt {u v : ℝ} (h : u < v) : ∃ r s : ℚ, (r : ℝ) < s ∧ u < r ∧ (s : ℝ) < v := by
  obtain ⟨r, hur, hr⟩ := exists_rat_btwn (show u < (u + v) / 2 by linarith)
  obtain ⟨s, hs, hsv⟩ := exists_rat_btwn (show (u + v) / 2 < v by linarith)
  exact ⟨r, s, hr.trans hs, hur, hsv⟩

theorem exists_pair {u v : ℝ} (h : u ≠ v) : ∃ P ∈ Pairs, IsClosed P.1 ∧ IsClosed P.2 ∧
    Disjoint P.1 P.2 ∧ ∃ V0 V1 : Set ℝ, IsOpen V0 ∧ IsOpen V1 ∧ V0 ⊆ P.1 ∧ V1 ⊆ P.2 ∧
      u ∈ V0 ∧ v ∈ V1 := by
  rcases h.lt_or_gt with h | h
  · obtain ⟨r, s, hrs, hur, hsv⟩ := exists_pair_lt h
    refine ⟨(Iic (r : ℝ), Ici (s : ℝ)), .inl ⟨(r, s), rfl⟩, isClosed_Iic, isClosed_Ici,
      Iic_disjoint_Ici.2 (not_le.2 hrs), Iio (r : ℝ), Ioi (s : ℝ), isOpen_Iio, isOpen_Ioi,
      Iio_subset_Iic_self, Ioi_subset_Ici_self, hur, hsv⟩
  · obtain ⟨r, s, hrs, hvr, hsu⟩ := exists_pair_lt h
    refine ⟨(Ici (s : ℝ), Iic (r : ℝ)), .inr ⟨(r, s), rfl⟩, isClosed_Ici, isClosed_Iic,
      (Iic_disjoint_Ici.2 (not_le.2 hrs)).symm, Ioi (s : ℝ), Iio (r : ℝ), isOpen_Ioi, isOpen_Iio,
      Ioi_subset_Ici_self, Iio_subset_Iic_self, hsu, hvr⟩

section Main

open DoubleArrow

variable {Y : Type} [TopologicalSpace Y]

/-- `y` witnesses the code `κ = (A0, A1, c, d)` at the jump over `x`. -/
def Good (φ : Y → DoubleArrow → ℝ) (κ : Set ℝ × Set ℝ × DoubleArrow × DoubleArrow)
    (x : unitInterval) (y : Y) : Prop :=
  ∃ (h0 : 0 < x) (h1 : x < 1), κ.2.2.1 ≤ lower x h0 ∧ upper x h1 ≤ κ.2.2.2 ∧
    (∀ p ∈ Icc κ.2.2.1 (lower x h0), φ y p ∈ κ.1) ∧
    (∀ p ∈ Icc (upper x h1) κ.2.2.2, φ y p ∈ κ.2.1)

/-- The admissible codes. -/
def Codes (Q : Set DoubleArrow) : Set (Set ℝ × Set ℝ × DoubleArrow × DoubleArrow) :=
  {κ | (κ.1, κ.2.1) ∈ Pairs ∧ IsClosed κ.1 ∧ IsClosed κ.2.1 ∧ Disjoint κ.1 κ.2.1 ∧
    κ.2.2.1 ∈ Q ∧ κ.2.2.2 ∈ Q}

theorem countable_codes {Q : Set DoubleArrow} (hQ : Q.Countable) : (Codes Q).Countable := by
  refine ((countable_pairs.prod (hQ.prod hQ)).image
    (fun z : (Set ℝ × Set ℝ) × DoubleArrow × DoubleArrow ↦ (z.1.1, z.1.2, z.2.1, z.2.2))).mono ?_
  rintro ⟨A0, A1, c, d⟩ ⟨hP, -, -, -, hc, hd⟩
  exact ⟨((A0, A1), (c, d)), ⟨hP, hc, hd⟩, rfl⟩

omit [TopologicalSpace Y] in
/-- Every jump is witnessed by some code. -/
theorem exists_code (φ : Y → DoubleArrow → ℝ) (hφ : ∀ y, Continuous (φ y))
    (hsep : ∀ p q, p ≠ q → ∃ y, φ y p ≠ φ y q) {Q : Set DoubleArrow} (hQ : Dense Q)
    {x : unitInterval} (h0 : 0 < x) (h1 : x < 1) : ∃ κ ∈ Codes Q, ∃ y, Good φ κ x y := by
  obtain ⟨y, hy⟩ := hsep (lower x h0) (upper x h1) lower_ne_upper
  obtain ⟨P, hP, hc0, hc1, hdisj, V0, V1, hV0, hV1, hV0P, hV1P, hu, hv⟩ := exists_pair hy
  obtain ⟨l, hl, hlU⟩ := exists_Ioc_subset_of_mem_nhds
    (((hV0.preimage (hφ y)).mem_nhds hu)) ⟨upper 0 zero_lt_one, upper_lt_lower.2 h0⟩
  obtain ⟨z, hlz, hzx⟩ := DA.exists_between_lower h0 hl
  obtain ⟨c, ⟨hlc, hcx⟩, hcQ⟩ := hQ.inter_open_nonempty (Ioo l (lower x h0)) isOpen_Ioo
    ⟨z, hlz, hzx⟩
  obtain ⟨u, hu', huU⟩ := exists_Ico_subset_of_mem_nhds
    (((hV1.preimage (hφ y)).mem_nhds hv)) ⟨lower 1 zero_lt_one, upper_lt_lower.2 h1⟩
  obtain ⟨z', hxz', hz'u⟩ := DA.exists_between_upper h1 hu'
  obtain ⟨d, ⟨hxd, hdu⟩, hdQ⟩ := hQ.inter_open_nonempty (Ioo (upper x h1) u) isOpen_Ioo
    ⟨z', hxz', hz'u⟩
  refine ⟨(P.1, P.2, c, d), ⟨hP, hc0, hc1, hdisj, hcQ, hdQ⟩, y, h0, h1, hcx.le, hxd.le,
    fun p hp ↦ hV0P (hlU ⟨hlc.trans_le hp.1, hp.2⟩),
    fun p hp ↦ hV1P (huU ⟨hp.1, hp.2.trans_lt hdu⟩)⟩

/-- Every point of `Y` has a neighbourhood meeting at most one fibre of a code. -/
theorem exists_nhds (φ : Y → DoubleArrow → ℝ) (hφ : ∀ y, Continuous (φ y))
    (hφ' : ∀ p, Continuous fun y ↦ φ y p) {κ : Set ℝ × Set ℝ × DoubleArrow × DoubleArrow}
    (hc0 : IsClosed κ.1) (hc1 : IsClosed κ.2.1) (hdisj : Disjoint κ.1 κ.2.1) (y0 : Y) :
    ∃ W ∈ 𝓝 y0, {x | ∃ y ∈ W, Good φ κ x y}.Subsingleton := by
  obtain ⟨A0, A1, c, d⟩ := κ
  dsimp only at hc0 hc1 hdisj
  have hopen : ∀ (p : DoubleArrow) (A : Set ℝ), IsClosed A → IsOpen {y | φ y p ∉ A} :=
    fun p A hA ↦ hA.isOpen_compl.preimage (hφ' p)
  -- every good witness maps `[c, d]` into `A0 ∪ A1`
  have hgood_all : ∀ x y, Good φ (A0, A1, c, d) x y → ∀ p ∈ Icc c d, φ y p ∈ A0 ∪ A1 := by
    rintro x y ⟨h0, h1, hc, hd, hA0, hA1⟩ p hp
    by_cases hpx : p ≤ lower x h0
    · exact .inl (hA0 p ⟨hp.1, hpx⟩)
    · exact .inr (hA1 p ⟨(lower_covBy_upper (hx := h0) (hx' := h1)).ge_of_gt (not_le.1 hpx), hp.2⟩)
  by_cases hcd : c ≤ d
  swap
  · refine ⟨univ, univ_mem, fun x hx ↦ ?_⟩
    obtain ⟨y, -, h0, h1, hc, hd, -⟩ := hx
    exact absurd (hc.trans ((lower_covBy_upper (hx' := h1)).1.le.trans hd)) hcd
  by_cases hall : ∀ p ∈ Icc c d, φ y0 p ∈ A0 ∪ A1
  swap
  · push Not at hall
    obtain ⟨p, hp, hpA⟩ := hall
    refine ⟨_, (hopen p _ (hc0.union hc1)).mem_nhds hpA, fun x hx ↦ ?_⟩
    obtain ⟨y, hyW, hy⟩ := hx
    exact absurd (hgood_all x y hy p hp) hyW
  by_cases hc : φ y0 c ∈ A0
  swap
  · refine ⟨_, (hopen c _ hc0).mem_nhds hc, fun x hx ↦ ?_⟩
    obtain ⟨y, hyW, h0, h1, hcx, -, hA0, -⟩ := hx
    exact absurd (hA0 c ⟨le_rfl, hcx⟩) hyW
  by_cases hd : φ y0 d ∈ A1
  swap
  · refine ⟨_, (hopen d _ hc1).mem_nhds hd, fun x hx ↦ ?_⟩
    obtain ⟨y, hyW, h0, h1, -, hdx, -, hA1⟩ := hx
    exact absurd (hA1 d ⟨hdx, le_rfl⟩) hyW
  obtain ⟨a, b, hab, hca, hbd, ha, hb⟩ := exists_jump (φ y0) (hφ y0) hc0 hc1 hdisj hcd hall hc hd
  refine ⟨{y | φ y a ∉ A1} ∩ {y | φ y b ∉ A0},
    ((hopen a _ hc1).inter (hopen b _ hc0)).mem_nhds
      ⟨fun h ↦ hdisj.ne_of_mem ha h rfl, fun h ↦ hdisj.ne_of_mem h hb rfl⟩, ?_⟩
  have key : ∀ x ∈ {x | ∃ y ∈ {y | φ y a ∉ A1} ∩ {y | φ y b ∉ A0}, Good φ (A0, A1, c, d) x y},
      x = proj a := by
    rintro x ⟨y, ⟨hya, hyb⟩, h0, h1, hcx, hdx, hA0, hA1⟩
    have := jump_unique (φ y) hab (lower_covBy_upper (hx' := h1)) hca hbd hA0 hA1 hya hyb
    rw [this, proj_lower]
  exact fun x hx x' hx' ↦ (key x hx).trans (key x' hx').symm

/-- The core: no Lindelöf `Y` carries a point-separating family of continuous functions on the
double arrow which is continuous in `y` at each point. -/
theorem core [LindelofSpace Y] (φ : Y → DoubleArrow → ℝ) (hφ : ∀ y, Continuous (φ y))
    (hφ' : ∀ p, Continuous fun y ↦ φ y p) (hsep : ∀ p q, p ≠ q → ∃ y, φ y p ≠ φ y q) :
    False := by
  obtain ⟨Q, hQc, hQd⟩ := exists_countable_dense DoubleArrow
  -- every fibre is countable
  have hfib : ∀ κ ∈ Codes Q, {x | ∃ y, Good φ κ x y}.Countable := by
    rintro κ ⟨-, hc0, hc1, hdisj, -, -⟩
    choose W hW hZ using exists_nhds φ hφ hφ' hc0 hc1 hdisj
    obtain ⟨t, htc, htU⟩ := LindelofSpace.elim_nhds_subcover W hW
    refine (htc.biUnion fun y0 _ ↦ (hZ y0).countable).mono ?_
    rintro x ⟨y, hy⟩
    have : y ∈ ⋃ y0 ∈ t, W y0 := htU ▸ mem_univ y
    obtain ⟨y0, hy0, hyW⟩ := mem_iUnion₂.1 this
    exact mem_iUnion₂.2 ⟨y0, hy0, y, hyW, hy⟩
  apply DA.not_countable_Ioo
  refine ((countable_codes hQc).biUnion hfib).mono ?_
  rintro x ⟨h0, h1⟩
  obtain ⟨κ, hκ, hx⟩ := exists_code φ hφ hsep hQd h0 h1
  exact mem_iUnion₂.2 ⟨κ, hκ, hx⟩

end Main

/-- **TBE-OP-1450 is false** (Sakai 1992): the double arrow space is Tychonoff and first
countable, hence countably tight, but embeds in no `C_p(Y)` with `Y` Lindelöf. -/
public theorem disproved : ¬ CountablyTightEmbedsInCpOfLindelof := by
  intro H
  obtain ⟨Y, tY, e, -, hL, he⟩ :=
    H DoubleArrow inferInstance countablyTight_of_firstCountable
  refine core (Y := Y) (fun y p ↦ (e p).val y) (fun y ↦ ?_) (fun p ↦ (e p).property)
    (fun p q hpq ↦ ?_)
  · exact (continuous_apply y).comp (continuous_subtypeVal.comp he.continuous)
  · have : (e p).val ≠ (e q).val := fun h ↦ hpq (he.injective (Subtype.ext h))
    exact Function.ne_iff.1 this

end TopologyByExample.OpenProblems.Solutions.TbeOp1450
