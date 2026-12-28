/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TauCetiPlane.Analysis.Complex.Conformal.SchwarzPick.Basic
import TauCetiPlane.Analysis.Complex.Conformal.Moebius
import Mathlib.Analysis.Complex.Schwarz

/-!
# Uniform Schwarz–Pick contraction for relatively compact images

The pseudo-hyperbolic diameter of a compact subset of the unit disc is a common
contraction factor for every holomorphic map from the disc into that subset.
We use the conjugation formulas from Tau Ceti and apply Schwarz's lemma with
different source and target radii.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric TauCeti Function
open scoped ComplexConjugate

namespace TopologyByExample

variable {z w : ℂ}

/-- In the disc the pseudo-hyperbolic expression separates distinct points. -/
theorem pseudoHyperbolicExpr_pos (hz : z ∈ ball (0 : ℂ) 1) (hw : w ∈ ball (0 : ℂ) 1)
    (hne : z ≠ w) : 0 < pseudoHyperbolicExpr z w :=
  lt_of_le_of_ne (pseudoHyperbolicExpr_nonneg _ _)
    (Ne.symm (mt (pseudoHyperbolicExpr_eq_zero_iff_of_mem_ball hz hw).mp hne))

/-- The Schwarz–Pick factor can be taken to be any upper bound for the
pseudo-hyperbolic diameter of the image. -/
theorem pseudoHyperbolicExpr_map_le_mul {f : ℂ → ℂ} {q : ℝ}
    (hd : DifferentiableOn ℂ f (ball 0 1)) (hm : MapsTo f (ball 0 1) (ball 0 1))
    (hb : ∀ x ∈ ball (0 : ℂ) 1, ∀ y ∈ ball (0 : ℂ) 1, pseudoHyperbolicExpr (f x) (f y) ≤ q)
    (hz : z ∈ ball (0 : ℂ) 1) (hw : w ∈ ball (0 : ℂ) 1) :
    pseudoHyperbolicExpr (f z) (f w) ≤ q * pseudoHyperbolicExpr z w := by
  have hw' := mem_ball_zero_iff.mp hw
  obtain ⟨hg, _, h₀⟩ :=
    differentiableOn_and_mapsTo_ball_and_apply_zero_schwarzPickConjugate hd hm hw'
  have hmap : MapsTo (schwarzPickConjugate f w) (ball 0 1)
      (closedBall (schwarzPickConjugate f w 0) q) := by
    intro u hu
    have hu' := mapsTo_ball_unitDiscMoebiusFormula_of_norm_lt_one (a := -w)
      (by simpa using hw') hu
    rw [mem_closedBall, h₀, dist_zero_right, schwarzPickConjugate_def]
    simpa only [comp_apply, pseudoHyperbolicExpr_def] using hb _ hu' w hw
  have hξ := mapsTo_ball_unitDiscMoebiusFormula_of_norm_lt_one hw' hz
  have h := Complex.dist_le_div_mul_dist_of_mapsTo_ball hg hmap hξ
  rw [h₀, dist_zero_right, dist_zero_right, div_one,
    schwarzPickConjugate_apply_unitDiscMoebiusFormula hw' (mem_ball_zero_iff.mp hz)] at h
  simpa only [pseudoHyperbolicExpr_def] using h

/-- All holomorphic disc maps taking values in the same compact part of the disc
contract pseudo-hyperbolic distances by a common factor strictly less than one. -/
theorem exists_schwarzPick_factor {K : Set ℂ} (hc : IsCompact K) (hne : K.Nonempty)
    (hK : K ⊆ ball 0 1) :
    ∃ q : ℝ, 0 ≤ q ∧ q < 1 ∧ ∀ f : ℂ → ℂ, DifferentiableOn ℂ f (ball 0 1) →
      MapsTo f (ball 0 1) K → ∀ z ∈ ball (0 : ℂ) 1, ∀ w ∈ ball (0 : ℂ) 1,
      pseudoHyperbolicExpr (f z) (f w) ≤ q * pseudoHyperbolicExpr z w := by
  obtain ⟨⟨a, b⟩, hab, hmax⟩ := (hc.prod hc).exists_isMaxOn (hne.prod hne)
    (continuousOn_pseudoHyperbolicExpr.mono (prod_mono hK hK))
  refine ⟨_, pseudoHyperbolicExpr_nonneg a b,
    pseudoHyperbolicExpr_lt_one_of_mem_ball (hK hab.1) (hK hab.2), ?_⟩
  intro f hd hm z hz w hw
  exact pseudoHyperbolicExpr_map_le_mul hd (hm.mono_right hK)
    (fun x hx y hy ↦ hmax (show (f x, f y) ∈ K ×ˢ K from ⟨hm hx, hm hy⟩)) hz hw

end TopologyByExample
