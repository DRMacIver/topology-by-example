/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CompactOpenPush
public import TopologyByExample.OpenProblems.CompactOpenQuestions
public import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The compact-open homeomorphism group of the topologist's sine curve

TBE-OP-6010: for the topologist's sine curve `S = {(0, 0)} ∪ {(x, sin x⁻¹) : 0 < x ≤ 1}`,
composition of homeomorphisms is not continuous for the compact-open topology.

Parametrise the graph by `t ↦ (t⁻¹, sin t)`, `t ≥ 1`. A homeomorphism of `ℝ` fixing every point
outside a compact interval of `(1, ∞)` induces a homeomorphism of `S` fixing the origin
(`SineCurveCompactOpen.lift`). Take `L = {origin} ∪ {(1 / (kπ), 0)}` and
`U = {|y| < 1 / 2}`. Given a compact set `K` and a neighbourhood `V` of the origin, choose `κ`
small and `T = kπ` large. A push supported in `(T - κ, T + κ)`, where the curve stays near the
origin, moves the parameter `T` to `T + 0.95 κ`; the inverse of a push supported in
`(T + 0.9 κ, T + π - 0.9 κ)`, where `|sin| > κ / 2` and so (for `T` large) the curve misses `K`,
moves it on to the peak `T + π / 2`. Both pass every compact-open test near the identity, and the
composite moves a point of `L` out of `U`
(`CompactOpenPush.not_compactOpenHomeoGroup_of_comp_escape`). A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric Real

namespace TopologyByExample.OpenProblems.Solutions.SineCurveCompactOpen

open SineCurves TopologistsSineCurve CompactOpenPush

/-- A homeomorphism of the line fixing every point outside `(A, B)`. -/
def FixedOff (φ : ℝ ≃ₜ ℝ) (A B : ℝ) : Prop := ∀ t : ℝ, t ≤ A ∨ B ≤ t → φ t = t

variable {φ : ℝ ≃ₜ ℝ} {A B : ℝ}

theorem FixedOff.symm (hf : FixedOff φ A B) : FixedOff φ.symm A B := fun t ht ↦ by
  rw [Homeomorph.symm_apply_eq, hf t ht]

