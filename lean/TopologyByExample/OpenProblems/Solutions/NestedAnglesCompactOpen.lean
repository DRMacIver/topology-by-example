/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.BroomCompactOpen
public import TopologyByExample.Spaces.NestedAngles

/-!
# The compact-open homeomorphism group of the nested angles

TBE-OP-6000: for the nested angles, composition of homeomorphisms is not continuous for the
compact-open topology.

Near the apex `a = (0, 1)` the `m`-th segment is the set of points `(x, 1 - x s)` with slope
`s = 1 / (m + 2)`; between the abscissae `0` and `1 / 2` the segments are separated from one
another, and the half-lines and the axis lie at least `1 / 4` below them. So a reparametrisation
of one segment `n`, in the coordinate `t = 1 / x` and supported in a compact interval of
`(2, ∞)`, is a homeomorphism of the space (`NestedAnglesCompactOpen.Seg.lift`). Take `L` to be
the apex together with the points of abscissa `1 / (k + 5)` on the `k`-th segment, and `U` the
ball of radius `1 / 4` about the apex. Given a compact set `K` and a ball of radius `ρ` about the
apex inside an open set `V`, the points `(x, y)` of `K` with `x ∈ [ρ / 4, 1 / 2]` satisfy
`(1 - y) / x ≥ η` for some `η > 0`, since the ray `y = 1`, `x > 0` misses the space. On a segment
`k` of slope below `η`, a push in `t` moves the point of `L` to abscissa `ρ / 2` inside the ball,
and a second push, in a part of the segment that misses `K`, moves it on to abscissa `2 / 7`, out
of `U` (`CompactOpenPush.not_compactOpenHomeoGroup_of_comp_escape`). The argument and the
reparametrisations of the line (`BroomCompactOpen.Data`) are those used for the infinite broom.
Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.NestedAnglesCompactOpen

/-! ### The segments near the apex -/

open NestedAngles CompactOpenPush

/-- The slope `1 / (n + 2)` of the `n`-th segment (downwards from the apex). -/
noncomputable def slope (n : ℕ) : ℝ := 1 / ((n : ℝ) + 2)

theorem slope_pos (n : ℕ) : 0 < slope n := by unfold slope; positivity

theorem slope_le_half (n : ℕ) : slope n ≤ 1 / 2 := by
  unfold slope
  gcongr
  linarith [n.cast_nonneg (α := ℝ)]

theorem slope_le_one (n : ℕ) : slope n ≤ 1 := (slope_le_half n).trans (by norm_num)

/-- The denominator of the separation between the `n`-th segment and the others. -/
noncomputable def den (n : ℕ) : ℝ := ((n : ℝ) + 2) * ((n : ℝ) + 2 + 1)

theorem six_le_den (n : ℕ) : 6 ≤ den n := by
  unfold den
  have := n.cast_nonneg (α := ℝ)
  nlinarith

theorem den_pos (n : ℕ) : 0 < den n := by linarith [six_le_den n]

theorem seg_mem (n : ℕ) {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x ≤ 1) :
    ((x, 1 - x * slope n) : ℝ × ℝ) ∈ nestedAngles :=
  Or.inl (mem_iUnion.2 ⟨n, Or.inl ⟨hx0, by linarith [n.cast_nonneg (α := ℝ)],
    by simp [slope, div_eq_mul_inv]⟩⟩)

theorem div_den_le {n : ℕ} {a : ℝ} (ha : 0 < a) (h : a < 1 / 2) : a / den n ≤ 1 / 4 := by
  rw [div_le_iff₀ (den_pos n)]
  nlinarith [six_le_den n]

