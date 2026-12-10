/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1142.Strips
public import Mathlib.MeasureTheory.Measure.SeparableMeasure
public import Mathlib.MeasureTheory.Measure.Haar.Unique
public import Mathlib.MeasureTheory.Function.LpSpace.Indicator
public import Mathlib.Topology.MetricSpace.Isometry

/-!
# Cutoff reflections on a separable Lebesgue function space

An area-preserving bijection acts isometrically by pullback. Vertical reflections on half-planes
give the curve of operators, and the motions matching strips conjugate the cutoff reflections.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set MeasureTheory Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1142

/-- The separable space of integrable real functions on the plane modulo a.e. equality. -/
abbrev L := Lp ℝ 1 (volume : Measure Plane)

/-- Pullback by an area-preserving bijection as a surjective isometry. -/
def Motion.pull (M : Motion) : L ≃ᵢ L where
  toFun := Lp.compMeasurePreserving M.e M.mp
  invFun := Lp.compMeasurePreserving M.e.symm (M.mp.symm M.e)
  left_inv z := by
    rw [← Lp.compMeasurePreserving_comp_apply]
    simpa only [MeasurableEquiv.self_comp_symm] using
      Lp.compMeasurePreserving_id_apply z
  right_inv z := by
    rw [← Lp.compMeasurePreserving_comp_apply]
    simpa only [MeasurableEquiv.symm_comp_self] using
      Lp.compMeasurePreserving_id_apply z
  isometry_toFun := Lp.isometry_compMeasurePreserving M.mp

/-- Reflect the vertical coordinate precisely in the half-plane to the left of the cutoff. -/
def reflect (t : ℝ) (p : Plane) : Plane :=
  (p.1, if p.1 < t then -p.2 else p.2)

/-- Each half-plane reflection is measurable. -/
theorem measurable_reflect (t : ℝ) : Measurable (reflect t) :=
  measurable_fst.prodMk (Measurable.ite (measurableSet_lt measurable_fst measurable_const)
    measurable_snd.neg measurable_snd)

/-- The half-plane reflection as an area-preserving bijection. -/
def cutoff (t : ℝ) : Motion where
  e := {
    toFun := reflect t
    invFun := reflect t
    left_inv := by rintro ⟨x, y⟩; by_cases h : x < t <;> simp [reflect, h]
    right_inv := by rintro ⟨x, y⟩; by_cases h : x < t <;> simp [reflect, h]
    measurable_toFun := measurable_reflect t
    measurable_invFun := measurable_reflect t }
  mp := by
    apply (MeasurePreserving.id (volume : Measure ℝ)).skew_product
      (g := fun x y : ℝ ↦ if x < t then -y else y)
    · exact Measurable.ite (measurableSet_lt measurable_fst measurable_const)
        measurable_snd.neg measurable_snd
    · apply Eventually.of_forall
      intro x
      by_cases hx : x < t
      · simp [hx]
      · simp only [ite_eq_right hx]
        exact Measure.map_id

/-- The pullback operator reflecting the plane vertically to the left of the given cutoff. -/
def curve (t : ℝ) : L ≃ᵢ L := (cutoff t).pull

private theorem conjugate {M : Motion} {a b : ℝ}
    (href : ∀ p : Plane, M.e (p.1, -p.2) = ((M.e p).1, -(M.e p).2))
    (hcut : ∀ p : Plane, p.1 < a ↔ (M.e p).1 < b) :
    curve b = M.pull⁻¹ * curve a * M.pull := by
  rw [mul_assoc, eq_inv_mul_iff_mul_eq]
  have hcomp : (cutoff b).e ∘ M.e = M.e ∘ (cutoff a).e := by
    funext p
    change reflect b (M.e p) = M.e (reflect a p)
    by_cases h : p.1 < a
    · simpa [reflect, h, (hcut p).mp h] using (href p).symm
    · simp [reflect, h, (hcut p).not.mp h]
  apply IsometryEquiv.ext
  intro z
  change Lp.compMeasurePreserving M.e M.mp
    (Lp.compMeasurePreserving (cutoff b).e (cutoff b).mp z) =
    Lp.compMeasurePreserving (cutoff a).e (cutoff a).mp (Lp.compMeasurePreserving M.e M.mp z)
  simp only [← Lp.compMeasurePreserving_comp_apply]
  congr 2

/-- A single operator conjugates every cutoff in one increasing sequence and its limit to the
corresponding cutoffs of another sequence. -/
theorem curve_transport {u v : ℕ → ℝ} {a b : ℝ} (hu : StrictMono u)
    (ha : Tendsto u atTop (𝓝 a)) (hv : StrictMono v) (hb : Tendsto v atTop (𝓝 b)) :
    ∃ g : L ≃ᵢ L, curve b = g⁻¹ * curve a * g ∧
      ∀ n, curve (v n) = g⁻¹ * curve (u n) * g := by
  obtain ⟨M, href, hterms, hlim⟩ := exists_match_strips hu ha hv hb
  exact ⟨M.pull, conjugate href hlim, fun n ↦ conjugate href fun p ↦ hterms p n⟩

/-- Translations of the parameter act by conjugation on the whole curve. -/
theorem curve_translate (d : ℝ) :
    ∃ g : L ≃ᵢ L, ∀ a, curve (a + d) = g⁻¹ * curve a * g := by
  let M := stretch 1 d zero_lt_one
  refine ⟨M.pull, fun a ↦ conjugate (M := M) ?_ ?_⟩
  · intro p
    simp [M, stretch]
  · intro p
    change p.1 < a ↔ 1 * p.1 + d < a + d
    simp

/-- The two endpoint operators differ on the indicator of the unit square. -/
theorem curve_zero_ne_one : curve 0 ≠ curve 1 := by
  let S : Set Plane := Ioo 0 1 ×ˢ Ioo 0 1
  have hS : MeasurableSet S := measurableSet_Ioo.prod measurableSet_Ioo
  have hvol : volume S = 1 := by simp [S, Measure.volume_eq_prod, Real.volume_Ioo]
  let z : L := indicatorConstLp 1 hS (hvol ▸ ENNReal.one_ne_top) (1 : ℝ)
  intro heq
  have he : (curve 0) z = (curve 1) z := congrArg (fun g : L ≃ᵢ L ↦ g z) heq
  have ident (t : ℝ) : (curve t) z =ᵐ[volume]
      (fun p ↦ S.indicator (fun _ ↦ (1 : ℝ)) (reflect t p)) :=
    (Lp.coeFn_compMeasurePreserving z (cutoff t).mp).trans
      ((cutoff t).mp.quasiMeasurePreserving.ae_eq_comp indicatorConstLp_coeFn)
  have h := (ident 0).symm.trans (he ▸ ident 1)
  obtain ⟨p, hp, hval⟩ := Measure.exists_mem_of_measure_ne_zero_of_ae
    (hvol ▸ one_ne_zero) (ae_restrict_of_ae h)
  obtain ⟨⟨hx, hx'⟩, hy, hy'⟩ := hp
  have hnot : (p.1, -p.2) ∉ S := fun hh ↦ (not_lt_of_ge (neg_nonpos.mpr hy.le)) hh.2.1
  simp [reflect, hx.not_gt, hx', hnot, show p ∈ S from ⟨⟨hx, hx'⟩, hy, hy'⟩] at hval

end TopologyByExample.OpenProblems.Solutions.TbeOp1142