theorem FixedOff.gt (hf : FixedOff φ A B) {t : ℝ} (ht : A < t) : A < φ t := by
  by_contra! h'
  have h2 : φ t = t := φ.injective (hf (φ t) (Or.inl h'))
  rw [h2] at h'
  linarith

theorem FixedOff.one_le (hf : FixedOff φ A B) (hA : 1 ≤ A) {t : ℝ} (ht : 1 ≤ t) : 1 ≤ φ t := by
  rcases le_or_gt t A with h | h
  · rw [hf t (Or.inl h)]
    exact ht
  · exact hA.trans (hf.gt h).le

/-- The point of the graph with parameter `t`. -/
noncomputable def pt (t : ℝ) : ℝ × ℝ := (t⁻¹, sin t)

theorem pt_mem {t : ℝ} (ht : 1 ≤ t) : pt t ∈ sineCurve :=
  Or.inr ⟨t⁻¹, ⟨inv_pos.2 (by linarith), inv_le_one_of_one_le₀ ht⟩, by simp [pt]⟩

theorem fst_mem_Ioc {p : TopologistsSineCurve} (h : 0 < p.val.1) : p.val.1 ∈ Ioc 0 1 :=
  (of_mem_graph (mem_graph_of_pos p.property h)).1

theorem val_eq_pt {p : TopologistsSineCurve} (h : 0 < p.val.1) : p.val = pt p.val.1⁻¹ := by
  have := (of_mem_graph (mem_graph_of_pos p.property h)).2
  ext
  · simp [pt]
  · simp [pt, this]

theorem one_le_inv {p : TopologistsSineCurve} (h : 0 < p.val.1) : 1 ≤ p.val.1⁻¹ :=
  one_le_inv₀ h |>.2 (fst_mem_Ioc h).2

/-- The map of the sine curve induced by a homeomorphism of the parameter line. -/
noncomputable def liftFun (hf : FixedOff φ A B) (hA : 1 ≤ A) (p : TopologistsSineCurve) :
    TopologistsSineCurve :=
  if h : 0 < p.val.1 then ⟨pt (φ p.val.1⁻¹), pt_mem (hf.one_le hA (one_le_inv h))⟩ else p

theorem val_liftFun_of_pos (hf : FixedOff φ A B) (hA : 1 ≤ A) {p : TopologistsSineCurve}
    (h : 0 < p.val.1) : (liftFun hf hA p).val = pt (φ p.val.1⁻¹) := by
  simp [liftFun, h]

theorem liftFun_of_not_pos (hf : FixedOff φ A B) (hA : 1 ≤ A) {p : TopologistsSineCurve}
    (h : ¬ 0 < p.val.1) : liftFun hf hA p = p := by
  simp [liftFun, h]

theorem liftFun_of_lt (hf : FixedOff φ A B) (hA : 1 ≤ A) (hB : 0 < B)
    {p : TopologistsSineCurve} (hp : p.val.1 < B⁻¹) : liftFun hf hA p = p := by
  by_cases h : 0 < p.val.1
  · refine Subtype.ext ?_
    rw [val_liftFun_of_pos hf hA h, hf _ (Or.inr ?_), ← val_eq_pt h]
    rw [le_inv_comm₀ hB h]
    exact hp.le
  · exact liftFun_of_not_pos hf hA h

theorem continuousAt_pt {t : ℝ} (ht : t ≠ 0) : ContinuousAt pt t :=
  (continuousAt_inv₀ ht).prodMk continuous_sin.continuousAt

theorem continuous_liftFun (hf : FixedOff φ A B) (hA : 1 ≤ A) (hB : 0 < B) :
    Continuous (liftFun hf hA) := by
  refine continuous_iff_continuousAt.2 fun p ↦ ?_
  by_cases h : 0 < p.val.1
  · rw [IsInducing.subtypeVal.continuousAt_iff]
    have ho : IsOpen {q : TopologistsSineCurve | 0 < q.val.1} :=
      isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)
    have he : (fun q ↦ (liftFun hf hA q).val) =ᶠ[𝓝 p] fun q ↦ pt (φ q.val.1⁻¹) := by
      filter_upwards [ho.mem_nhds h] with q hq
      exact val_liftFun_of_pos hf hA hq
    refine ContinuousAt.congr ?_ he.symm
    have h1 : 1 ≤ φ p.val.1⁻¹ := hf.one_le hA (one_le_inv h)
    have hc : ContinuousAt (fun q : TopologistsSineCurve ↦ q.val.1⁻¹) p :=
      ContinuousAt.comp (g := fun x : ℝ ↦ x⁻¹) (f := fun q : TopologistsSineCurve ↦ q.val.1)
        (continuousAt_inv₀ h.ne') (continuous_fst.comp continuous_subtypeVal).continuousAt
    exact ContinuousAt.comp (g := pt) (f := fun q : TopologistsSineCurve ↦ φ q.val.1⁻¹)
      (continuousAt_pt (by linarith)) (φ.continuous.continuousAt.comp hc)
  · have h0 : p.val.1 = 0 := le_antisymm (not_lt.1 h) (fst_nonneg p.property)
    refine continuousAt_id.congr ?_
    have ho : IsOpen {q : TopologistsSineCurve | q.val.1 < B⁻¹} :=
      isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const
    filter_upwards [ho.mem_nhds (show p.val.1 < B⁻¹ by rw [h0]; positivity)] with q hq
    exact (liftFun_of_lt hf hA hB hq).symm

theorem liftFun_symm_liftFun (hf : FixedOff φ A B) (hA : 1 ≤ A) (p : TopologistsSineCurve) :
    liftFun hf.symm hA (liftFun hf hA p) = p := by
  by_cases h : 0 < p.val.1
  · have h1 : 1 ≤ φ p.val.1⁻¹ := hf.one_le hA (one_le_inv h)
    have hv := val_liftFun_of_pos hf hA h
    have h2 : 0 < (liftFun hf hA p).val.1 := by
      rw [hv]
      exact inv_pos.2 (by linarith)
    refine Subtype.ext ?_
    rw [val_liftFun_of_pos hf.symm hA h2, hv, val_eq_pt h]
    simp [pt]
  · rw [liftFun_of_not_pos hf hA h, liftFun_of_not_pos hf.symm hA h]

/-- The homeomorphism of the sine curve induced by a homeomorphism of the parameter line fixing
every point outside `(A, B)`, where `1 ≤ A` and `0 < B`. -/
noncomputable def lift (hf : FixedOff φ A B) (hA : 1 ≤ A) (hB : 0 < B) :
    TopologistsSineCurve ≃ₜ TopologistsSineCurve where
  toFun := liftFun hf hA
  invFun := liftFun hf.symm hA
  left_inv := liftFun_symm_liftFun hf hA
  right_inv p := by
    have := liftFun_symm_liftFun (φ := φ.symm) hf.symm hA p
    simpa using this
  continuous_toFun := continuous_liftFun hf hA hB
  continuous_invFun := continuous_liftFun hf.symm hA hB

theorem fixedOff_push (c : ℝ) {R : ℝ} (hR : 0 < R) (v : ℝ) (hv : ‖v‖ < R) :
    FixedOff (push c hR v hv) (c - R) (c + R) := fun t ht ↦ by
  apply push_of_le
  rw [Real.norm_eq_abs]
  rcases ht with ht | ht
  · rw [abs_of_nonpos (by linarith)]
    linarith
  · rw [abs_of_nonneg (by linarith)]
    linarith

/-! ### Estimates on the sine -/

theorem abs_sin_sub (t : ℝ) (n : ℕ) : |sin t| = |sin (t - n * π)| := by
  have := sin_add_nat_mul_pi (t - n * π) n
  rw [sub_add_cancel] at this
  rw [this, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul]

theorem half_lt_sin {κ θ : ℝ} (hκ : 0 < κ) (h1 : 9 / 10 * κ < θ) (h2 : θ < π - 9 / 10 * κ) :
    κ / 2 < sin θ := by
  have hpi := pi_gt_three
  have hpi' := pi_lt_d2
  rcases le_or_gt θ (π / 2) with h | h
  · have := mul_le_sin (by linarith) h
    have : 2 / π * (9 / 10 * κ) < 2 / π * θ := by gcongr
    have : κ / 2 < 2 / π * (9 / 10 * κ) := by
      rw [div_mul_eq_mul_div, lt_div_iff₀ (by positivity)]
      nlinarith
    linarith
  · rw [← sin_pi_sub]
    have := mul_le_sin (show 0 ≤ π - θ by linarith) (by linarith)
    have : 2 / π * (9 / 10 * κ) < 2 / π * (π - θ) := by gcongr; linarith
    have : κ / 2 < 2 / π * (9 / 10 * κ) := by
      rw [div_mul_eq_mul_div, lt_div_iff₀ (by positivity)]
      nlinarith
    linarith

/-! ### The main argument -/

/-- The point `(1 / ((n + 1) π), 0)` of the sine curve. -/
noncomputable def zero (n : ℕ) : TopologistsSineCurve :=
  ⟨pt ((n + 1 : ℕ) * π), pt_mem (by
    have : (1 : ℝ) ≤ (n + 1 : ℕ) := by exact_mod_cast Nat.succ_pos n
    nlinarith [pi_gt_three])⟩

theorem tendsto_zero : Tendsto zero atTop (𝓝 origin) := by
  rw [tendsto_subtype_rng]
  change Tendsto (fun n : ℕ ↦ pt ((n + 1 : ℕ) * π)) atTop (𝓝 ((0 : ℝ), (0 : ℝ)))
  have h1 : Tendsto (fun n : ℕ ↦ ((n + 1 : ℕ) * π : ℝ)) atTop atTop :=
    (tendsto_natCast_atTop_atTop.comp (tendsto_add_atTop_nat 1)).atTop_mul_const pi_pos
  refine (tendsto_inv_atTop_zero.comp h1).prodMk_nhds ?_
  simp only [sin_nat_mul_pi]
  exact tendsto_const_nhds

/-- TBE-OP-6010: composition of homeomorphisms of the topologist's sine curve is not continuous
for the compact-open topology. -/
theorem op6010 : ¬ CompactOpenQuestions.CompactOpenGroupTopologistsSineCurve := by
  change ¬ CompactOpenHomeoGroup TopologistsSineCurve
  let U : Set TopologistsSineCurve := {q | |q.val.2| < 1 / 2}
  have hU : IsOpen U :=
    isOpen_lt (continuous_abs.comp (continuous_snd.comp continuous_subtypeVal)) continuous_const
  have hLU : insert origin (range zero) ⊆ U := by
    rintro _ (rfl | ⟨n, rfl⟩)
    · change |(0 : ℝ)| < 1 / 2
      norm_num
    · change |sin ((n + 1 : ℕ) * π)| < 1 / 2
      rw [sin_nat_mul_pi]
      norm_num
  refine not_compactOpenHomeoGroup_of_comp_escape origin tendsto_zero.isCompact_insert_range hU
    hLU ?_
  intro K V hK hV hoV
  obtain ⟨ρ, hρ, hρV⟩ := Metric.isOpen_iff.1 hV origin hoV
  obtain ⟨κ, hκ, hκρ, hκ4⟩ : ∃ κ : ℝ, 0 < κ ∧ κ < ρ ∧ κ ≤ 1 / 4 :=
    ⟨min (ρ / 2) (1 / 4), lt_min (by positivity) (by norm_num),
      (min_le_left _ _).trans_lt (by linarith), min_le_right _ _⟩
  -- points of `K` with small abscissa are low
  obtain ⟨δ, hδ, hδK⟩ : ∃ δ > 0, ∀ q ∈ K, q.val.1 < δ → |q.val.2| < κ / 2 := by
    let K' := K ∩ {q : TopologistsSineCurve | κ / 2 ≤ |q.val.2|}
    have hK' : IsCompact K' := hK.inter_right
      (isClosed_le continuous_const (continuous_abs.comp (continuous_snd.comp
        continuous_subtypeVal)))
    have hC : IsCompact ((fun q : TopologistsSineCurve ↦ q.val.1) '' K') :=
      hK'.image (continuous_fst.comp continuous_subtypeVal)
    have h0 : (0 : ℝ) ∉ (fun q : TopologistsSineCurve ↦ q.val.1) '' K' := by
      rintro ⟨q, ⟨-, hq⟩, hq0⟩
      simp only at hq0
      have : q.val = (0, 0) := by
        rcases q.property with h | h
        · exact h
        · exact absurd hq0 (of_mem_graph h).1.1.ne'
      have hq' : κ / 2 ≤ |q.val.2| := hq
      rw [this] at hq'
      simp only [abs_zero] at hq'
      linarith
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hC.isClosed.isOpen_compl 0 h0
    refine ⟨δ, hδ, fun q hq hqδ ↦ ?_⟩
    by_contra! hle
    refine hball ?_ ⟨q, ⟨hq, hle⟩, rfl⟩
    rw [mem_ball, Real.dist_eq, sub_zero, abs_of_nonneg (fst_nonneg q.property)]
    exact hqδ
  -- the parameter `T = (n + 1) π`
  obtain ⟨n, hn⟩ := exists_nat_gt (2 + δ⁻¹ + ρ⁻¹)
  set T : ℝ := (n + 1 : ℕ) * π with hT
  have hT0 : 2 + δ⁻¹ + ρ⁻¹ < T := by
    have : (n : ℝ) < (n + 1 : ℕ) := by exact_mod_cast Nat.lt_succ_self n
    have : (n + 1 : ℕ) * 1 ≤ (n + 1 : ℕ) * π := by
      gcongr
      linarith [pi_gt_three]
    linarith
  have hinv : ∀ t : ℝ, T - 1 ≤ t → t⁻¹ < δ ∧ t⁻¹ < ρ := by
    intro t ht
    have hδi := inv_pos.2 hδ
    have hρi := inv_pos.2 hρ
    have ht1 : 0 < t := by linarith
    refine ⟨?_, ?_⟩
    · rw [inv_lt_comm₀ ht1 hδ]; linarith
    · rw [inv_lt_comm₀ ht1 hρ]; linarith
  have hpi := pi_gt_three
  -- the first push
  have hRf : 0 < κ := hκ
  have hvf : ‖(19 / 20 * κ : ℝ)‖ < κ := by
    rw [Real.norm_eq_abs, abs_of_pos (by positivity)]
    linarith
  have hFfix := fixedOff_push T hRf _ hvf
  have hA1 : 1 ≤ T - κ := by linarith [inv_pos.2 hδ, inv_pos.2 hρ]
  have hB1 : 0 < T + κ := by linarith
  let f := lift hFfix hA1 hB1
  -- the second push
  have hRg : 0 < π / 2 - 9 / 10 * κ := by linarith
  have hvg : ‖(19 / 20 * κ - π / 2 : ℝ)‖ < π / 2 - 9 / 10 * κ := by
    rw [Real.norm_eq_abs, abs_of_neg (by linarith)]
    linarith
  have hGfix := (fixedOff_push (T + π / 2) hRg _ hvg).symm
  have hA2 : 1 ≤ T + π / 2 - (π / 2 - 9 / 10 * κ) := by linarith
  have hB2 : 0 < T + π / 2 + (π / 2 - 9 / 10 * κ) := by linarith
  let g := lift hGfix hA2 hB2
  -- points of the curve with parameter near `T` lie in `V`
  have hnearV : ∀ t : ℝ, |t - T| < κ → ∀ q : TopologistsSineCurve, q.val = pt t → q ∈ V := by
    intro t ht q hq
    apply hρV
    rw [mem_ball, Subtype.dist_eq, hq]
    change dist (pt t) ((0 : ℝ), (0 : ℝ)) < ρ
    rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_zero, sub_zero]
    rw [abs_lt] at ht
    have h1 := hinv t (by linarith)
    refine max_lt ?_ ?_
    · rw [abs_of_pos (inv_pos.2 (by linarith))]
      exact h1.2
    · change |sin t| < ρ
      rw [abs_sin_sub t (n + 1)]
      have := abs_sin_le_abs (x := t - ((n + 1 : ℕ) : ℝ) * π)
      rw [← hT] at this
      have : |t - T| < κ := abs_lt.2 ht
      linarith
  refine ⟨f, g, ?_, ?_, zero n, mem_insert_of_mem _ ⟨n, rfl⟩, ?_⟩
  · -- `f` passes the test
    intro y _
    by_cases hy : 0 < y.val.1
    · rcases push_eq_or_mem T hRf _ hvf y.val.1⁻¹ with h | ⟨h1, h2⟩
      · left
        refine Subtype.ext ?_
        change (liftFun hFfix hA1 y).val = y.val
        rw [val_liftFun_of_pos hFfix hA1 hy, h, ← val_eq_pt hy]
      · right
        rw [Real.norm_eq_abs] at h1 h2
        exact ⟨hnearV _ h1 y (val_eq_pt hy),
          hnearV _ h2 (f y) (val_liftFun_of_pos hFfix hA1 hy)⟩
    · left
      exact liftFun_of_not_pos hFfix hA1 hy
  · -- `g` fixes `K`
    intro y hyK
    left
    by_cases hy : 0 < y.val.1
    · refine Subtype.ext ?_
      change (liftFun hGfix hA2 y).val = y.val
      rw [val_liftFun_of_pos hGfix hA2 hy]
      rcases push_symm_eq_or_mem (T + π / 2) hRg _ hvg y.val.1⁻¹ with h | ⟨h1, -⟩
      · rw [h, ← val_eq_pt hy]
      · exfalso
        rw [Real.norm_eq_abs, abs_lt] at h1
        set t := y.val.1⁻¹ with ht
        have hyt : y.val.1 = t⁻¹ := by rw [ht, inv_inv]
        have hsmall : |y.val.2| < κ / 2 :=
          hδK y hyK (by rw [hyt]; exact (hinv t (by linarith)).1)
        have hy2 : y.val.2 = sin t := by
          have := congrArg Prod.snd (val_eq_pt hy)
          simpa [pt] using this
        rw [hy2, abs_sin_sub t (n + 1), ← hT] at hsmall
        have hlow := half_lt_sin hκ (θ := t - T) (by linarith) (by linarith)
        rw [abs_of_pos (by linarith)] at hsmall
        linarith
    · exact liftFun_of_not_pos hGfix hA2 hy
  · -- the composite sends `zero n` to the peak
    have hz0 : 0 < (zero n).val.1 := by
      change 0 < T⁻¹
      exact inv_pos.2 (by linarith)
    have hzinv : (zero n).val.1⁻¹ = T := by
      change T⁻¹⁻¹ = T
      rw [inv_inv]
    have hfz : (f (zero n)).val = pt (T + 19 / 20 * κ) := by
      change (liftFun hFfix hA1 (zero n)).val = _
      rw [val_liftFun_of_pos hFfix hA1 hz0, hzinv, push_center]
    have hfpos : 0 < (f (zero n)).val.1 := by
      rw [hfz]
      exact inv_pos.2 (by linarith)
    have hgfz : (g (f (zero n))).val = pt (T + π / 2) := by
      change (liftFun hGfix hA2 (f (zero n))).val = _
      rw [val_liftFun_of_pos hGfix hA2 hfpos, hfz]
      have : (pt (T + 19 / 20 * κ)).1⁻¹ = T + 19 / 20 * κ := by simp [pt]
      rw [this]
      congr 1
      rw [Homeomorph.symm_apply_eq, push_center]
      ring
    intro hU'
    change |(g (f (zero n))).val.2| < 1 / 2 at hU'
    rw [hgfz] at hU'
    change |sin (T + π / 2)| < 1 / 2 at hU'
    rw [abs_sin_sub _ (n + 1), ← hT, add_sub_cancel_left, sin_pi_div_two] at hU'
    norm_num at hU'

end TopologyByExample.OpenProblems.Solutions.SineCurveCompactOpen
