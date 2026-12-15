/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CompactOpenPush
public import TopologyByExample.OpenProblems.CompactOpenQuestions

/-!
# Compact-open homeomorphism groups of the Niemytzki plane and the rational tangent disc space

TBE-OP-6001 and TBE-OP-6005: for the Niemytzki plane and for the rational tangent disc topology,
composition of homeomorphisms is not continuous for the compact-open topology.

More generally let `S` be a subspace of the Niemytzki plane containing the open upper half-plane
and the origin `p = (0, 0)`. A homeomorphism of the plane that fixes every point below some
positive height lifts to a homeomorphism of `S` (`NiemytzkiCompactOpen.lift`). Take
`L = {(10 y, y) : 0 ≤ y ≤ 1 / 100}`, a compact set through `p`, and `U = {p} ∪ D(0, 1)`, where
`D(0, r)` is the disc of radius `r` tangent to the axis at `p`. Given a compact set `K` and a
neighbourhood `V ⊇ {p} ∪ D(0, s)` of `p`, the points of `K` close to `p` lie in `{p} ∪ D(0, s / 4)`.
A square push inside `D(0, s)` moves `a = (w, w / 10) ∈ L` straight down to a point `u` just inside
`D(0, s)` but far from `D(0, s / 4)`, and a second square push, in a square missing `K`, moves `u`
down out of `D(0, 1)`. The composite moves `a` out of `U`, while both pushes pass every
compact-open test near the identity
(`CompactOpenPush.not_compactOpenHomeoGroup_of_comp_escape`). A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.NiemytzkiCompactOpen

open Niemytzki CompactOpenPush

/-! ### Lifting plane homeomorphisms -/

/-- A homeomorphism of the plane fixing every point of height at most `m`. -/
def FixedBelow (h : ℝ × ℝ ≃ₜ ℝ × ℝ) (m : ℝ) : Prop := ∀ q : ℝ × ℝ, q.2 ≤ m → h q = q

variable {h : ℝ × ℝ ≃ₜ ℝ × ℝ} {m : ℝ}

theorem FixedBelow.symm (hf : FixedBelow h m) : FixedBelow h.symm m := fun q hq ↦ by
  rw [Homeomorph.symm_apply_eq, hf q hq]

theorem FixedBelow.le (hf : FixedBelow h m) {q : ℝ × ℝ} (hq : m ≤ q.2) : m ≤ (h q).2 := by
  by_contra! h'
  have h1 : h (h q) = h q := hf (h q) h'.le
  have h2 : h q = q := h.injective h1
  rw [h2] at h'
  linarith

theorem FixedBelow.lt (hf : FixedBelow h m) {q : ℝ × ℝ} (hq : m < q.2) : m < (h q).2 := by
  by_contra! h'
  have h1 : h (h q) = h q := hf (h q) h'
  have h2 : h q = q := h.injective h1
  rw [h2] at h'
  linarith

theorem FixedBelow.snd_nonneg (hf : FixedBelow h m) (hm : 0 ≤ m) {q : ℝ × ℝ} (hq : 0 ≤ q.2) :
    0 ≤ (h q).2 := by
  rcases le_or_gt q.2 m with h1 | h1
  · rw [hf q h1]
    exact hq
  · exact hm.trans (hf.lt h1).le

/-- The map of the Niemytzki plane induced by a homeomorphism of the plane. -/
noncomputable def liftFun (h : ℝ × ℝ ≃ₜ ℝ × ℝ) (p : Niemytzki) : Niemytzki :=
  ofPlane (h p.toPlane)

theorem toPlane_liftFun (hf : FixedBelow h m) (hm : 0 ≤ m) (p : Niemytzki) :
    (liftFun h p).toPlane = h p.toPlane :=
  toPlane_ofPlane (hf.snd_nonneg hm p.snd_nonneg)

theorem liftFun_of_le (hf : FixedBelow h m) (hm : 0 ≤ m) {p : Niemytzki} (hp : p.toPlane.2 ≤ m) :
    liftFun h p = p :=
  toPlane_injective (by rw [toPlane_liftFun hf hm, hf _ hp])

