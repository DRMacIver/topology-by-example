/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SineCurveCompactOpen

/-!
# The compact-open homeomorphism group of the infinite broom

TBE-OP-5985: for the infinite broom, composition of homeomorphisms is not continuous for the
compact-open topology.

Between the abscissae `0` and `1 / 2` the segments of the broom are separated from one another,
so a reparametrisation of one segment `n`, in the coordinate `s = 1 / x` and supported in a
compact interval of `(2, ∞)`, is a homeomorphism of the broom
(`BroomCompactOpen.lift`). Take `L` to be the origin together with the points of abscissa
`1 / (k + 3)` on the `k`-th segment, and `U` the ball of radius `1 / 4` about the origin. Given a
compact set `K` and a ball of radius `ρ` about the origin inside `V`, the points of `K` with
abscissa in `[ρ / 4, 1 / 2]` have slope at least some `η > 0`. On a segment `k` of slope below
`η`, a push in `s` moves the point of `L` to abscissa `ρ / 2` inside the ball, and a second push,
in a part of the segment that misses `K`, moves it on to abscissa `2 / 7`, out of `U`
(`CompactOpenPush.not_compactOpenHomeoGroup_of_comp_escape`). A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.BroomCompactOpen

open Broom CompactOpenPush SineCurveCompactOpen

