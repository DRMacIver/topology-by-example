/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompactOpenQuestions
public import Mathlib.Topology.MetricSpace.Pseudo.Defs
public import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Normed.Order.Lattice
import Mathlib.Order.CompletePartialOrder
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Compact-open homeomorphism groups of the Bernstein–Niemytzki corkscrews

TBE-OP-5944 and TBE-OP-5968: for the Bernstein–Niemytzki corkscrew and its deleted variant,
composition of homeomorphisms is not continuous for the compact-open topology.

More generally let `e` be a closed embedding of the Niemytzki plane into a Hausdorff space `X`
such that the image of the open upper half-plane is open in `X`. A homeomorphism of the plane
that fixes every point outside a closed subset of the open upper half-plane extends by the
identity to a homeomorphism of `X` (`extendHomeo`). The compact sets of `X` pull back to compact
subsets of the plane, so the argument for the Niemytzki plane
(`NiemytzkiCompactOpen.not_compactOpenHomeoGroup`) runs inside the copy `e`, at the point
`e (0, 0)`: two square pushes, each passing every compact-open test near the identity, compose to
move a point of the segment `e L` out of the open set of points whose preimage lies in
`{(0, 0)} ∪ D(0, 1)` (`not_compactOpenHomeoGroup_of_isClosedEmbedding`). Each level of the
corkscrews is such a copy, since the gluing happens on the `x`-axis. A short argument; not
claimed as new.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.BernsteinNiemytzkiCorkscrewCompactOpen

open Niemytzki CompactOpenPush NiemytzkiCompactOpen

/-- The homeomorphism of the Niemytzki plane induced by a plane homeomorphism fixing every point
of height at most `m > 0`. -/
noncomputable def liftHomeo {h : ℝ × ℝ ≃ₜ ℝ × ℝ} {m : ℝ} (hf : FixedBelow h m) (hm : 0 < m) :
    Niemytzki ≃ₜ Niemytzki where
  toFun := liftFun h
  invFun := liftFun h.symm
  left_inv p := toPlane_injective (by
    simp [toPlane_liftFun hf.symm hm.le, toPlane_liftFun hf hm.le])
  right_inv p := toPlane_injective (by
    simp [toPlane_liftFun hf.symm hm.le, toPlane_liftFun hf hm.le])
  continuous_toFun := continuous_liftFun hf hm
  continuous_invFun := continuous_liftFun hf.symm hm

/-! ### Extending homeomorphisms of the plane by the identity -/

section Extend

variable {X : Type*} [TopologicalSpace X] (e : Niemytzki → X)

/-- The map of `X` that acts as `φ` on the copy `e` and fixes every other point. -/
noncomputable def extendFun (φ : Niemytzki → Niemytzki) : X → X :=
  Function.extend e (e ∘ φ) id

variable {e} (he : IsClosedEmbedding e)
include he

theorem extendFun_apply (φ : Niemytzki → Niemytzki) (p : Niemytzki) :
    extendFun e φ (e p) = e (φ p) :=
  he.injective.extend_apply _ _ p

omit [TopologicalSpace X] he in
theorem extendFun_of_notMem (φ : Niemytzki → Niemytzki) {x : X} (hx : x ∉ range e) :
    extendFun e φ x = x :=
  Function.extend_apply' _ _ x fun ⟨p, hp⟩ ↦ hx ⟨p, hp⟩

variable (ho : IsOpen (e '' axisᶜ)) {C : Set Niemytzki} (hC : IsClosed C) (hCa : C ⊆ axisᶜ)
include ho hC hCa