theorem continuous_liftFun (hf : FixedBelow h m) (hm : 0 < m) : Continuous (liftFun h) := by
  refine continuous_iff_continuousAt.2 fun p ↦ ?_
  rcases lt_or_ge p.toPlane.2 m with hp | hp
  · refine continuousAt_id.congr ?_
    have ho : IsOpen {p : Niemytzki | p.toPlane.2 < m} :=
      isOpen_lt (continuous_snd.comp continuous_toPlane) continuous_const
    filter_upwards [ho.mem_nhds hp] with p' hp'
    exact (liftFun_of_le hf hm.le (le_of_lt hp')).symm
  · have hpos : 0 < (h p.toPlane).2 := hm.trans_le (hf.le hp)
    exact ContinuousAt.comp (g := ofPlane) (f := fun p : Niemytzki ↦ h p.toPlane)
      (continuousAt_ofPlane hpos) ((h.continuous.comp continuous_toPlane).continuousAt)

section Lift

variable (S : Set Niemytzki) (hS : ∀ p : Niemytzki, p.toPlane.2 ≠ 0 → p ∈ S)
include hS

theorem liftFun_mem (hf : FixedBelow h m) (hm : 0 < m) {p : Niemytzki} (hp : p ∈ S) :
    liftFun h p ∈ S := by
  rcases le_or_gt p.toPlane.2 m with h1 | h1
  · rw [liftFun_of_le hf hm.le h1]
    exact hp
  · apply hS
    rw [toPlane_liftFun hf hm.le]
    exact (hm.trans (hf.lt h1)).ne'

/-- The homeomorphism of `S` induced by a homeomorphism of the plane fixing every point of height
at most `m > 0`. -/
noncomputable def lift (hf : FixedBelow h m) (hm : 0 < m) : S ≃ₜ S where
  toFun p := ⟨liftFun h p, liftFun_mem S hS hf hm p.property⟩
  invFun p := ⟨liftFun h.symm p, liftFun_mem S hS hf.symm hm p.property⟩
  left_inv p := Subtype.ext (toPlane_injective (by
    simp [toPlane_liftFun hf.symm hm.le, toPlane_liftFun hf hm.le]))
  right_inv p := Subtype.ext (toPlane_injective (by
    simp [toPlane_liftFun hf.symm hm.le, toPlane_liftFun hf hm.le]))
  continuous_toFun := ((continuous_liftFun hf hm).comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := ((continuous_liftFun hf.symm hm).comp continuous_subtypeVal).subtype_mk _

theorem toPlane_lift (hf : FixedBelow h m) (hm : 0 < m) (p : S) :
    (lift S hS hf hm p).val.toPlane = h p.val.toPlane :=
  toPlane_liftFun hf hm.le p.val

end Lift


/-! ### Square pushes -/

theorem abs_sub_le_norm (q a : ℝ × ℝ) : |q.1 - a.1| ≤ ‖q - a‖ ∧ |q.2 - a.2| ≤ ‖q - a‖ := by
  rw [Prod.norm_def]
  exact ⟨le_max_left _ _, le_max_right _ _⟩

theorem fixedBelow_push (c : ℝ × ℝ) {R : ℝ} (hR : 0 < R) (v : ℝ × ℝ) (hv : ‖v‖ < R) :
    FixedBelow (push c hR v hv) (c.2 - R) := fun q hq ↦ by
  apply push_of_le
  have := (abs_sub_le_norm q c).2
  rw [abs_sub_comm, abs_of_nonneg (by linarith)] at this
  linarith

/-! ### The path `L` -/

/-- The slanted segment `y ↦ (10 y, y)`. -/
noncomputable def slant (y : ℝ) : Niemytzki := ofPlane (10 * y, y)

theorem toPlane_slant {y : ℝ} (hy : 0 ≤ y) : (slant y).toPlane = (10 * y, y) :=
  toPlane_ofPlane hy

theorem slant_zero : slant 0 = axisPt 0 := by
  simp [slant, axisPt]

theorem slant_mem_disc {y r : ℝ} (hy : 0 < y) (hyr : 101 * y < 2 * r) :
    slant y ∈ disc 0 r := by
  rw [slant, ofPlane_mem_disc_iff (show 0 ≤ (10 * y, y).2 from hy.le)]
  simp only [planeDisc, mem_ofPred_eq, sub_zero]
  nlinarith

theorem continuousOn_slant : ContinuousOn slant (Ici 0) := by
  intro y hy
  rcases (mem_Ici.1 hy).eq_or_lt with rfl | hy
  · unfold ContinuousWithinAt
    rw [slant_zero]
    refine ((hasBasis_nhds_axisPt 0).tendsto_right_iff).2 fun r hr ↦ ?_
    filter_upwards [self_mem_nhdsWithin,
      nhdsWithin_le_nhds (Iio_mem_nhds (show (0 : ℝ) < 2 * r / 101 by positivity))] with u hu hur
    rcases (mem_Ici.1 hu).eq_or_lt with rfl | hu0
    · exact Or.inl slant_zero
    · refine Or.inr (slant_mem_disc hu0 ?_)
      have : u < 2 * r / 101 := hur
      linarith
  · exact (ContinuousAt.comp (g := ofPlane) (f := fun y : ℝ ↦ (10 * y, y))
      (continuousAt_ofPlane (q := (10 * y, y)) hy)
      (by fun_prop : Continuous fun y : ℝ ↦ (10 * y, y)).continuousAt).continuousWithinAt

/-! ### The two squares -/

/-- The square of the first push lies in the tangent disc of radius `s`. -/
theorem sqF_alg {s w c' x y : ℝ} (hs : 0 < s) (hw : 0 < w) (hws : w ≤ s / 20)
    (hc's : c' * s = 3 / 4) (hc' : 0 < c') (hx : |x - w| < w / 10 - c' * w ^ 2)
    (hy : |y - w / 10| < w / 10 - c' * w ^ 2) : x ^ 2 + y ^ 2 < 2 * s * y := by
  rw [abs_lt] at hx hy
  have hc'w : c' * w ≤ 3 / 80 := by nlinarith
  have hy0 : c' * w ^ 2 < y := by linarith
  have hy1 : y < w / 5 := by nlinarith
  have hx0 : 0 < x := by nlinarith
  have hx1 : x < 11 / 10 * w := by nlinarith
  have hA : x ^ 2 < 121 / 100 * w ^ 2 := by nlinarith
  have hypos : 0 < y := lt_trans (by positivity) hy0
  have hB : y ^ 2 < y * (w / 5) := by rw [sq]; exact mul_lt_mul_of_pos_left hy1 hypos
  have hC : c' * w ^ 2 * (2 * s - w / 5) < y * (2 * s - w / 5) :=
    mul_lt_mul_of_pos_right hy0 (by linarith)
  have hD : c' * w ^ 2 * (2 * s - w / 5) = 3 / 2 * w ^ 2 - c' * w * w ^ 2 / 5 := by
    linear_combination (2 * w ^ 2) * hc's
  have hE : c' * w * w ^ 2 / 5 ≤ 3 / 400 * w ^ 2 := by nlinarith
  nlinarith

/-- The square of the second push lies above the axis, near the origin, and outside the closed
tangent disc of radius `s / 4`. -/
theorem sqG_alg {s w c ε x y : ℝ} (hs : 0 < s) (hw : 0 < w) (hws : w ≤ s / 20)
    (hwε : w ≤ ε / 2) (hcs : c * s = 7 / 8)
    (hx : |x - w| < (c - 1 / 8) * w ^ 2) (hy : |y - c * w ^ 2| < (c - 1 / 8) * w ^ 2) :
    0 < y ∧ max |x| |y| < ε ∧ 2 * (s / 4) * y < x ^ 2 + y ^ 2 := by
  rw [abs_lt] at hx hy
  have hcw : c * w ≤ 7 / 160 := by nlinarith
  have hy0 : w ^ 2 / 8 < y := by nlinarith
  have hy1 : y < 2 * c * w ^ 2 := by nlinarith
  have hx0 : w * (153 / 160) < x := by nlinarith
  have hx1 : x < 2 * w := by nlinarith
  have hypos : 0 < y := lt_trans (by positivity) hy0
  refine ⟨hypos, ?_, ?_⟩
  · rw [abs_of_pos (by nlinarith), abs_of_pos hypos]
    exact max_lt (by linarith) (by nlinarith)
  · have hsq : s * y < 2 * (c * s) * w ^ 2 := by nlinarith
    rw [hcs] at hsq
    nlinarith

theorem not_mem_planeDisc_one (w : ℝ) : (w, w ^ 2 / 4) ∉ planeDisc 0 1 := by
  simp only [planeDisc, mem_ofPred_eq, sub_zero]
  nlinarith [sq_nonneg (w ^ 2)]

/-! ### The main argument -/

/-- In a subspace of the Niemytzki plane containing the open upper half-plane and the origin,
composition of homeomorphisms is not continuous for the compact-open topology. -/
theorem not_compactOpenHomeoGroup {S : Set Niemytzki}
    (hS : ∀ p : Niemytzki, p.toPlane.2 ≠ 0 → p ∈ S) (h0 : axisPt 0 ∈ S) :
    ¬ CompactOpenHomeoGroup S := by
  have hmemL : ∀ y : Icc (0 : ℝ) (1 / 100), slant y ∈ S := by
    rintro ⟨y, hy0, -⟩
    rcases hy0.eq_or_lt with rfl | hy
    · rw [slant_zero]
      exact h0
    · exact hS _ (by rw [toPlane_slant hy.le]; exact hy.ne')
  let ℓ : Icc (0 : ℝ) (1 / 100) → S := fun y ↦ ⟨slant y, hmemL y⟩
  have hℓ : Continuous ℓ :=
    ((continuousOn_slant.mono Icc_subset_Ici_self).domRestrict).subtype_mk _
  let p0 : S := ⟨axisPt 0, h0⟩
  let U : Set S := Subtype.val ⁻¹' insert (axisPt 0) (disc 0 1)
  have hU : IsOpen U := (isOpen_insert_disc 0 one_pos).preimage continuous_subtypeVal
  have hLU : range ℓ ⊆ U := by
    rintro _ ⟨⟨y, hy0, hy1⟩, rfl⟩
    rcases hy0.eq_or_lt with rfl | hy
    · exact Or.inl slant_zero
    · exact Or.inr (slant_mem_disc hy (by linarith))
  refine not_compactOpenHomeoGroup_of_comp_escape p0 (isCompact_range hℓ) hU hLU ?_
  intro K V hK hV hp0V
  -- the tangent disc inside `V`
  obtain ⟨s0, hs0, hs0V⟩ : ∃ s0, 0 < s0 ∧
      ∀ q : S, q.val ∈ insert (axisPt 0) (disc 0 s0) → q ∈ V := by
    obtain ⟨u, hu, huV⟩ := mem_nhds_subtype S p0 V |>.1 (hV.mem_nhds hp0V)
    obtain ⟨r, hr, hru⟩ := (hasBasis_nhds_axisPt 0).mem_iff.1 hu
    exact ⟨r, hr, fun q hq ↦ huV (hru hq)⟩
  obtain ⟨s, hs, hs1, hss0⟩ : ∃ s : ℝ, 0 < s ∧ s ≤ 1 ∧ s ≤ s0 :=
    ⟨min s0 1, lt_min hs0 one_pos, min_le_right _ _, min_le_left _ _⟩
  have hsV : ∀ q : S, q.val ∈ disc 0 s → q ∈ V := fun q hq ↦
    hs0V q (Or.inr (disc_mono hss0 hq))
  -- points of `K` near the origin lie in `{p} ∪ D(0, s / 4)`
  obtain ⟨ε, hε, hεK⟩ : ∃ ε > 0, ∀ k ∈ K, ‖k.val.toPlane‖ < ε →
      k.val ∈ insert (axisPt 0) (disc 0 (s / 4)) := by
    let N : Set S := Subtype.val ⁻¹' insert (axisPt 0) (disc 0 (s / 4))
    have hN : IsOpen N := (isOpen_insert_disc 0 (by positivity)).preimage continuous_subtypeVal
    have hC : IsCompact ((fun k : S ↦ k.val.toPlane) '' (K \ N)) :=
      (hK.diff hN).image (continuous_toPlane.comp continuous_subtypeVal)
    have h0C : (0 : ℝ × ℝ) ∉ (fun k : S ↦ k.val.toPlane) '' (K \ N) := by
      rintro ⟨k, ⟨-, hkN⟩, hk0⟩
      apply hkN
      left
      refine toPlane_injective ?_
      simp only at hk0
      rw [hk0, toPlane_axisPt]
      rfl
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hC.isClosed.isOpen_compl 0 h0C
    refine ⟨ε, hε, fun k hk hkε ↦ ?_⟩
    by_contra hkN
    exact hball (mem_ball_zero_iff.2 hkε) ⟨k, ⟨hk, hkN⟩, rfl⟩
  -- the parameters
  obtain ⟨w, hw, hws, hwε⟩ : ∃ w : ℝ, 0 < w ∧ w ≤ s / 20 ∧ w ≤ ε / 2 :=
    ⟨min (s / 20) (ε / 2), lt_min (by positivity) (by positivity), min_le_left _ _,
      min_le_right _ _⟩
  obtain ⟨c, hcs, hc⟩ : ∃ c : ℝ, c * s = 7 / 8 ∧ 0 < c :=
    ⟨7 / (8 * s), by field_simp, by positivity⟩
  obtain ⟨c', hc's, hc'⟩ : ∃ c' : ℝ, c' * s = 3 / 4 ∧ 0 < c' :=
    ⟨3 / (4 * s), by field_simp, by positivity⟩
  have hcw : c * w ≤ 7 / 160 := by nlinarith
  have hc'w : c' * w ≤ 3 / 80 := by nlinarith
  have hc1 : 7 / 8 ≤ c := by nlinarith
  -- the pushes: `a = (w, w / 10)` to `u = (w, c w²)` to `z = (w, w² / 4)`
  have hRf : 0 < w / 10 - c' * w ^ 2 := by nlinarith
  have hRg : 0 < (c - 1 / 8) * w ^ 2 := by nlinarith
  have hvf : ‖((w, c * w ^ 2) : ℝ × ℝ) - (w, w / 10)‖ < w / 10 - c' * w ^ 2 := by
    rw [Prod.norm_def]
    simp only [Prod.mk_sub_mk, sub_self, norm_zero, Real.norm_eq_abs]
    rw [abs_of_neg (by nlinarith), max_eq_right (by nlinarith)]
    nlinarith
  have hvg : ‖((w, w ^ 2 / 4) : ℝ × ℝ) - (w, c * w ^ 2)‖ < (c - 1 / 8) * w ^ 2 := by
    rw [Prod.norm_def]
    simp only [Prod.mk_sub_mk, sub_self, norm_zero, Real.norm_eq_abs]
    rw [abs_of_neg (by nlinarith), max_eq_right (by nlinarith)]
    nlinarith
  let F := push ((w, w / 10) : ℝ × ℝ) hRf _ hvf
  let G := push ((w, c * w ^ 2) : ℝ × ℝ) hRg _ hvg
  have hFfix : FixedBelow F (c' * w ^ 2) := by
    have := fixedBelow_push ((w, w / 10) : ℝ × ℝ) hRf _ hvf
    convert this using 1
    ring
  have hGfix : FixedBelow G (w ^ 2 / 8) := by
    have := fixedBelow_push ((w, c * w ^ 2) : ℝ × ℝ) hRg _ hvg
    convert this using 1
    ring
  have hFm : 0 < c' * w ^ 2 := by positivity
  have hGm : 0 < w ^ 2 / 8 := by positivity
  let f : S ≃ₜ S := lift S hS hFfix hFm
  let g : S ≃ₜ S := lift S hS hGfix hGm
  have hsqF : ∀ q : ℝ × ℝ, ‖q - (w, w / 10)‖ < w / 10 - c' * w ^ 2 → q ∈ planeDisc 0 s := by
    intro q hq
    obtain ⟨h1, h2⟩ := abs_sub_le_norm q (w, w / 10)
    simp only [planeDisc, mem_ofPred_eq, sub_zero]
    exact sqF_alg hs hw hws hc's hc' (h1.trans_lt hq) (h2.trans_lt hq)
  have hyL : w / 10 ∈ Icc (0 : ℝ) (1 / 100) := ⟨by positivity, by linarith⟩
  refine ⟨f, g, ?_, ?_, ℓ ⟨w / 10, hyL⟩, ⟨⟨w / 10, hyL⟩, rfl⟩, ?_⟩
  · -- `f` passes the test
    intro y _
    rcases push_eq_or_mem ((w, w / 10) : ℝ × ℝ) hRf _ hvf y.val.toPlane with hy | ⟨hy1, hy2⟩
    · left
      refine Subtype.ext (toPlane_injective ?_)
      rw [toPlane_lift S hS hFfix hFm]
      exact hy
    · right
      refine ⟨hsV y (hsqF _ hy1), hsV (f y) ?_⟩
      have : (f y).val.toPlane = F y.val.toPlane := toPlane_lift S hS hFfix hFm y
      rw [disc_eq_preimage, mem_preimage, this]
      exact hsqF _ hy2
  · -- `g` fixes `K`
    intro y hy
    left
    refine Subtype.ext (toPlane_injective ?_)
    rw [toPlane_lift S hS hGfix hGm]
    rcases push_eq_or_mem ((w, c * w ^ 2) : ℝ × ℝ) hRg _ hvg y.val.toPlane with hy' | ⟨hy1, -⟩
    · exact hy'
    · exfalso
      obtain ⟨h1, h2⟩ := abs_sub_le_norm y.val.toPlane (w, c * w ^ 2)
      obtain ⟨hpos, hε', hout⟩ :=
        sqG_alg hs hw hws hwε hcs (h1.trans_lt hy1) (h2.trans_lt hy1)
      have hnorm : ‖y.val.toPlane‖ < ε := by
        rw [Prod.norm_def, Real.norm_eq_abs, Real.norm_eq_abs]
        exact hε'
      rcases hεK y hy hnorm with h | h
      · rw [h, toPlane_axisPt] at hpos
        exact lt_irrefl _ hpos
      · have : y.val.toPlane ∈ planeDisc 0 (s / 4) := h
        simp only [planeDisc, mem_ofPred_eq, sub_zero] at this
        linarith
  · -- the composite sends `a` out of `U`
    have hfa : (f (ℓ ⟨w / 10, hyL⟩)).val.toPlane = (w, c * w ^ 2) := by
      rw [toPlane_lift S hS hFfix hFm]
      change F (slant (w / 10)).toPlane = _
      rw [toPlane_slant (by positivity)]
      have : ((10 * (w / 10), w / 10) : ℝ × ℝ) = (w, w / 10) := by
        congr 1
        ring
      rw [this]
      change push ((w, w / 10) : ℝ × ℝ) hRf _ hvf (w, w / 10) = _
      rw [push_center]
      abel
    have hz : (g (f (ℓ ⟨w / 10, hyL⟩))).val.toPlane = (w, w ^ 2 / 4) := by
      rw [toPlane_lift S hS hGfix hGm, hfa]
      change push ((w, c * w ^ 2) : ℝ × ℝ) hRg _ hvg (w, c * w ^ 2) = _
      rw [push_center]
      abel
    intro hU'
    rcases hU' with h | h
    · rw [h, toPlane_axisPt] at hz
      have := congrArg Prod.snd hz
      simp only at this
      have : 0 < w ^ 2 / 4 := by positivity
      linarith
    · have : (g (f (ℓ ⟨w / 10, hyL⟩))).val.toPlane ∈ planeDisc 0 1 := h
      rw [hz] at this
      exact not_mem_planeDisc_one w this

/-- TBE-OP-6001: the Niemytzki plane. -/
theorem op6001 : ¬ CompactOpenQuestions.CompactOpenGroupNiemytzkiPlane := fun h ↦
  not_compactOpenHomeoGroup (S := univ) (fun _ _ ↦ trivial) trivial
    ((Homeomorph.compactOpenHomeoGroup_iff (Homeomorph.Set.univ Niemytzki)).2 h)

/-- TBE-OP-6005: the rational tangent disc topology. -/
theorem op6005 : ¬ CompactOpenQuestions.CompactOpenGroupRationalTangentDisc :=
  not_compactOpenHomeoGroup (S := RationalTangentDisc.carrier) (fun _ hp ↦ Or.inl hp)
    (Or.inr ⟨0, by simp [toPlane_axisPt]⟩)

end TopologyByExample.OpenProblems.Solutions.NiemytzkiCompactOpen