/-- Away from the apex and left of `x = 1 / 2`, a point of the space is either on the `n`-th
segment or uniformly far from it. -/
theorem dichotomy {n : ℕ} {a : ℝ} (ha : 0 < a) {p : ℝ × ℝ} (hp : p ∈ nestedAngles)
    (h1 : a ≤ p.1) (h2 : p.1 < 1 / 2) :
    p.2 = 1 - p.1 * slope n ∨ a / den n ≤ |p.2 - (1 - p.1 * slope n)| := by
  have hs := slope_le_half n
  have hs0 := slope_pos n
  have hx : p.1 * slope n ≤ 1 / 4 := by nlinarith
  have hsmall := div_den_le (n := n) ha (h1.trans_lt h2)
  rcases hp with hp | hp
  · obtain ⟨k, hk⟩ := mem_iUnion.1 hp
    rcases hk with ⟨-, -, hk⟩ | ⟨-, hk⟩
    · by_cases hkn : k = n
      · left
        rw [hk, hkn, slope, mul_one_div]
      · right
        have hk0 := k.cast_nonneg (α := ℝ)
        have hn0 := n.cast_nonneg (α := ℝ)
        rw [hk, show 1 - p.1 / ((k : ℝ) + 2) - (1 - p.1 * slope n) =
            -(p.1 * (1 / ((k : ℝ) + 2) - 1 / ((n : ℝ) + 2))) by unfold slope; ring, abs_neg,
          abs_mul, abs_of_pos (by linarith)]
        have hg := BroomCompactOpen.gap_le (a := (k : ℝ) + 2) (b := (n : ℝ) + 2) (by linarith)
          (by linarith) (by
            rcases lt_or_gt_of_ne hkn with h | h
            · left; have : (k : ℝ) + 1 ≤ n := by exact_mod_cast h
              linarith
            · right; have : (n : ℝ) + 1 ≤ k := by exact_mod_cast h
              linarith)
        calc a / den n = a * (1 / (((n : ℝ) + 2) * ((n : ℝ) + 2 + 1))) := by
              rw [den]; ring
          _ ≤ p.1 * |1 / ((k : ℝ) + 2) - 1 / ((n : ℝ) + 2)| :=
            mul_le_mul h1 hg (by positivity) (by linarith)
    · right
      have : 1 / ((k : ℝ) + 2) ≤ 1 / 2 := by
        gcongr
        linarith [k.cast_nonneg (α := ℝ)]
      rw [hk, abs_of_neg (by linarith)]
      linarith
  · right
    rw [show p.2 = 0 from hp, abs_of_neg (by linarith)]
    linarith

/-- The apex lies on no part of the space with positive abscissa and ordinate `1`. -/
theorem snd_ne_one {p : ℝ × ℝ} (hp : p ∈ nestedAngles) (h0 : 0 < p.1) : p.2 ≠ 1 := by
  rw [nestedAngles_eq] at hp
  exact hp.2.elim (fun (h : p.1 ≤ 0) ↦ by linarith) id

