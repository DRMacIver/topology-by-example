/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import Mathlib.Analysis.Calculus.FDeriv.Mul
public import Mathlib.Analysis.Calculus.FDeriv.Prod
public import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.Topology.MetricSpace.HausdorffDimension

/-!
# Separating points by projection away from secants

If the pairs `(p x, F x)` are covered by countably many curves at points
of differentiability, then a dense set of vectors `v` makes `F + p • v`
separate every two points with distinct `p` values. The excluded vectors
belong to a set of Hausdorff dimension at most two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.BellamyPower

open Module

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Coordinates covered by countably many curves, only counting parameters
at which the curve is differentiable. -/
def CurveCover {X : Type*} (p : X → ℝ) (F : X → E) : Prop :=
  ∃ g : ℕ → ℝ → ℝ × E, ∀ x, ∃ i t, g i t = (p x, F x) ∧ DifferentiableAt ℝ (g i) t

private def secant (g h : ℝ → ℝ × E) (x : ℝ × ℝ) :=
  ((g x.1).1 - (h x.2).1)⁻¹ • ((h x.2).2 - (g x.1).2)

private theorem diff_secant {g h : ℝ → ℝ × E} {t s : ℝ}
    (hg : DifferentiableAt ℝ g t) (hh : DifferentiableAt ℝ h s) (hne : (g t).1 ≠ (h s).1) :
    DifferentiableAt ℝ (secant g h) (t, s) := by
  have hu : DifferentiableAt ℝ (fun x : ℝ × ℝ ↦ g x.1) (t, s) :=
    hg.comp _ differentiableAt_fst
  have hv : DifferentiableAt ℝ (fun x : ℝ × ℝ ↦ h x.2) (t, s) :=
    hh.comp _ differentiableAt_snd
  exact ((hu.fst.sub hv.fst).inv (sub_ne_zero.mpr hne)).smul (hv.snd.sub hu.snd)

private theorem dense_avoid {ι : Type*} [Countable ι] (H : ι → ℝ × ℝ → E)
    (hd : 2 < finrank ℝ E) :
    Dense (⋃ i, H i '' {x | DifferentiableAt ℝ (H i) x})ᶜ := by
  apply dense_compl_of_dimH_lt_finrank
  apply lt_of_le_of_lt _ (show dimH (univ : Set (ℝ × ℝ)) < finrank ℝ E from ?_)
  · rw [dimH_iUnion]
    refine iSup_le fun i ↦ ?_
    have h : DifferentiableOn ℝ (H i) {x | DifferentiableAt ℝ (H i) x} := fun _ hx ↦
      DifferentiableAt.differentiableWithinAt hx
    exact h.dimH_image_le.trans (dimH_mono (subset_univ _))
  rw [Real.dimH_univ_eq_finrank, Nat.cast_lt, finrank_prod, finrank_self]
  exact hd

/-- Dense choices of a separating projection in dimension greater than two. -/
theorem CurveCover.dense_separating {X : Type*} {p : X → ℝ} {F : X → E}
    (h : CurveCover p F) (hd : 2 < finrank ℝ E) :
    Dense {v : E | ∀ x y, p x ≠ p y → F x + p x • v ≠ F y + p y • v} := by
  obtain ⟨g, hg⟩ := h
  refine (dense_avoid (fun i : ℕ × ℕ ↦ secant (g i.1) (g i.2)) hd).mono ?_
  intro v hv x y hne he
  obtain ⟨i, t, hx, htx⟩ := hg x
  obtain ⟨j, s, hy, hsy⟩ := hg y
  apply hv
  refine mem_iUnion.mpr ⟨(i, j), (t, s), diff_secant htx hsy ?_, ?_⟩
  · simpa only [hx, hy] using hne
  have hv' : (p x - p y) • v = F y - F x := by
    rw [sub_smul]
    exact sub_eq_sub_iff_add_eq_add.mpr (by rw [add_comm, he, add_comm])
  change secant (g i) (g j) (t, s) = v
  simp only [secant, hx, hy, ← hv', inv_smul_smul₀ (sub_ne_zero.mpr hne)]

end TopologyByExample.BellamyPower