/-- The slope of the `n`-th segment. -/
noncomputable def slope (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

theorem slope_pos (n : ℕ) : 0 < slope n := by unfold slope; positivity

theorem gap_le {a b : ℝ} (ha : 1 ≤ a) (hb : 1 ≤ b) (h : a + 1 ≤ b ∨ b + 1 ≤ a) :
    1 / (b * (b + 1)) ≤ |1 / a - 1 / b| := by
  rcases h with h | h
  · have hle : 1 / b ≤ 1 / a := one_div_le_one_div_of_le (by linarith) (by linarith)
    rw [abs_of_nonneg (sub_nonneg.2 hle), div_sub_div _ _ (by positivity) (by positivity),
      div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [mul_nonneg (show (0 : ℝ) ≤ b - a - 1 by linarith)
      (show (0 : ℝ) ≤ b * (b + 1) by positivity),
      mul_nonneg (show (0 : ℝ) ≤ b by linarith) (show (0 : ℝ) ≤ b + 1 - a by linarith)]
  · have hle : 1 / a ≤ 1 / b := one_div_le_one_div_of_le (by linarith) (by linarith)
    rw [abs_of_nonpos (sub_nonpos.2 hle), neg_sub, div_sub_div _ _ (by positivity)
      (by positivity), div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [mul_nonneg (show (0 : ℝ) ≤ b * b by positivity)
      (show (0 : ℝ) ≤ a - b - 1 by linarith)]

/-- Away from the origin and left of `x = 1 / 2`, a point of the broom is either on the `n`-th
segment or uniformly far from it. -/
theorem dichotomy {n : ℕ} {a : ℝ} (ha : 0 < a) {p : ℝ × ℝ} (hp : p ∈ infiniteBroom)
    (h1 : a ≤ p.1) (h2 : p.1 < 1 / 2) :
    p.2 = p.1 * slope n ∨ a / (((n : ℝ) + 1) * ((n : ℝ) + 1 + 1)) ≤ |p.2 - p.1 * slope n| := by
  rcases hp with hp | ⟨⟨hp1, -⟩, -⟩
  · obtain ⟨k, -, hk⟩ := mem_bristles.1 hp
    by_cases hkn : k = n
    · left
      rw [hk, hkn, slope]
    · right
      rw [hk, slope, ← mul_sub, abs_mul, abs_of_pos (by linarith)]
      have hk0 := k.cast_nonneg (α := ℝ)
      have hn0 := n.cast_nonneg (α := ℝ)
      have hg := gap_le (a := (k : ℝ) + 1) (b := (n : ℝ) + 1) (by linarith)
        (by linarith) (by
          rcases lt_or_gt_of_ne hkn with h | h
          · left; have : (k : ℝ) + 1 ≤ n := by exact_mod_cast h
            linarith
          · right; have : (n : ℝ) + 1 ≤ k := by exact_mod_cast h
            linarith)
      calc a / (((n : ℝ) + 1) * ((n : ℝ) + 1 + 1)) = a * (1 / (((n : ℝ) + 1) * ((n : ℝ) + 1 + 1)))
            := by ring
        _ ≤ p.1 * |1 / ((k : ℝ) + 1) - 1 / ((n : ℝ) + 1)| :=
          mul_le_mul h1 hg (by positivity) (by linarith)
  · exfalso
    linarith

/-! ### Reparametrising one segment -/

/-- A homeomorphism of the parameter line `s = 1 / x` fixing every point outside `(A, B)`,
`3 ≤ A < B`. -/
structure Data where
  /-- The homeomorphism. -/
  φ : ℝ ≃ₜ ℝ
  /-- The left end. -/
  A : ℝ
  /-- The right end. -/
  B : ℝ
  fixed : FixedOff φ A B
  three_le : 3 ≤ A
  lt : A < B

namespace Data

variable (D : Data) (n : ℕ)

/-- The inverse homeomorphism. -/
noncomputable def symm : Data := ⟨D.φ.symm, D.A, D.B, D.fixed.symm, D.three_le, D.lt⟩

theorem B_pos : 0 < D.B := by linarith [D.three_le, D.lt]

/-- The left end of the window. -/
noncomputable def lo : ℝ := 1 / (2 * D.B)

theorem lo_pos : 0 < D.lo := by have := D.B_pos; unfold lo; positivity

/-- The half-width of the window around the segment. -/
noncomputable def gap : ℝ := D.lo / (((n : ℝ) + 1) * ((n : ℝ) + 1 + 1)) / 2

theorem gap_pos : 0 < D.gap n := by have := D.lo_pos; unfold gap; positivity

/-- A window around the part of the `n`-th segment with abscissa in `(lo, 1 / 2)`. -/
def window : Set (ℝ × ℝ) :=
  {q | D.lo < q.1 ∧ q.1 < 1 / 2 ∧ |q.2 - q.1 * slope n| < D.gap n}

theorem isOpen_window : IsOpen (D.window n) := by
  have h1 : IsOpen {q : ℝ × ℝ | D.lo < q.1} := isOpen_lt continuous_const continuous_fst
  have h2 : IsOpen {q : ℝ × ℝ | q.1 < 1 / 2} := isOpen_lt continuous_fst continuous_const
  have h3 : IsOpen {q : ℝ × ℝ | |q.2 - q.1 * slope n| < D.gap n} :=
    isOpen_lt (by fun_prop) continuous_const
  exact h1.inter (h2.inter h3)

theorem on_segment {p : ℝ × ℝ} (hp : p ∈ infiniteBroom) (hw : p ∈ D.window n) :
    p.2 = p.1 * slope n := by
  obtain ⟨h1, h2, h3⟩ := hw
  rcases dichotomy (n := n) D.lo_pos hp h1.le h2 with h | h
  · exact h
  · have := D.gap_pos n
    unfold gap at h3
    have : 0 < D.lo / (((n : ℝ) + 1) * ((n : ℝ) + 1 + 1)) := by have := D.lo_pos; positivity
    linarith

/-- The abscissa reparametrised through `s = 1 / x`. -/
noncomputable def ψ (x : ℝ) : ℝ := (D.φ x⁻¹)⁻¹

theorem φ_lt (t : ℝ) (ht : t < D.B) : D.φ t < D.B := by
  by_contra! h'
  have h2 : D.φ t = t := D.φ.injective (D.fixed (D.φ t) (Or.inr h'))
  rw [h2] at h'
  linarith

theorem φ_pos {x : ℝ} (hx0 : 0 < x) (hx : x < 1 / 2) : 0 < D.φ x⁻¹ := by
  have hx1 : 2 < x⁻¹ := by
    rw [lt_inv_comm₀ (by norm_num) hx0]
    linarith
  have hA := D.three_le
  rcases le_or_gt x⁻¹ D.A with h | h
  · rw [D.fixed _ (Or.inl h)]
    linarith
  · linarith [D.fixed.gt h]

theorem ψ_mem {x : ℝ} (hx0 : 0 < x) (hx : x < 1 / 2) : 0 < D.ψ x ∧ D.ψ x < 1 / 2 := by
  have hx1 : 2 < x⁻¹ := by
    rw [lt_inv_comm₀ (by norm_num) hx0]
    linarith
  have hA := D.three_le
  rcases le_or_gt x⁻¹ D.A with h | h
  · rw [ψ, D.fixed _ (Or.inl h), inv_inv]
    exact ⟨hx0, hx⟩
  · have hφ := D.fixed.gt h
    have hpos : 0 < D.φ x⁻¹ := by linarith
    refine ⟨inv_pos.2 hpos, ?_⟩
    rw [ψ, inv_lt_comm₀ hpos (by norm_num)]
    linarith

theorem ψ_of_not {x : ℝ} (hx0 : 0 < x) (h : x ≤ 1 / D.B ∨ 1 / D.A ≤ x) : D.ψ x = x := by
  have hB := D.B_pos
  have hA := D.three_le
  rw [ψ, D.fixed _ ?_, inv_inv]
  rcases h with h | h
  · right
    rw [one_div, le_inv_comm₀ hx0 hB] at h
    exact h
  · left
    rw [one_div, inv_le_comm₀ (by linarith) hx0] at h
    exact h

theorem ψ_window {x : ℝ} (hx0 : 0 < x) (hx : x < 1 / 2) (hlo : D.lo < x) : D.lo < D.ψ x := by
  have hB := D.B_pos
  by_cases h : x ≤ 1 / D.B ∨ 1 / D.A ≤ x
  · rw [D.ψ_of_not hx0 h]
    exact hlo
  · push Not at h
    have h2 : x⁻¹ < D.B := by
      rw [inv_lt_comm₀ hx0 hB, ← one_div]
      exact h.1
    have := D.φ_lt _ h2
    have hφ := D.φ_pos hx0 hx
    rw [ψ, lo, one_div, inv_lt_inv₀ (by positivity) hφ]
    linarith

/-- The moved point. -/
noncomputable def moved (q : ℝ × ℝ) : ℝ × ℝ := (D.ψ q.1, D.ψ q.1 * slope n)

theorem moved_mem {q : ℝ × ℝ} (hq : q ∈ D.window n) : D.moved n q ∈ infiniteBroom := by
  obtain ⟨h1, h2, -⟩ := hq
  have := D.ψ_mem (D.lo_pos.trans h1) h2
  exact Or.inl (mem_bristles.2 ⟨n, ⟨this.1.le, by simp only [moved]; linarith⟩,
    by simp [moved, slope]⟩)

theorem moved_window {q : ℝ × ℝ} (hq : q ∈ D.window n) : D.moved n q ∈ D.window n := by
  obtain ⟨h1, h2, -⟩ := hq
  have h0 := D.lo_pos.trans h1
  refine ⟨D.ψ_window h0 h2 h1, (D.ψ_mem h0 h2).2, ?_⟩
  simp only [moved, sub_self, abs_zero]
  exact D.gap_pos n

theorem moved_of_not {q : ℝ × ℝ} (hq : q ∈ infiniteBroom) (hw : q ∈ D.window n)
    (h : q.1 ≤ 1 / D.B ∨ 1 / D.A ≤ q.1) : D.moved n q = q := by
  have h0 := D.lo_pos.trans hw.1
  ext
  · simp [moved, D.ψ_of_not h0 h]
  · simp [moved, D.ψ_of_not h0 h, D.on_segment n hq hw]

open Classical in
/-- The map of the broom reparametrising the `n`-th segment. -/
noncomputable def liftFun (q : InfiniteBroom) : InfiniteBroom :=
  if h : q.val ∈ D.window n then ⟨D.moved n q.val, D.moved_mem n h⟩ else q

theorem val_liftFun_of_mem {q : InfiniteBroom} (h : q.val ∈ D.window n) :
    (D.liftFun n q).val = D.moved n q.val := by
  simp [liftFun, h]

theorem liftFun_of_not_mem {q : InfiniteBroom} (h : q.val ∉ D.window n) :
    D.liftFun n q = q := by
  simp [liftFun, h]

/-- The closed part of the window where the map may move points. -/
def core : Set (ℝ × ℝ) :=
  {q | 1 / D.B ≤ q.1 ∧ q.1 ≤ 1 / D.A ∧ |q.2 - q.1 * slope n| ≤ D.gap n}

theorem liftFun_of_not_core {q : InfiniteBroom} (h : q.val ∉ D.core n) :
    D.liftFun n q = q := by
  by_cases hw : q.val ∈ D.window n
  · refine Subtype.ext ?_
    rw [D.val_liftFun_of_mem n hw]
    apply D.moved_of_not n q.property hw
    by_contra! hc
    exact h ⟨hc.1.le, hc.2.le, hw.2.2.le⟩
  · exact D.liftFun_of_not_mem n hw

theorem mem_window_of_core {p : ℝ × ℝ} (hp : p ∈ infiniteBroom) (hc : p ∈ D.core n) :
    p ∈ D.window n := by
  obtain ⟨h1, h2, h3⟩ := hc
  have hB := D.B_pos
  have hA := D.three_le
  have hB0 : 0 < 1 / D.B := by positivity
  have hlo : D.lo < 1 / D.B := by
    rw [lo]
    gcongr
    linarith
  have hA2 : 1 / D.A < 1 / 2 := by
    rw [one_div_lt_one_div (by linarith) (by norm_num)]
    linarith
  refine ⟨hlo.trans_le h1, h2.trans_lt hA2, ?_⟩
  rcases dichotomy (n := n) hB0 hp h1 (h2.trans_lt hA2) with h | h
  · rw [h, sub_self, abs_zero]
    exact D.gap_pos n
  · exfalso
    have hN : 0 < ((n : ℝ) + 1) * ((n : ℝ) + 1 + 1) := by positivity
    have hg : D.gap n < 1 / D.B / (((n : ℝ) + 1) * ((n : ℝ) + 1 + 1)) := by
      rw [gap, lo, div_div, div_div, div_lt_div_iff₀ (by positivity) (by positivity)]
      have : 1 / D.B * (2 * D.B * (((n : ℝ) + 1) * ((n : ℝ) + 1 + 1) * 2)) =
          4 * (((n : ℝ) + 1) * ((n : ℝ) + 1 + 1)) := by
        field_simp
        ring
      linarith
    linarith

theorem isClosed_core : IsClosed (D.core n) := by
  have h1 : IsClosed {q : ℝ × ℝ | 1 / D.B ≤ q.1} := isClosed_le continuous_const continuous_fst
  have h2 : IsClosed {q : ℝ × ℝ | q.1 ≤ 1 / D.A} := isClosed_le continuous_fst continuous_const
  have h3 : IsClosed {q : ℝ × ℝ | |q.2 - q.1 * slope n| ≤ D.gap n} :=
    isClosed_le (by fun_prop) continuous_const
  exact h1.inter (h2.inter h3)

theorem continuousAt_ψ {x : ℝ} (hx0 : 0 < x) (hx : x < 1 / 2) : ContinuousAt D.ψ x := by
  have hφ := D.φ_pos hx0 hx
  exact ContinuousAt.comp (g := fun y : ℝ ↦ y⁻¹) (f := fun x ↦ D.φ x⁻¹)
    (continuousAt_inv₀ hφ.ne') (D.φ.continuous.continuousAt.comp (continuousAt_inv₀ hx0.ne'))

theorem continuous_liftFun : Continuous (D.liftFun n) := by
  refine continuous_iff_continuousAt.2 fun q ↦ ?_
  by_cases hc : q.val ∈ D.core n
  · have hw := D.mem_window_of_core n q.property hc
    rw [IsInducing.subtypeVal.continuousAt_iff]
    have ho : IsOpen (Subtype.val ⁻¹' D.window n : Set InfiniteBroom) :=
      (D.isOpen_window n).preimage continuous_subtypeVal
    have he : (fun q ↦ (D.liftFun n q).val) =ᶠ[𝓝 q] fun q ↦ D.moved n q.val := by
      filter_upwards [ho.mem_nhds hw] with q' hq'
      exact D.val_liftFun_of_mem n hq'
    refine ContinuousAt.congr ?_ he.symm
    have h0 := D.lo_pos.trans hw.1
    have hψ : ContinuousAt (fun q : InfiniteBroom ↦ D.ψ q.val.1) q :=
      ContinuousAt.comp (g := D.ψ) (f := fun q : InfiniteBroom ↦ q.val.1)
        (D.continuousAt_ψ h0 hw.2.1) (continuous_fst.comp continuous_subtypeVal).continuousAt
    exact hψ.prodMk (hψ.mul continuousAt_const)
  · refine continuousAt_id.congr ?_
    have ho : IsOpen (Subtype.val ⁻¹' (D.core n)ᶜ : Set InfiniteBroom) :=
      (D.isClosed_core n).isOpen_compl.preimage continuous_subtypeVal
    filter_upwards [ho.mem_nhds hc] with q' hq'
    exact (D.liftFun_of_not_core n hq').symm

theorem symm_ψ_ψ {x : ℝ} (hx0 : 0 < x) (hx : x < 1 / 2) : D.symm.ψ (D.ψ x) = x := by
  have hφ := D.φ_pos hx0 hx
  simp [ψ, symm]

theorem symm_liftFun_liftFun (q : InfiniteBroom) : D.symm.liftFun n (D.liftFun n q) = q := by
  by_cases hw : q.val ∈ D.window n
  · have h1 := D.val_liftFun_of_mem n hw
    have hw' : (D.liftFun n q).val ∈ D.symm.window n := by
      rw [h1]
      exact D.moved_window n hw
    refine Subtype.ext ?_
    rw [D.symm.val_liftFun_of_mem n hw', h1]
    have h0 := D.lo_pos.trans hw.1
    have hs := D.symm_ψ_ψ h0 hw.2.1
    ext
    · simp [moved, hs]
    · simp [moved, hs, D.on_segment n q.property hw]
  · rw [D.liftFun_of_not_mem n hw]
    exact D.symm.liftFun_of_not_mem n hw

theorem symm_symm : D.symm.symm = D := rfl

theorem ψ_lt {x : ℝ} (hx0 : 0 < x) (h2 : x < 1 / D.A) : D.ψ x < 1 / D.A := by
  have hA := D.three_le
  have h1 : D.A < x⁻¹ := by
    rw [one_div, lt_inv_comm₀ hx0 (by linarith)] at h2
    exact h2
  have := D.fixed.gt h1
  rw [ψ, one_div, inv_lt_inv₀ (by linarith) (by linarith)]
  exact this

theorem mem_window_of_segment {q : ℝ × ℝ} (h1 : D.lo < q.1) (h2 : q.1 < 1 / 2)
    (h3 : q.2 = q.1 * slope n) : q ∈ D.window n := by
  refine ⟨h1, h2, ?_⟩
  rw [h3, sub_self, abs_zero]
  exact D.gap_pos n

/-- The homeomorphism of the broom reparametrising the `n`-th segment. -/
noncomputable def lift : InfiniteBroom ≃ₜ InfiniteBroom where
  toFun := D.liftFun n
  invFun := D.symm.liftFun n
  left_inv := D.symm_liftFun_liftFun n
  right_inv q := by
    have := D.symm.symm_liftFun_liftFun n q
    rwa [symm_symm] at this
  continuous_toFun := D.continuous_liftFun n
  continuous_invFun := D.symm.continuous_liftFun n

end Data

/-! ### The main argument -/

theorem pt_mem (k : ℕ) {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x ≤ 1) :
    ((x, x * slope k) : ℝ × ℝ) ∈ infiniteBroom :=
  Or.inl (mem_bristles.2 ⟨k, ⟨hx0, hx1⟩, by simp [slope]⟩)

/-- The point of abscissa `1 / (k + 5)` on the `k`-th segment. -/
noncomputable def pt (k : ℕ) : InfiniteBroom :=
  ⟨(1 / ((k : ℝ) + 5), 1 / ((k : ℝ) + 5) * slope k), pt_mem k (by positivity) (by
    rw [div_le_one (by positivity)]; have := k.cast_nonneg (α := ℝ); linarith)⟩

theorem slope_le_one (k : ℕ) : slope k ≤ 1 := by
  unfold slope
  rw [div_le_one (by positivity)]
  have := k.cast_nonneg (α := ℝ)
  linarith

theorem tendsto_pt : Tendsto pt atTop (𝓝 InfiniteBroom.origin) := by
  rw [tendsto_subtype_rng]
  change Tendsto (fun k : ℕ ↦ ((1 / ((k : ℝ) + 5), 1 / ((k : ℝ) + 5) * slope k) : ℝ × ℝ))
    atTop (𝓝 ((0 : ℝ), (0 : ℝ)))
  have h0 : Tendsto (fun k : ℕ ↦ (k : ℝ) + 5) atTop atTop :=
    tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
  have h1 : Tendsto (fun k : ℕ ↦ 1 / ((k : ℝ) + 5)) atTop (𝓝 0) := by
    exact h0.inv_tendsto_atTop.congr fun k ↦ (one_div _).symm
  refine h1.prodMk_nhds (squeeze_zero (fun k ↦ ?_) (fun k ↦ ?_) h1)
  · exact mul_nonneg (by positivity) (slope_pos k).le
  · exact mul_le_of_le_one_right (by positivity) (slope_le_one k)

theorem dist_origin (q : InfiniteBroom) :
    dist q InfiniteBroom.origin = max |q.val.1| |q.val.2| := by
  rw [Subtype.dist_eq, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
  simp [InfiniteBroom.origin]

theorem fst_nonneg (q : InfiniteBroom) : 0 ≤ q.val.1 := by
  rcases q.property with h | ⟨⟨h, -⟩, -⟩
  · exact (mem_bristles.1 h).choose_spec.1.1
  · linarith [h]

/-- TBE-OP-5985: composition of homeomorphisms of the infinite broom is not continuous for the
compact-open topology. -/
theorem op5985 : ¬ CompactOpenQuestions.CompactOpenGroupInfiniteBroom := by
  change ¬ CompactOpenHomeoGroup InfiniteBroom
  let U : Set InfiniteBroom := ball InfiniteBroom.origin (1 / 4)
  have hLU : insert InfiniteBroom.origin (range pt) ⊆ U := by
    rintro _ (rfl | ⟨k, rfl⟩)
    · exact mem_ball_self (by norm_num)
    · rw [mem_ball, dist_origin]
      change max |1 / ((k : ℝ) + 5)| |1 / ((k : ℝ) + 5) * slope k| < 1 / 4
      have hk := k.cast_nonneg (α := ℝ)
      have h1 : 1 / ((k : ℝ) + 5) < 1 / 4 := by
        rw [one_div_lt_one_div (by positivity) (by norm_num)]; linarith
      rw [abs_of_pos (by positivity), abs_of_pos (mul_pos (by positivity) (slope_pos k))]
      exact max_lt h1 ((mul_le_of_le_one_right (by positivity) (slope_le_one k)).trans_lt h1)
  refine not_compactOpenHomeoGroup_of_comp_escape InfiniteBroom.origin
    tendsto_pt.isCompact_insert_range isOpen_ball hLU ?_
  intro K V hK hV hoV
  obtain ⟨ρ0, hρ0, hρV⟩ := Metric.isOpen_iff.1 hV _ hoV
  obtain ⟨ρ, hρ, hρ8, hρρ0⟩ : ∃ ρ : ℝ, 0 < ρ ∧ ρ ≤ 1 / 8 ∧ ρ ≤ ρ0 :=
    ⟨min ρ0 (1 / 8), lt_min hρ0 (by norm_num), min_le_right _ _, min_le_left _ _⟩
  -- slopes of points of `K` with abscissa in `[ρ / 4, 1 / 2]` are bounded below
  obtain ⟨η, hη, hηK⟩ : ∃ η > 0, ∀ q ∈ K, ρ / 4 ≤ q.val.1 → q.val.1 ≤ 1 / 2 →
      η ≤ |q.val.2 / q.val.1| := by
    let Kδ := K ∩ {q : InfiniteBroom | ρ / 4 ≤ q.val.1 ∧ q.val.1 ≤ 1 / 2}
    have hc : Continuous fun q : InfiniteBroom ↦ q.val.1 :=
      continuous_fst.comp continuous_subtypeVal
    have hKδ : IsCompact Kδ := hK.inter_right
      ((isClosed_le continuous_const hc).inter (isClosed_le hc continuous_const))
    have hcont : ContinuousOn (fun q : InfiniteBroom ↦ q.val.2 / q.val.1) Kδ := by
      refine ContinuousOn.div (continuous_snd.comp continuous_subtypeVal).continuousOn
        hc.continuousOn fun q hq ↦ ?_
      have := hq.2.1
      have : 0 < ρ / 4 := by positivity
      linarith
    have hC := hKδ.image_of_continuousOn hcont
    have h0 : (0 : ℝ) ∉ (fun q : InfiniteBroom ↦ q.val.2 / q.val.1) '' Kδ := by
      rintro ⟨q, ⟨-, hq1, hq2⟩, hq0⟩
      have hpos : 0 < q.val.1 := lt_of_lt_of_le (by positivity) hq1
      simp only at hq0
      have h2 : q.val.2 = 0 := by
        rcases div_eq_zero_iff.1 hq0 with h | h
        · exact h
        · exact absurd h hpos.ne'
      rcases q.property with h | ⟨⟨h, -⟩, -⟩
      · exact hpos.ne' (fst_eq_zero_of_mem_bristles h h2)
      · linarith [h]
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
    nlinarith [mul_lt_mul_of_pos_left (show 1 / η < (k : ℝ) + 1 by linarith) hη]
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
  have hFfix := fixedOff_push sa hRf _ hvf
  have hAf : 3 ≤ sa - (sa - 3 / 2 / ρ) := by
    have : 12 ≤ 3 / 2 / ρ := by rw [le_div_iff₀ hρ]; linarith
    linarith
  let DF : Data := ⟨_, _, _, hFfix, hAf, by linarith⟩
  -- the second push
  have hRg : 0 < 2 / ρ - 3 := by linarith
  have hvg : ‖(7 / 2 - 2 / ρ : ℝ)‖ < 2 / ρ - 3 := by
    rw [Real.norm_eq_abs, abs_of_neg (by linarith)]
    linarith
  have hGfix := fixedOff_push (2 / ρ) hRg _ hvg
  have hAg : 3 ≤ 2 / ρ - (2 / ρ - 3) := by linarith
  let DG : Data := ⟨_, _, _, hGfix, hAg, by linarith⟩
  refine ⟨DF.lift k, DG.lift k, ?_, ?_, pt k, mem_insert_of_mem _ ⟨k, rfl⟩, ?_⟩
  · -- `f` passes the test
    intro y _
    change DF.liftFun k y = y ∨ y ∈ V ∧ DF.liftFun k y ∈ V
    by_cases hw : y.val ∈ DF.window k
    · by_cases hc : y.val.1 ≤ 1 / DF.B ∨ 1 / DF.A ≤ y.val.1
      · left
        refine Subtype.ext ?_
        rw [DF.val_liftFun_of_mem k hw]
        exact DF.moved_of_not k y.property hw hc
      · right
        push Not at hc
        have hA : DF.A = 3 / 2 / ρ := by change sa - (sa - 3 / 2 / ρ) = _; ring
        have hsmall : ∀ q : InfiniteBroom, q.val ∈ DF.window k → q.val.1 < 1 / DF.A →
            q ∈ V := by
          intro q hq hq1
          apply hρV
          rw [mem_ball, dist_origin, DF.on_segment k q.property hq]
          have h0 := DF.lo_pos.trans hq.1
          have hlt : q.val.1 < ρ := by
            rw [hA] at hq1
            have : 1 / (3 / 2 / ρ) < ρ := by
              rw [one_div_div]
              nlinarith
            linarith
          rw [abs_of_pos h0, abs_of_pos (mul_pos h0 (slope_pos k))]
          refine max_lt (by linarith) ?_
          have := mul_le_of_le_one_right h0.le (slope_le_one k)
          linarith
        refine ⟨hsmall y hw hc.2, hsmall _ ?_ ?_⟩
        · rw [DF.val_liftFun_of_mem k hw]
          exact DF.moved_window k hw
        · rw [DF.val_liftFun_of_mem k hw]
          exact DF.ψ_lt (DF.lo_pos.trans hw.1) hc.2
    · left
      exact DF.liftFun_of_not_mem k hw
  · -- `g` fixes `K`
    intro y hyK
    left
    change DG.liftFun k y = y
    by_cases hw : y.val ∈ DG.window k
    · by_cases hc : y.val.1 ≤ 1 / DG.B ∨ 1 / DG.A ≤ y.val.1
      · refine Subtype.ext ?_
        rw [DG.val_liftFun_of_mem k hw]
        exact DG.moved_of_not k y.property hw hc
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
        rw [DG.on_segment k y.property hw, mul_div_cancel_left₀ _ hpos.ne',
          abs_of_pos (slope_pos k)] at hη'
        linarith
    · exact DG.liftFun_of_not_mem k hw
  · -- the composite sends `pt k` out of `U`
    have hsa0 : 0 < sa := by linarith
    have hw1 : (pt k).val ∈ DF.window k := by
      refine DF.mem_window_of_segment k ?_ ?_ rfl
      · change 1 / (2 * (sa + (sa - 3 / 2 / ρ))) < 1 / sa
        rw [one_div_lt_one_div (by positivity) hsa0]
        linarith
      · change 1 / sa < 1 / 2
        rw [one_div_lt_one_div hsa0 (by norm_num)]
        linarith
    have hf1 : (DF.liftFun k (pt k)).val = ((ρ / 2, ρ / 2 * slope k) : ℝ × ℝ) := by
      rw [DF.val_liftFun_of_mem k hw1]
      have : DF.ψ (pt k).val.1 = ρ / 2 := by
        change (push sa hRf _ hvf (1 / sa)⁻¹)⁻¹ = ρ / 2
        rw [one_div, inv_inv, push_center, add_sub_cancel, inv_div]
      simp only [Data.moved, this]
    have hw2 : (DF.liftFun k (pt k)).val ∈ DG.window k := by
      rw [hf1]
      refine DG.mem_window_of_segment k ?_ (by linarith) rfl
      change 1 / (2 * (2 / ρ + (2 / ρ - 3))) < ρ / 2
      rw [div_lt_iff₀ (by linarith)]
      have : ρ / 2 * (2 * (2 / ρ + (2 / ρ - 3))) = 4 - 3 * ρ := by field_simp; ring
      linarith
    have hg1 : (DG.liftFun k (DF.liftFun k (pt k))).val.1 = 2 / 7 := by
      rw [DG.val_liftFun_of_mem k hw2, hf1]
      change (push (2 / ρ) hRg _ hvg (ρ / 2)⁻¹)⁻¹ = 2 / 7
      rw [inv_div, push_center]
      norm_num
    intro hU
    change DG.liftFun k (DF.liftFun k (pt k)) ∈ ball InfiniteBroom.origin (1 / 4) at hU
    rw [mem_ball, dist_origin, hg1] at hU
    have := (le_max_left _ _).trans_lt hU
    norm_num at this

end TopologyByExample.OpenProblems.Solutions.BroomCompactOpen
