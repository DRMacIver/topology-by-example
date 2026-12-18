/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.MetricSpace.Thickening
public import TopologyByExample.OpenProblems.Resolved.CompactOpenQuestions
public import Mathlib.Analysis.Complex.Circle
import Mathlib.Algebra.EuclideanDomain.Basic
import Mathlib.Algebra.EuclideanDomain.Field
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Order.CompletePartialOrder
import Mathlib.Topology.Algebra.Module.ModuleTopology
import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.CompactOpenQuestionsPart02`

Consolidated from 4 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: BroomCompactOpen.lean
section _Consolidated_001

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
    by simp only [moved, slope, one_div]⟩)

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
  · simp only [moved, D.ψ_of_not h0 h]
  · simp only [moved, D.ψ_of_not h0 h, D.on_segment n hq hw]

open Classical in
/-- The map of the broom reparametrising the `n`-th segment. -/
noncomputable def liftFun (q : InfiniteBroom) : InfiniteBroom :=
  if h : q.val ∈ D.window n then ⟨D.moved n q.val, D.moved_mem n h⟩ else q

theorem val_liftFun_of_mem {q : InfiniteBroom} (h : q.val ∈ D.window n) :
    (D.liftFun n q).val = D.moved n q.val := by
  simp only [liftFun, h, ↓reduceDIte]

theorem liftFun_of_not_mem {q : InfiniteBroom} (h : q.val ∉ D.window n) :
    D.liftFun n q = q := by
  simp only [liftFun, h, ↓reduceDIte]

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
  simp only [ψ, symm, inv_inv, Homeomorph.symm_apply_apply]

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
    · simp only [moved, hs]
    · simp only [moved, hs, D.on_segment n q.property hw]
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
  Or.inl (mem_bristles.2 ⟨k, ⟨hx0, hx1⟩, by simp only [slope, one_div]⟩)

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
  simp only [InfiniteBroom.origin, sub_zero]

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

end
end _Consolidated_001

-- Source: WheelDetachedSpokesCompactOpen.lean
section _Consolidated_002

/-!
# The compact-open homeomorphism group of the wheel with detached spokes

TBE-OP-6015: for the wheel with detached spokes, composition of homeomorphisms is not continuous
for the compact-open topology.

Write `r p` for the Euclidean length of a point `p` of the plane and `p / r p` for its direction.
Given a homeomorphism `φ` of the line fixing every point outside `(A, B)`, `1 / 4 ≤ A`, `B ≤ 1`,
and a sector of directions within `δ` of the direction `uₘ` of a spoke, the map
`p ↦ φ (r p) • (p / r p)` on the sector, the identity elsewhere, restricts to a homeomorphism of
the wheel (`WheelDetachedSpokesCompactOpen.Data.lift`), provided the sector misses the first spoke
and no spoke has its direction at distance exactly `δ` from `uₘ`: every other spoke contains all
the radii in `[1 / 4, 1]`, and the wheel meets the boundary of the sector only at the origin.

Take `x = u₀ / 2`, the inner end of the first spoke, spokes `uₙₖ → u₀`, `L` the point `x` together
with the points `uₙₖ / 2`, and `U` the set of points of length greater than `7 / 16`. Given a
compact set `K` and an open neighbourhood `V` of `x`, containing the points of the wheel within `ε`
of `x`, the compact segment of points `t u₀` with `5 / 16 ≤ t < 1 / 2` misses the wheel, so it has
a neighbourhood missing `K`. On a spoke `uₙₖ` close enough to `u₀`, a first reparametrisation,
moving only points within `ε` of `x`, takes `uₙₖ / 2` to radius `1 / 2 - e`; a second one,
supported in that neighbourhood and therefore fixing `K`, takes it on to radius `13 / 32`, out of
`U` (`CompactOpenPush.not_compactOpenHomeoGroup_of_comp_escape`). A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.WheelDetachedSpokesCompactOpen

open WheelDetachedSpokes CompactOpenPush
open SineCurveCompactOpen (FixedOff fixedOff_push)

/-! ### Length and direction in the plane -/

/-- The Euclidean length of a point of the plane. -/
noncomputable def rad (p : ℝ × ℝ) : ℝ := √(sqNorm p)

theorem continuous_rad : Continuous rad := Real.continuous_sqrt.comp continuous_sqNorm

theorem sqNorm_smul (s : ℝ) (p : ℝ × ℝ) : sqNorm (s • p) = s ^ 2 * sqNorm p := by
  simp only [sqNorm, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  ring

theorem rad_pos {p : ℝ × ℝ} (hp : 0 < sqNorm p) : 0 < rad p := Real.sqrt_pos.2 hp

theorem rad_smul_direction {p : ℝ × ℝ} (hp : 0 < sqNorm p) : rad p • direction p = p := by
  have h := (rad_pos hp).ne'
  ext <;> simp only [direction, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> rw [← rad] <;>
    field_simp

theorem sqNorm_direction {p : ℝ × ℝ} (hp : 0 < sqNorm p) : sqNorm (direction p) = 1 := by
  have h1 : direction p = (rad p)⁻¹ • p := by
    ext <;> simp [direction, rad]
  rw [h1, sqNorm_smul, inv_pow, rad, Real.sq_sqrt hp.le, inv_mul_cancel₀ hp.ne']

theorem rad_smul {s : ℝ} (hs : 0 < s) {u : ℝ × ℝ} (hu : sqNorm u = 1) : rad (s • u) = s := by
  rw [rad, sqNorm_smul, hu, mul_one, Real.sqrt_sq hs.le]

theorem direction_smul {s : ℝ} (hs : 0 < s) {u : ℝ × ℝ} (hu : sqNorm u = 1) :
    direction (s • u) = u := by
  have h := rad_smul hs hu
  rw [rad] at h
  ext <;> simp only [direction, h, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> field_simp

theorem pt_eq_smul (n : ℕ) (t : ℝ) : pt n t = t • dir n := by
  simp only [pt, dir, Prod.smul_mk, smul_eq_mul]

theorem sqNorm_dir (n : ℕ) : sqNorm (dir n) = 1 := by
  simpa only [pt_eq_smul, one_smul, one_pow] using sqNorm_pt n 1

theorem norm_dir_le (n : ℕ) : ‖dir n‖ ≤ 1 := by
  simp only [dir, Prod.norm_def, Real.norm_eq_abs]
  exact max_le (Real.abs_cos_le_one _) (Real.abs_sin_le_one _)

theorem rad_pt {n : ℕ} {t : ℝ} (ht : 0 < t) : rad (pt n t) = t := by
  rw [pt_eq_smul, rad_smul ht (sqNorm_dir n)]

/-- Points `t u₀` with `0 < t < 1 / 2` are not in the wheel. -/
theorem smul_dir_zero_notMem {t : ℝ} (ht0 : 0 < t) (ht : t < 1 / 2) : t • dir 0 ∉ wheel := by
  rintro (h | h)
  · have := congrArg sqNorm h
    rw [sqNorm_smul, sqNorm_dir] at this
    simp only [sqNorm, Prod.fst_zero, Prod.snd_zero] at this
    nlinarith
  · obtain ⟨m, s, ⟨hs, -⟩, he⟩ := mem_iUnion.1 h
    have hs0 : 0 < s := (half_pow_pos m).trans_le hs
    have hd := direction_of_mem_spoke (n := m) ⟨s, ⟨hs, by
      have := congrArg rad he
      rw [rad_pt hs0, rad_smul ht0 (sqNorm_dir 0)] at this
      linarith⟩, he⟩
    rw [direction_smul ht0 (sqNorm_dir 0)] at hd
    have hm : m = 0 := dir_injective hd.symm
    subst hm
    have := congrArg rad he
    rw [rad_pt hs0, rad_smul ht0 (sqNorm_dir 0)] at this
    norm_num at hs
    linarith

/-! ### Radial reparametrisation in a sector -/

/-- A homeomorphism `φ` of the line fixing every point outside `(A, B)`, with `1 / 4 ≤ A` and
`B ≤ 1`, and a sector of directions within `δ` of `uₘ` that misses `u₀` and whose boundary
contains no direction of a spoke. -/
structure Data where
  /-- The homeomorphism of the radii. -/
  φ : ℝ ≃ₜ ℝ
  /-- The left end. -/
  A : ℝ
  /-- The right end. -/
  B : ℝ
  fixed : FixedOff φ A B
  quarter_le : 1 / 4 ≤ A
  le_one : B ≤ 1
  /-- The spoke in the middle of the sector. -/
  m : ℕ
  /-- The width of the sector. -/
  δ : ℝ
  δ_pos : 0 < δ
  generic : ∀ n, dist (dir n) (dir m) ≠ δ
  lt_dist : δ < dist (dir 0) (dir m)

namespace Data

variable (D : Data)

/-- The inverse reparametrisation. -/
noncomputable def symm : Data :=
  ⟨D.φ.symm, D.A, D.B, D.fixed.symm, D.quarter_le, D.le_one, D.m, D.δ, D.δ_pos, D.generic,
    D.lt_dist⟩

theorem symm_symm : D.symm.symm = D := rfl

/-- The open sector. -/
def sector : Set (ℝ × ℝ) := {p | 0 < sqNorm p ∧ dist (direction p) (dir D.m) < D.δ}

theorem isOpen_sector : IsOpen D.sector :=
  continuousOn_direction.isOpen_inter_preimage (isOpen_lt continuous_const continuous_sqNorm)
    (isOpen_lt (continuous_id.dist continuous_const) continuous_const)

open Classical in
/-- The map of the plane. -/
noncomputable def planeFun (p : ℝ × ℝ) : ℝ × ℝ :=
  if p ∈ D.sector then D.φ (rad p) • direction p else p

theorem φ_pos {t : ℝ} (ht : 0 < t) : 0 < D.φ t := by
  rcases le_or_gt t D.A with h | h
  · rw [D.fixed t (Or.inl h)]
    exact ht
  · linarith [D.fixed.gt h, D.quarter_le]

theorem φ_lt {t : ℝ} (ht : t < D.B) : D.φ t < D.B := by
  by_contra! h'
  have h2 : D.φ t = t := D.φ.injective (D.fixed (D.φ t) (Or.inr h'))
  rw [h2] at h'
  linarith

theorem planeFun_of_mem {p : ℝ × ℝ} (hp : p ∈ D.sector) :
    D.planeFun p = D.φ (rad p) • direction p := by
  simp only [planeFun, hp, ↓reduceIte]

theorem planeFun_of_notMem {p : ℝ × ℝ} (hp : p ∉ D.sector) : D.planeFun p = p := by
  simp only [planeFun, hp, ↓reduceIte]

theorem planeFun_props {p : ℝ × ℝ} (hp : p ∈ D.sector) :
    D.planeFun p ∈ D.sector ∧ rad (D.planeFun p) = D.φ (rad p) ∧
      direction (D.planeFun p) = direction p := by
  have hs := D.φ_pos (rad_pos hp.1)
  have hu := sqNorm_direction hp.1
  rw [D.planeFun_of_mem hp, rad_smul hs hu, direction_smul hs hu]
  refine ⟨⟨?_, ?_⟩, rfl, rfl⟩
  · rw [sqNorm_smul, hu]
    positivity
  · rw [direction_smul hs hu]
    exact hp.2

theorem planeFun_of_rad {p : ℝ × ℝ} (h : rad p ≤ D.A ∨ D.B ≤ rad p) : D.planeFun p = p := by
  by_cases hp : p ∈ D.sector
  · rw [D.planeFun_of_mem hp, D.fixed _ h, rad_smul_direction hp.1]
  · exact D.planeFun_of_notMem hp

/-- The map either fixes a point or moves it within the sector, between the radii `A` and `B`. -/
theorem planeFun_eq_or (p : ℝ × ℝ) :
    D.planeFun p = p ∨ (p ∈ D.sector ∧ D.A < rad p ∧ rad p < D.B ∧
      D.planeFun p ∈ D.sector ∧ D.A < rad (D.planeFun p) ∧ rad (D.planeFun p) < D.B) := by
  by_cases h : rad p ≤ D.A ∨ D.B ≤ rad p
  · exact Or.inl (D.planeFun_of_rad h)
  · push Not at h
    by_cases hp : p ∈ D.sector
    · obtain ⟨h1, h2, -⟩ := D.planeFun_props hp
      refine Or.inr ⟨hp, h.1, h.2, h1, ?_, ?_⟩
      · rw [h2]
        exact D.fixed.gt h.1
      · rw [h2]
        exact D.φ_lt h.2
    · exact Or.inl (D.planeFun_of_notMem hp)

theorem symm_planeFun (p : ℝ × ℝ) : D.symm.planeFun (D.planeFun p) = p := by
  by_cases hp : p ∈ D.sector
  · obtain ⟨h1, h2, h3⟩ := D.planeFun_props hp
    rw [D.symm.planeFun_of_mem h1, h2, h3]
    change D.φ.symm (D.φ (rad p)) • direction p = p
    rw [Homeomorph.symm_apply_apply, rad_smul_direction hp.1]
  · rw [D.planeFun_of_notMem hp, D.symm.planeFun_of_notMem hp]

theorem planeFun_smul {s : ℝ} (hs : 0 < s) : D.planeFun (s • dir D.m) = D.φ s • dir D.m := by
  have hu := sqNorm_dir D.m
  have hmem : s • dir D.m ∈ D.sector := by
    refine ⟨by rw [sqNorm_smul, hu]; positivity, ?_⟩
    rw [direction_smul hs hu, dist_self]
    exact D.δ_pos
  rw [D.planeFun_of_mem hmem, rad_smul hs hu, direction_smul hs hu]

theorem mapsTo_wheel : MapsTo D.planeFun wheel wheel := by
  intro p hp
  by_cases hs : p ∈ D.sector
  · obtain ⟨n, hn⟩ := exists_mem_spoke hp hs.1
    obtain ⟨t, ⟨ht, ht1⟩, rfl⟩ := hn
    have ht0 : 0 < t := (half_pow_pos n).trans_le ht
    have hd : direction (pt n t) = dir n := direction_of_mem_spoke ⟨t, ⟨ht, ht1⟩, rfl⟩
    have hn0 : n ≠ 0 := by
      rintro rfl
      have := hs.2
      rw [hd] at this
      exact lt_asymm this D.lt_dist
    have hq : (1 / 2 : ℝ) ^ (n + 1) ≤ 1 / 4 := by
      calc (1 / 2 : ℝ) ^ (n + 1) ≤ (1 / 2) ^ 2 :=
            pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
        _ = 1 / 4 := by norm_num
    have hφ : D.φ t ∈ Icc ((1 / 2 : ℝ) ^ (n + 1)) 1 := by
      by_cases h : t ≤ D.A ∨ D.B ≤ t
      · rw [D.fixed t h]
        exact ⟨ht, ht1⟩
      · push Not at h
        exact ⟨by linarith [D.fixed.gt h.1, D.quarter_le], by linarith [D.φ_lt h.2, D.le_one]⟩
    rw [D.planeFun_of_mem hs, hd, rad_pt ht0, ← pt_eq_smul]
    exact Or.inr (mem_iUnion.2 ⟨n, _, hφ, rfl⟩)
  · rw [D.planeFun_of_notMem hs]
    exact hp

theorem continuousAt_planeFun {p : ℝ × ℝ} (hp : p ∈ wheel) : ContinuousAt D.planeFun p := by
  by_cases hs : p ∈ D.sector
  · have hc : ContinuousAt (fun q ↦ D.φ (rad q) • direction q) p :=
      ((D.φ.continuous.comp continuous_rad).continuousAt).smul
        (continuousOn_direction.continuousAt
          ((isOpen_lt continuous_const continuous_sqNorm).mem_nhds hs.1))
    refine hc.congr ?_
    filter_upwards [D.isOpen_sector.mem_nhds hs] with q hq
    exact (D.planeFun_of_mem hq).symm
  · by_cases h0 : 0 < sqNorm p
    · obtain ⟨n, hn⟩ := exists_mem_spoke hp h0
      have hd := direction_of_mem_spoke hn
      have hgt : D.δ < dist (direction p) (dir D.m) := by
        rw [hd]
        refine lt_of_le_of_ne ?_ (D.generic n).symm
        by_contra! h
        exact hs ⟨h0, hd ▸ h⟩
      have ho : IsOpen ({q : ℝ × ℝ | 0 < sqNorm q} ∩
          direction ⁻¹' {u | D.δ < dist u (dir D.m)}) :=
        continuousOn_direction.isOpen_inter_preimage
          (isOpen_lt continuous_const continuous_sqNorm)
          (isOpen_lt continuous_const (continuous_id.dist continuous_const))
      refine continuousAt_id.congr ?_
      filter_upwards [ho.mem_nhds ⟨h0, hgt⟩] with q hq
      refine (D.planeFun_of_notMem fun hq' ↦ ?_).symm
      exact lt_asymm hq.2 hq'.2
    · have hp0 : rad p < D.A := by
        have : sqNorm p = 0 := le_antisymm (not_lt.1 h0)
          (by unfold sqNorm; positivity)
        rw [rad, this, Real.sqrt_zero]
        linarith [D.quarter_le]
      refine continuousAt_id.congr ?_
      filter_upwards [(isOpen_lt continuous_rad continuous_const).mem_nhds hp0] with q hq
      exact (D.planeFun_of_rad (Or.inl (le_of_lt hq))).symm

/-- The map of the wheel. -/
noncomputable def liftFun (z : WheelDetachedSpokes) : WheelDetachedSpokes :=
  ⟨D.planeFun z, D.mapsTo_wheel z.property⟩

theorem continuous_liftFun : Continuous D.liftFun :=
  Continuous.subtype_mk (continuous_iff_continuousAt.2 fun z ↦
    (D.continuousAt_planeFun z.property).comp continuous_subtypeVal.continuousAt) _

/-- The homeomorphism of the wheel. -/
noncomputable def lift : WheelDetachedSpokes ≃ₜ WheelDetachedSpokes where
  toFun := D.liftFun
  invFun := D.symm.liftFun
  left_inv z := Subtype.ext (D.symm_planeFun z)
  right_inv z := Subtype.ext (D.symm.symm_planeFun z)
  continuous_toFun := D.continuous_liftFun
  continuous_invFun := D.symm.continuous_liftFun

theorem val_lift (z : WheelDetachedSpokes) : (D.lift z : ℝ × ℝ) = D.planeFun z := rfl

/-- A point of the sector of length at most `1` is within `δ + |r p - s|` of `s uₘ`. -/
theorem dist_le {p : ℝ × ℝ} (hp : p ∈ D.sector) (h1 : rad p ≤ 1) (s : ℝ) :
    dist p (s • dir D.m) ≤ D.δ + |rad p - s| := by
  have h0 := (rad_pos hp.1).le
  calc dist p (s • dir D.m)
      ≤ dist p (rad p • dir D.m) + dist (rad p • dir D.m) (s • dir D.m) := dist_triangle _ _ _
    _ ≤ D.δ + |rad p - s| := by
        gcongr
        · nth_rw 1 [← rad_smul_direction hp.1]
          rw [dist_smul₀, Real.norm_of_nonneg h0]
          calc rad p * dist (direction p) (dir D.m) ≤ 1 * D.δ := by
                gcongr
                exact hp.2.le
            _ = D.δ := one_mul _
        · rw [dist_eq_norm, ← sub_smul, norm_smul, Real.norm_eq_abs]
          exact mul_le_of_le_one_right (abs_nonneg _) (norm_dir_le _)

end Data

/-! ### The main argument -/

theorem pt_one (n : ℕ) : pt n 1 = dir n := by simp only [pt_eq_smul, one_smul]

theorem half_mem (m : ℕ) : (1 / 2 : ℝ) ∈ Icc ((1 / 2 : ℝ) ^ (m + 1)) 1 := by
  refine ⟨?_, by norm_num⟩
  have := pow_le_pow_of_le_one (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)
    (by omega : 1 ≤ m + 1)
  simpa only [one_div, inv_pow, ge_iff_le, pow_one] using this

/-- TBE-OP-6015: composition of homeomorphisms of the wheel with detached spokes is not
continuous for the compact-open topology. -/
theorem op6015 : ¬ CompactOpenQuestions.CompactOpenGroupWheelDetachedSpokes := by
  change ¬ CompactOpenHomeoGroup WheelDetachedSpokes
  -- spokes approaching the first spoke
  have hseq : ∀ k : ℕ, ∃ m, 1 ≤ m ∧ dist (dir m) (dir 0) < 1 / ((k : ℝ) + 1) := fun k ↦ by
    obtain ⟨m, hm, h⟩ := exists_ge_dist_lt 0 1 zero_le_one le_rfl
      (ε := 1 / ((k : ℝ) + 1)) (by positivity)
    exact ⟨m, hm, by simpa only [one_div, pt_one] using h⟩
  choose n hn1 hnd using hseq
  set x : WheelDetachedSpokes := ptW 0 (1 / 2) (half_mem 0) with hx
  have hxv : (x : ℝ × ℝ) = (1 / 2 : ℝ) • dir 0 := pt_eq_smul _ _
  let a : ℕ → WheelDetachedSpokes := fun k ↦ ptW (n k) (1 / 2) (half_mem (n k))
  have hav : ∀ k, (a k : ℝ × ℝ) = (1 / 2 : ℝ) • dir (n k) := fun k ↦ pt_eq_smul _ _
  have hdist : ∀ k, dist (a k) x ≤ 1 / ((k : ℝ) + 1) := fun k ↦ by
    change dist (a k : ℝ × ℝ) x ≤ _
    rw [hav, hxv, dist_smul₀, Real.norm_of_nonneg (by norm_num)]
    linarith [hnd k, dist_nonneg (x := dir (n k)) (y := dir 0)]
  have ha : Tendsto a atTop (𝓝 x) :=
    tendsto_iff_dist_tendsto_zero.2 (squeeze_zero (fun _ ↦ dist_nonneg) hdist
      tendsto_one_div_add_atTop_nhds_zero_nat)
  let U : Set WheelDetachedSpokes := {z | 7 / 16 < rad z}
  have hU : IsOpen U := isOpen_lt continuous_const (continuous_rad.comp continuous_subtypeVal)
  have hLU : insert x (range a) ⊆ U := by
    rintro _ (rfl | ⟨k, rfl⟩)
    · change 7 / 16 < rad (x : ℝ × ℝ)
      rw [hxv, rad_smul (by norm_num) (sqNorm_dir 0)]
      norm_num
    · change 7 / 16 < rad (a k : ℝ × ℝ)
      rw [hav, rad_smul (by norm_num) (sqNorm_dir _)]
      norm_num
  refine not_compactOpenHomeoGroup_of_comp_escape x ha.isCompact_insert_range hU hLU ?_
  intro K V hK hV hxV
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV x hxV
  set e := min ε (1 / 16) / 8 with he_def
  have he : 0 < e := by positivity
  have heε : e ≤ ε / 8 := by
    have := min_le_left ε (1 / 16)
    rw [he_def]
    linarith
  have he16 : e ≤ 1 / 128 := by
    have := min_le_right ε (1 / 16)
    rw [he_def]
    linarith
  -- the segment of points `t u₀`, `5 / 16 ≤ t ≤ 1 / 2 - e / 2`, has a neighbourhood missing `K`
  set S := (fun t : ℝ ↦ t • dir 0) '' Icc (5 / 16) (1 / 2 - e / 2) with hS
  have hSc : IsCompact S := isCompact_Icc.image (by fun_prop)
  have hKc : IsClosed (Subtype.val '' K) := (hK.image continuous_subtypeVal).isClosed
  have hdisj : Disjoint S (Subtype.val '' K) := by
    rw [Set.disjoint_left]
    rintro _ ⟨t, ⟨ht1, ht2⟩, rfl⟩ ⟨y, -, hy⟩
    have hw : t • dir 0 ∈ wheel := by
      simp only at hy
      rw [← hy]
      exact y.property
    exact smul_dir_zero_notMem (t := t) (by linarith) (by linarith) hw
  obtain ⟨δ1, hδ1, hth⟩ := hdisj.exists_thickenings hSc hKc
  -- the spoke
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (lt_min (half_pos hδ1) (by positivity : 0 < ε / 8))
  have hdk : dist (dir 0) (dir (n k)) < min (δ1 / 2) (ε / 8) := by
    rw [dist_comm]
    exact (hnd k).trans hk
  have hdk1 := hdk.trans_le (min_le_left _ _)
  have hdk2 := hdk.trans_le (min_le_right _ _)
  have hdk0 : 0 < dist (dir 0) (dir (n k)) :=
    dist_pos.2 fun h ↦ by have := dir_injective h; have := hn1 k; omega
  obtain ⟨δ, hδS, hδ⟩ := ((countable_range fun j ↦ dist (dir j) (dir (n k))).dense_compl ℝ)
    |>.exists_between (half_lt_self hdk0)
  have hgen : ∀ j, dist (dir j) (dir (n k)) ≠ δ := fun j h ↦ hδS ⟨j, h⟩
  have hδ0 : 0 < δ := (half_pos hdk0).trans hδ.1
  -- the first reparametrisation, near `x`
  have hRf : 0 < 2 * e := by positivity
  have hvf : ‖e‖ < 2 * e := by rw [Real.norm_of_nonneg he.le]; linarith
  let DF : Data := ⟨_, _, _, (fixedOff_push (1 / 2 - e) hRf e hvf).symm, by linarith,
    by linarith, n k, δ, hδ0, hgen, hδ.2⟩
  -- the second reparametrisation, along the segment
  have hRg : 0 < 3 / 32 - e / 2 := by linarith
  have hvg : ‖3 / 32 - e‖ < 3 / 32 - e / 2 := by
    rw [Real.norm_of_nonneg (by linarith)]
    linarith
  let DG : Data := ⟨_, _, _, (fixedOff_push (13 / 32) hRg _ hvg).symm, by linarith,
    by linarith, n k, δ, hδ0, hgen, hδ.2⟩
  refine ⟨DF.lift, DG.lift, ?_, ?_, a k, mem_insert_of_mem _ ⟨k, rfl⟩, ?_⟩
  · -- `f` passes the test
    have hnear : ∀ p : WheelDetachedSpokes, (p : ℝ × ℝ) ∈ DF.sector →
        DF.A < rad p → rad p < DF.B → p ∈ V := by
      intro p hp hA hB
      have hA' : DF.A = 1 / 2 - e - 2 * e := rfl
      have hB' : DF.B = 1 / 2 - e + 2 * e := rfl
      refine hball ?_
      rw [mem_ball]
      change dist (p : ℝ × ℝ) x < ε
      have h1 := DF.dist_le hp (by linarith) (1 / 2)
      have h2 : dist ((1 / 2 : ℝ) • dir (n k)) (x : ℝ × ℝ) ≤ dist (dir 0) (dir (n k)) := by
        rw [hxv, dist_smul₀, Real.norm_of_nonneg (by norm_num), dist_comm]
        linarith [dist_nonneg (x := dir 0) (y := dir (n k))]
      have h3 : |rad p - 1 / 2| ≤ 3 * e := abs_le.2 ⟨by linarith, by linarith⟩
      have h4 : DF.δ = δ := rfl
      have := dist_triangle (p : ℝ × ℝ) ((1 / 2 : ℝ) • dir (n k)) x
      linarith [hδ.2]
    intro y _
    rcases DF.planeFun_eq_or y with h | ⟨hs, hA, hB, hs', hA', hB'⟩
    · exact Or.inl (Subtype.ext h)
    · exact Or.inr ⟨hnear y hs hA hB, hnear (DF.lift y) hs' hA' hB'⟩
  · -- `g` fixes `K`
    intro y hyK
    left
    rcases DG.planeFun_eq_or y with h | ⟨hs, hA, hB, -⟩
    · exact Subtype.ext h
    · exfalso
      have hA' : DG.A = 13 / 32 - (3 / 32 - e / 2) := rfl
      have hB' : DG.B = 13 / 32 + (3 / 32 - e / 2) := rfl
      set t := rad (y : ℝ × ℝ)
      have h1 := DG.dist_le hs (by linarith) t
      rw [sub_self, abs_zero, add_zero] at h1
      have h2 : dist (t • dir (n k)) (t • dir 0) ≤ dist (dir 0) (dir (n k)) := by
        rw [dist_smul₀, Real.norm_of_nonneg (by linarith), dist_comm]
        exact mul_le_of_le_one_left dist_nonneg (by linarith)
      have h4 : DG.δ = δ := rfl
      have hy1 : (y : ℝ × ℝ) ∈ thickening δ1 S := mem_thickening_iff.2
        ⟨t • dir 0, ⟨t, ⟨by linarith, by linarith⟩, rfl⟩, by
          linarith [dist_triangle (y : ℝ × ℝ) (t • dir (n k)) (t • dir 0), hδ.2]⟩
      exact Set.disjoint_left.1 hth hy1 (self_subset_thickening hδ1 _ ⟨y, hyK, rfl⟩)
  · -- the composite sends `a k` out of `U`
    have hf : (DF.lift (a k) : ℝ × ℝ) = (1 / 2 - e) • dir (n k) := by
      rw [DF.val_lift, hav, DF.planeFun_smul (by norm_num)]
      congr 1
      change (push (1 / 2 - e) hRf e hvf).symm (1 / 2) = 1 / 2 - e
      rw [Homeomorph.symm_apply_eq, push_center]
      ring
    have hg : (DG.lift (DF.lift (a k)) : ℝ × ℝ) = (13 / 32 : ℝ) • dir (n k) := by
      rw [DG.val_lift, hf, DG.planeFun_smul (by linarith)]
      congr 1
      change (push (13 / 32) hRg _ hvg).symm (1 / 2 - e) = 13 / 32
      rw [Homeomorph.symm_apply_eq, push_center]
      ring
    intro hUk
    change 7 / 16 < rad (DG.lift (DF.lift (a k)) : ℝ × ℝ) at hUk
    rw [hg, rad_smul (by norm_num) (sqNorm_dir _)] at hUk
    norm_num at hUk

end TopologyByExample.OpenProblems.Solutions.WheelDetachedSpokesCompactOpen

end
end _Consolidated_002

-- Source: WheelWithoutHubCompactOpen.lean
section _Consolidated_003

/-!
# The compact-open homeomorphism group of the wheel without its hub

TBE-OP-6016: for the wheel without its hub, composition of homeomorphisms is not continuous for
the compact-open topology.

Each open spoke `{r u : 0 < r < 1}` is open, so a reparametrisation of the radius along one spoke,
supported in a compact interval of `(0, 1)`, is a homeomorphism of the wheel
(`WheelWithoutHubCompactOpen.Data.lift`). Take `x = 1` on the rim, directions `u k → 1` with
`u k ≠ 1`, `L` the point `x` together with the points of radius `1 - 1 / (k + 4)` on the spokes
`u k`, and `U` the set of points of modulus greater than `1 / 2`. Given a compact set `K` and an
open neighbourhood `V` of `x`, which contains the points of the wheel within some Euclidean
distance `ε` of `1`, finitely many spokes cover the part of `K` of modulus at most `1 - ε / 8`.
On a spoke `u k` close to `1` and outside that finite family, a first reparametrisation, moving
only points near the rim and so inside `V`, takes the point of `L` to radius `1 - ε / 4`; a second
one, supported in radii below `1 - ε / 8` and therefore fixing `K`, takes it on to radius `1 / 2`,
out of `U` (`CompactOpenPush.not_compactOpenHomeoGroup_of_comp_escape`). A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.WheelWithoutHubCompactOpen

open WheelWithoutHub CompactOpenPush SineCurveCompactOpen

/-! ### Spokes -/

/-- The open spoke in direction `u`. -/
def spoke (u : Circle) : Set WheelWithoutHub := radialInterval u 0 1

theorem isOpen_spoke (u : Circle) : IsOpen (spoke u) :=
  isOpen_radialInterval (by simp only [Circle.norm_coe]) le_rfl le_rfl

theorem val_of_mem_spoke {u : Circle} {z : WheelWithoutHub} (hz : z ∈ spoke u) :
    val z = ‖val z‖ • (u : ℂ) := by
  have hrec : ‖val z‖ • (direction z : ℂ) = val z := congrArg val (radius_direction z)
  rw [← direction_of_mem_radialInterval hz]
  exact hrec.symm

theorem norm_lt_one_of_mem_spoke {u : Circle} {z : WheelWithoutHub} (hz : z ∈ spoke u) :
    ‖val z‖ < 1 := by
  obtain ⟨r, hr, hr1, he⟩ := hz
  rw [he, norm_smul, Real.norm_eq_abs, abs_of_pos hr, Circle.norm_coe, mul_one]
  exact hr1

theorem mem_spoke_direction {z : WheelWithoutHub} (hz : ‖val z‖ < 1) :
    z ∈ spoke (direction z) :=
  ⟨‖val z‖, z.property.1, hz, (congrArg val (radius_direction z)).symm⟩

theorem eq_of_mem_spoke {u v : Circle} {z : WheelWithoutHub} (hu : z ∈ spoke u)
    (hv : z ∈ spoke v) : u = v :=
  (direction_of_mem_radialInterval hu).symm.trans (direction_of_mem_radialInterval hv)

/-- A point on a spoke is at Euclidean distance at most `(1 - r) + ‖u - 1‖` from `1`. -/
theorem norm_sub_one_le {u : Circle} {z : WheelWithoutHub} (hz : z ∈ spoke u) :
    ‖val z - 1‖ ≤ (1 - ‖val z‖) + ‖(u : ℂ) - 1‖ := by
  have h1 := norm_lt_one_of_mem_spoke hz
  calc ‖val z - 1‖ = ‖(‖val z‖ - 1) • (u : ℂ) + ((u : ℂ) - 1)‖ := by
        congr 1
        rw [sub_smul, one_smul, ← val_of_mem_spoke hz]
        abel
    _ ≤ ‖(‖val z‖ - 1) • (u : ℂ)‖ + ‖(u : ℂ) - 1‖ := norm_add_le _ _
    _ = (1 - ‖val z‖) + ‖(u : ℂ) - 1‖ := by
        rw [norm_smul, Circle.norm_coe, mul_one, Real.norm_eq_abs, abs_of_neg (by linarith)]
        ring

/-- The point of radius `r` in direction `u`. -/
noncomputable def pt (u : Circle) (r : ℝ) (h0 : 0 < r) (h1 : r ≤ 1) : WheelWithoutHub :=
  radius u ⟨r, h0, h1⟩

theorem val_pt (u : Circle) {r : ℝ} (h0 : 0 < r) (h1 : r ≤ 1) :
    val (pt u r h0 h1) = r • (u : ℂ) := rfl

theorem norm_pt (u : Circle) {r : ℝ} (h0 : 0 < r) (h1 : r ≤ 1) : ‖val (pt u r h0 h1)‖ = r := by
  rw [val_pt, norm_smul, Real.norm_eq_abs, abs_of_pos h0, Circle.norm_coe, mul_one]

theorem pt_mem_spoke (u : Circle) {r : ℝ} (h0 : 0 < r) (h1 : r < 1) :
    pt u r h0 h1.le ∈ spoke u :=
  ⟨r, h0, h1, rfl⟩

/-! ### Reparametrising one spoke -/

/-- A homeomorphism of the line fixing every point outside `(A, B)`, `0 < A < B < 1`. -/
structure Data where
  /-- The homeomorphism. -/
  φ : ℝ ≃ₜ ℝ
  /-- The left end. -/
  A : ℝ
  /-- The right end. -/
  B : ℝ
  fixed : FixedOff φ A B
  pos : 0 < A
  lt : A < B
  lt_one : B < 1

namespace Data

variable (D : Data) (u : Circle)

/-- The inverse homeomorphism. -/
noncomputable def symm : Data := ⟨D.φ.symm, D.A, D.B, D.fixed.symm, D.pos, D.lt, D.lt_one⟩

theorem symm_symm : D.symm.symm = D := rfl

theorem φ_lt {t : ℝ} (ht : t < D.B) : D.φ t < D.B := by
  by_contra! h'
  have h2 : D.φ t = t := D.φ.injective (D.fixed (D.φ t) (Or.inr h'))
  rw [h2] at h'
  linarith

theorem φ_mem {t : ℝ} (h0 : 0 < t) (h1 : t < 1) : 0 < D.φ t ∧ D.φ t < 1 := by
  rcases le_or_gt t D.A with h | h
  · rw [D.fixed t (Or.inl h)]
    exact ⟨h0, h1⟩
  · rcases le_or_gt D.B t with h' | h'
    · rw [D.fixed t (Or.inr h')]
      exact ⟨h0, h1⟩
    · exact ⟨D.pos.trans (D.fixed.gt h), (D.φ_lt h').trans D.lt_one⟩

open Classical in
/-- The map of the wheel reparametrising the spoke in direction `u`. -/
noncomputable def liftFun (z : WheelWithoutHub) : WheelWithoutHub :=
  if hz : z ∈ spoke u then
    pt u (D.φ ‖val z‖) (D.φ_mem z.property.1 (norm_lt_one_of_mem_spoke hz)).1
      (D.φ_mem z.property.1 (norm_lt_one_of_mem_spoke hz)).2.le
  else z

variable {u}

theorem val_liftFun_of_mem {z : WheelWithoutHub} (hz : z ∈ spoke u) :
    val (D.liftFun u z) = D.φ ‖val z‖ • (u : ℂ) := by
  rw [liftFun, dite_eq_left hz]
  rfl

theorem liftFun_of_not_mem {z : WheelWithoutHub} (hz : z ∉ spoke u) : D.liftFun u z = z := by
  rw [liftFun, dite_eq_right hz]

theorem liftFun_mem_spoke {z : WheelWithoutHub} (hz : z ∈ spoke u) :
    D.liftFun u z ∈ spoke u := by
  have h := D.φ_mem z.property.1 (norm_lt_one_of_mem_spoke hz)
  exact ⟨_, h.1, h.2, D.val_liftFun_of_mem hz⟩

theorem norm_liftFun_of_mem {z : WheelWithoutHub} (hz : z ∈ spoke u) :
    ‖val (D.liftFun u z)‖ = D.φ ‖val z‖ := by
  rw [D.val_liftFun_of_mem hz, norm_smul, Real.norm_eq_abs,
    abs_of_pos (show 0 < D.φ ‖val z‖ from (D.φ_mem z.property.1 (norm_lt_one_of_mem_spoke hz)).1),
    Circle.norm_coe, mul_one]

theorem liftFun_of_le {z : WheelWithoutHub} (h : ‖val z‖ ≤ D.A ∨ D.B ≤ ‖val z‖) :
    D.liftFun u z = z := by
  by_cases hz : z ∈ spoke u
  · apply val_injective
    rw [D.val_liftFun_of_mem hz, D.fixed _ h]
    exact (val_of_mem_spoke hz).symm
  · exact D.liftFun_of_not_mem hz

/-- The map either fixes a point or moves it within the spoke, between the radii `A` and `B`. -/
theorem liftFun_eq_or (z : WheelWithoutHub) :
    D.liftFun u z = z ∨ (z ∈ spoke u ∧ D.A < ‖val z‖ ∧ ‖val z‖ < D.B ∧
      D.liftFun u z ∈ spoke u ∧ D.A < ‖val (D.liftFun u z)‖) := by
  by_cases h : ‖val z‖ ≤ D.A ∨ D.B ≤ ‖val z‖
  · exact Or.inl (D.liftFun_of_le h)
  · push Not at h
    by_cases hz : z ∈ spoke u
    · refine Or.inr ⟨hz, h.1, h.2, D.liftFun_mem_spoke hz, ?_⟩
      rw [D.norm_liftFun_of_mem hz]
      exact D.fixed.gt h.1
    · exact Or.inl (D.liftFun_of_not_mem hz)

variable (u)

/-- The closed set where the map may move points. -/
def core : Set WheelWithoutHub := {z | direction z = u ∧ D.A ≤ ‖val z‖ ∧ ‖val z‖ ≤ D.B}

theorem isClosed_core : IsClosed (D.core u) :=
  (isClosed_eq continuous_direction continuous_const).inter
    ((isClosed_le continuous_const continuous_val.norm).inter
      (isClosed_le continuous_val.norm continuous_const))

theorem core_subset : D.core u ⊆ spoke u := by
  rintro z ⟨hd, -, hB⟩
  have := mem_spoke_direction (hB.trans_lt D.lt_one)
  rwa [hd] at this

theorem liftFun_of_not_core {z : WheelWithoutHub} (h : z ∉ D.core u) : D.liftFun u z = z := by
  by_cases hz : z ∈ spoke u
  · apply D.liftFun_of_le
    by_contra! hc
    exact h ⟨direction_of_mem_radialInterval hz, hc.1.le, hc.2.le⟩
  · exact D.liftFun_of_not_mem hz

theorem continuousOn_liftFun : ContinuousOn (D.liftFun u) (spoke u) := by
  rw [continuousOn_iff_continuous_domRestrict]
  have hc : Continuous fun z : spoke u ↦ pt u (D.φ ‖val z.val‖)
      (D.φ_mem z.val.property.1 (norm_lt_one_of_mem_spoke z.property)).1
      (D.φ_mem z.val.property.1 (norm_lt_one_of_mem_spoke z.property)).2.le :=
    (continuous_radius u).comp (Continuous.subtype_mk
      (D.φ.continuous.comp (continuous_val.norm.comp continuous_subtypeVal)) _)
  refine hc.congr fun z ↦ ?_
  change _ = D.liftFun u z.val
  rw [liftFun, dite_eq_left z.property]

theorem continuous_liftFun : Continuous (D.liftFun u) := by
  refine continuous_iff_continuousAt.2 fun z ↦ ?_
  by_cases hc : z ∈ D.core u
  · exact (D.continuousOn_liftFun u).continuousAt
      ((isOpen_spoke u).mem_nhds (D.core_subset u hc))
  · refine continuousAt_id.congr ?_
    filter_upwards [(D.isClosed_core u).isOpen_compl.mem_nhds hc] with w hw
    exact (D.liftFun_of_not_core u hw).symm

theorem symm_liftFun_liftFun (z : WheelWithoutHub) : D.symm.liftFun u (D.liftFun u z) = z := by
  by_cases hz : z ∈ spoke u
  · apply val_injective
    rw [D.symm.val_liftFun_of_mem (D.liftFun_mem_spoke hz), D.norm_liftFun_of_mem hz]
    change D.φ.symm (D.φ ‖val z‖) • (u : ℂ) = val z
    rw [Homeomorph.symm_apply_apply]
    exact (val_of_mem_spoke hz).symm
  · rw [D.liftFun_of_not_mem hz, D.symm.liftFun_of_not_mem hz]

/-- The homeomorphism of the wheel reparametrising the spoke in direction `u`. -/
noncomputable def lift : WheelWithoutHub ≃ₜ WheelWithoutHub where
  toFun := D.liftFun u
  invFun := D.symm.liftFun u
  left_inv := D.symm_liftFun_liftFun u
  right_inv := D.symm.symm_liftFun_liftFun u
  continuous_toFun := D.continuous_liftFun u
  continuous_invFun := D.symm.continuous_liftFun u

end Data

/-! ### The main argument -/

theorem tendsto_one_div_add {c : ℝ} :
    Tendsto (fun k : ℕ ↦ 1 / ((k : ℝ) + c)) atTop (𝓝 0) :=
  (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds).inv_tendsto_atTop.congr
    fun _ ↦ (one_div _).symm

/-- The directions of the spokes carrying the points of `L`. -/
noncomputable def dir (k : ℕ) : Circle := Circle.exp (1 / ((k : ℝ) + 2))

theorem dir_ne_one (k : ℕ) : dir k ≠ 1 := by
  intro h
  have h1 : ((dir k : Circle) : ℂ).im = 0 := by rw [h]; simp only [Circle.coe_one, Complex.one_im]
  rw [dir, Circle.coe_exp, Complex.exp_ofReal_mul_I_im] at h1
  have hk := k.cast_nonneg (α := ℝ)
  have : 0 < Real.sin (1 / ((k : ℝ) + 2)) := Real.sin_pos_of_pos_of_lt_pi (by positivity) (by
    have := Real.pi_gt_three
    rw [div_lt_iff₀ (by positivity)]
    nlinarith)
  linarith

theorem tendsto_dir : Tendsto (fun k ↦ ((dir k : Circle) : ℂ)) atTop (𝓝 1) := by
  have h : Tendsto dir atTop (𝓝 1) := by
    rw [← Circle.exp_zero]
    exact (Circle.exp.continuous.tendsto 0).comp tendsto_one_div_add
  exact (continuous_subtypeVal.tendsto 1).comp h

/-- TBE-OP-6016: composition of homeomorphisms of the wheel without its hub is not continuous
for the compact-open topology. -/
theorem op6016 : ¬ CompactOpenQuestions.CompactOpenGroupWheelWithoutHub := by
  change ¬ CompactOpenHomeoGroup WheelWithoutHub
  set x : WheelWithoutHub := rim 1 with hx
  have hx1 : val x = 1 := by
    change ((1 : ℝ) • ((1 : Circle) : ℂ)) = 1
    simp only [Circle.coe_one, one_smul]
  have hxn : ‖val x‖ = 1 := by rw [hx1, norm_one]
  set d : ℕ → ℝ := fun k ↦ 1 / ((k : ℝ) + 4) with hd
  have hd0 : ∀ k, 0 < d k := fun k ↦ by positivity
  have hd1 : ∀ k, d k ≤ 1 / 4 := fun k ↦ by
    rw [hd]
    exact one_div_le_one_div_of_le (by norm_num) (by linarith [k.cast_nonneg (α := ℝ)])
  have hr0 : ∀ k, 0 < 1 - d k := fun k ↦ by linarith [hd1 k]
  have hr1 : ∀ k, 1 - d k < 1 := fun k ↦ by linarith [hd0 k]
  let p : ℕ → WheelWithoutHub := fun k ↦ pt (dir k) (1 - d k) (hr0 k) (hr1 k).le
  have hp : Tendsto p atTop (𝓝 x) := by
    rw [_root_.tendsto_nhds]
    intro s hs hxs
    obtain ⟨W, hW, hxW, hWs⟩ := exists_euclidean_nhds_of_rim hs x hxn hxs
    have hv : Tendsto (fun k ↦ val (p k)) atTop (𝓝 (val x)) := by
      rw [hx1]
      have h1 : Tendsto (fun k ↦ 1 - d k) atTop (𝓝 1) := by
        have h := (tendsto_const_nhds (x := (1 : ℝ))).sub (tendsto_one_div_add (c := 4))
        rw [sub_zero] at h
        exact h
      have h := h1.smul tendsto_dir
      rw [one_smul] at h
      exact h
    exact mem_of_superset (hv (hW.mem_nhds hxW)) fun k hk ↦ hWs hk
  let U : Set WheelWithoutHub := {z | 1 / 2 < ‖val z‖}
  have hU : IsOpen U := isOpen_lt continuous_const continuous_val.norm
  have hLU : insert x (range p) ⊆ U := by
    rintro _ (rfl | ⟨k, rfl⟩)
    · change 1 / 2 < ‖val x‖
      rw [hxn]
      norm_num
    · change 1 / 2 < ‖val (pt (dir k) (1 - d k) (hr0 k) (hr1 k).le)‖
      rw [norm_pt]
      linarith [hd1 k]
  refine not_compactOpenHomeoGroup_of_comp_escape x hp.isCompact_insert_range hU hLU ?_
  intro K V hK hV hxV
  obtain ⟨W, hW, hxW, hWV⟩ := exists_euclidean_nhds_of_rim hV x hxn hxV
  rw [hx1] at hxW
  obtain ⟨ε0, hε0, hball⟩ := Metric.isOpen_iff.1 hW 1 hxW
  obtain ⟨ε, hε, hε2, hεε0⟩ : ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 2 ∧ ε ≤ ε0 :=
    ⟨min ε0 (1 / 2), lt_min hε0 (by norm_num), min_le_right _ _, min_le_left _ _⟩
  have hnear : ∀ z : WheelWithoutHub, ‖val z - 1‖ < ε → z ∈ V := fun z hz ↦
    hWV (hball (by rw [mem_ball, dist_eq_norm]; linarith))
  -- the part of `K` away from the rim lies in finitely many spokes
  let K' := K ∩ {z : WheelWithoutHub | ‖val z‖ ≤ 1 - ε / 8}
  have hK' : IsCompact K' := hK.inter_right (isClosed_le continuous_val.norm continuous_const)
  obtain ⟨F, hF⟩ := hK'.elim_finite_subcover (fun v : Circle ↦ spoke v) isOpen_spoke
    fun z hz ↦ mem_iUnion.2 ⟨direction z, mem_spoke_direction (by
      have : ‖val z‖ ≤ 1 - ε / 8 := hz.2
      linarith)⟩
  -- the spoke
  have e1 : ∀ᶠ k in atTop, ‖((dir k : Circle) : ℂ) - 1‖ < ε / 2 := by
    filter_upwards [tendsto_dir.eventually (ball_mem_nhds 1 (half_pos hε))] with k hk
    simpa only [dist_eq_norm] using hk
  have e2 : ∀ᶠ k in atTop, dir k ∉ F := by
    have : ∀ v ∈ F, ∀ᶠ k in atTop, dir k ≠ v := fun v _ ↦ by
      by_cases hv : v = 1
      · exact Eventually.of_forall fun k ↦ hv ▸ dir_ne_one k
      · have h : Tendsto dir atTop (𝓝 1) := by
          rw [← Circle.exp_zero]
          exact (Circle.exp.continuous.tendsto 0).comp tendsto_one_div_add
        exact h.eventually_ne (Ne.symm hv)
    filter_upwards [(eventually_all_finset F).2 this] with k hk hkF
    exact hk _ hkF rfl
  have e3 : ∀ᶠ k in atTop, d k < ε / 16 :=
    tendsto_one_div_add.eventually (eventually_lt_nhds (by positivity))
  obtain ⟨k, hk1, hk2, hk3⟩ := (e1.and (e2.and e3)).exists
  have hdk := hd0 k
  -- the first reparametrisation, near the rim
  have hRf : 0 < ε / 4 - d k / 2 := by linarith
  have hvf : ‖(1 - d k) - (1 - ε / 4)‖ < ε / 4 - d k / 2 := by
    rw [Real.norm_eq_abs, abs_of_pos (by linarith)]
    linarith
  let DF : Data := ⟨_, _, _, (fixedOff_push (1 - ε / 4) hRf _ hvf).symm, by linarith,
    by linarith, by linarith⟩
  -- the second reparametrisation, away from the rim
  have hRg : 0 < 1 / 2 - ε / 8 := by linarith
  have hvg : ‖(1 - ε / 4) - 1 / 2‖ < 1 / 2 - ε / 8 := by
    rw [Real.norm_eq_abs, abs_of_pos (by linarith)]
    linarith
  let DG : Data := ⟨_, _, _, (fixedOff_push (1 / 2) hRg _ hvg).symm, by linarith,
    by linarith, by linarith⟩
  set u := dir k
  refine ⟨DF.lift u, DG.lift u, ?_, ?_, p k, mem_insert_of_mem _ ⟨k, rfl⟩, ?_⟩
  · -- `f` passes the test
    intro y _
    change DF.liftFun u y = y ∨ y ∈ V ∧ DF.liftFun u y ∈ V
    rcases DF.liftFun_eq_or y with h | ⟨hy, hA, -, hfy, hfA⟩
    · exact Or.inl h
    · have hA' : DF.A = 1 - ε / 4 - (ε / 4 - d k / 2) := rfl
      refine Or.inr ⟨hnear _ ?_, hnear _ ?_⟩
      · linarith [norm_sub_one_le hy]
      · linarith [norm_sub_one_le hfy]
  · -- `g` fixes `K`
    intro y hyK
    left
    change DG.liftFun u y = y
    rcases DG.liftFun_eq_or y with h | ⟨hy, -, hB, -, -⟩
    · exact h
    · exfalso
      have hB' : DG.B = 1 / 2 + (1 / 2 - ε / 8) := rfl
      have hyK' : y ∈ K' := ⟨hyK, by change ‖val y‖ ≤ 1 - ε / 8; linarith⟩
      obtain ⟨v, hvF, hyv⟩ := mem_iUnion₂.1 (hF hyK')
      exact hk2 ((eq_of_mem_spoke hy hyv) ▸ hvF)
  · -- the composite sends `p k` out of `U`
    have hpk : p k ∈ spoke u := pt_mem_spoke u (hr0 k) (hr1 k)
    have hf : ‖val (DF.liftFun u (p k))‖ = 1 - ε / 4 := by
      rw [DF.norm_liftFun_of_mem hpk, norm_pt]
      change (push (1 - ε / 4) hRf _ hvf).symm (1 - d k) = 1 - ε / 4
      rw [Homeomorph.symm_apply_eq, push_center]
      ring
    have hg : ‖val (DG.liftFun u (DF.liftFun u (p k)))‖ = 1 / 2 := by
      rw [DG.norm_liftFun_of_mem (DF.liftFun_mem_spoke hpk), hf]
      change (push (1 / 2) hRg _ hvg).symm (1 - ε / 4) = 1 / 2
      rw [Homeomorph.symm_apply_eq, push_center]
      ring
    intro hUk
    change 1 / 2 < ‖val (DG.liftFun u (DF.liftFun u (p k)))‖ at hUk
    rw [hg] at hUk
    exact lt_irrefl _ hUk

end TopologyByExample.OpenProblems.Solutions.WheelWithoutHubCompactOpen

end
end _Consolidated_003

-- Source: NestedAnglesCompactOpen.lean
section _Consolidated_004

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
    by simp only [slope, div_eq_mul_inv, one_mul]⟩⟩)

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
  simp only [apex, sub_zero]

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
  · simp only [moved, D.ψ_of_not h0 h]
  · simp only [moved, D.ψ_of_not h0 h, on_segment D n hq hw]

open Classical in
/-- The map of the space reparametrising the `n`-th segment. -/
noncomputable def liftFun (q : NestedAngles) : NestedAngles :=
  if h : q.val ∈ window D n then ⟨moved D n q.val, moved_mem D n h⟩ else q

theorem val_liftFun_of_mem {q : NestedAngles} (h : q.val ∈ window D n) :
    (liftFun D n q).val = moved D n q.val := by
  simp only [liftFun, h, ↓reduceDIte]

theorem liftFun_of_not_mem {q : NestedAngles} (h : q.val ∉ window D n) :
    liftFun D n q = q := by
  simp only [liftFun, h, ↓reduceDIte]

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
    · simp only [moved, hs]
    · simp only [moved, hs, on_segment D n q.property hw]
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

end
end _Consolidated_004
