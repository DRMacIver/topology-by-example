/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Theorems.CantorTree.Branches
public import TopologyByExample.Theorems.CantorTree.Curve
public import TopologyByExample.Theorems.CantorTree.Fresh
public import TopologyByExample.Theorems.CantorTree.Tree

/-!
# A planar biconnected set with no widely connected subset

The set lives near the bucket-handle continuum. A transversal of composants is built by the
Cantor-tree recursion, but it omits two horizontal levels inside a small box that misses the
separating graphs. Over the left end of every complementary gap of the Cantor set in the box we
attach a totally disconnected set which behaves like an interval for two-colourings. These sets
restore connectedness, while every nondegenerate connected subset has to cross one of them, and
stays connected after it is removed.

The recursion, curves and residual connectivity come from the formalised Cantor-tree construction
of TBE-J-00075. The question is from M. E. Rudin, *A biconnected set in the plane*, Topology and its
Applications 66 (1995), 41-48; no result of that paper is used.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

noncomputable section

open Set Topology Filter Cardinal TopologicalSpace
open TopologyByExample TopologyByExample.MillerPlane TopologyByExample.Conj5Carrier
  TopologyByExample.MetricZFC

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0517

theorem irr_sub {Z : Set ℝ} (h : IsPreconnected Z) (hZ : ∀ z ∈ Z, Irrational z) :
    Z.Subsingleton := by
  intro x hx y hy
  by_contra hne
  rcases lt_or_gt_of_ne hne with hl | hl
  · obtain ⟨r, h1, h2⟩ := exists_rat_btwn hl
    exact hZ r (h.ordConnected.out hx hy ⟨h1.le, h2.le⟩) ⟨r, rfl⟩
  · obtain ⟨r, h1, h2⟩ := exists_rat_btwn hl
    exact hZ r (h.ordConnected.out hy hx ⟨h1.le, h2.le⟩) ⟨r, rfl⟩

theorem rat_sub {Z : Set ℝ} (h : IsPreconnected Z) (hZ : ∀ z ∈ Z, ¬Irrational z) :
    Z.Subsingleton := by
  intro x hx y hy
  by_contra hne
  rcases lt_or_gt_of_ne hne with hl | hl
  · obtain ⟨r, hr, h1, h2⟩ := exists_irrational_btwn hl
    exact hZ r (h.ordConnected.out hx hy ⟨h1.le, h2.le⟩) hr
  · obtain ⟨r, hr, h1, h2⟩ := exists_irrational_btwn hl
    exact hZ r (h.ordConnected.out hy hx ⟨h1.le, h2.le⟩) hr

theorem loc {Y : Type*} [PseudoMetricSpace Y] {f : Y → Bool} {s : Set Y} (hf : ContinuousOn f s)
    {z : Y} (hz : z ∈ s) : ∃ ε > 0, ∀ w ∈ s, dist w z < ε → f w = f z := by
  have h : f ⁻¹' {f z} ∈ 𝓝[s] z :=
    (hf z hz).preimage_mem_nhdsWithin ((isOpen_discrete {f z}).mem_nhds rfl)
  obtain ⟨ε, hε, hs⟩ := Metric.mem_nhdsWithin_iff.mp h
  exact ⟨ε, hε, fun w hw hd ↦ hs ⟨hd, hw⟩⟩

theorem cantor_compl_dense : Dense cantorSetᶜ :=
  (isClosed_isNowhereDense_iff_compl.mp ⟨isClosed_cantorSet,
    BernsteinMeagreReservoir.nowhereDense_of_closed_totallyDisconnected
      isClosed_cantorSet BernsteinMeagreReservoir.totallyDisconnected_cantorSet⟩).2

/-- A box missing the separating graphs, with two omitted levels and a set of heights. -/
structure Frame (S : Scheme) where
  /-- Left side of the window of longitudes. -/
  u0 : ℝ
  /-- Right side of the window of longitudes. -/
  u1 : ℝ
  /-- Bottom of the box. -/
  t0 : ℝ
  /-- Top of the box. -/
  t1 : ℝ
  /-- The lower omitted level. -/
  h1 : ℝ
  /-- The upper omitted level. -/
  h2 : ℝ
  /-- The countable set of attachment heights. -/
  P : Set ℝ
  /-- The left side lies in a gap. -/
  hu0 : u0 ∉ cantorSet
  /-- The right side lies in a gap. -/
  hu1 : u1 ∉ cantorSet
  /-- The window meets the Cantor set. -/
  hU : (cantorSet ∩ Ioo u0 u1).Nonempty
  /-- The box lies above height -1. -/
  ht0 : -1 < t0
  /-- The box lies below height 1. -/
  ht1 : t1 < 1
  /-- Order of the heights. -/
  h01 : t0 < h1
  /-- Order of the heights. -/
  h12 : h1 < h2
  /-- Order of the heights. -/
  h2t : h2 < t1
  /-- The lower level is irrational. -/
  irr1 : Irrational h1
  /-- The upper level is irrational. -/
  irr2 : Irrational h2
  /-- The core misses the lower level. -/
  D1 : ∀ p ∈ S.D.points, p.val.2 ≠ h1
  /-- The core misses the upper level. -/
  D2 : ∀ p ∈ S.D.points, p.val.2 ≠ h2
  /-- The box misses the separating graphs. -/
  root : ∀ p ∈ S.root, p.val.1 ∈ Ioo u0 u1 → p.val.2 ∈ Ioo t0 t1 → False
  /-- Attachment heights are irrational and off the levels. -/
  Psub : ∀ p ∈ P, p ∈ Ioo t0 t1 ∧ Irrational p ∧ p ≠ h1 ∧ p ≠ h2
  /-- There are countably many attachment heights. -/
  Pc : P.Countable
  /-- Attachment heights are dense. -/
  Pd : Ioo t0 t1 ⊆ closure P

theorem nonempty_frame (S : Scheme) : Nonempty (Frame S) := by
  let O : Set carrier := {p | p.val.2 ∈ Ioo (-(1 / 2) : ℝ) (1 / 2)}
  have hO : IsOpen O := isOpen_Ioo.preimage (continuous_snd.comp continuous_subtypeVal)
  have hOne : O.Nonempty :=
    ⟨verticalPoint ⟨0, zero_mem_cantorSet⟩ ⟨0, by norm_num⟩, by
      change (0 : ℝ) ∈ Ioo (-(1 / 2) : ℝ) (1 / 2)
      norm_num⟩
  obtain ⟨p, hpO, hpr⟩ : ∃ p ∈ O, p ∉ S.root := by
    by_contra! h
    exact not_isMeagre_of_isOpen hO hOne (S.meagre_root.mono h)
  obtain ⟨W, hW, hWe⟩ := isOpen_induced_iff.mp (hO.sdiff S.closed_root)
  have hpW : p.val ∈ W := by
    change p ∈ Subtype.val ⁻¹' W
    rw [hWe]
    exact ⟨hpO, hpr⟩
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hW _ hpW
  have hpy : p.val.2 ∈ Ioo (-(1 / 2) : ℝ) (1 / 2) := hpO
  have hpx : p.val.1 ∈ cantorSet :=
    fst_mem_cantorSet p.property ⟨by linarith [hpy.1], by linarith [hpy.2]⟩
  obtain ⟨u0, u1, hl, h0, h1, hr, hu0, hu1, -, -, -⟩ :=
    exists_cantorWindow (l := p.val.1 - ε / 2) (r := p.val.1 + ε / 2) hpx
      (by linarith) (by linarith) countable_empty
  let δ := min (ε / 2) (1 / 4)
  have hδ : 0 < δ := lt_min (by linarith) (by norm_num)
  have hδ1 : δ ≤ ε / 2 := min_le_left _ _
  have hδ2 : δ ≤ 1 / 4 := min_le_right _ _
  have hDc : ((fun p : carrier ↦ p.val.2) '' S.D.points).Countable := S.D.countable.image _
  have hbad : ((fun p : carrier ↦ p.val.2) '' S.D.points ∪ range ((↑) : ℚ → ℝ)).Countable :=
    hDc.union (countable_range _)
  have hdense := hbad.dense_compl ℝ
  obtain ⟨a, ha, haI⟩ := hdense.exists_mem_open isOpen_Ioo
    (nonempty_Ioo.mpr (show p.val.2 - δ < p.val.2 by linarith))
  obtain ⟨b, hb, hbI⟩ := hdense.exists_mem_open isOpen_Ioo
    (nonempty_Ioo.mpr (show p.val.2 < p.val.2 + δ by linarith))
  let I := Ioo (p.val.2 - δ) (p.val.2 + δ)
  let s : Set ℝ := {t | t ∈ I ∧ Irrational t ∧ t ≠ a ∧ t ≠ b}
  obtain ⟨P, hPs, hPc, hPd⟩ := (IsSeparable.of_separableSpace s).exists_countable_dense_subset
  have hsd : I ⊆ closure s := by
    have hc : (range ((↑) : ℚ → ℝ) ∪ {a, b}).Countable :=
      (countable_range _).union ((countable_singleton b).insert a)
    refine ((hc.dense_compl ℝ).open_subset_closure_inter isOpen_Ioo).trans (closure_mono ?_)
    rintro t ⟨ht, hn⟩
    exact ⟨ht, fun h ↦ hn (Or.inl h), fun h ↦ hn (Or.inr (Or.inl h)),
      fun h ↦ hn (Or.inr (Or.inr h))⟩
  refine ⟨⟨u0, u1, p.val.2 - δ, p.val.2 + δ, a, b, P, hu0, hu1, ⟨_, hpx, h0, h1⟩,
    by linarith [hpy.1], by linarith [hpy.2], haI.1, haI.2.trans hbI.1, hbI.2,
    fun h ↦ ha (Or.inr h), fun h ↦ hb (Or.inr h),
    fun q hq h ↦ ha (Or.inl ⟨q, hq, h⟩), fun q hq h ↦ hb (Or.inl ⟨q, hq, h⟩), ?_,
    fun t ht ↦ hPs ht, hPc, hsd.trans (closure_minimal hPd isClosed_closure)⟩⟩
  intro q hq hqx hqy
  have hd : dist q.val p.val < ε := by
    rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, abs_lt, abs_lt]
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
    · linarith [hqx.1]
    · linarith [hqx.2]
    · linarith [hqy.1]
    · linarith [hqy.2]
  have : q ∈ Subtype.val ⁻¹' W := hball hd
  rw [hWe] at this
  exact this.2 hq

variable {S : Scheme} (F : Frame S)

/-- The thin set which connects like an interval. -/
def Frame.N : Set (ℝ × ℝ) :=
  {p | p.1 ∈ Ico (0 : ℝ) 1 ∧ p.2 ∈ Ioo F.t0 F.t1 ∧ Irrational p.2 ∧ (p.2 ∈ F.P ↔ ¬Irrational p.1)}

theorem exists_P {l r : ℝ} (hl : F.t0 ≤ l) (h : l < r) (hr : r ≤ F.t1) :
    ∃ p ∈ F.P, p ∈ Ioo l r := by
  have hm : (l + r) / 2 ∈ Ioo F.t0 F.t1 := ⟨by linarith, by linarith⟩
  obtain ⟨p, hp, hP⟩ := mem_closure_iff.mp (F.Pd hm) (Ioo l r) isOpen_Ioo
    ⟨by linarith, by linarith⟩
  exact ⟨p, hP, hp⟩

theorem zero_mem_N {p : ℝ} (hp : p ∈ F.P) : ((0 : ℝ), p) ∈ F.N :=
  ⟨⟨le_rfl, zero_lt_one⟩, (F.Psub p hp).1, (F.Psub p hp).2.1,
    iff_of_true hp (fun h ↦ h ⟨0, Rat.cast_zero⟩)⟩

