/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Operator.NNNorm
public import Mathlib.Topology.Algebra.Module.Equiv.Prod
import Mathlib.Tactic.Linarith

/-!
# A uniformly controlled path to the signed interchange

Three elementary shears give a continuous path of linear isomorphisms
of a square, from the identity to the signed interchange of the two
factors. Both directions have norm bounded by eight on the unit interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach

namespace Shear

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Add a scalar multiple of the first coordinate to the second. -/
def vertical (t : ℝ) : (E × E) ≃L[ℝ] E × E :=
  (ContinuousLinearEquiv.refl ℝ E).skewProd (ContinuousLinearEquiv.refl ℝ E)
    (t • ContinuousLinearMap.id ℝ E)

/-- Add a scalar multiple of the second coordinate to the first. -/
def horizontal (t : ℝ) : (E × E) ≃L[ℝ] E × E :=
  ((ContinuousLinearEquiv.prodComm ℝ E E).trans (vertical t)).trans
    (ContinuousLinearEquiv.prodComm ℝ E E)

/-- Three shears, ending with a signed interchange at parameter one. -/
def turn (t : ℝ) : (E × E) ≃L[ℝ] E × E :=
  ((horizontal t).trans (vertical (-t))).trans (horizontal t)

/-- The path starts at the identity. -/
@[simp] theorem turn_zero (p : E × E) : turn 0 p = p := by
  simp [turn, vertical, horizontal]

/-- The path ends at a signed interchange. -/
@[simp] theorem turn_one (p : E × E) : turn 1 p = (p.2, -p.1) := by
  simp [turn, vertical, horizontal]

/-- Joint continuity in the parameter and input. -/
theorem continuous_turn {X : Type*} [TopologicalSpace X] {f : X → ℝ} {g : X → E × E}
    (hf : Continuous f) (hg : Continuous g) : Continuous (fun x ↦ turn (f x) (g x)) := by
  have hu := hg.fst.add (hf.smul hg.snd)
  have hv := hg.snd.add (hf.neg.smul hu)
  exact (hu.add (hf.smul hv)).prodMk hv

private theorem norm_add_smul_le {t : ℝ} (ht : ‖t‖ ≤ 1) (u v : E) :
    ‖u + t • v‖ ≤ ‖u‖ + ‖v‖ := by
  refine (norm_add_le _ _).trans (add_le_add le_rfl ?_)
  rw [norm_smul]
  exact mul_le_of_le_one_left (norm_nonneg _) ht

private theorem norm_vertical_le {t : ℝ} (ht : ‖t‖ ≤ 1) (p : E × E) :
    ‖vertical t p‖ ≤ 2 * ‖p‖ := by
  rw [two_mul]
  exact max_le ((norm_fst_le p).trans (le_add_of_nonneg_right (norm_nonneg _)))
    ((norm_add_smul_le ht p.2 p.1).trans (add_le_add (norm_snd_le p) (norm_fst_le p)))

private theorem norm_horizontal_le {t : ℝ} (ht : ‖t‖ ≤ 1) (p : E × E) :
    ‖horizontal t p‖ ≤ 2 * ‖p‖ := by
  rw [two_mul]
  exact max_le ((norm_add_smul_le ht p.1 p.2).trans (add_le_add (norm_fst_le p) (norm_snd_le p)))
    ((norm_snd_le p).trans (le_add_of_nonneg_right (norm_nonneg _)))

/-- The path has norm uniformly bounded by eight on the unit interval. -/
theorem norm_turn_le {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (p : E × E) :
    ‖turn t p‖ ≤ 8 * ‖p‖ := by
  have h : ‖t‖ ≤ 1 := by rw [Real.norm_of_nonneg ht.1]; exact ht.2
  have hn : ‖-t‖ ≤ 1 := by rwa [norm_neg]
  change ‖horizontal t (vertical (-t) (horizontal t p))‖ ≤ _
  linarith [norm_horizontal_le h p, norm_vertical_le hn (horizontal t p),
    norm_horizontal_le h (vertical (-t) (horizontal t p))]

/-- Reversing each shear reverses the turn. -/
theorem turn_symm (t : ℝ) (p : E × E) : (turn t).symm p = turn (-t) p := by
  simp [turn, vertical, horizontal, sub_eq_add_neg]

/-- The inverse path has the same uniform bound. -/
theorem norm_turn_symm_le {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (p : E × E) :
    ‖(turn t).symm p‖ ≤ 8 * ‖p‖ := by
  have h : ‖t‖ ≤ 1 := by rw [Real.norm_of_nonneg ht.1]; exact ht.2
  have hn : ‖-t‖ ≤ 1 := by rwa [norm_neg]
  rw [turn_symm]
  change ‖horizontal (-t) (vertical (- -t) (horizontal (-t) p))‖ ≤ _
  rw [neg_neg]
  linarith [norm_horizontal_le hn p, norm_vertical_le h (horizontal (-t) p),
    norm_horizontal_le hn (vertical t (horizontal (-t) p))]

end Shear

end TopologyByExample.Banach