theorem dist_apex (q : NestedAngles) : dist q apex = max |q.val.1| |q.val.2 - 1| := by
  rw [Subtype.dist_eq, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
  simp [apex]

theorem dist_apex_of_seg {k : ℕ} {q : NestedAngles} (h0 : 0 ≤ q.val.1)
    (h : q.val.2 = 1 - q.val.1 * slope k) : dist q apex = q.val.1 := by
  rw [dist_apex, h, abs_of_nonneg h0, show 1 - q.val.1 * slope k - 1 = -(q.val.1 * slope k) by
    ring, abs_neg, abs_of_nonneg (mul_nonneg h0 (slope_pos k).le)]
  exact max_eq_left (mul_le_of_le_one_right h0 (slope_le_one k))

/-! ### Reparametrising one segment

A homeomorphism of the parameter line `t = 1 / x`, supported in `(A, B)` with `3 ≤ A`
(`BroomCompactOpen.Data`), reparametrises the part of the `n`-th segment with abscissa in
`(1 / B, 1 / A)`. -/

namespace Seg

variable (D : BroomCompactOpen.Data) (n : ℕ)

/-- The half-width of the window around the segment. -/
noncomputable def gap : ℝ := D.lo / den n / 2

theorem gap_pos : 0 < gap D n := by
  have := D.lo_pos; have := den_pos n; unfold gap; positivity

/-- A window around the part of the `n`-th segment with abscissa in `(lo, 1 / 2)`. -/
def window : Set (ℝ × ℝ) :=
  {q | D.lo < q.1 ∧ q.1 < 1 / 2 ∧ |q.2 - (1 - q.1 * slope n)| < gap D n}

theorem isOpen_window : IsOpen (window D n) := by
  have h1 : IsOpen {q : ℝ × ℝ | D.lo < q.1} := isOpen_lt continuous_const continuous_fst
  have h2 : IsOpen {q : ℝ × ℝ | q.1 < 1 / 2} := isOpen_lt continuous_fst continuous_const
  have h3 : IsOpen {q : ℝ × ℝ | |q.2 - (1 - q.1 * slope n)| < gap D n} :=
    isOpen_lt (by fun_prop) continuous_const
  exact h1.inter (h2.inter h3)

theorem on_segment {p : ℝ × ℝ} (hp : p ∈ nestedAngles) (hw : p ∈ window D n) :
    p.2 = 1 - p.1 * slope n := by
  obtain ⟨h1, h2, h3⟩ := hw
  rcases dichotomy (n := n) D.lo_pos hp h1.le h2 with h | h
  · exact h
  · have : 0 < D.lo / den n := div_pos D.lo_pos (den_pos n)
    unfold gap at h3
    linarith

/-- The moved point. -/
noncomputable def moved (q : ℝ × ℝ) : ℝ × ℝ := (D.ψ q.1, 1 - D.ψ q.1 * slope n)

theorem moved_mem {q : ℝ × ℝ} (hq : q ∈ window D n) : moved D n q ∈ nestedAngles := by
  obtain ⟨h1, h2, -⟩ := hq
  have := D.ψ_mem (D.lo_pos.trans h1) h2
  exact seg_mem n this.1.le (by linarith)

theorem moved_window {q : ℝ × ℝ} (hq : q ∈ window D n) : moved D n q ∈ window D n := by
  obtain ⟨h1, h2, -⟩ := hq
  have h0 := D.lo_pos.trans h1
  refine ⟨D.ψ_window h0 h2 h1, (D.ψ_mem h0 h2).2, ?_⟩
  simp only [moved, sub_self, abs_zero]
  exact gap_pos D n

theorem moved_of_not {q : ℝ × ℝ} (hq : q ∈ nestedAngles) (hw : q ∈ window D n)
    (h : q.1 ≤ 1 / D.B ∨ 1 / D.A ≤ q.1) : moved D n q = q := by
  have h0 := D.lo_pos.trans hw.1
  ext
  · simp [moved, D.ψ_of_not h0 h]
  · simp [moved, D.ψ_of_not h0 h, on_segment D n hq hw]

open Classical in
/-- The map of the space reparametrising the `n`-th segment. -/
noncomputable def liftFun (q : NestedAngles) : NestedAngles :=
  if h : q.val ∈ window D n then ⟨moved D n q.val, moved_mem D n h⟩ else q

theorem val_liftFun_of_mem {q : NestedAngles} (h : q.val ∈ window D n) :
    (liftFun D n q).val = moved D n q.val := by
  simp [liftFun, h]

theorem liftFun_of_not_mem {q : NestedAngles} (h : q.val ∉ window D n) :
    liftFun D n q = q := by
  simp [liftFun, h]

/-- The closed part of the window where the map may move points. -/
def core : Set (ℝ × ℝ) :=
  {q | 1 / D.B ≤ q.1 ∧ q.1 ≤ 1 / D.A ∧ |q.2 - (1 - q.1 * slope n)| ≤ gap D n}

theorem liftFun_of_not_core {q : NestedAngles} (h : q.val ∉ core D n) :
    liftFun D n q = q := by
  by_cases hw : q.val ∈ window D n
  · refine Subtype.ext ?_
    rw [val_liftFun_of_mem D n hw]
    apply moved_of_not D n q.property hw
    by_contra! hc
    exact h ⟨hc.1.le, hc.2.le, hw.2.2.le⟩
  · exact liftFun_of_not_mem D n hw

theorem mem_window_of_core {p : ℝ × ℝ} (hp : p ∈ nestedAngles) (hc : p ∈ core D n) :
    p ∈ window D n := by
  obtain ⟨h1, h2, h3⟩ := hc
  have hB := D.B_pos
  have hA := D.three_le
  have hB0 : 0 < 1 / D.B := by positivity
  have hlo : D.lo < 1 / D.B := by
    rw [BroomCompactOpen.Data.lo]
    gcongr
    linarith
  have hA2 : 1 / D.A < 1 / 2 := by
    rw [one_div_lt_one_div (by linarith) (by norm_num)]
    linarith
  refine ⟨hlo.trans_le h1, h2.trans_lt hA2, ?_⟩
  rcases dichotomy (n := n) hB0 hp h1 (h2.trans_lt hA2) with h | h
  · rw [h, sub_self, abs_zero]
    exact gap_pos D n
  · exfalso
    have hN := den_pos n
    have hg : gap D n < 1 / D.B / den n := by
      rw [gap, BroomCompactOpen.Data.lo, div_div, div_div,
        div_lt_div_iff₀ (by positivity) (by positivity)]
      have : 1 / D.B * (2 * D.B * (den n * 2)) = 4 * den n := by
        field_simp
        ring
      linarith
    linarith

theorem isClosed_core : IsClosed (core D n) := by
  have h1 : IsClosed {q : ℝ × ℝ | 1 / D.B ≤ q.1} := isClosed_le continuous_const continuous_fst
  have h2 : IsClosed {q : ℝ × ℝ | q.1 ≤ 1 / D.A} := isClosed_le continuous_fst continuous_const
  have h3 : IsClosed {q : ℝ × ℝ | |q.2 - (1 - q.1 * slope n)| ≤ gap D n} :=
    isClosed_le (by fun_prop) continuous_const
  exact h1.inter (h2.inter h3)

theorem continuous_liftFun : Continuous (liftFun D n) := by
  refine continuous_iff_continuousAt.2 fun q ↦ ?_
  by_cases hc : q.val ∈ core D n
  · have hw := mem_window_of_core D n q.property hc
    rw [IsInducing.subtypeVal.continuousAt_iff]
    have ho : IsOpen (Subtype.val ⁻¹' window D n : Set NestedAngles) :=
      (isOpen_window D n).preimage continuous_subtypeVal
    have he : (fun q ↦ (liftFun D n q).val) =ᶠ[𝓝 q] fun q ↦ moved D n q.val := by
      filter_upwards [ho.mem_nhds hw] with q' hq'
      exact val_liftFun_of_mem D n hq'
    refine ContinuousAt.congr ?_ he.symm
    have h0 := D.lo_pos.trans hw.1
    have hψ : ContinuousAt (fun q : NestedAngles ↦ D.ψ q.val.1) q :=
      ContinuousAt.comp (g := D.ψ) (f := fun q : NestedAngles ↦ q.val.1)
        (D.continuousAt_ψ h0 hw.2.1) (continuous_fst.comp continuous_subtypeVal).continuousAt
    exact hψ.prodMk (continuousAt_const.sub (hψ.mul continuousAt_const))
  · refine continuousAt_id.congr ?_
    have ho : IsOpen (Subtype.val ⁻¹' (core D n)ᶜ : Set NestedAngles) :=
      (isClosed_core D n).isOpen_compl.preimage continuous_subtypeVal
    filter_upwards [ho.mem_nhds hc] with q' hq'
    exact (liftFun_of_not_core D n hq').symm

theorem symm_liftFun_liftFun (q : NestedAngles) : liftFun D.symm n (liftFun D n q) = q := by
  by_cases hw : q.val ∈ window D n
  · have h1 := val_liftFun_of_mem D n hw
    have hw' : (liftFun D n q).val ∈ window D.symm n := by
      rw [h1]
      exact moved_window D n hw
    refine Subtype.ext ?_
    rw [val_liftFun_of_mem D.symm n hw', h1]
    have h0 := D.lo_pos.trans hw.1
    have hs := D.symm_ψ_ψ h0 hw.2.1
    ext
    · simp [moved, hs]
    · simp [moved, hs, on_segment D n q.property hw]
  · rw [liftFun_of_not_mem D n hw]
    exact liftFun_of_not_mem D.symm n hw

theorem mem_window_of_segment {q : ℝ × ℝ} (h1 : D.lo < q.1) (h2 : q.1 < 1 / 2)
    (h3 : q.2 = 1 - q.1 * slope n) : q ∈ window D n := by
  refine ⟨h1, h2, ?_⟩
  rw [h3, sub_self, abs_zero]
  exact gap_pos D n

/-- The homeomorphism of the space reparametrising the `n`-th segment. -/
noncomputable def lift : NestedAngles ≃ₜ NestedAngles where
  toFun := liftFun D n
  invFun := liftFun D.symm n
  left_inv := symm_liftFun_liftFun D n
  right_inv q := by
    have := symm_liftFun_liftFun D.symm n q
    rwa [BroomCompactOpen.Data.symm_symm] at this
  continuous_toFun := continuous_liftFun D n
  continuous_invFun := continuous_liftFun D.symm n


end Seg

/-! ### The main argument -/

/-- The point of abscissa `1 / (k + 5)` on the `k`-th segment. -/
noncomputable def pt (k : ℕ) : NestedAngles :=
  ⟨(1 / ((k : ℝ) + 5), 1 - 1 / ((k : ℝ) + 5) * slope k), seg_mem k (by positivity) (by
    rw [div_le_one (by positivity)]; have := k.cast_nonneg (α := ℝ); linarith)⟩

theorem dist_pt (k : ℕ) : dist (pt k) apex = 1 / ((k : ℝ) + 5) :=
  dist_apex_of_seg (k := k) (by change (0 : ℝ) ≤ 1 / ((k : ℝ) + 5); positivity) rfl

theorem tendsto_pt : Tendsto pt atTop (𝓝 apex) := by
  rw [tendsto_iff_dist_tendsto_zero]
  simp only [dist_pt]
  have h0 : Tendsto (fun k : ℕ ↦ (k : ℝ) + 5) atTop atTop :=
    tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
  exact h0.inv_tendsto_atTop.congr fun k ↦ (one_div _).symm

/-- TBE-OP-6000: composition of homeomorphisms of the nested angles is not continuous for the
compact-open topology. -/
theorem op6000 : ¬ CompactOpenQuestions.CompactOpenGroupNestedAngles := by
  change ¬ CompactOpenHomeoGroup NestedAngles
  let U : Set NestedAngles := ball apex (1 / 4)
  have hLU : insert apex (range pt) ⊆ U := by
    rintro _ (rfl | ⟨k, rfl⟩)
    · exact mem_ball_self (by norm_num)
    · rw [mem_ball, dist_pt]
      have hk := k.cast_nonneg (α := ℝ)
      rw [one_div_lt_one_div (by positivity) (by norm_num)]
      linarith
  refine not_compactOpenHomeoGroup_of_comp_escape apex
    tendsto_pt.isCompact_insert_range isOpen_ball hLU ?_
  intro K V hK hV hoV
  obtain ⟨ρ0, hρ0, hρV⟩ := Metric.isOpen_iff.1 hV _ hoV
  obtain ⟨ρ, hρ, hρ8, hρρ0⟩ : ∃ ρ : ℝ, 0 < ρ ∧ ρ ≤ 1 / 8 ∧ ρ ≤ ρ0 :=
    ⟨min ρ0 (1 / 8), lt_min hρ0 (by norm_num), min_le_right _ _, min_le_left _ _⟩
  -- the ratios `(1 - y) / x` at points of `K` with abscissa in `[ρ / 4, 1 / 2]` are bounded below
  obtain ⟨η, hη, hηK⟩ : ∃ η > 0, ∀ q ∈ K, ρ / 4 ≤ q.val.1 → q.val.1 ≤ 1 / 2 →
      η ≤ |(1 - q.val.2) / q.val.1| := by
    let Kδ := K ∩ {q : NestedAngles | ρ / 4 ≤ q.val.1 ∧ q.val.1 ≤ 1 / 2}
    have hc : Continuous fun q : NestedAngles ↦ q.val.1 :=
      continuous_fst.comp continuous_subtypeVal
    have hKδ : IsCompact Kδ := hK.inter_right
      ((isClosed_le continuous_const hc).inter (isClosed_le hc continuous_const))
    have hcont : ContinuousOn (fun q : NestedAngles ↦ (1 - q.val.2) / q.val.1) Kδ := by
      refine ContinuousOn.div (continuous_const.sub
        (continuous_snd.comp continuous_subtypeVal)).continuousOn hc.continuousOn fun q hq ↦ ?_
      have := hq.2.1
      have : 0 < ρ / 4 := by positivity
      linarith
    have hC := hKδ.image_of_continuousOn hcont
    have h0 : (0 : ℝ) ∉ (fun q : NestedAngles ↦ (1 - q.val.2) / q.val.1) '' Kδ := by
      rintro ⟨q, ⟨-, hq1, hq2⟩, hq0⟩
      have hpos : 0 < q.val.1 := lt_of_lt_of_le (by positivity) hq1
      simp only at hq0
      have h2 : 1 - q.val.2 = 0 := by
        rcases div_eq_zero_iff.1 hq0 with h | h
        · exact h
        · exact absurd h hpos.ne'
      exact snd_ne_one q.property hpos (by linarith)
    obtain ⟨η, hη, hball⟩ := Metric.isOpen_iff.1 hC.isClosed.isOpen_compl 0 h0
    refine ⟨η, hη, fun q hq h1 h2 ↦ ?_⟩
    by_contra! hlt
    refine hball ?_ ⟨q, ⟨hq, h1, h2⟩, rfl⟩
    rw [mem_ball, Real.dist_eq, sub_zero]
    exact hlt
  -- the segment
  obtain ⟨k, hk⟩ := exists_nat_gt (1 / η + 2 / ρ)
  have hk0 := k.cast_nonneg (α := ℝ)
  have hρi : 0 < 1 / ρ := by positivity
  have hηi : 0 < 1 / η := by positivity
  have hρ2 : 0 < 2 / ρ := by positivity
  have hslope : slope k < η := by
    unfold slope
    rw [div_lt_iff₀ (by positivity)]
    have : η * (1 / η) = 1 := by field_simp
    nlinarith [mul_lt_mul_of_pos_left (show 1 / η < (k : ℝ) + 2 by linarith) hη]
  set sa : ℝ := (k : ℝ) + 5 with hsa
  have hsa2 : 2 / ρ < sa := by linarith
  have h16 : 16 ≤ 2 / ρ := by rw [le_div_iff₀ hρ]; linarith
  -- the first push
  have hRf : 0 < sa - 3 / 2 / ρ := by
    have : 3 / 2 / ρ < 2 / ρ := by gcongr; norm_num
    linarith
  have hvf : ‖(2 / ρ - sa : ℝ)‖ < sa - 3 / 2 / ρ := by
    rw [Real.norm_eq_abs, abs_of_neg (by linarith)]
    have : 3 / 2 / ρ < 2 / ρ := by gcongr; norm_num
    linarith
  have hFfix := SineCurveCompactOpen.fixedOff_push sa hRf _ hvf
  have hAf : 3 ≤ sa - (sa - 3 / 2 / ρ) := by
    have : 12 ≤ 3 / 2 / ρ := by rw [le_div_iff₀ hρ]; linarith
    linarith
  let DF : BroomCompactOpen.Data := ⟨_, _, _, hFfix, hAf, by linarith⟩
  -- the second push
  have hRg : 0 < 2 / ρ - 3 := by linarith
  have hvg : ‖(7 / 2 - 2 / ρ : ℝ)‖ < 2 / ρ - 3 := by
    rw [Real.norm_eq_abs, abs_of_neg (by linarith)]
    linarith
  have hGfix := SineCurveCompactOpen.fixedOff_push (2 / ρ) hRg _ hvg
  have hAg : 3 ≤ 2 / ρ - (2 / ρ - 3) := by linarith
  let DG : BroomCompactOpen.Data := ⟨_, _, _, hGfix, hAg, by linarith⟩
  refine ⟨Seg.lift DF k, Seg.lift DG k, ?_, ?_, pt k, mem_insert_of_mem _ ⟨k, rfl⟩, ?_⟩
  · -- `f` passes the test
    intro y _
    change Seg.liftFun DF k y = y ∨ y ∈ V ∧ Seg.liftFun DF k y ∈ V
    by_cases hw : y.val ∈ Seg.window DF k
    · by_cases hc : y.val.1 ≤ 1 / DF.B ∨ 1 / DF.A ≤ y.val.1
      · left
        refine Subtype.ext ?_
        rw [Seg.val_liftFun_of_mem DF k hw]
        exact Seg.moved_of_not DF k y.property hw hc
      · right
        push Not at hc
        have hA : DF.A = 3 / 2 / ρ := by change sa - (sa - 3 / 2 / ρ) = _; ring
        have hsmall : ∀ q : NestedAngles, q.val ∈ Seg.window DF k → q.val.1 < 1 / DF.A →
            q ∈ V := by
          intro q hq hq1
          apply hρV
          have h0 := DF.lo_pos.trans hq.1
          rw [mem_ball, dist_apex_of_seg h0.le (Seg.on_segment DF k q.property hq)]
          have hlt : q.val.1 < ρ := by
            rw [hA] at hq1
            have : 1 / (3 / 2 / ρ) < ρ := by
              rw [one_div_div]
              nlinarith
            linarith
          linarith
        refine ⟨hsmall y hw hc.2, hsmall _ ?_ ?_⟩
        · rw [Seg.val_liftFun_of_mem DF k hw]
          exact Seg.moved_window DF k hw
        · rw [Seg.val_liftFun_of_mem DF k hw]
          exact DF.ψ_lt (DF.lo_pos.trans hw.1) hc.2
    · left
      exact Seg.liftFun_of_not_mem DF k hw
  · -- `g` fixes `K`
    intro y hyK
    left
    change Seg.liftFun DG k y = y
    by_cases hw : y.val ∈ Seg.window DG k
    · by_cases hc : y.val.1 ≤ 1 / DG.B ∨ 1 / DG.A ≤ y.val.1
      · refine Subtype.ext ?_
        rw [Seg.val_liftFun_of_mem DG k hw]
        exact Seg.moved_of_not DG k y.property hw hc
      · exfalso
        push Not at hc
        have hB : DG.B = 2 / ρ + (2 / ρ - 3) := rfl
        have hA : DG.A = 3 := by change 2 / ρ - (2 / ρ - 3) = 3; ring
        have h1 : ρ / 4 ≤ y.val.1 := by
          have : ρ / 4 < 1 / DG.B := by
            rw [hB, lt_one_div (by positivity) (by linarith), one_div_div]
            have : 4 / ρ = 2 / ρ + 2 / ρ := by ring
            linarith
          linarith [hc.1]
        have h2 : y.val.1 ≤ 1 / 2 := by
          have := hc.2
          rw [hA] at this
          linarith
        have hη' := hηK y hyK h1 h2
        have hpos : 0 < y.val.1 := lt_of_lt_of_le (by positivity) h1
        rw [Seg.on_segment DG k y.property hw, sub_sub_cancel, mul_div_cancel_left₀ _ hpos.ne',
          abs_of_pos (slope_pos k)] at hη'
        linarith
    · exact Seg.liftFun_of_not_mem DG k hw
  · -- the composite sends `pt k` out of `U`
    have hsa0 : 0 < sa := by linarith
    have hw1 : (pt k).val ∈ Seg.window DF k := by
      refine Seg.mem_window_of_segment DF k ?_ ?_ rfl
      · change 1 / (2 * (sa + (sa - 3 / 2 / ρ))) < 1 / sa
        rw [one_div_lt_one_div (by positivity) hsa0]
        linarith
      · change 1 / sa < 1 / 2
        rw [one_div_lt_one_div hsa0 (by norm_num)]
        linarith
    have hf1 : (Seg.liftFun DF k (pt k)).val = ((ρ / 2, 1 - ρ / 2 * slope k) : ℝ × ℝ) := by
      rw [Seg.val_liftFun_of_mem DF k hw1]
      have : DF.ψ (pt k).val.1 = ρ / 2 := by
        change (push sa hRf _ hvf (1 / sa)⁻¹)⁻¹ = ρ / 2
        rw [one_div, inv_inv, push_center, add_sub_cancel, inv_div]
      simp only [Seg.moved, this]
    have hw2 : (Seg.liftFun DF k (pt k)).val ∈ Seg.window DG k := by
      rw [hf1]
      refine Seg.mem_window_of_segment DG k ?_ (by linarith) rfl
      change 1 / (2 * (2 / ρ + (2 / ρ - 3))) < ρ / 2
      rw [div_lt_iff₀ (by linarith)]
      have : ρ / 2 * (2 * (2 / ρ + (2 / ρ - 3))) = 4 - 3 * ρ := by field_simp; ring
      linarith
    have hg1 : (Seg.liftFun DG k (Seg.liftFun DF k (pt k))).val.1 = 2 / 7 := by
      rw [Seg.val_liftFun_of_mem DG k hw2, hf1]
      change (push (2 / ρ) hRg _ hvg (ρ / 2)⁻¹)⁻¹ = 2 / 7
      rw [inv_div, push_center]
      norm_num
    intro hU
    change Seg.liftFun DG k (Seg.liftFun DF k (pt k)) ∈ ball apex (1 / 4) at hU
    rw [mem_ball, dist_apex, hg1] at hU
    have := (le_max_left _ _).trans_lt hU
    norm_num at this

end TopologyByExample.OpenProblems.Solutions.NestedAnglesCompactOpen