theorem continuous_extendFun {φ : Niemytzki ≃ₜ Niemytzki} (hφ : ∀ p ∉ C, φ p = p) :
    Continuous (extendFun e φ) := by
  refine continuous_iff_continuousAt.2 fun x ↦ ?_
  by_cases hx : x ∈ e '' C
  · obtain ⟨p, hp, rfl⟩ := hx
    have hr : range e ∈ 𝓝 (e p) :=
      mem_of_superset (ho.mem_nhds ⟨p, hCa hp, rfl⟩) (image_subset_range _ _)
    rw [ContinuousAt, extendFun_apply he, ← he.isEmbedding.map_nhds_of_mem p hr,
      tendsto_map'_iff]
    have : extendFun e φ ∘ e = e ∘ φ := funext fun q ↦ extendFun_apply he φ q
    rw [this]
    exact (he.continuous.comp φ.continuous).continuousAt
  · refine continuousAt_id.congr ?_
    filter_upwards [(he.isClosedMap C hC).isOpen_compl.mem_nhds hx] with y hy
    by_cases hyr : y ∈ range e
    · obtain ⟨q, rfl⟩ := hyr
      rw [extendFun_apply he, hφ q fun hq ↦ hy ⟨q, hq, rfl⟩]
      rfl
    · rw [extendFun_of_notMem φ hyr]
      rfl

/-- A homeomorphism of the plane fixing every point outside the closed set `C ⊆ axisᶜ`,
extended by the identity to a homeomorphism of `X`. -/
noncomputable def extendHomeo (φ : Niemytzki ≃ₜ Niemytzki) (hφ : ∀ p ∉ C, φ p = p) : X ≃ₜ X where
  toFun := extendFun e φ
  invFun := extendFun e φ.symm
  left_inv x := by
    by_cases hx : x ∈ range e
    · obtain ⟨p, rfl⟩ := hx
      rw [extendFun_apply he, extendFun_apply he, Homeomorph.symm_apply_apply]
    · rw [extendFun_of_notMem φ hx, extendFun_of_notMem φ.symm hx]
  right_inv x := by
    by_cases hx : x ∈ range e
    · obtain ⟨p, rfl⟩ := hx
      rw [extendFun_apply he, extendFun_apply he, Homeomorph.apply_symm_apply]
    · rw [extendFun_of_notMem φ.symm hx, extendFun_of_notMem φ hx]
  continuous_toFun := continuous_extendFun he ho hC hCa hφ
  continuous_invFun := continuous_extendFun he ho hC hCa fun p hp ↦ by
    rw [Homeomorph.symm_apply_eq, hφ p hp]

end Extend

/-! ### Lifting square pushes -/

section LiftX

variable {X : Type*} [TopologicalSpace X] {e : Niemytzki → X} (he : IsClosedEmbedding e)
  (ho : IsOpen (e '' axisᶜ)) {h : ℝ × ℝ ≃ₜ ℝ × ℝ} {m : ℝ} (hf : FixedBelow h m) (hm : 0 < m)

theorem isClosed_le_height (m : ℝ) : IsClosed {p : Niemytzki | m ≤ p.toPlane.2} :=
  isClosed_le continuous_const (continuous_snd.comp continuous_toPlane)

theorem le_height_subset (hm : 0 < m) : {p : Niemytzki | m ≤ p.toPlane.2} ⊆ axisᶜ :=
  fun p hp h0 ↦ by
    have : p.toPlane.2 = 0 := h0
    have : m ≤ p.toPlane.2 := hp
    linarith

/-- The homeomorphism of `X` induced by a plane homeomorphism fixing every point of height at
most `m > 0`. -/
noncomputable def liftX : X ≃ₜ X :=
  extendHomeo he ho (isClosed_le_height m) (le_height_subset hm) (liftHomeo hf hm) fun _ hp ↦
    liftFun_of_le hf hm.le (le_of_lt (not_le.1 hp))

theorem liftX_apply (q : Niemytzki) : liftX he ho hf hm (e q) = e (liftFun h q) :=
  extendFun_apply he _ q

theorem liftX_of_notMem {x : X} (hx : x ∉ range e) : liftX he ho hf hm x = x :=
  extendFun_of_notMem _ hx

end LiftX

/-! ### The main argument -/

/-- If the Niemytzki plane embeds as a closed subspace of a Hausdorff space `X`, with the open
upper half-plane mapped onto an open set, then composition of homeomorphisms of `X` is not
continuous for the compact-open topology. -/
theorem not_compactOpenHomeoGroup_of_isClosedEmbedding {X : Type*} [TopologicalSpace X]
    [T2Space X] {e : Niemytzki → X} (he : IsClosedEmbedding e) (ho : IsOpen (e '' axisᶜ)) :
    ¬ CompactOpenHomeoGroup X := by
  let ℓ : Icc (0 : ℝ) (1 / 100) → X := fun y ↦ e (slant y)
  have hℓ : Continuous ℓ :=
    he.continuous.comp (continuousOn_slant.mono Icc_subset_Ici_self).domRestrict
  let A : Set Niemytzki := insert (axisPt 0) (disc 0 1)
  let U : Set X := (e '' Aᶜ)ᶜ
  have hU : IsOpen U :=
    (he.isClosedMap _ (isOpen_insert_disc 0 one_pos).isClosed_compl).isOpen_compl
  have hmemU : ∀ q, e q ∈ U ↔ q ∈ A := fun q ↦ by
    simp only [U, mem_compl_iff, he.injective.mem_set_image, not_not]
  have hLU : range ℓ ⊆ U := by
    rintro _ ⟨⟨y, hy0, hy1⟩, rfl⟩
    refine (hmemU _).2 ?_
    rcases hy0.eq_or_lt with rfl | hy
    · exact Or.inl slant_zero
    · exact Or.inr (slant_mem_disc hy (by linarith))
  refine not_compactOpenHomeoGroup_of_comp_escape (e (axisPt 0)) (isCompact_range hℓ) hU hLU ?_
  intro K V hK hV hp0V
  have hK' : IsCompact (e ⁻¹' K) := he.isCompact_preimage hK
  -- the tangent disc inside `V`
  obtain ⟨s0, hs0, hs0V⟩ : ∃ s0, 0 < s0 ∧ insert (axisPt 0) (disc 0 s0) ⊆ e ⁻¹' V :=
    (hasBasis_nhds_axisPt 0).mem_iff.1 ((hV.preimage he.continuous).mem_nhds hp0V)
  obtain ⟨s, hs, hs1, hss0⟩ : ∃ s : ℝ, 0 < s ∧ s ≤ 1 ∧ s ≤ s0 :=
    ⟨min s0 1, lt_min hs0 one_pos, min_le_right _ _, min_le_left _ _⟩
  have hsV : ∀ q : Niemytzki, q ∈ disc 0 s → e q ∈ V := fun q hq ↦
    hs0V (Or.inr (disc_mono hss0 hq))
  -- points of `K` near the origin lie in `{p} ∪ D(0, s / 4)`
  obtain ⟨ε, hε, hεK⟩ : ∃ ε > 0, ∀ k ∈ e ⁻¹' K, ‖k.toPlane‖ < ε →
      k ∈ insert (axisPt 0) (disc 0 (s / 4)) := by
    let N : Set Niemytzki := insert (axisPt 0) (disc 0 (s / 4))
    have hN : IsOpen N := isOpen_insert_disc 0 (by positivity)
    have hC : IsCompact (toPlane '' (e ⁻¹' K \ N)) :=
      (hK'.diff hN).image continuous_toPlane
    have h0C : (0 : ℝ × ℝ) ∉ toPlane '' (e ⁻¹' K \ N) := by
      rintro ⟨k, ⟨-, hkN⟩, hk0⟩
      apply hkN
      left
      refine toPlane_injective ?_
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
  let f : X ≃ₜ X := liftX he ho hFfix hFm
  let g : X ≃ₜ X := liftX he ho hGfix hGm
  have hsqF : ∀ q : ℝ × ℝ, ‖q - (w, w / 10)‖ < w / 10 - c' * w ^ 2 → q ∈ planeDisc 0 s := by
    intro q hq
    obtain ⟨h1, h2⟩ := abs_sub_le_norm q (w, w / 10)
    simp only [planeDisc, mem_ofPred_eq, sub_zero]
    exact sqF_alg hs hw hws hc's hc' (h1.trans_lt hq) (h2.trans_lt hq)
  have hyL : w / 10 ∈ Icc (0 : ℝ) (1 / 100) := ⟨by positivity, by linarith⟩
  refine ⟨f, g, ?_, ?_, ℓ ⟨w / 10, hyL⟩, ⟨⟨w / 10, hyL⟩, rfl⟩, ?_⟩
  · -- `f` passes the test
    intro y _
    by_cases hyr : y ∈ range e
    swap
    · exact Or.inl (liftX_of_notMem he ho hFfix hFm hyr)
    obtain ⟨q, rfl⟩ := hyr
    rcases push_eq_or_mem ((w, w / 10) : ℝ × ℝ) hRf _ hvf q.toPlane with hq | ⟨hq1, hq2⟩
    · left
      rw [liftX_apply he ho hFfix hFm]
      congr 1
      refine toPlane_injective ?_
      rw [toPlane_liftFun hFfix hFm.le]
      exact hq
    · right
      refine ⟨hsV q (hsqF _ hq1), ?_⟩
      rw [liftX_apply he ho hFfix hFm]
      refine hsV _ ?_
      rw [disc_eq_preimage, mem_preimage, toPlane_liftFun hFfix hFm.le]
      exact hsqF _ hq2
  · -- `g` fixes `K`
    intro y hy
    left
    by_cases hyr : y ∈ range e
    swap
    · exact liftX_of_notMem he ho hGfix hGm hyr
    obtain ⟨q, rfl⟩ := hyr
    rw [liftX_apply he ho hGfix hGm]
    congr 1
    refine toPlane_injective ?_
    rw [toPlane_liftFun hGfix hGm.le]
    rcases push_eq_or_mem ((w, c * w ^ 2) : ℝ × ℝ) hRg _ hvg q.toPlane with hq | ⟨hq1, -⟩
    · exact hq
    · exfalso
      obtain ⟨h1, h2⟩ := abs_sub_le_norm q.toPlane (w, c * w ^ 2)
      obtain ⟨hpos, hε', hout⟩ :=
        sqG_alg hs hw hws hwε hcs (h1.trans_lt hq1) (h2.trans_lt hq1)
      have hnorm : ‖q.toPlane‖ < ε := by
        rw [Prod.norm_def, Real.norm_eq_abs, Real.norm_eq_abs]
        exact hε'
      rcases hεK q hy hnorm with h | h
      · rw [h, toPlane_axisPt] at hpos
        exact lt_irrefl _ hpos
      · have : q.toPlane ∈ planeDisc 0 (s / 4) := h
        simp only [planeDisc, mem_ofPred_eq, sub_zero] at this
        linarith
  · -- the composite sends `a` out of `U`
    have hfa : (liftFun F (slant (w / 10))).toPlane = (w, c * w ^ 2) := by
      rw [toPlane_liftFun hFfix hFm.le, toPlane_slant (by positivity)]
      have : ((10 * (w / 10), w / 10) : ℝ × ℝ) = (w, w / 10) := by
        congr 1
        ring
      rw [this]
      change push ((w, w / 10) : ℝ × ℝ) hRf _ hvf (w, w / 10) = _
      rw [push_center]
      abel
    have hz : (liftFun G (liftFun F (slant (w / 10)))).toPlane = (w, w ^ 2 / 4) := by
      rw [toPlane_liftFun hGfix hGm.le, hfa]
      change push ((w, c * w ^ 2) : ℝ × ℝ) hRg _ hvg (w, c * w ^ 2) = _
      rw [push_center]
      abel
    change g (f (e (slant (w / 10)))) ∉ U
    rw [liftX_apply he ho hFfix hFm, liftX_apply he ho hGfix hGm, hmemU]
    rintro (h | h)
    · rw [h, toPlane_axisPt] at hz
      have := congrArg Prod.snd hz
      simp only at this
      have : 0 < w ^ 2 / 4 := by positivity
      linarith
    · have : (liftFun G (liftFun F (slant (w / 10)))).toPlane ∈ planeDisc 0 1 := h
      rw [hz] at this
      exact not_mem_planeDisc_one w this

/-! ### The corkscrews -/

open BernsteinNiemytzkiCorkscrew DoubleJones.Data in
theorem isOpen_chart_image_compl_axis :
    IsOpen (gluing.chart 0 '' axisᶜ) := by
  have hdis (B : Set ℝ) : Disjoint axisᶜ (axisPt '' B) := by
    refine disjoint_left.2 fun p hp ⟨x, _, hx⟩ ↦ hp ?_
    rw [← hx]
    change (axisPt x).toPlane.2 = 0
    rw [toPlane_axisPt]
  exact gluing.isOpen_chart_image isOpen_compl_axis (hdis _) (hdis _) 0

/-- TBE-OP-5944: the Bernstein–Niemytzki corkscrew. -/
theorem op5944 : ¬ CompactOpenQuestions.CompactOpenGroupBernsteinNiemytzkiCorkscrew :=
  not_compactOpenHomeoGroup_of_isClosedEmbedding
    (BernsteinNiemytzkiCorkscrew.gluing.closedEmbedding_chart 0) isOpen_chart_image_compl_axis

/-- TBE-OP-5968: the deleted Bernstein–Niemytzki corkscrew. -/
theorem op5968 : ¬ CompactOpenQuestions.CompactOpenGroupDeletedBernsteinNiemytzkiCorkscrew := by
  refine not_compactOpenHomeoGroup_of_isClosedEmbedding
    (DoubleJones.Data.DeletedSpace.closedEmbedding_chart BernsteinNiemytzkiCorkscrew.gluing 0) ?_
  refine (DoubleJones.Data.DeletedSpace.isOpenEmbedding_val _).isOpen_iff_image_isOpen.2 ?_
  rw [image_image]
  exact isOpen_chart_image_compl_axis

end TopologyByExample.OpenProblems.Solutions.BernsteinNiemytzkiCorkscrewCompactOpen