/-- Two-colourings of the thin set are constant on rows. -/
theorem rows {f : ℝ × ℝ → Bool} (hf : ContinuousOn f F.N) {p p' : ℝ × ℝ} (hp : p ∈ F.N)
    (hp' : p' ∈ F.N) (he : p.2 = p'.2) : f p = f p' := by
  by_contra hne
  have hloc (z) (hz : z ∈ F.N) := loc hf hz
  choose ε hε hc using hloc
  let Ω (c : Bool) : Set (ℝ × ℝ) :=
    ⋃ (z) (hz : z ∈ F.N) (_ : f z = c), Metric.ball z (ε z hz / 2)
  have hΩ (c) : IsOpen (Ω c) :=
    isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ Metric.isOpen_ball
  have hmem (z) (hz : z ∈ F.N) : z ∈ Ω (f z) :=
    mem_iUnion.mpr ⟨z, mem_iUnion₂.mpr ⟨hz, rfl, Metric.mem_ball_self (half_pos (hε z hz))⟩⟩
  have hdis (w) (h1 : w ∈ Ω (f p)) (h2 : w ∈ Ω (f p')) : False := by
    obtain ⟨z, hz⟩ := mem_iUnion.mp h1
    obtain ⟨hz, hzc, hzd⟩ := mem_iUnion₂.mp hz
    obtain ⟨z', hz'⟩ := mem_iUnion.mp h2
    obtain ⟨hz', hzc', hzd'⟩ := mem_iUnion₂.mp hz'
    rw [Metric.mem_ball'] at hzd
    rw [Metric.mem_ball] at hzd'
    have ht := dist_triangle z w z'
    apply hne
    rw [← hzc, ← hzc']
    rcases le_total (ε z hz) (ε z' hz') with h | h
    · exact hc z' hz' z hz (by linarith)
    · exact (hc z hz z' hz' (by rw [dist_comm]; linarith)).symm
  have hcov (w) (hw : w ∈ F.N) : w ∈ Ω (f p) ∪ Ω (f p') := by
    have h : f w = f p ∨ f w = f p' := by
      revert hne
      cases f w <;> cases f p <;> cases f p' <;> simp
    rcases h with h | h
    · exact Or.inl (h ▸ hmem w hw)
    · exact Or.inr (h ▸ hmem w hw)
  let y := p.2
  have hev : ∀ᶠ t in 𝓝 y, (p.1, t) ∈ Ω (f p) ∧ (p'.1, t) ∈ Ω (f p') ∧ t ∈ Ioo F.t0 F.t1 := by
    have h1 : ∀ᶠ t in 𝓝 y, (p.1, t) ∈ Ω (f p) :=
      (continuous_const.prodMk continuous_id).continuousAt.preimage_mem_nhds
        ((hΩ _).mem_nhds (hmem p hp))
    have h2 : ∀ᶠ t in 𝓝 y, (p'.1, t) ∈ Ω (f p') := by
      refine (continuous_const.prodMk continuous_id).continuousAt.preimage_mem_nhds
        ((hΩ _).mem_nhds ?_)
      change (p'.1, p.2) ∈ Ω (f p')
      rw [he]
      exact hmem p' hp'
    exact h1.and (h2.and (isOpen_Ioo.eventually_mem hp.2.1))
  obtain ⟨δ, hδ, hb⟩ := Metric.eventually_nhds_iff.mp hev
  have hI (t) (ht : t ∈ Icc (y - δ / 2) (y + δ / 2)) :
      (p.1, t) ∈ Ω (f p) ∧ (p'.1, t) ∈ Ω (f p') ∧ t ∈ Ioo F.t0 F.t1 := by
    apply hb
    rw [Real.dist_eq, abs_lt]
    exact ⟨by linarith [ht.1], by linarith [ht.2]⟩
  let E (r : ℚ) : Set ℝ := {t | t ∈ Icc (y - δ / 2) (y + δ / 2) ∧ (r : ℝ) ∈ uIcc p.1 p'.1 ∧
    ((r : ℝ), t) ∉ Ω (f p) ∪ Ω (f p')}
  have hunit : uIcc p.1 p'.1 ⊆ Ico (0 : ℝ) 1 := (ordConnected_Ico).uIcc_subset hp.1 hp'.1
  have hEc (r) : IsClosed (E r) := by
    refine IsClosed.inter (s₁ := Icc (y - δ / 2) (y + δ / 2)) (s₂ := {t |
      (r : ℝ) ∈ uIcc p.1 p'.1 ∧ ((r : ℝ), t) ∉ Ω (f p) ∪ Ω (f p')}) isClosed_Icc ?_
    by_cases hr : (r : ℝ) ∈ uIcc p.1 p'.1
    · simp only [hr, true_and]
      exact ((hΩ _).union (hΩ _)).isClosed_compl.preimage (continuous_const.prodMk continuous_id)
    · simp only [hr, false_and]
      exact isClosed_empty
  have hEd (r) : Dense (E r)ᶜ := by
    rw [← interior_eq_empty_iff_dense_compl, eq_empty_iff_forall_notMem]
    intro t ht
    have htI := (hI t (interior_subset ht).1).2.2
    obtain ⟨c, hcI, hcP⟩ := mem_closure_iff.mp (F.Pd htI) _ isOpen_interior ht
    have hE := interior_subset hcI
    exact hE.2.2 (hcov _ ⟨hunit hE.2.1, (F.Psub c hcP).1, (F.Psub c hcP).2.1,
      iff_of_true hcP (fun h ↦ h ⟨r, rfl⟩)⟩)
  let C : Set (Set ℝ) := range (fun r ↦ (E r)ᶜ) ∪
    (fun c ↦ ({c} : Set ℝ)ᶜ) '' (range ((↑) : ℚ → ℝ) ∪ F.P)
  have hC : Dense (⋂₀ C) := by
    apply dense_sInter_of_isOpen
    · rintro s (⟨r, rfl⟩ | ⟨c, -, rfl⟩)
      · exact (hEc r).isOpen_compl
      · exact isOpen_compl_singleton
    · exact (countable_range _).union (((countable_range _).union F.Pc).image _)
    · rintro s (⟨r, rfl⟩ | ⟨c, -, rfl⟩)
      · exact hEd r
      · exact dense_compl_singleton c
  obtain ⟨t, htC, htI⟩ := hC.exists_mem_open isOpen_Ioo
    (nonempty_Ioo.mpr (show y - δ / 2 < y + δ / 2 by linarith))
  have htI' : t ∈ Icc (y - δ / 2) (y + δ / 2) := Ioo_subset_Icc_self htI
  have htn (c) (hc : c ∈ range ((↑) : ℚ → ℝ) ∪ F.P) : t ≠ c :=
    mem_sInter.mp htC _ (Or.inr ⟨c, hc, rfl⟩)
  have hti : Irrational t := fun h ↦ htn t (Or.inl h) rfl
  have htP : t ∉ F.P := fun h ↦ htn t (Or.inr h) rfl
  obtain ⟨h1, h2, h3⟩ := hI t htI'
  have hseg : IsPreconnected ((fun s : ℝ ↦ (s, t)) '' uIcc p.1 p'.1) :=
    isPreconnected_uIcc.image _ (by fun_prop)
  obtain ⟨s, hs, hsn⟩ : ∃ s ∈ uIcc p.1 p'.1, (s, t) ∉ Ω (f p) ∪ Ω (f p') := by
    by_contra! h
    obtain ⟨w, -, hw1, hw2⟩ := hseg _ _ (hΩ (f p)) (hΩ (f p')) (image_subset_iff.mpr h)
      ⟨_, mem_image_of_mem _ left_mem_uIcc, h1⟩ ⟨_, mem_image_of_mem _ right_mem_uIcc, h2⟩
    exact hdis w hw1 hw2
  by_cases hsi : Irrational s
  · exact hsn (hcov _ ⟨hunit hs, h3, hti, iff_of_false htP (not_not_intro hsi)⟩)
  · obtain ⟨r, rfl⟩ : s ∈ range ((↑) : ℚ → ℝ) := not_not.mp hsi
    exact mem_sInter.mp htC _ (Or.inl ⟨r, rfl⟩) ⟨htI', hs, hsn⟩

/-- Row colours vary continuously with the height. -/
theorem rows_near {f : ℝ × ℝ → Bool} (hf : ContinuousOn f F.N) {z : ℝ × ℝ} (hz : z ∈ F.N) :
    ∀ᶠ t in 𝓝 z.2, Irrational t → ∀ w ∈ F.N, w.2 = t → f w = f z := by
  obtain ⟨δ, hδ, hc⟩ := loc hf hz
  filter_upwards [Metric.ball_mem_nhds z.2 hδ, isOpen_Ioo.eventually_mem hz.2.1] with t ht htI hti
  intro w hw hwt
  have hlt : z.1 < min 1 (z.1 + δ) := lt_min hz.1.2 (by linarith)
  obtain ⟨s, hs, hsI⟩ : ∃ s ∈ Ioo z.1 (min 1 (z.1 + δ)), (t ∈ F.P ↔ ¬Irrational s) := by
    by_cases htP : t ∈ F.P
    · obtain ⟨r, h1, h2⟩ := exists_rat_btwn hlt
      exact ⟨r, ⟨h1, h2⟩, iff_of_true htP (fun h ↦ h ⟨r, rfl⟩)⟩
    · obtain ⟨r, hr, h1, h2⟩ := exists_irrational_btwn hlt
      exact ⟨r, ⟨h1, h2⟩, iff_of_false htP (not_not_intro hr)⟩
  have hsN : (s, t) ∈ F.N :=
    ⟨⟨hz.1.1.trans hs.1.le, hs.2.trans_le (min_le_left _ _)⟩, htI, hti, hsI⟩
  rw [rows F hf hw hsN hwt]
  apply hc _ hsN
  rw [Prod.dist_eq, max_lt_iff]
  refine ⟨?_, ht⟩
  rw [Real.dist_eq, abs_lt]
  have := hs.2.trans_le (min_le_right _ _)
  exact ⟨by linarith [hs.1], by linarith⟩

/-- A complementary interval of the Cantor set inside the window. -/
structure Gap where
  /-- Left endpoint. -/
  a : ℝ
  /-- Right endpoint. -/
  b : ℝ
  /-- The left endpoint is in the Cantor set. -/
  ha : a ∈ cantorSet
  /-- The right endpoint is in the Cantor set. -/
  hb : b ∈ cantorSet
  /-- The interval is nondegenerate. -/
  hab : a < b
  /-- The open interval misses the Cantor set. -/
  hgap : ∀ c ∈ cantorSet, c ≤ a ∨ b ≤ c
  /-- The gap starts inside the window. -/
  hl : F.u0 < a
  /-- The gap ends inside the window. -/
  hr : b < F.u1

variable {F}

/-- The affine placement of the thin set on the left half of a gap. -/
def Gap.e (g : Gap F) (p : ℝ × ℝ) : ℝ × ℝ := (g.a + (g.b - g.a) / 2 * p.1, p.2)

theorem Gap.continuous_e (g : Gap F) : Continuous g.e := by
  unfold Gap.e
  fun_prop

theorem Gap.e_zero (g : Gap F) (p : ℝ) : g.e (0, p) = (g.a, p) := by simp [Gap.e]

theorem Gap.mem_window (g : Gap F) : g.a ∈ Ioo F.u0 F.u1 := ⟨g.hl, g.hab.trans g.hr⟩

theorem Gap.eq_of_a {g g' : Gap F} (h : g.a = g'.a) : g = g' := by
  have hb : g.b = g'.b := by
    apply le_antisymm
    · rcases g.hgap _ g'.hb with h' | h'
      · exact absurd h' (not_le.mpr (h ▸ g'.hab))
      · exact h'
    · rcases g'.hgap _ g.hb with h' | h'
      · exact absurd h' (not_le.mpr (h ▸ g.hab))
      · exact h'
  cases g
  cases g'
  simp_all

theorem exists_gap {x : ℝ} (hx : x ∈ cantorSet) (hxI : x ∈ Ioo F.u0 F.u1) {ε : ℝ}
    (hε : 0 < ε) : ∃ g : Gap F, |g.a - x| < ε := by
  let : PerfectSpace cantorSet := Conj5CantorCenters.cantor_perfectSpace
  let δ := min ε (min (x - F.u0) (F.u1 - x))
  have hδ : 0 < δ := lt_min hε (lt_min (sub_pos.mpr hxI.1) (sub_pos.mpr hxI.2))
  have hδ1 : δ ≤ ε := min_le_left _ _
  have hδ2 : δ ≤ x - F.u0 := (min_le_right _ _).trans (min_le_left _ _)
  have hδ3 : δ ≤ F.u1 - x := (min_le_right _ _).trans (min_le_right _ _)
  obtain ⟨y, hy, hyne⟩ : ∃ y : cantorSet, dist y ⟨x, hx⟩ < δ ∧ y ≠ ⟨x, hx⟩ := by
    have h := (perfectSpace_iff_forall_not_isolated.mp this) ⟨x, hx⟩
    have hb : Metric.ball (⟨x, hx⟩ : cantorSet) δ ∩ {⟨x, hx⟩}ᶜ ∈
        𝓝[≠] (⟨x, hx⟩ : cantorSet) :=
      inter_mem (mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds _ hδ)) self_mem_nhdsWithin
    obtain ⟨y, hy1, hy2⟩ := h.nonempty_of_mem hb
    exact ⟨y, hy1, hy2⟩
  rw [Subtype.dist_eq, Real.dist_eq, abs_lt] at hy
  have hne : y.val ≠ x := fun h ↦ hyne (Subtype.ext h)
  let l := min x y.val
  let r := max x y.val
  have hlr : l < r := min_lt_max.mpr hne.symm
  have hlC : l ∈ cantorSet := by
    rcases min_choice x y.val with h | h <;> rw [show l = _ from h]
    exacts [hx, y.property]
  have hrC : r ∈ cantorSet := by
    rcases max_choice x y.val with h | h <;> rw [show r = _ from h]
    exacts [hx, y.property]
  have hl : x - δ < l := lt_min (by linarith) (by linarith [hy.1])
  have hr : r < x + δ := max_lt (by linarith) (by linarith [hy.2])
  obtain ⟨z, hzC, hz⟩ := cantor_compl_dense.exists_mem_open isOpen_Ioo (nonempty_Ioo.mpr hlr)
  let A := cantorSet ∩ Iic z
  let B := cantorSet ∩ Ici z
  have hAn : A.Nonempty := ⟨l, hlC, hz.1.le⟩
  have hBn : B.Nonempty := ⟨r, hrC, hz.2.le⟩
  have hAb : BddAbove A := ⟨z, fun _ h ↦ h.2⟩
  have hBb : BddBelow B := ⟨z, fun _ h ↦ h.2⟩
  have haA : sSup A ∈ A := (isClosed_cantorSet.inter isClosed_Iic).csSup_mem hAn hAb
  have hbB : sInf B ∈ B := (isClosed_cantorSet.inter isClosed_Ici).csInf_mem hBn hBb
  have hla : l ≤ sSup A := le_csSup hAb ⟨hlC, hz.1.le⟩
  have hbr : sInf B ≤ r := csInf_le hBb ⟨hrC, hz.2.le⟩
  have haz : sSup A < z := lt_of_le_of_ne haA.2 (fun h ↦ hzC (h ▸ haA.1))
  have hzb : z < sInf B := lt_of_le_of_ne hbB.2 (fun h ↦ hzC (h.symm ▸ hbB.1))
  refine ⟨⟨sSup A, sInf B, haA.1, hbB.1, haz.trans hzb, fun c hc ↦ ?_,
    by linarith, by linarith⟩, ?_⟩
  · rcases le_total c z with h | h
    · exact Or.inl (le_csSup hAb ⟨hc, h⟩)
    · exact Or.inr (csInf_le hBb ⟨hc, h⟩)
  · change |sSup A - x| < ε
    rw [abs_lt]
    have h1 : sSup A < r := haz.trans hz.2
    exact ⟨by linarith, by linarith⟩

variable (F)

/-- All attached thin sets. -/
def Frame.Nstar : Set (ℝ × ℝ) := ⋃ g : Gap F, g.e '' F.N

/-- The two omitted levels. -/
def Frame.L : Set carrier :=
  {p | p.val.1 ∈ Icc F.u0 F.u1 ∧ (p.val.2 = F.h1 ∨ p.val.2 = F.h2)}

theorem closed_L : IsClosed F.L :=
  (isClosed_Icc.preimage (continuous_fst.comp continuous_subtypeVal)).inter
    ((isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const).union
      (isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const))

/-- The composants which the choices must avoid. -/
def AA (S : Scheme) : Set carrier := Conj5Carrier.saturation (S.D.points ∪ exceptionalSeed)

/-- One stage of the recursion. -/
structure Pt (S : Scheme) where
  /-- The point chosen at this stage. -/
  r : carrier
  /-- The separating curve chosen at this stage. -/
  J : LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' S.D.points)
  /-- The curve belongs to the scheme. -/
  good : S.good J

/-- The residual set before a stage. -/
def HH (S : Scheme) {ι : Type} (old : ι → Pt S) : Set carrier :=
  S.D.points ∪
    {p | p ∉ AA S ∧ ∀ i, p ∉ composant (old i).r ∧ p.val ∉ (old i).J.curve}

/-- The residual set with the levels removed and the thin sets added. -/
def Frame.Y (H : Set carrier) : Set (ℝ × ℝ) := Subtype.val '' (H \ F.L) ∪ F.Nstar

theorem subset_AA : S.D.points ∪ exceptionalSeed ⊆ AA S := Conj5Carrier.subset_saturation _

theorem D_not_L {p : carrier} (hp : p ∈ S.D.points) : p ∉ F.L :=
  fun h ↦ h.2.elim (F.D1 p hp) (F.D2 p hp)

/-- The segment of a longitude over the heights of the box lies in the residual set. -/
def Frame.Clean {ι : Type} (old : ι → Pt S) (x : cantorSet) : Prop :=
  ∀ t : VerticalHeight, (t : ℝ) ∈ Ioo F.t0 F.t1 → verticalPoint x t ∈
    {p | p ∉ AA S ∧ ∀ i, p ∉ composant (old i).r ∧ p.val ∉ (old i).J.curve}

theorem AA_saturated : ComposantSaturated (AA S) := Conj5Carrier.saturation_saturated _

theorem countable_seed : (S.D.points ∪ exceptionalSeed).Countable :=
  S.D.countable.union countable_exceptionalSeed

theorem band {t : ℝ} (ht : t ∈ Ioo F.t0 F.t1) : t ∈ Icc (-1 : ℝ) 1 :=
  ⟨(F.ht0.trans ht.1).le, (ht.2.trans F.ht1).le⟩

theorem box_curve {ι : Type} (old : ι → Pt S) (x : cantorSet) (hx : x.val ∈ Ioo F.u0 F.u1)
    (i : ι) (t : VerticalHeight) (ht : (t : ℝ) ∈ Ioo F.t0 F.t1) :
    (verticalPoint x t).val ∉ (old i).J.curve :=
  fun h ↦ F.root _ (S.inside _ (old i).good _ h) hx ht

/-- Clean longitudes are dense in the window. -/
theorem exists_clean {ι : Type} (hi : #ι < continuum) (old : ι → Pt S) (x : cantorSet)
    (hx : x.val ∈ Ioo F.u0 F.u1) (ε : ℝ) (hε : 0 < ε) :
    ∃ x' : cantorSet, |x'.val - x.val| < ε ∧ x'.val ∈ Ioo F.u0 F.u1 ∧ F.Clean old x' := by
  have hA : ComposantSaturated (AA S) := AA_saturated
  have hAm : IsMeagre (AA S) := isMeagre_saturation_countable countable_seed
  have hAc : IsSigmaCompact (AA S) := isSigmaCompact_saturation_countable countable_seed
  let : CompactSpace cantorSet := isCompact_iff_compactSpace.mp isCompact_cantorSet
  let U : Set cantorSet := Metric.ball x ε ∩ Subtype.val ⁻¹' Ioo F.u0 F.u1
  have hUo : IsOpen U := Metric.isOpen_ball.inter (isOpen_Ioo.preimage continuous_subtypeVal)
  have hm := isMeagre_stripProjection_of_saturated hA hAm hAc
  obtain ⟨y, ⟨hyU, hyG⟩, hy⟩ := select_codes hUo ⟨x, Metric.mem_ball_self hε, hx⟩
    (fun _ ↦ ∅) (G := (stripProjection (AA S))ᶜ) hm
    (fun _ _ _ ↦ Eventually.of_forall fun _ _ ↦ Iff.rfl) (empty_subset _)
    (fun _ hh ↦ False.elim hh) hi (fun i ↦ (old i).r) (fun _ ↦ ∅) (fun _ ↦ ∅)
  refine ⟨y, ?_, hyU.2, fun t ht ↦
    ⟨fun h ↦ ?_, fun i ↦ ⟨fun h ↦ ?_, box_curve F old y hyU.2 i t ht⟩⟩⟩
  · exact hyU.1
  · exact hyG ⟨(y, ⟨0, by norm_num⟩), hA h (verticalPoint_mem_composant y t _), rfl⟩
  · exact (hy i).1 (vertical_fibre_saturated h _)

theorem mem_Y {ι : Type} (old : ι → Pt S) (x : cantorSet) (hx : F.Clean old x) (t : ℝ)
    (ht : t ∈ Ioo F.t0 F.t1) (h1 : t ≠ F.h1) (h2 : t ≠ F.h2) : (x.val, t) ∈ F.Y (HH S old) :=
  Or.inl ⟨verticalPoint x ⟨t, band F ht⟩,
    ⟨Or.inr (hx ⟨t, band F ht⟩ ht), fun h ↦ h.2.elim h1 h2⟩, rfl⟩

theorem gap_Y {ι : Type} (old : ι → Pt S) (g : Gap F) (p : ℝ) (hp : p ∈ F.P) :
    (g.a, p) ∈ F.Y (HH S old) :=
  Or.inr (mem_iUnion.mpr ⟨g, (0, p), zero_mem_N F hp, g.e_zero p⟩)

theorem column_constant {ι : Type} (old : ι → Pt S) {f : ℝ × ℝ → Bool}
    (hf : ContinuousOn f (F.Y (HH S old))) (x : cantorSet) (hx : F.Clean old x) (t t' : ℝ)
    (ht : t ∈ Ioo F.t0 F.t1) (ht' : t' ∈ Ioo F.t0 F.t1) (h1 : F.h1 ∉ uIcc t t')
    (h2 : F.h2 ∉ uIcc t t') : f (x.val, t) = f (x.val, t') := by
  have hs : IsPreconnected ((fun s : ℝ ↦ (x.val, s)) '' uIcc t t') :=
    isPreconnected_uIcc.image _ (by fun_prop)
  have hsub : (fun s : ℝ ↦ (x.val, s)) '' uIcc t t' ⊆ F.Y (HH S old) := by
    rintro _ ⟨s, hs, rfl⟩
    exact mem_Y F old x hx s (ordConnected_Ioo.uIcc_subset ht ht' hs) (fun h ↦ h1 (h ▸ hs))
      (fun h ↦ h2 (h ▸ hs))
  exact hs.constant (hf.mono hsub) (mem_image_of_mem _ left_mem_uIcc)
    (mem_image_of_mem _ right_mem_uIcc)

/-- Each attached set receives a single colour. -/
theorem copy_colour {ι : Type} (hi : #ι < continuum) (old : ι → Pt S) {f : ℝ × ℝ → Bool}
    (hf : ContinuousOn f (F.Y (HH S old))) {p0 : ℝ} (hp0 : p0 ∈ F.P) (g : Gap F)
    (w : ℝ × ℝ) (hw : w ∈ F.N) : f (g.e w) = f (g.a, p0) := by
  have hcopy (g : Gap F) : ContinuousOn (f ∘ g.e) F.N :=
    hf.comp g.continuous_e.continuousOn
      (fun p hp ↦ Or.inr (mem_iUnion.mpr ⟨g, mem_image_of_mem _ hp⟩))
  -- attachment colours agree within one of the three height intervals
  have hsame (g : Gap F) (p p' : ℝ) (hp : p ∈ F.P) (hp' : p' ∈ F.P)
      (h1 : F.h1 ∉ uIcc p p') (h2 : F.h2 ∉ uIcc p p') : f (g.a, p) = f (g.a, p') := by
    obtain ⟨ε, hε, hc⟩ := loc hf (gap_Y F old g p hp)
    obtain ⟨ε', hε', hc'⟩ := loc hf (gap_Y F old g p' hp')
    obtain ⟨x, hxd, -, hx⟩ :=
      exists_clean F hi old ⟨g.a, g.ha⟩ g.mem_window (min ε ε') (lt_min hε hε')
    have hd (s : ℝ) : dist (x.val, s) (g.a, s) = |x.val - g.a| := by
      rw [Prod.dist_eq, dist_self, Real.dist_eq, max_eq_left (abs_nonneg _)]
    have e1 := hc _ (mem_Y F old x hx p (F.Psub p hp).1 (F.Psub p hp).2.2.1 (F.Psub p hp).2.2.2)
      (by rw [hd]; exact hxd.trans_le (min_le_left _ _))
    have e2 := hc' _
      (mem_Y F old x hx p' (F.Psub p' hp').1 (F.Psub p' hp').2.2.1 (F.Psub p' hp').2.2.2)
      (by rw [hd]; exact hxd.trans_le (min_le_right _ _))
    rw [← e1, ← e2]
    exact column_constant F old hf x hx p p' (F.Psub p hp).1 (F.Psub p' hp').1 h1 h2
  have hcross (g : Gap F) (h l r : ℝ) (hl : F.t0 ≤ l) (hlh : l < h) (hhr : h < r)
      (hr : r ≤ F.t1) (hi : Irrational h) (hP : h ∉ F.P) :
      ∃ p ∈ F.P, p ∈ Ioo l h ∧ ∃ p' ∈ F.P, p' ∈ Ioo h r ∧ f (g.a, p) = f (g.a, p') := by
    have hz : (√2 / 2, h) ∈ F.N := by
      have h2 : √2 < 2 := by
        rw [Real.sqrt_lt' two_pos]
        norm_num
      refine ⟨⟨by positivity, by linarith⟩, ⟨hl.trans_lt hlh, hhr.trans_le hr⟩, hi,
        iff_of_false hP (not_not_intro ?_)⟩
      exact_mod_cast irrational_sqrt_two.div_natCast two_ne_zero
    obtain ⟨δ, hδ, hb⟩ := Metric.eventually_nhds_iff.mp (rows_near F (hcopy g) hz)
    obtain ⟨p, hp, hpI⟩ := exists_P F (l := max l (h - δ)) (r := h)
      (hl.trans (le_max_left _ _)) (max_lt hlh (by linarith)) (hhr.le.trans hr)
    obtain ⟨p', hp', hpI'⟩ := exists_P F (l := h) (r := min r (h + δ))
      (hl.trans hlh.le) (lt_min hhr (by linarith)) ((min_le_left _ _).trans hr)
    have key (s : ℝ) (hs : s ∈ F.P) (hd : dist s h < δ) :
        f (g.a, s) = (f ∘ g.e) (√2 / 2, h) := by
      rw [← g.e_zero]
      exact hb hd (F.Psub s hs).2.1 _ (zero_mem_N F hs) rfl
    refine ⟨p, hp, ⟨(le_max_left _ _).trans_lt hpI.1, hpI.2⟩, p', hp',
      ⟨hpI'.1, hpI'.2.trans_le (min_le_left _ _)⟩, ?_⟩
    rw [key p hp, key p' hp']
    · rw [Real.dist_eq, abs_lt]
      have := hpI'.2.trans_le (min_le_right _ _)
      exact ⟨by linarith [hpI'.1], by linarith⟩
    · rw [Real.dist_eq, abs_lt]
      have := (le_max_right _ _).trans_lt hpI.1
      exact ⟨by linarith, by linarith [hpI.2]⟩
  have hout {s a b : ℝ} (ha : s < a) (hb : s < b) : s ∉ uIcc a b :=
    fun h ↦ (lt_min ha hb).not_ge h.1
  have hout' {s a b : ℝ} (ha : a < s) (hb : b < s) : s ∉ uIcc a b :=
    fun h ↦ (max_lt ha hb).not_ge h.2
  have h1P : F.h1 ∉ F.P := fun h ↦ (F.Psub _ h).2.2.1 rfl
  have h2P : F.h2 ∉ F.P := fun h ↦ (F.Psub _ h).2.2.2 rfl
  have hall (g : Gap F) (p p' : ℝ) (hp : p ∈ F.P) (hp' : p' ∈ F.P) :
      f (g.a, p) = f (g.a, p') := by
    obtain ⟨a, ha, haI, b, hb, hbI, hab⟩ := hcross g F.h1 F.t0 F.h2 le_rfl F.h01 F.h12
      F.h2t.le F.irr1 h1P
    obtain ⟨c, hc, hcI, d, hd, hdI, hcd⟩ := hcross g F.h2 F.h1 F.t1 F.h01.le F.h12 F.h2t
      le_rfl F.irr2 h2P
    have key (s : ℝ) (hs : s ∈ F.P) : f (g.a, s) = f (g.a, b) := by
      rcases lt_or_gt_of_ne (F.Psub s hs).2.2.1 with h | h
      · rw [← hab]
        exact hsame g s a hs ha (hout' h haI.2)
          (hout' (h.trans F.h12) (haI.2.trans F.h12))
      rcases lt_or_gt_of_ne (F.Psub s hs).2.2.2 with h' | h'
      · exact hsame g s b hs hb (hout h hbI.1) (hout' h' hbI.2)
      · have e1 : f (g.a, s) = f (g.a, d) :=
          hsame g s d hs hd (hout (F.h12.trans h') (F.h12.trans hdI.1)) (hout h' hdI.1)
        have e2 : f (g.a, c) = f (g.a, b) :=
          hsame g c b hc hb (hout hcI.1 hbI.1) (hout' hcI.2 hbI.2)
        rw [e1, ← hcd, e2]
    rw [key p hp, key p' hp']
  obtain ⟨p, hp, ht⟩ := mem_closure_iff_nhds.mp (F.Pd hw.2.1) _ (rows_near F (hcopy g) hw)
  have h := hp (F.Psub p ht).2.1 _ (zero_mem_N F ht) rfl
  rw [Function.comp_apply, Function.comp_apply, g.e_zero] at h
  rw [← h]
  exact hall g p p0 ht hp0

/-- A clean longitude has one colour at all heights off the omitted levels. -/
theorem column_colour {ι : Type} (hi : #ι < continuum) (old : ι → Pt S) {f : ℝ × ℝ → Bool}
    (hf : ContinuousOn f (F.Y (HH S old))) {p0 : ℝ} (hp0 : p0 ∈ F.P) (x : cantorSet)
    (hx : F.Clean old x) (hxI : x.val ∈ Ioo F.u0 F.u1) (t : ℝ) (ht : t ∈ Ioo F.t0 F.t1)
    (h1 : t ≠ F.h1) (h2 : t ≠ F.h2) : f (x.val, t) = f (x.val, p0) := by
  have hnear (p : ℝ) (hp : p ∈ F.P) :
      ∃ ε > 0, ∀ g : Gap F, |g.a - x.val| < ε → f (g.a, p) = f (x.val, p) := by
    obtain ⟨ε, hε, hc⟩ := loc hf
      (mem_Y F old x hx p (F.Psub p hp).1 (F.Psub p hp).2.2.1 (F.Psub p hp).2.2.2)
    refine ⟨ε, hε, fun g hg ↦ hc _ (gap_Y F old g p hp) ?_⟩
    rwa [Prod.dist_eq, dist_self, Real.dist_eq, max_eq_left (abs_nonneg _)]
  have hcolP (p : ℝ) (hp : p ∈ F.P) : f (x.val, p) = f (x.val, p0) := by
    obtain ⟨ε, hε, hc⟩ := hnear p hp
    obtain ⟨ε', hε', hc'⟩ := hnear p0 hp0
    obtain ⟨g, hg⟩ := exists_gap x.property hxI (lt_min hε hε')
    rw [← hc g (hg.trans_le (min_le_left _ _)), ← hc' g (hg.trans_le (min_le_right _ _))]
    rw [← g.e_zero p, copy_colour F hi old hf hp0 g _ (zero_mem_N F hp)]
  have key (l r : ℝ) (hl : F.t0 ≤ l) (hlr : l < r) (hr : r ≤ F.t1) (htI : t ∈ Ioo l r)
      (e1 : F.h1 ∉ Ioo l r) (e2 : F.h2 ∉ Ioo l r) : f (x.val, t) = f (x.val, p0) := by
    obtain ⟨p, hp, hpI⟩ := exists_P F hl hlr hr
    have hsub := ordConnected_Ioo.uIcc_subset htI hpI
    rw [column_constant F old hf x hx t p ht (F.Psub p hp).1 (fun h ↦ e1 (hsub h))
      (fun h ↦ e2 (hsub h))]
    exact hcolP p hp
  rcases lt_or_gt_of_ne h1 with h | h
  · exact key F.t0 F.h1 le_rfl F.h01 (F.h12.trans F.h2t).le ⟨ht.1, h⟩
      (fun k ↦ k.2.false) (fun k ↦ F.h12.not_ge k.2.le)
  rcases lt_or_gt_of_ne h2 with h' | h'
  · exact key F.h1 F.h2 F.h01.le F.h12 F.h2t.le ⟨h, h'⟩ (fun k ↦ k.1.false)
      (fun k ↦ k.2.false)
  · exact key F.h2 F.t1 (F.h01.trans F.h12).le F.h2t le_rfl ⟨h', ht.2⟩
      (fun k ↦ F.h12.not_ge k.1.le) (fun k ↦ k.1.false)

theorem Y_preconnected {ι : Type} (hi : #ι < continuum) (old : ι → Pt S) :
    IsPreconnected (F.Y (HH S old)) := by
  have hA : ComposantSaturated (AA S) := AA_saturated
  have hAm : IsMeagre (AA S) := isMeagre_saturation_countable countable_seed
  have hAc : IsSigmaCompact (AA S) := isSigmaCompact_saturation_countable countable_seed
  have hH : IsPreconnected (HH S old) := by
    have h := MetricZFC.residual S hi hA hAm hAc (subset_union_right.trans subset_AA)
      (subset_union_left.trans subset_AA) (fun i ↦ (old i).r) (fun i ↦ (old i).J)
      (fun i ↦ (old i).good) finite_empty
    rwa [sdiff_empty] at h
  apply isPreconnected_of_forall_constant
  intro f hf
  obtain ⟨p0, hp0, hp0I⟩ := exists_P F le_rfl F.h01 (F.h12.trans F.h2t).le
  classical
  let G : carrier → Bool := fun z ↦ if z ∈ F.L then f (z.val.1, p0) else f z.val
  have hHY (z : carrier) (hz : z ∈ HH S old) (hzL : z ∉ F.L) : z.val ∈ F.Y (HH S old) :=
    Or.inl ⟨z, ⟨hz, hzL⟩, rfl⟩
  have hLcol (z : carrier) (hz : z ∈ HH S old) (hzL : z ∈ F.L) :
      ∃ x : cantorSet, x.val = z.val.1 ∧ x.val ∈ Ioo F.u0 F.u1 ∧ F.Clean old x := by
    have hzy : z.val.2 ∈ Ioo F.t0 F.t1 := by
      rcases hzL.2 with h | h <;> rw [h]
      exacts [⟨F.h01, F.h12.trans F.h2t⟩, ⟨F.h01.trans F.h12, F.h2t⟩]
    have hzx := fst_mem_cantorSet z.property (band F hzy)
    have hzI : z.val.1 ∈ Ioo F.u0 F.u1 :=
      cantorWindow_subset_Ioo F.hu0 F.hu1 ⟨hzx, hzL.1⟩
    let x : cantorSet := ⟨z.val.1, hzx⟩
    have hze : z = verticalPoint x ⟨z.val.2, band F hzy⟩ :=
      Subtype.ext (Prod.eta z.val).symm
    obtain ⟨hzA, hzr⟩ := hz.resolve_left (fun h ↦ D_not_L F h hzL)
    refine ⟨x, rfl, hzI, fun t ht ↦ ⟨fun h ↦ hzA ?_, fun i ↦ ⟨fun h ↦ (hzr i).1 ?_,
      box_curve F old x hzI i t ht⟩⟩⟩
    · rw [hze]
      exact hA h (verticalPoint_mem_composant x t _)
    · rw [hze]
      exact vertical_fibre_saturated h _
  have hG (z : carrier) (hz : z ∈ HH S old) : ∀ᶠ w in 𝓝 z, w ∈ HH S old → G w = G z := by
    by_cases hzL : z ∈ F.L
    swap
    · obtain ⟨ε, hε, hc⟩ := loc hf (hHY z hz hzL)
      have h1 : ∀ᶠ w in 𝓝 z, dist w.val z.val < ε :=
        continuous_subtypeVal.continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ hε)
      filter_upwards [h1, (closed_L F).isOpen_compl.mem_nhds hzL] with w hw hwL hwH
      simp only [G, ite_eq_right (show w ∉ F.L from hwL), ite_eq_right hzL]
      exact hc _ (hHY w hwH hwL) hw
    obtain ⟨x, hxz, hxI, hx⟩ := hLcol z hz hzL
    have hGz : G z = f (x.val, p0) := by simp only [G, ite_eq_left hzL, hxz]
    obtain ⟨ε, hε, hc⟩ := loc hf (mem_Y F old x hx p0 (F.Psub p0 hp0).1 (F.Psub p0 hp0).2.2.1
      (F.Psub p0 hp0).2.2.2)
    have hcl (y : cantorSet) (hy : F.Clean old y) (hyI : y.val ∈ Ioo F.u0 F.u1)
        (hd : |y.val - x.val| < ε) : f (y.val, p0) = f (x.val, p0) := by
      apply hc _ (mem_Y F old y hy p0 (F.Psub p0 hp0).1 (F.Psub p0 hp0).2.2.1 (F.Psub p0 hp0).2.2.2)
      rwa [Prod.dist_eq, dist_self, Real.dist_eq, max_eq_left (abs_nonneg _)]
    have hzy : z.val.2 ∈ Ioo F.t0 F.t1 := by
      rcases hzL.2 with h | h <;> rw [h]
      exacts [⟨F.h01, F.h12.trans F.h2t⟩, ⟨F.h01.trans F.h12, F.h2t⟩]
    have e1 : ∀ᶠ w : carrier in 𝓝 z, |w.val.1 - x.val| < ε / 2 := by
      have h : ∀ᶠ w : carrier in 𝓝 z, w.val.1 ∈ Metric.ball x.val (ε / 2) :=
        (continuous_fst.comp continuous_subtypeVal).continuousAt.preimage_mem_nhds
          (Metric.isOpen_ball.mem_nhds (by
            change z.val.1 ∈ _
            rw [← hxz]
            exact Metric.mem_ball_self (half_pos hε)))
      exact h
    have e2 : ∀ᶠ w : carrier in 𝓝 z, w.val.1 ∈ Ioo F.u0 F.u1 :=
      (continuous_fst.comp continuous_subtypeVal).continuousAt.preimage_mem_nhds
        (isOpen_Ioo.mem_nhds (by
          change z.val.1 ∈ _
          rw [← hxz]
          exact hxI))
    have e3 : ∀ᶠ w : carrier in 𝓝 z, w.val.2 ∈ Ioo F.t0 F.t1 :=
      (continuous_snd.comp continuous_subtypeVal).continuousAt.preimage_mem_nhds
        (isOpen_Ioo.mem_nhds hzy)
    filter_upwards [e1, e2, e3] with w hw1 hw2 hw3 hwH
    rw [hGz]
    by_cases hwL : w ∈ F.L
    · obtain ⟨y, hyw, hyI, hy⟩ := hLcol w hwH hwL
      simp only [G, ite_eq_left hwL, ← hyw]
      exact hcl y hy hyI (by rw [hyw]; linarith)
    simp only [G, ite_eq_right hwL]
    obtain ⟨ε', hε', hc'⟩ := loc hf (hHY w hwH hwL)
    have hwx := fst_mem_cantorSet w.property (band F hw3)
    obtain ⟨y, hyd, hyI, hy⟩ := exists_clean F hi old ⟨w.val.1, hwx⟩ hw2 (min ε' (ε / 2))
      (lt_min hε' (half_pos hε))
    have hy1 : |y.val - w.val.1| < ε' := hyd.trans_le (min_le_left _ _)
    have hy2 : |y.val - w.val.1| < ε / 2 := hyd.trans_le (min_le_right _ _)
    have hn1 : w.val.2 ≠ F.h1 := fun h ↦ hwL ⟨Ioo_subset_Icc_self hw2, Or.inl h⟩
    have hn2 : w.val.2 ≠ F.h2 := fun h ↦ hwL ⟨Ioo_subset_Icc_self hw2, Or.inr h⟩
    have h := hc' _ (mem_Y F old y hy _ hw3 hn1 hn2) (by
      rwa [Prod.dist_eq, dist_self, Real.dist_eq, max_eq_left (abs_nonneg _)])
    rw [← h, column_colour F hi old hf hp0 y hy hyI _ hw3 hn1 hn2]
    apply hcl y hy hyI
    calc |y.val - x.val| ≤ |y.val - w.val.1| + |w.val.1 - x.val| := abs_sub_le _ _ _
      _ < ε := by linarith
  have hGc : ContinuousOn G (HH S old) := by
    intro z hz
    refine (continuousWithinAt_const (b := G z)).congr_of_eventuallyEq ?_ rfl
    exact eventually_nhdsWithin_iff.mpr (hG z hz)
  obtain ⟨d, hd⟩ := S.D.dense.nonempty
  have hconst : ∀ y ∈ F.Y (HH S old), f y = G d := by
    rintro y (⟨z, ⟨hz, hzL⟩, rfl⟩ | hy)
    · have h := hH.constant hGc hz (Or.inl hd)
      simpa only [G, ite_eq_right hzL] using h
    obtain ⟨g, w, hw, rfl⟩ := mem_iUnion.mp hy
    obtain ⟨ε, hε, hc⟩ := loc hf (gap_Y F old g p0 hp0)
    obtain ⟨x, hxd, hxI, hx⟩ := exists_clean F hi old ⟨g.a, g.ha⟩ g.mem_window ε hε
    have h1 := (F.Psub p0 hp0).2.2.1
    have h2 := (F.Psub p0 hp0).2.2.2
    have e := hc _ (mem_Y F old x hx p0 (F.Psub p0 hp0).1 h1 h2) (by
      rwa [Prod.dist_eq, dist_self, Real.dist_eq, max_eq_left (abs_nonneg _)])
    rw [copy_colour F hi old hf hp0 g w hw, ← e]
    let z := verticalPoint x ⟨p0, band F (F.Psub p0 hp0).1⟩
    have hz : z ∈ HH S old := Or.inr (hx _ (F.Psub p0 hp0).1)
    have hzL : z ∉ F.L := fun h ↦ h.2.elim h1 h2
    have h := hH.constant hGc hz (Or.inl hd)
    simp only [G, ite_eq_right hzL] at h
    exact h
  intro y hy y' hy'
  rw [hconst y hy, hconst y' hy']

/-- A valid stage for one colouring of the dense set and one colouring of the core. -/
structure Valid (E : Set (ℝ × ℝ)) (M : Set ((Subtype.val : carrier → ℝ × ℝ) '' S.D.points ∪ E :
    Set (ℝ × ℝ))) (R : Set S.D.points) {ι : Type} (old : ι → Pt S) (out : Pt S) : Prop where
  /-- The point lies in the residual set. -/
  mem : out.r ∈ HH S old
  /-- The point misses the omitted levels. -/
  off : out.r ∉ F.L
  /-- The curve avoids the noncore points chosen so far. -/
  avoid : ∀ p, p = out.r ∨ (∃ i, p = (old i).r) → p ∉ S.D.points → p.val ∉ out.J.curve
  /-- The core trace of the curve has one colour. -/
  color : (∀ p ∈ S.D.points, p.val ∈ out.J.curve → p ∈ Subtype.val '' R) ∨
    (∀ p ∈ S.D.points, p.val ∈ out.J.curve → p ∉ Subtype.val '' R)
  /-- A nonconstant colouring has a common closure point in the final set. -/
  close : M.Nonempty → Mᶜ.Nonempty → ∃ z, z ∈ closure (Subtype.val '' M) ∧
    z ∈ closure (Subtype.val '' Mᶜ) ∧ (z ∈ F.Nstar ∨ z = out.r.val)

theorem next (E : Set (ℝ × ℝ)) (hEs : E ⊆ F.Nstar) (hEd : F.Nstar ⊆ closure E)
    (M : Set ((Subtype.val : carrier → ℝ × ℝ) '' S.D.points ∪ E : Set (ℝ × ℝ)))
    (R : Set S.D.points) {ι : Type} (hi : #ι < continuum) (old : ι → Pt S) :
    ∃ out, Valid F E M R old out := by
  obtain ⟨d, hd⟩ := S.D.dense.nonempty
  have hr : ∃ r ∈ HH S old, r ∉ F.L ∧ (M.Nonempty → Mᶜ.Nonempty →
      ∃ z, z ∈ closure (Subtype.val '' M) ∧ z ∈ closure (Subtype.val '' Mᶜ) ∧
        (z ∈ F.Nstar ∨ z = r.val)) := by
    by_cases h : M.Nonempty ∧ Mᶜ.Nonempty
    swap
    · exact ⟨d, Or.inl hd, D_not_L F hd, fun h1 h2 ↦ absurd ⟨h1, h2⟩ h⟩
    have hQY : (Subtype.val : carrier → ℝ × ℝ) '' S.D.points ∪ E ⊆ F.Y (HH S old) := by
      rintro z (⟨p, hp, rfl⟩ | hz)
      · exact Or.inl ⟨p, ⟨Or.inl hp, D_not_L F hp⟩, rfl⟩
      · exact Or.inr (hEs hz)
    have hYQ : F.Y (HH S old) ⊆ closure ((Subtype.val : carrier → ℝ × ℝ) '' S.D.points ∪ E) := by
      rintro z (⟨p, -, rfl⟩ | hz)
      · exact closure_mono subset_union_left
          (image_closure_subset_closure_image continuous_subtypeVal
            (mem_image_of_mem _ (S.D.dense p)))
      · exact closure_mono subset_union_right (hEd hz)
    have hunion : Subtype.val '' M ∪ Subtype.val '' Mᶜ =
        (Subtype.val : carrier → ℝ × ℝ) '' S.D.points ∪ E := by
      rw [← image_union, union_compl_self, image_univ, Subtype.range_coe]
    rw [← hunion, closure_union] at hYQ
    obtain ⟨x, hx⟩ := h.1
    obtain ⟨y, hy⟩ := h.2
    obtain ⟨z, hz, h1, h2⟩ := isPreconnected_closed_iff.mp (Y_preconnected F hi old)
      _ _ isClosed_closure isClosed_closure hYQ
      ⟨x.val, hQY x.property, subset_closure (mem_image_of_mem _ hx)⟩
      ⟨y.val, hQY y.property, subset_closure (mem_image_of_mem _ hy)⟩
    rcases hz with ⟨p, hp, rfl⟩ | hz
    · exact ⟨p, hp.1, hp.2, fun _ _ ↦ ⟨_, h1, h2, Or.inr rfl⟩⟩
    · exact ⟨d, Or.inl hd, D_not_L F hd, fun _ _ ↦ ⟨_, h1, h2, Or.inl hz⟩⟩
  obtain ⟨r, hrH, hrL, hrz⟩ := hr
  have hcard : #↥(insert r (range fun i ↦ (old i).r)) < continuum :=
    Cardinal.mk_insert_le.trans_lt (add_lt_of_lt aleph0_le_continuum
      (mk_range_le.trans_lt hi) (one_lt_aleph0.trans_le aleph0_le_continuum))
  obtain ⟨J, hg, ha, hj⟩ := S.chooseCurve (Subtype.val '' R) _ hcard
  refine ⟨⟨r, J, hg⟩, hrH, hrL, fun p hp ↦ ha p ?_, hj, hrz⟩
  rcases hp with rfl | ⟨i, rfl⟩
  · exact mem_insert _ _
  · exact Or.inr ⟨i, rfl⟩

/-- Stages indexed by the initial ordinal of the continuum. -/
abbrev Idx := (continuum.{0}).ord.ToType

theorem small (i : Idx) : #(Iio i) < continuum := by
  have hc : #Idx = continuum := Cardinal.mk_ord_toType _
  simpa only [hc] using Cardinal.mk_Iio_lt i (by simp [Idx])

/-- The properties of the chosen transversal. -/
structure Good (M : Set carrier) : Prop where
  /-- The set contains the core. -/
  core : S.D.points ⊆ M
  /-- The set misses the omitted levels. -/
  off : ∀ p ∈ M, p ∉ F.L
  /-- Distinct points lie in distinct composants. -/
  indep : ∀ p ∈ M, ∀ q ∈ M, q ∈ composant p → p = q
  /-- No point lies in an exceptional composant. -/
  exc : ∀ p ∈ M, p ∉ Conj5Carrier.saturation exceptionalSeed

/-- The planar set. -/
def Frame.X (M : Set carrier) : Set (ℝ × ℝ) := Subtype.val '' M ∪ F.Nstar

/-- A height cutoff. -/
def Frame.chi (y : ℝ) : ℝ :=
  max 0 (min 1 (min ((y + 1) / (F.t0 + 1)) ((1 - y) / (1 - F.t1))))

/-- Collapse each attached set onto its longitude. -/
def Frame.q (z : ℝ × ℝ) : ℝ × ℝ := (z.1 - F.chi z.2 * Metric.infDist z.1 cantorSet, z.2)

theorem continuous_q : Continuous F.q := by
  unfold Frame.q Frame.chi
  have := Metric.continuous_infDist_pt cantorSet
  fun_prop

theorem q_carrier {z : ℝ × ℝ} (hz : z ∈ carrier) : F.q z = z := by
  have h : F.chi z.2 * Metric.infDist z.1 cantorSet = 0 := by
    by_cases hy : z.2 ∈ Ioo (-1 : ℝ) 1
    · rw [Metric.infDist_zero_of_mem (fst_mem_cantorSet hz (Ioo_subset_Icc_self hy)), mul_zero]
    have h0 : F.chi z.2 = 0 := by
      apply max_eq_left
      refine (min_le_right _ _).trans ?_
      rcases not_and_or.mp hy with h | h
      · exact (min_le_left _ _).trans
          (div_nonpos_of_nonpos_of_nonneg (by linarith [not_lt.mp h]) (by linarith [F.ht0]))
      · exact (min_le_right _ _).trans
          (div_nonpos_of_nonpos_of_nonneg (by linarith [not_lt.mp h]) (by linarith [F.ht1]))
    rw [h0, zero_mul]
  simp [Frame.q, h]

theorem q_e (g : Gap F) {p : ℝ × ℝ} (hp : p ∈ F.N) : F.q (g.e p) = (g.a, p.2) := by
  have hchi : F.chi p.2 = 1 := by
    have h1 : (1 : ℝ) ≤ (p.2 + 1) / (F.t0 + 1) := by
      rw [le_div_iff₀ (by linarith [F.ht0])]
      linarith [hp.2.1.1]
    have h2 : (1 : ℝ) ≤ (1 - p.2) / (1 - F.t1) := by
      rw [le_div_iff₀ (by linarith [F.ht1])]
      linarith [hp.2.1.2]
    unfold Frame.chi
    rw [min_eq_left (le_min h1 h2), max_eq_right zero_le_one]
  have hw : 0 ≤ (g.b - g.a) / 2 * p.1 := mul_nonneg (by linarith [g.hab]) hp.1.1
  have hw' : (g.b - g.a) / 2 * p.1 ≤ (g.b - g.a) / 2 :=
    mul_le_of_le_one_right (by linarith [g.hab]) hp.1.2.le
  have hd : Metric.infDist (g.a + (g.b - g.a) / 2 * p.1) cantorSet = (g.b - g.a) / 2 * p.1 := by
    apply le_antisymm
    · refine (Metric.infDist_le_dist_of_mem g.ha).trans_eq ?_
      rw [Real.dist_eq, add_sub_cancel_left, abs_of_nonneg hw]
    · rw [Metric.le_infDist ⟨_, g.ha⟩]
      intro c hc
      rw [Real.dist_eq]
      rcases g.hgap c hc with h | h
      · exact le_trans (by linarith) (le_abs_self _)
      · exact le_trans (by linarith) (neg_le_abs _)
  change (g.a + (g.b - g.a) / 2 * p.1 -
    F.chi p.2 * Metric.infDist (g.a + (g.b - g.a) / 2 * p.1) cantorSet, p.2) = _
  rw [hchi, hd, one_mul, add_sub_cancel_right]

theorem height_band (g : Gap F) {p : ℝ × ℝ} (hp : p ∈ F.N) :
    (g.a, p.2) ∈ carrier :=
  mem_carrier_vertical ⟨g.a, g.ha⟩
    ⟨p.2, (F.ht0.trans hp.2.1.1).le, (hp.2.1.2.trans F.ht1).le⟩

theorem gap_exc (g : Gap F) {p : ℝ × ℝ} (hp : p ∈ F.N) {k : carrier} (hk : k.val = (g.a, p.2)) :
    k ∈ Conj5Carrier.saturation exceptionalSeed := by
  let x : cantorSet := ⟨g.a, g.ha⟩
  have hx : x ∈ exceptionalCoordinates := by
    left
    change 𝓝[cantorSet ∩ Ioi g.a] g.a = ⊥
    rw [← empty_mem_iff_bot]
    refine mem_of_superset (inter_mem_nhdsWithin _ (Iio_mem_nhds g.hab)) ?_
    rintro c ⟨⟨hc, hac⟩, hcb⟩
    exact ((g.hgap c hc).elim (fun h ↦ not_lt.mpr h hac) (fun h ↦ not_lt.mpr h hcb)).elim
  have he : k = verticalPoint x ⟨p.2, (F.ht0.trans hp.2.1.1).le, (hp.2.1.2.trans F.ht1).le⟩ :=
    Subtype.ext hk
  exact mem_iUnion₂.mpr ⟨_, ⟨x, hx, rfl⟩, he ▸ verticalPoint_mem_composant x _ _⟩

theorem endpoints_countable : (range fun g : Gap F ↦ g.a).Countable := by
  apply (countable_exceptionalCoordinates.image Subtype.val).mono
  rintro _ ⟨g, rfl⟩
  refine ⟨⟨g.a, g.ha⟩, Or.inl ?_, rfl⟩
  change 𝓝[cantorSet ∩ Ioi g.a] g.a = ⊥
  rw [← empty_mem_iff_bot]
  refine mem_of_superset (inter_mem_nhdsWithin _ (Iio_mem_nhds g.hab)) ?_
  rintro c ⟨⟨hc, hac⟩, hcb⟩
  exact ((g.hgap c hc).elim (fun h ↦ not_lt.mpr h hac) (fun h ↦ not_lt.mpr h hcb)).elim

variable {F} {M : Set carrier}

theorem cases_X {z : ℝ × ℝ} (hz : z ∈ F.X M) :
    (∃ k ∈ M, k.val = z ∧ F.q z = z) ∨ ∃ g : Gap F, ∃ p ∈ F.N, g.e p = z := by
  rcases hz with ⟨k, hk, rfl⟩ | hz
  · exact Or.inl ⟨k, hk, rfl, q_carrier F k.property⟩
  · obtain ⟨g, p, hp, rfl⟩ := mem_iUnion.mp hz
    exact Or.inr ⟨g, p, hp, rfl⟩

theorem q_mem {z : ℝ × ℝ} (hz : z ∈ F.X M) : F.q z ∈ carrier := by
  rcases cases_X hz with ⟨k, -, rfl, h⟩ | ⟨g, p, hp, rfl⟩
  · rw [h]
    exact k.property
  · rw [q_e F g hp]
    exact height_band F g hp

/-- Images of nondegenerate connected sets are nondegenerate. -/
theorem q_nontrivial (hM : Good F M) {W : Set (ℝ × ℝ)} (hW : W ⊆ F.X M)
    (hc : IsPreconnected W) (hn : W.Nontrivial) : (F.q '' W).Nontrivial := by
  rw [← not_subsingleton_iff]
  intro hs
  apply not_subsingleton_iff.mpr hn
  intro x hx y hy
  by_contra hxy
  have heq : ∀ w ∈ W, ∀ w' ∈ W, F.q w = F.q w' := fun w hw w' hw' ↦
    hs (mem_image_of_mem _ hw) (mem_image_of_mem _ hw')
  by_cases hex : ∃ w ∈ W, ∃ g : Gap F, ∃ p ∈ F.N, g.e p = w
  swap
  · have h (w) (hw : w ∈ W) : F.q w = w := by
      rcases cases_X (hW hw) with ⟨k, -, -, h⟩ | h
      · exact h
      · exact absurd ⟨w, hw, h⟩ hex
    exact hxy (by rw [← h x hx, ← h y hy]; exact heq x hx y hy)
  obtain ⟨w0, hw0, g, p, hp, rfl⟩ := hex
  have hrow (w) (hw : w ∈ W) : ∃ p' ∈ F.N, p'.2 = p.2 ∧ g.e p' = w := by
    have he := heq w hw _ hw0
    rw [q_e F g hp] at he
    rcases cases_X (hW hw) with ⟨k, hk, hkw, h⟩ | ⟨g', p', hp', rfl⟩
    · rw [h, ← hkw] at he
      exact (hM.exc k hk (gap_exc F g hp he)).elim
    · rw [q_e F g' hp'] at he
      obtain rfl := Gap.eq_of_a (Prod.ext_iff.mp he).1
      exact ⟨p', hp', (Prod.ext_iff.mp he).2, rfl⟩
  have hw2 : 0 < (g.b - g.a) / 2 := by linarith [g.hab]
  let σ : ℝ × ℝ → ℝ := fun z ↦ (z.1 - g.a) / ((g.b - g.a) / 2)
  have hσ : IsPreconnected (σ '' W) := hc.image _ (by fun_prop)
  have hσe (p' : ℝ × ℝ) : σ (g.e p') = p'.1 := by
    change (g.a + (g.b - g.a) / 2 * p'.1 - g.a) / ((g.b - g.a) / 2) = p'.1
    rw [add_sub_cancel_left, mul_div_cancel_left₀ _ hw2.ne']
  have hsub : (σ '' W).Subsingleton := by
    by_cases hP : p.2 ∈ F.P
    · apply rat_sub hσ
      rintro _ ⟨w, hw, rfl⟩
      obtain ⟨p', hp', h2, rfl⟩ := hrow w hw
      rw [hσe]
      exact hp'.2.2.2.mp (h2 ▸ hP)
    · apply irr_sub hσ
      rintro _ ⟨w, hw, rfl⟩
      obtain ⟨p', hp', h2, rfl⟩ := hrow w hw
      rw [hσe]
      by_contra h
      exact hP (h2 ▸ hp'.2.2.2.mpr h)
  obtain ⟨p1, -, h1, rfl⟩ := hrow x hx
  obtain ⟨p2, -, h2, rfl⟩ := hrow y hy
  have h := hsub (mem_image_of_mem σ hx) (mem_image_of_mem σ hy)
  rw [hσe, hσe] at h
  exact hxy (congrArg g.e (Prod.ext h (h1.trans h2.symm)))

theorem preconnected_pre {s : Set (ℝ × ℝ)} (hs : IsPreconnected s) (h : s ⊆ carrier) :
    IsPreconnected ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' s) := by
  apply IsInducing.subtypeVal.isPreconnected_image.mp
  rwa [image_preimage_eq_of_subset (by rwa [Subtype.range_coe])]

theorem in_composant {Z : Set carrier} (hZ : IsPreconnected Z) (hd : ¬Dense Z) {z : carrier}
    (hz : z ∈ Z) : Z ⊆ composant z :=
  fun _ hw ↦ ⟨closure Z, isClosed_closure.isCompact, hZ.closure,
    fun h ↦ hd (dense_iff_closure_eq.mpr h), subset_closure hz, subset_closure hw⟩

theorem exc_iff {z w : carrier} (h : w ∈ composant z) :
    z ∈ Conj5Carrier.saturation exceptionalSeed ↔ w ∈ Conj5Carrier.saturation exceptionalSeed :=
  ⟨fun hz ↦ saturation_saturated _ hz h,
    fun hw ↦ saturation_saturated _ hw (mem_composant_symm h)⟩

/-- Images of nondegenerate connected subsets are dense in the continuum. -/
theorem dense_image (hM : Good F M) {W : Set (ℝ × ℝ)} (hW : W ⊆ F.X M)
    (hc : IsPreconnected W) (hn : W.Nontrivial) :
    Dense ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' (F.q '' W)) := by
  have hsub : F.q '' W ⊆ carrier := image_subset_iff.mpr fun w hw ↦ q_mem (hW hw)
  have hq := q_nontrivial hM hW hc hn
  have hpc : IsPreconnected (F.q '' W) := hc.image _ (continuous_q F).continuousOn
  by_contra hd
  obtain ⟨y, hy⟩ := hq.nonempty
  let z : carrier := ⟨y, hsub hy⟩
  have hZ := in_composant (preconnected_pre hpc hsub) hd (z := z) hy
  apply not_subsingleton_iff.mpr hq
  by_cases hz : z ∈ Conj5Carrier.saturation exceptionalSeed
  · have hN (w) (hw : w ∈ W) : ∃ g : Gap F, ∃ p ∈ F.N, F.q w = (g.a, p.2) := by
      rcases cases_X (hW hw) with ⟨k, hk, rfl, h⟩ | ⟨g, p, hp, rfl⟩
      · have hkZ : k ∈ (Subtype.val : carrier → ℝ × ℝ) ⁻¹' (F.q '' W) := ⟨_, hw, h⟩
        exact (hM.exc k hk ((exc_iff (hZ hkZ)).mp hz)).elim
      · exact ⟨g, p, hp, q_e F g hp⟩
    have h1 : (Prod.fst '' (F.q '' W)).Subsingleton := by
      have hcnt : (Prod.fst '' (F.q '' W)).Countable := by
        apply (endpoints_countable F).mono
        rintro _ ⟨_, ⟨w, hw, rfl⟩, rfl⟩
        obtain ⟨g, p, -, h⟩ := hN w hw
        exact ⟨g, (congrArg Prod.fst h).symm⟩
      exact hcnt.isTotallyDisconnected _ Subset.rfl (hpc.image _ continuous_fst.continuousOn)
    have h2 : (Prod.snd '' (F.q '' W)).Subsingleton := by
      apply irr_sub (hpc.image _ continuous_snd.continuousOn)
      rintro _ ⟨_, ⟨w, hw, rfl⟩, rfl⟩
      obtain ⟨g, p, hp, h⟩ := hN w hw
      rw [h]
      exact hp.2.2.1
    exact fun a ha b hb ↦ Prod.ext (h1 (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))
      (h2 (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))
  · have hN (w) (hw : w ∈ W) : ∃ k ∈ M, k.val = F.q w ∧ k ∈ composant z := by
      rcases cases_X (hW hw) with ⟨k, hk, rfl, h⟩ | ⟨g, p, hp, rfl⟩
      · exact ⟨k, hk, h.symm, hZ (show k.val ∈ F.q '' W from ⟨_, hw, h⟩)⟩
      · let k : carrier := ⟨_, height_band F g hp⟩
        have hk : k ∈ composant z := hZ (show k.val ∈ F.q '' W from ⟨_, hw, q_e F g hp⟩)
        exact (hz ((exc_iff hk).mpr (gap_exc F g hp rfl))).elim
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    obtain ⟨k, hk, hka, hkz⟩ := hN a ha
    obtain ⟨l, hl, hlb, hlz⟩ := hN b hb
    rw [← hka, ← hlb, hM.indep k hk l hl
      (indecomposable_carrier.mem_composant_trans (mem_composant_symm hkz) hlz)]

theorem meets_open (hM : Good F M) {W : Set (ℝ × ℝ)} (hW : W ⊆ F.X M)
    (hc : IsPreconnected W) (hn : W.Nontrivial) {G : Set (ℝ × ℝ)} (hG : IsOpen G)
    (hk : ∃ k ∈ carrier, k ∈ G) : ∃ w ∈ W, F.q w ∈ G := by
  obtain ⟨k, hkK, hkG⟩ := hk
  obtain ⟨z, hz, hzG⟩ := (dense_image hM hW hc hn).exists_mem_open
    (hG.preimage continuous_subtypeVal) ⟨⟨k, hkK⟩, hkG⟩
  obtain ⟨w, hw, h⟩ := hz
  exact ⟨w, hw, h.symm ▸ hzG⟩

theorem outside {z : ℝ × ℝ} (hW : F.q z ∉ {z : ℝ × ℝ | z.2 ∈ Icc F.t0 F.t1}) (hz : z ∈ F.X M) :
    z ∈ carrier ∧ F.q z = z := by
  rcases cases_X hz with ⟨k, -, rfl, h⟩ | ⟨g, p, hp, rfl⟩
  · exact ⟨k.property, h⟩
  · rw [q_e F g hp] at hW
    exact (hW (Ioo_subset_Icc_self hp.2.1)).elim

/-- Points of the continuum above the strip, avoiding one given point. -/
theorem above (p : ℝ × ℝ) :
    ∃ k ∈ carrier, k ∉ {z : ℝ × ℝ | z.2 ∈ Icc F.t0 F.t1} ∪ {p} := by
  have hlt : F.t1 < 1 := F.ht1
  obtain ⟨t, ht, htp⟩ := ((Set.Ioo_infinite hlt).sdiff (finite_singleton p.2)).nonempty
  have htb : t ∈ Icc (-1 : ℝ) 1 :=
    ⟨(F.ht0.trans (F.h01.trans (F.h12.trans (F.h2t.trans ht.1)))).le, ht.2.le⟩
  refine ⟨(0, t), mem_carrier_vertical ⟨0, zero_mem_cantorSet⟩ ⟨t, htb⟩, ?_⟩
  rintro (h | h)
  · exact not_lt.mpr h.2 ht.1
  · exact htp (congrArg Prod.snd h)

/-- Removing a closed piece whose image lies in a continuum. -/
theorem glue {W C T O₁ O₂ : Set (ℝ × ℝ)} {f : ℝ × ℝ → ℝ × ℝ} (hf : Continuous f)
    (hW : IsPreconnected W) (hC : IsClosed C) (hT : IsPreconnected T)
    (hfT : f '' (W ∩ C) ⊆ T) (hO₁ : IsOpen O₁) (hO₂ : IsOpen O₂)
    (hcov : W \ C ⊆ O₁ ∪ O₂) (hdis : ∀ w ∈ W \ C, w ∈ O₁ → w ∈ O₂ → False)
    (h2 : ((W \ C) ∩ O₂).Nonempty) : IsPreconnected (f '' ((W \ C) ∩ O₁) ∪ T) := by
  intro A B hA hB hcovAB hAne hBne
  by_contra hne
  have key (A B : Set (ℝ × ℝ)) (hA : IsOpen A) (hB : IsOpen B)
      (hc : f '' ((W \ C) ∩ O₁) ∪ T ⊆ A ∪ B) (hTA : T ⊆ A)
      (hBne : ((f '' ((W \ C) ∩ O₁) ∪ T) ∩ B).Nonempty)
      (hd : ∀ y ∈ f '' ((W \ C) ∩ O₁) ∪ T, y ∈ A → y ∈ B → False) : False := by
    have hb : ∃ w ∈ (W \ C) ∩ O₁, f w ∈ B := by
      obtain ⟨y, hy, hyB⟩ := hBne
      rcases hy with ⟨w, hw, rfl⟩ | hy
      · exact ⟨w, hw, hyB⟩
      · exact (hd y (Or.inr hy) (hTA hy) hyB).elim
    obtain ⟨w, hw, hwB⟩ := hb
    obtain ⟨v, hv, hv2⟩ := h2
    have h := hW (O₁ ∩ Cᶜ ∩ f ⁻¹' B) (O₂ ∩ Cᶜ ∪ f ⁻¹' A)
      ((hO₁.inter hC.isOpen_compl).inter (hB.preimage hf))
      ((hO₂.inter hC.isOpen_compl).union (hA.preimage hf))
    obtain ⟨u, huW, ⟨⟨hu1, huC⟩, huB⟩, hu2⟩ := h (fun u hu ↦ by
      by_cases huC : u ∈ C
      · exact Or.inr (Or.inr (hTA (hfT ⟨u, ⟨hu, huC⟩, rfl⟩)))
      rcases hcov ⟨hu, huC⟩ with h1 | h1
      · rcases hc (Or.inl ⟨u, ⟨⟨hu, huC⟩, h1⟩, rfl⟩) with h | h
        · exact Or.inr (Or.inr h)
        · exact Or.inl ⟨⟨h1, huC⟩, h⟩
      · exact Or.inr (Or.inl ⟨h1, huC⟩))
      ⟨w, hw.1.1, ⟨hw.2, hw.1.2⟩, hwB⟩ ⟨v, hv.1, Or.inl ⟨hv2, hv.2⟩⟩
    rcases hu2 with h | h
    · exact hdis u ⟨huW, huC⟩ hu1 h.1
    · exact hd _ (Or.inl ⟨u, ⟨⟨huW, huC⟩, hu1⟩, rfl⟩) h huB
  have hdAB : ∀ y ∈ f '' ((W \ C) ∩ O₁) ∪ T, y ∈ A → y ∈ B → False :=
    fun y hy ha hb ↦ hne ⟨y, hy, ha, hb⟩
  by_cases hTB : (T ∩ B).Nonempty
  · have hTA : ¬(T ∩ A).Nonempty := fun hTA ↦ by
      obtain ⟨y, hy, hab⟩ := hT A B hA hB (subset_union_right.trans hcovAB) hTA hTB
      exact hdAB y (Or.inr hy) hab.1 hab.2
    have hTB' : T ⊆ B := fun y hy ↦
      (hcovAB (Or.inr hy)).resolve_left fun h ↦ hTA ⟨y, hy, h⟩
    exact key B A hB hA (union_comm A B ▸ hcovAB) hTB' hAne fun y hy hb ha ↦ hdAB y hy ha hb
  · have hTA : T ⊆ A := fun y hy ↦
      (hcovAB (Or.inr hy)).resolve_right fun h ↦ hTB ⟨y, hy, h⟩
    exact key A B hA hB hcovAB hTA hBne hdAB

/-- Two relatively open parts which are both dense away from a closed set cannot be disjoint. -/
theorem clash {W C K O₁ O₂ : Set (ℝ × ℝ)} (hK : IsClosed K) (hk : ∃ k ∈ carrier, k ∉ K)
    (hO₁ : IsOpen O₁) (hdis : ∀ w ∈ W \ C, w ∈ O₁ → w ∈ O₂ → False)
    (d₁ : ∀ G : Set (ℝ × ℝ), IsOpen G → Disjoint G K → (∃ k ∈ carrier, k ∈ G) →
      ∃ w ∈ (W \ C) ∩ O₁, w ∈ G ∧ w ∈ carrier)
    (d₂ : ∀ G : Set (ℝ × ℝ), IsOpen G → Disjoint G K → (∃ k ∈ carrier, k ∈ G) →
      ∃ w ∈ (W \ C) ∩ O₂, w ∈ G ∧ w ∈ carrier) : False := by
  obtain ⟨k, hkc, hkK⟩ := hk
  obtain ⟨u, hu, huG, huc⟩ := d₁ Kᶜ hK.isOpen_compl disjoint_compl_left ⟨k, hkc, hkK⟩
  obtain ⟨v, hv, hvG, -⟩ := d₂ (Kᶜ ∩ O₁) (hK.isOpen_compl.inter hO₁)
    (disjoint_compl_left.mono_left inter_subset_left) ⟨u, huc, huG, hu.2⟩
  exact hdis v hv.1 hvG.2 hv.2

theorem closed_strip : IsClosed {z : ℝ × ℝ | z.2 ∈ Icc F.t0 F.t1} :=
  isClosed_Icc.preimage continuous_snd

/-- Deleting one point keeps a nondegenerate connected set connected and nondegenerate. -/
theorem puncture (hM : Good F M) {W : Set (ℝ × ℝ)} (hW : W ⊆ F.X M)
    (hc : IsPreconnected W) (hn : W.Nontrivial) {p : ℝ × ℝ} (hp : p ∈ W) :
    IsPreconnected (W \ {p}) ∧ (W \ {p}).Nontrivial := by
  refine ⟨?_, ?_⟩
  swap
  · obtain ⟨k, hkc, hk⟩ := above (F := F) p
    have hK : IsClosed ({z : ℝ × ℝ | z.2 ∈ Icc F.t0 F.t1} ∪ {p}) :=
      closed_strip.union isClosed_singleton
    have hmeet (G : Set (ℝ × ℝ)) (hG : IsOpen G)
        (hd : Disjoint G ({z : ℝ × ℝ | z.2 ∈ Icc F.t0 F.t1} ∪ {p}))
        (hk : ∃ k ∈ carrier, k ∈ G) : ∃ w ∈ W \ {p}, w ∈ G := by
      obtain ⟨w, hw, hwG⟩ := meets_open hM hW hc hn hG hk
      have ho := outside (fun h ↦ disjoint_left.mp hd hwG (Or.inl h)) (hW hw)
      rw [ho.2] at hwG
      exact ⟨w, ⟨hw, fun h ↦ disjoint_left.mp hd hwG (Or.inr h)⟩, hwG⟩
    obtain ⟨u, hu, huK⟩ := hmeet _ hK.isOpen_compl disjoint_compl_left ⟨k, hkc, hk⟩
    have huc : u ∈ carrier := (outside (fun h ↦ huK (Or.inl (by
      rcases cases_X (hW hu.1) with ⟨_, -, -, hq⟩ | ⟨g, p', hp', rfl⟩
      · rwa [hq] at h
      · rw [q_e F g hp'] at h
        exact h))) (hW hu.1)).1
    obtain ⟨v, hv, hvG⟩ := hmeet ({z : ℝ × ℝ | z.2 ∈ Icc F.t0 F.t1} ∪ {p} ∪ {u})ᶜ
      (hK.union isClosed_singleton).isOpen_compl
      (disjoint_compl_left.mono_right subset_union_left) (by
        obtain ⟨t, ht, htn⟩ := ((Set.Ioo_infinite F.ht1).sdiff
          ((finite_singleton p.2).insert u.2)).nonempty
        have htb : t ∈ Icc (-1 : ℝ) 1 :=
          ⟨(F.ht0.trans (F.h01.trans (F.h12.trans (F.h2t.trans ht.1)))).le, ht.2.le⟩
        refine ⟨(0, t), mem_carrier_vertical ⟨0, zero_mem_cantorSet⟩ ⟨t, htb⟩, ?_⟩
        rintro ((h | h) | h)
        · exact not_lt.mpr h.2 ht.1
        · exact htn (Or.inr (congrArg Prod.snd h))
        · exact htn (Or.inl (congrArg Prod.snd h)))
    exact ⟨u, hu, v, hv, fun h ↦ hvG (Or.inr h.symm)⟩
  rintro O₁ O₂ hO₁ hO₂ hcov h1 h2
  by_contra hne
  have hdis : ∀ w ∈ W \ {p}, w ∈ O₁ → w ∈ O₂ → False := fun w hw a b ↦ hne ⟨w, hw, a, b⟩
  obtain ⟨k, hkc, hk⟩ := above (F := F) p
  have hK : IsClosed ({z : ℝ × ℝ | z.2 ∈ Icc F.t0 F.t1} ∪ {p}) :=
    closed_strip.union isClosed_singleton
  have side (O₁ O₂ : Set (ℝ × ℝ)) (hO₁ : IsOpen O₁) (hO₂ : IsOpen O₂)
      (hcov : W \ {p} ⊆ O₁ ∪ O₂) (hdis : ∀ w ∈ W \ {p}, w ∈ O₁ → w ∈ O₂ → False)
      (h1 : ((W \ {p}) ∩ O₁).Nonempty) (h2 : ((W \ {p}) ∩ O₂).Nonempty)
      (G : Set (ℝ × ℝ)) (hG : IsOpen G)
      (hd : Disjoint G ({z : ℝ × ℝ | z.2 ∈ Icc F.t0 F.t1} ∪ {p}))
      (hkG : ∃ k ∈ carrier, k ∈ G) : ∃ w ∈ (W \ {p}) ∩ O₁, w ∈ G ∧ w ∈ carrier := by
    have hg := glue (f := id) (T := {p}) continuous_id hc isClosed_singleton
      isPreconnected_singleton (by rw [image_id]; exact inter_subset_right) hO₁ hO₂ hcov hdis h2
    rw [image_id] at hg
    have hsub : (W \ {p}) ∩ O₁ ∪ {p} ⊆ W :=
      union_subset (fun _ h ↦ h.1.1) (singleton_subset_iff.mpr hp)
    obtain ⟨a, ha⟩ := h1
    have hnt : ((W \ {p}) ∩ O₁ ∪ {p}).Nontrivial :=
      ⟨a, Or.inl ha, p, Or.inr rfl, ha.1.2⟩
    obtain ⟨w, hw, hwG⟩ := meets_open hM (hsub.trans hW) hg hnt hG hkG
    have ho := outside (fun h ↦ disjoint_left.mp hd hwG (Or.inl h)) (hW (hsub hw))
    rw [ho.2] at hwG
    rcases hw with hw | hw
    · exact ⟨w, hw, hwG, ho.1⟩
    · exact (disjoint_left.mp hd hwG (Or.inr hw)).elim
  exact clash (W := W) (C := {p}) hK ⟨k, hkc, hk⟩ hO₁ hdis
    (side O₁ O₂ hO₁ hO₂ hcov hdis h1 h2)
    (side O₂ O₁ hO₂ hO₁ (union_comm O₁ O₂ ▸ hcov) (fun w hw a b ↦ hdis w hw b a) h2 h1)

/-- The closed rectangle carrying one attached set. -/
def Gap.rect (g : Gap F) : Set (ℝ × ℝ) :=
  Icc g.a (g.a + (g.b - g.a) / 2) ×ˢ Icc F.t0 F.t1

theorem Gap.mem_rect (g : Gap F) {p : ℝ × ℝ} (hp : p ∈ F.N) : g.e p ∈ g.rect := by
  have hw : 0 ≤ (g.b - g.a) / 2 := by linarith [g.hab]
  refine ⟨⟨le_add_of_nonneg_right (mul_nonneg hw hp.1.1), ?_⟩, Ioo_subset_Icc_self hp.2.1⟩
  change g.a + (g.b - g.a) / 2 * p.1 ≤ g.a + (g.b - g.a) / 2
  linarith [mul_le_of_le_one_right hw hp.1.2.le]

/-- Inside its rectangle the set consists of the attached piece only. -/
theorem rect_inter (hM : Good F M) (g : Gap F) {z : ℝ × ℝ} (hz : z ∈ F.X M) (h : z ∈ g.rect) :
    ∃ p ∈ F.N, g.e p = z := by
  have hgb := g.hab
  rcases cases_X hz with ⟨k, hk, rfl, -⟩ | ⟨g', p, hp, rfl⟩
  · exfalso
    have hy : k.val.2 ∈ Icc (-1 : ℝ) 1 :=
      ⟨F.ht0.le.trans h.2.1, h.2.2.trans F.ht1.le⟩
    have hx := fst_mem_cantorSet k.property hy
    have hxa : k.val.1 = g.a := by
      rcases g.hgap _ hx with h' | h'
      · exact le_antisymm h' h.1.1
      · exact absurd (h'.trans h.1.2) (by linarith)
    apply hM.exc k hk
    have he : k = verticalPoint ⟨g.a, g.ha⟩ ⟨k.val.2, hy⟩ :=
      Subtype.ext (Prod.ext hxa rfl)
    have hx : (⟨g.a, g.ha⟩ : cantorSet) ∈ exceptionalCoordinates := by
      left
      change 𝓝[cantorSet ∩ Ioi g.a] g.a = ⊥
      rw [← empty_mem_iff_bot]
      refine mem_of_superset (inter_mem_nhdsWithin _ (Iio_mem_nhds g.hab)) ?_
      rintro c ⟨⟨hc, hac⟩, hcb⟩
      exact ((g.hgap c hc).elim (fun h ↦ not_lt.mpr h hac) (fun h ↦ not_lt.mpr h hcb)).elim
    rw [he]
    exact mem_iUnion₂.mpr ⟨_, ⟨_, hx, rfl⟩, verticalPoint_mem_composant _ _ _⟩
  · have h1 := g'.mem_rect hp
    have hgb' := g'.hab
    have ha : g'.a = g.a := by
      have e1 : g'.a ≤ g.a + (g.b - g.a) / 2 := h1.1.1.trans h.1.2
      have e2 : g.a ≤ g'.a + (g'.b - g'.a) / 2 := h.1.1.trans h1.1.2
      rcases g.hgap _ g'.ha with c | c
      · rcases g'.hgap _ g.ha with d | d
        · exact le_antisymm c d
        · exact absurd (d.trans e2) (by linarith)
      · exact absurd (c.trans e1) (by linarith)
    obtain rfl := Gap.eq_of_a ha
    exact ⟨p, hp, rfl⟩

/-- Deleting one attached set keeps a nondegenerate connected set connected. -/
theorem delete (hM : Good F M) {W : Set (ℝ × ℝ)} (hW : W ⊆ F.X M)
    (hc : IsPreconnected W) (g : Gap F) : IsPreconnected (W \ g.rect) := by
  rintro O₁ O₂ hO₁ hO₂ hcov h1 h2
  by_contra hne
  have hdis : ∀ w ∈ W \ g.rect, w ∈ O₁ → w ∈ O₂ → False := fun w hw a b ↦ hne ⟨w, hw, a, b⟩
  have hC : IsClosed g.rect := isClosed_Icc.prod isClosed_Icc
  let T : Set (ℝ × ℝ) := (fun t : ℝ ↦ (g.a, t)) '' Icc F.t0 F.t1
  have hT : IsPreconnected T := isPreconnected_Icc.image _ (by fun_prop)
  have htb (t : ℝ) (ht : t ∈ Icc F.t0 F.t1) : t ∈ Icc (-1 : ℝ) 1 :=
    ⟨F.ht0.le.trans ht.1, ht.2.trans F.ht1.le⟩
  have hTK : T ⊆ carrier := by
    rintro _ ⟨t, ht, rfl⟩
    exact mem_carrier_vertical ⟨g.a, g.ha⟩ ⟨t, htb t ht⟩
  have hqT : F.q '' (W ∩ g.rect) ⊆ T := by
    rintro _ ⟨w, ⟨hw, hwr⟩, rfl⟩
    obtain ⟨p, hp, rfl⟩ := rect_inter hM g (hW hw) hwr
    rw [q_e F g hp]
    exact ⟨p.2, Ioo_subset_Icc_self hp.2.1, rfl⟩
  obtain ⟨k, hkc, hk⟩ := above (F := F) (g.a, F.t0)
  have side (O₁ O₂ : Set (ℝ × ℝ)) (hO₁ : IsOpen O₁) (hO₂ : IsOpen O₂)
      (hcov : W \ g.rect ⊆ O₁ ∪ O₂) (hdis : ∀ w ∈ W \ g.rect, w ∈ O₁ → w ∈ O₂ → False)
      (h1 : ((W \ g.rect) ∩ O₁).Nonempty) (h2 : ((W \ g.rect) ∩ O₂).Nonempty)
      (G : Set (ℝ × ℝ)) (hG : IsOpen G)
      (hd : Disjoint G {z : ℝ × ℝ | z.2 ∈ Icc F.t0 F.t1})
      (hkG : ∃ k ∈ carrier, k ∈ G) :
      ∃ w ∈ (W \ g.rect) ∩ O₁, w ∈ G ∧ w ∈ carrier := by
    let U := (W \ g.rect) ∩ O₁
    have hUX : U ⊆ F.X M := fun w hw ↦ hW hw.1.1
    have hg := glue (continuous_q F) hc hC hT hqT hO₁ hO₂ hcov hdis h2
    have hsub : F.q '' U ∪ T ⊆ carrier :=
      union_subset (image_subset_iff.mpr fun w hw ↦ q_mem (hUX hw)) hTK
    have hDense : Dense ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' (F.q '' U ∪ T)) := by
      by_contra hnd
      have haT : (g.a, F.t0) ∈ T :=
        ⟨F.t0, left_mem_Icc.mpr (F.h01.trans (F.h12.trans F.h2t)).le, rfl⟩
      let z : carrier := ⟨_, hTK haT⟩
      have hzx : z ∈ Conj5Carrier.saturation exceptionalSeed := by
        have hx : (⟨g.a, g.ha⟩ : cantorSet) ∈ exceptionalCoordinates := by
          left
          change 𝓝[cantorSet ∩ Ioi g.a] g.a = ⊥
          rw [← empty_mem_iff_bot]
          refine mem_of_superset (inter_mem_nhdsWithin _ (Iio_mem_nhds g.hab)) ?_
          rintro c ⟨⟨hc, hac⟩, hcb⟩
          exact ((g.hgap c hc).elim (fun h ↦ not_lt.mpr h hac)
            (fun h ↦ not_lt.mpr h hcb)).elim
        have he : z = verticalPoint ⟨g.a, g.ha⟩ ⟨F.t0, htb _ (left_mem_Icc.mpr
            (F.h01.trans (F.h12.trans F.h2t)).le)⟩ := Subtype.ext rfl
        rw [he]
        exact mem_iUnion₂.mpr ⟨_, ⟨_, hx, rfl⟩, verticalPoint_mem_composant _ _ _⟩
      have hZ := in_composant (preconnected_pre hg hsub) hnd (z := z)
        (show z.val ∈ F.q '' U ∪ T from Or.inr haT)
      have hN (w) (hw : w ∈ U) : ∃ g' : Gap F, ∃ p ∈ F.N, g'.e p = w := by
        rcases cases_X (hUX hw) with ⟨k, hk, rfl, h⟩ | h
        · have hkZ : k ∈ (Subtype.val : carrier → ℝ × ℝ) ⁻¹' (F.q '' U ∪ T) :=
            Or.inl ⟨_, hw, h⟩
          exact (hM.exc k hk ((exc_iff (hZ hkZ)).mp hzx)).elim
        · exact h
      have hfst : (Prod.fst '' (F.q '' U ∪ T)).Subsingleton := by
        have hcnt : (Prod.fst '' (F.q '' U ∪ T)).Countable := by
          apply ((endpoints_countable F).insert g.a).mono
          rintro _ ⟨_, (⟨w, hw, rfl⟩ | ⟨t, -, rfl⟩), rfl⟩
          · obtain ⟨g', p, hp, rfl⟩ := hN w hw
            rw [q_e F g' hp]
            exact Or.inr ⟨g', rfl⟩
          · exact Or.inl rfl
        exact hcnt.isTotallyDisconnected _ Subset.rfl (hg.image _ continuous_fst.continuousOn)
      obtain ⟨u, hu⟩ := h1
      obtain ⟨g', p, hp, he⟩ := hN u hu
      have ha : g'.a = g.a := by
        have h : (F.q u).1 = g.a :=
          hfst ⟨F.q u, Or.inl (mem_image_of_mem _ hu), rfl⟩ ⟨(g.a, F.t0), Or.inr haT, rfl⟩
        rwa [← he, q_e F g' hp] at h
      obtain rfl := Gap.eq_of_a ha
      exact hu.1.2 (he ▸ g'.mem_rect hp)
    obtain ⟨k, hkK, hkG⟩ := hkG
    obtain ⟨z, hz, hzG⟩ := hDense.exists_mem_open
      (hG.preimage continuous_subtypeVal) ⟨⟨k, hkK⟩, hkG⟩
    rcases hz with ⟨w, hw, h⟩ | ⟨t, ht, h⟩
    · have hqG : F.q w ∈ G := h.symm ▸ hzG
      have ho := outside (fun h ↦ disjoint_left.mp hd hqG h) (hUX hw)
      rw [ho.2] at hqG
      exact ⟨w, hw, hqG, ho.1⟩
    · have htG : (g.a, t) ∈ G := by
        rw [show (g.a, t) = z.val from h]
        exact hzG
      exact (disjoint_left.mp hd htG ht).elim
  exact clash (W := W) (C := g.rect) closed_strip
    ⟨k, hkc, fun h ↦ hk (Or.inl h)⟩ hO₁ hdis (side O₁ O₂ hO₁ hO₂ hcov hdis h1 h2)
    (side O₂ O₁ hO₂ hO₁ (union_comm O₁ O₂ ▸ hcov) (fun w hw a b ↦ hdis w hw b a) h2 h1)

/-- Every nondegenerate connected subset runs through the interior of an attached rectangle. -/
theorem crosses (hM : Good F M) {W : Set (ℝ × ℝ)} (hW : W ⊆ F.X M)
    (hc : IsPreconnected W) (hn : W.Nontrivial) :
    ∃ g : Gap F, ∃ w ∈ W, w ∈ Ioo g.a (g.a + (g.b - g.a) / 2) ×ˢ Ioo F.t0 F.t1 := by
  let I : Set (ℝ × ℝ) := Ioo F.u0 F.u1 ×ˢ Ioo F.h1 F.h2
  let O : Set (ℝ × ℝ) := (Icc F.u0 F.u1 ×ˢ Icc F.h1 F.h2)ᶜ
  have hI : IsOpen I := isOpen_Ioo.prod isOpen_Ioo
  have hO : IsOpen O := (isClosed_Icc.prod isClosed_Icc).isOpen_compl
  have hpc : IsPreconnected (F.q '' W) := hc.image _ (continuous_q F).continuousOn
  obtain ⟨x, hxC, hxI⟩ := F.hU
  have hm : (F.h1 + F.h2) / 2 ∈ Icc (-1 : ℝ) 1 :=
    ⟨by linarith [F.ht0, F.h01, F.h12], by linarith [F.ht1, F.h2t, F.h12]⟩
  obtain ⟨a, ha, haI⟩ := meets_open hM hW hc hn hI
    ⟨(x, (F.h1 + F.h2) / 2), mem_carrier_vertical ⟨x, hxC⟩ ⟨_, hm⟩, hxI,
      by linarith [F.h12], by linarith [F.h12]⟩
  obtain ⟨k, hkc, hk⟩ := above (F := F) (0, 0)
  obtain ⟨b, hb, hbO⟩ := meets_open hM hW hc hn hO ⟨k, hkc, fun h ↦ hk (Or.inl
    ⟨(F.h01.le.trans h.2.1), h.2.2.trans F.h2t.le⟩)⟩
  obtain ⟨y, hy, hyI, hyO⟩ : ∃ y ∈ F.q '' W, y ∉ I ∧ y ∉ O := by
    by_contra! h
    have hcov : F.q '' W ⊆ I ∪ O := fun y hy ↦ by
      by_cases hyI : y ∈ I
      · exact Or.inl hyI
      · exact Or.inr (h y hy hyI)
    obtain ⟨y, -, h1, h2⟩ := hpc I O hI hO hcov ⟨_, mem_image_of_mem _ ha, haI⟩
      ⟨_, mem_image_of_mem _ hb, hbO⟩
    exact h2 ⟨Ioo_subset_Icc_self h1.1, Ioo_subset_Icc_self h1.2⟩
  have hyR : y ∈ Icc F.u0 F.u1 ×ˢ Icc F.h1 F.h2 := not_not.mp hyO
  obtain ⟨w, hw, rfl⟩ := hy
  have hcar := q_mem (hW hw)
  have hyb : (F.q w).2 ∈ Icc (-1 : ℝ) 1 :=
    ⟨by linarith [F.ht0, F.h01, hyR.2.1], by linarith [F.ht1, F.h2t, hyR.2.2]⟩
  have hyx := cantorWindow_subset_Ioo F.hu0 F.hu1
    ⟨fst_mem_cantorSet hcar hyb, hyR.1⟩
  have hylev : (F.q w).2 = F.h1 ∨ (F.q w).2 = F.h2 := by
    by_contra! h
    exact hyI ⟨hyx, lt_of_le_of_ne hyR.2.1 h.1.symm, lt_of_le_of_ne hyR.2.2 h.2⟩
  rcases cases_X (hW hw) with ⟨k, hk, rfl, h⟩ | ⟨g, p, hp, rfl⟩
  · rw [h] at hyR hylev
    exact (hM.off k hk ⟨hyR.1, hylev⟩).elim
  · rw [q_e F g hp] at hylev
    have hp1 : 0 < p.1 := by
      refine lt_of_le_of_ne hp.1.1 fun h0 ↦ ?_
      have hP : p.2 ∈ F.P := hp.2.2.2.mpr (h0 ▸ fun h ↦ h ⟨0, Rat.cast_zero⟩)
      exact hylev.elim (F.Psub _ hP).2.2.1 (F.Psub _ hP).2.2.2
    have hw2 : 0 < (g.b - g.a) / 2 := by linarith [g.hab]
    refine ⟨g, _, hw, ⟨lt_add_of_pos_right _ (mul_pos hw2 hp1), ?_⟩, hp.2.1⟩
    change g.a + (g.b - g.a) / 2 * p.1 < g.a + (g.b - g.a) / 2
    linarith [mul_lt_of_lt_one_right hw2 hp.1.2]

/-- A transversal for which the planar set is connected and its connected parts meet. -/
theorem exists_transversal (F : Frame S) : ∃ M : Set carrier, Good F M ∧
    IsPreconnected (F.X M) ∧ ∀ W W' : Set (ℝ × ℝ), W ⊆ F.X M → W' ⊆ F.X M →
      IsPreconnected W → IsPreconnected W' → W.Nontrivial → W'.Nontrivial →
      (W ∩ W').Nonempty := by
  obtain ⟨E, hEs, hEc, hEd⟩ :=
    (IsSeparable.of_separableSpace F.Nstar).exists_countable_dense_subset
  let Q : Set (ℝ × ℝ) := (Subtype.val : carrier → ℝ × ℝ) '' S.D.points ∪ E
  have hQc : Q.Countable := (S.D.countable.image _).union hEc
  have hTask : #(Set Q × Set S.D.points) ≤ continuum := by
    have h (α : Type) (hα : #α ≤ ℵ₀) : #(Set α) ≤ continuum := by
      rw [mk_set, ← two_power_aleph0]
      exact power_le_power_left two_ne_zero hα
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' (h _ (mk_le_aleph0_iff.mpr hQc.to_subtype))
      (h _ (mk_le_aleph0_iff.mpr S.D.countable.to_subtype))).trans_eq continuum_mul_self
  have : Nonempty (Set Q × Set S.D.points) := ⟨(∅, ∅)⟩
  obtain ⟨enum, henum⟩ : ∃ f : Idx → Set Q × Set S.D.points, Function.Surjective f := by
    have hc : #Idx = continuum := Cardinal.mk_ord_toType _
    obtain ⟨e⟩ := hTask.trans_eq hc.symm
    exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩
  let seq : Idx → Pt S := wellFounded_lt.fix (C := fun _ : Idx ↦ Pt S) fun i old ↦
    (next F E hEs hEd (enum i).1 (enum i).2 (small i) (fun j ↦ old j.val j.property)).choose
  have hseq (i : Idx) : Valid F E (enum i).1 (enum i).2 (fun j : Iio i ↦ seq j.val) (seq i) := by
    have h : seq i = (next F E hEs hEd (enum i).1 (enum i).2 (small i)
        (fun j : Iio i ↦ seq j.val)).choose := wellFounded_lt.fix_eq _ i
    rw [h]
    exact (next F E hEs hEd (enum i).1 (enum i).2 (small i)
      (fun j : Iio i ↦ seq j.val)).choose_spec
  let M : Set carrier := S.D.points ∪ range fun i ↦ (seq i).r
  have hfresh (i : Idx) (hi : (seq i).r ∉ S.D.points) :
      (seq i).r ∉ AA S ∧ ∀ j < i, (seq i).r ∉ composant (seq j).r ∧
        (seq i).r.val ∉ (seq j).J.curve := by
    obtain ⟨h1, h2⟩ := (hseq i).mem.resolve_left hi
    exact ⟨h1, fun j hj ↦ h2 ⟨j, hj⟩⟩
  have hDA : S.D.points ⊆ AA S := subset_union_left.trans subset_AA
  have hM : Good F M := by
    refine ⟨subset_union_left, ?_, ?_, ?_⟩
    · rintro p (hp | ⟨i, rfl⟩)
      · exact D_not_L F hp
      · exact (hseq i).off
    · have hD (p : carrier) (hp : p ∈ S.D.points) (i : Idx) (hi : (seq i).r ∉ S.D.points)
          (h : (seq i).r ∈ composant p) : False :=
        (hfresh i hi).1 (saturation_saturated _ (hDA hp) h)
      intro p hp q hq hpq
      by_cases hpD : p ∈ S.D.points
      · by_cases hqD : q ∈ S.D.points
        · exact S.D.independent p hpD q hqD hpq
        obtain ⟨i, rfl⟩ := hq.resolve_left hqD
        exact (hD p hpD i hqD hpq).elim
      obtain ⟨i, rfl⟩ := hp.resolve_left hpD
      by_cases hqD : q ∈ S.D.points
      · exact (hD q hqD i hpD (mem_composant_symm hpq)).elim
      obtain ⟨j, rfl⟩ := hq.resolve_left hqD
      rcases lt_trichotomy i j with h | rfl | h
      · exact (((hfresh j hqD).2 i h).1 hpq).elim
      · rfl
      · exact (((hfresh i hpD).2 j h).1 (mem_composant_symm hpq)).elim
    · intro p hp hx
      have hxA : Conj5Carrier.saturation exceptionalSeed ⊆ AA S := by
        intro z hz
        obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.mp hz
        exact mem_iUnion₂.mpr ⟨y, Or.inr hy, hzy⟩
      have hD : p ∉ S.D.points := fun h ↦ by
        obtain ⟨y, hy, hpy⟩ := mem_iUnion₂.mp hx
        exact S.D.avoids p h y hy hpy
      obtain ⟨i, rfl⟩ := hp.resolve_left hD
      exact (hfresh i hD).1 (hxA hx)
  have htrace (i : Idx) (p : carrier) (hp : p ∈ M) (hj : p.val ∈ (seq i).J.curve) :
      p ∈ S.D.points := by
    by_contra hD
    obtain ⟨j, rfl⟩ := hp.resolve_left hD
    rcases lt_trichotomy j i with h | rfl | h
    · exact (hseq i).avoid _ (Or.inr ⟨⟨j, h⟩, rfl⟩) hD hj
    · exact (hseq j).avoid _ (Or.inl rfl) hD hj
    · exact ((hfresh j hD).2 i h).2 hj
  have hQX : Q ⊆ F.X M := by
    rintro z (⟨p, hp, rfl⟩ | hz)
    · exact Or.inl ⟨p, Or.inl hp, rfl⟩
    · exact Or.inr (hEs hz)
  have hXQ : F.X M ⊆ closure Q := by
    rintro z (⟨p, -, rfl⟩ | hz)
    · exact closure_mono subset_union_left
        (image_closure_subset_closure_image continuous_subtypeVal
          (mem_image_of_mem _ (S.D.dense p)))
    · exact closure_mono subset_union_right (hEd hz)
  have hXc : IsPreconnected (F.X M) := by
    apply isPreconnected_of_forall_constant
    intro f hf
    by_cases hcon : ∀ a ∈ Q, ∀ b ∈ Q, f a = f b
    · obtain ⟨d, hd⟩ := S.D.dense.nonempty
      have hdQ : d.val ∈ Q := Or.inl (mem_image_of_mem _ hd)
      have key : ∀ z ∈ F.X M, f z = f d.val := by
        intro z hz
        obtain ⟨ε, hε, hl⟩ := loc hf hz
        obtain ⟨w, hw, hwz⟩ := Metric.mem_closure_iff.mp (hXQ hz) ε hε
        rw [← hl w (hQX hw) (by rwa [dist_comm])]
        exact hcon w hw _ hdQ
      intro x hx y hy
      rw [key x hx, key y hy]
    exfalso
    push Not at hcon
    obtain ⟨a, ha, b, hb, hab⟩ := hcon
    let c := f a
    let R : Set Q := {z | f z.val = c}
    obtain ⟨i, hi⟩ := henum (R, ∅)
    have h := (hseq i).close
    rw [hi] at h
    obtain ⟨z, h1, h2, hz⟩ := h ⟨⟨a, ha⟩, rfl⟩ ⟨⟨b, hb⟩, fun h ↦ hab h.symm⟩
    have hzX : z ∈ F.X M := by
      rcases hz with hz | rfl
      · exact Or.inr hz
      · exact Or.inl ⟨_, Or.inr ⟨i, rfl⟩, rfl⟩
    obtain ⟨ε, hε, hl⟩ := loc hf hzX
    obtain ⟨_, ⟨x, hx, rfl⟩, hxz⟩ := Metric.mem_closure_iff.mp h1 ε hε
    obtain ⟨_, ⟨y, hy, rfl⟩, hyz⟩ := Metric.mem_closure_iff.mp h2 ε hε
    have e1 := hl _ (hQX x.property) (by rwa [dist_comm])
    have e2 := hl _ (hQX y.property) (by rwa [dist_comm])
    exact hy (show f y.val = c from e2.trans (e1.symm.trans hx))
  have hmeet (W W' : Set (ℝ × ℝ)) (hW : W ⊆ F.X M) (hW' : W' ⊆ F.X M)
      (hc : IsPreconnected W) (hc' : IsPreconnected W') (hn : W.Nontrivial)
      (hn' : W'.Nontrivial) : (W ∩ W').Nonempty := by
    obtain ⟨i, hi⟩ := henum (∅, {d : S.D.points | d.val.val ∈ W})
    have hcol := (hseq i).color
    rw [hi] at hcol
    have hcut (V : Set (ℝ × ℝ)) (hV : V ⊆ F.X M) (hVc : IsPreconnected V)
        (hVn : V.Nontrivial) : ∃ k ∈ S.D.points, k.val ∈ V ∧ k.val ∈ (seq i).J.curve := by
      have hsub : F.q '' V ⊆ carrier := image_subset_iff.mpr fun w hw ↦ q_mem (hV hw)
      obtain ⟨k, hkJ, hkV⟩ := (seq i).J.separating_carrier.inter_nonempty
        (preconnected_pre (hVc.image _ (continuous_q F).continuousOn) hsub)
        (dense_image hM hV hVc hVn)
      obtain ⟨w, hw, hqw⟩ := hkV
      rcases cases_X (hV hw) with ⟨l, hl, rfl, h⟩ | ⟨g, p, hp, rfl⟩
      · obtain rfl : l = k := Subtype.ext (h.symm.trans hqw)
        exact ⟨l, htrace i l hl hkJ, hw, hkJ⟩
      · rw [q_e F g hp] at hqw
        have hroot := S.inside _ (seq i).good k hkJ
        refine (F.root k hroot ?_ ?_).elim
        · rw [← hqw]
          exact g.mem_window
        · rw [← hqw]
          exact hp.2.1
    rcases hcol with h | h
    · obtain ⟨k, hk, hkV, hkJ⟩ := hcut W' hW' hc' hn'
      obtain ⟨d, hd, rfl⟩ := h k hk hkJ
      exact ⟨_, hd, hkV⟩
    · obtain ⟨k, hk, hkV, hkJ⟩ := hcut W hW hc hn
      exact (h k hk hkJ ⟨⟨k, hk⟩, hkV, rfl⟩).elim
  exact ⟨M, hM, hXc, hmeet⟩

open TopologyByExample.OpenProblems.SpmAndArxivSurveys in
/-- The planar set with the required properties exists. -/
theorem proved :
    RudinMillerPlanarBiconnectedNoDispersionNoWidelyConnectedZfc := by
  obtain ⟨D, ⟨T⟩⟩ := exists_tree
  obtain ⟨S⟩ := scheme_of_branches T T.hasBranches
  obtain ⟨F⟩ := nonempty_frame S
  obtain ⟨M, hM, hXc, hmeet⟩ := exists_transversal F
  have hsubX (C : Set (F.X M)) : Subtype.val '' C ⊆ F.X M := by
    rintro _ ⟨x, -, rfl⟩
    exact x.property
  refine ⟨F.X M, ?_, ?_, ?_, ?_⟩
  · obtain ⟨x, y, hxy⟩ := exists_pair_ne carrier
    obtain ⟨U, V, hU, hV, hxU, hyV, hd⟩ := t2_separation hxy
    obtain ⟨a, haD, haU⟩ := S.D.dense.exists_mem_open hU ⟨x, hxU⟩
    obtain ⟨b, hbD, hbV⟩ := S.D.dense.exists_mem_open hV ⟨y, hyV⟩
    exact ⟨a.val, Or.inl (mem_image_of_mem _ (hM.core haD)), b.val,
      Or.inl (mem_image_of_mem _ (hM.core hbD)),
      fun h ↦ disjoint_left.mp hd haU (Subtype.val_injective h ▸ hbV)⟩
  · have : PreconnectedSpace (F.X M) := isPreconnected_iff_preconnectedSpace.mp hXc
    refine { partition_subsingleton := fun A B hA hB hd _ ↦ ?_ }
    by_contra! h
    obtain ⟨z, ⟨a, ha, rfl⟩, ⟨b, hb, he⟩⟩ := hmeet _ _ (hsubX A) (hsubX B)
      (hA.image _ continuous_subtypeVal.continuousOn)
      (hB.image _ continuous_subtypeVal.continuousOn)
      (h.1.image Subtype.val_injective) (h.2.image Subtype.val_injective)
    exact disjoint_left.mp hd ha (Subtype.val_injective he ▸ hb)
  · intro C hC hCn hdis
    obtain ⟨p, hp⟩ := hdis.exists_point
    let j : C → ℝ × ℝ := fun x ↦ x.val.val
    have hj : IsInducing j := IsInducing.subtypeVal.comp IsInducing.subtypeVal
    have hji : Function.Injective j := Subtype.val_injective.comp Subtype.val_injective
    have hrange : range j = Subtype.val '' C := by
      rw [image_eq_range]
    have himg : j '' {p}ᶜ = Subtype.val '' C \ {j p} := by
      rw [compl_eq_univ_sdiff, image_sdiff hji, image_univ, image_singleton, hrange]
    have h := puncture hM (hsubX C)
      (hC.isPreconnected.image _ continuous_subtypeVal.continuousOn)
      (hCn.image Subtype.val_injective) (p := j p) ⟨p.val, p.property, rfl⟩
    rw [← himg] at h
    have hs := hp _ Subset.rfl (hj.isPreconnected_image.mp h.1)
    exact not_subsingleton_iff.mpr h.2 (hs.image j)
  · intro W hWn hwide
    obtain ⟨hcon, hdense⟩ := hwide
    let j : W → ℝ × ℝ := fun x ↦ x.val.val
    have hj : IsInducing j := IsInducing.subtypeVal.comp IsInducing.subtypeVal
    have hji : Function.Injective j := Subtype.val_injective.comp Subtype.val_injective
    let V := Subtype.val '' W
    have hVc : IsPreconnected V :=
      (isPreconnected_iff_preconnectedSpace.mpr inferInstance).image _
        continuous_subtypeVal.continuousOn
    have hVn : V.Nontrivial := hWn.image Subtype.val_injective
    obtain ⟨g, z, hz, hzr⟩ := crosses hM (hsubX W) hVc hVn
    let C : Set W := j ⁻¹' g.rectᶜ
    have himg : j '' C = V \ g.rect := by
      rw [image_preimage_eq_inter_range, inter_comm, ← Set.sdiff_eq]
      congr 1
      exact (image_eq_range _ _).symm
    have hpc : IsPreconnected (V \ g.rect) := delete hM (hsubX W) hVc g
    obtain ⟨k, hkc, hk⟩ := above (F := F) (0, 0)
    have hnt : (V \ g.rect).Nontrivial := by
      have hout (G : Set (ℝ × ℝ)) (hG : IsOpen G)
          (hd : Disjoint G {z : ℝ × ℝ | z.2 ∈ Icc F.t0 F.t1})
          (hkG : ∃ k ∈ carrier, k ∈ G) : ∃ w ∈ V \ g.rect, w ∈ G := by
        obtain ⟨w, hw, hwG⟩ := meets_open hM (hsubX W) hVc hVn hG hkG
        have ho := outside (fun h ↦ disjoint_left.mp hd hwG h) (hsubX W hw)
        rw [ho.2] at hwG
        exact ⟨w, ⟨hw, fun h ↦ disjoint_left.mp hd hwG h.2⟩, hwG⟩
      obtain ⟨u, hu, huK⟩ := hout _ (closed_strip (F := F)).isOpen_compl disjoint_compl_left
        ⟨k, hkc, fun h ↦ hk (Or.inl h)⟩
      obtain ⟨t, ht, htn⟩ := ((Set.Ioo_infinite F.ht1).sdiff (finite_singleton u.2)).nonempty
      have htb : t ∈ Icc (-1 : ℝ) 1 :=
        ⟨(F.ht0.trans (F.h01.trans (F.h12.trans (F.h2t.trans ht.1)))).le, ht.2.le⟩
      obtain ⟨v, hv, hvG⟩ := hout ({z : ℝ × ℝ | z.2 ∈ Icc F.t0 F.t1} ∪ {u})ᶜ
        ((closed_strip (F := F)).union isClosed_singleton).isOpen_compl
        (disjoint_compl_left.mono_right subset_union_left)
        ⟨(0, t), mem_carrier_vertical ⟨0, zero_mem_cantorSet⟩ ⟨t, htb⟩, by
          rintro (h | h)
          · exact not_lt.mpr h.2 ht.1
          · exact htn (congrArg Prod.snd h)⟩
      exact ⟨u, hu, v, hv, fun h ↦ hvG (Or.inr h.symm)⟩
    have hCc : IsConnected C := by
      refine ⟨?_, hj.isPreconnected_image.mp (himg.symm ▸ hpc)⟩
      exact image_nonempty.mp (himg.symm ▸ hnt.nonempty)
    have hCn : C.Nontrivial := by
      rw [← not_subsingleton_iff]
      intro h
      exact not_subsingleton_iff.mpr hnt (himg ▸ h.image j)
    have hd := hdense C hCc hCn
    let G : Set (ℝ × ℝ) := Ioo g.a (g.a + (g.b - g.a) / 2) ×ˢ Ioo F.t0 F.t1
    have hG : IsOpen (j ⁻¹' G) := (isOpen_Ioo.prod isOpen_Ioo).preimage hj.continuous
    obtain ⟨x, hx, rfl⟩ := hz
    obtain ⟨c, hcC, hcG⟩ := hd.exists_mem_open hG ⟨⟨x, hx⟩, hzr⟩
    exact hcC ⟨Ioo_subset_Icc_self hcG.1, Ioo_subset_Icc_self hcG.2⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp0517

end
