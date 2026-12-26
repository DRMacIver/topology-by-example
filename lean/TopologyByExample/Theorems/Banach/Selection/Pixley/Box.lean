/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.Mass
public import Mathlib.Analysis.Convex.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Positive boxes with a lower bound on the sum of squares

Consider a finite face of the positive coordinate box in ℓ¹.
Keeping the points of squared sum at least a gives a compact
set which contains each single-coordinate vector of height √a,
provided 0 ≤ a ≤ 1. The sets are monotone in the allowed labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set
open scoped lp

namespace TopologyByExample.Banach.Pixley

variable {ι : Type*}

/-- The positive coordinate box on a finite set of labels. -/
def box (s : Finset ι) : Set ℓ¹(ι, ℝ) :=
  {z | (∀ i, z i ∈ Icc (0 : ℝ) 1) ∧ ∀ i ∉ s, z i = 0}

/-- The sum of the squares on the allowed coordinates. -/
def energy (s : Finset ι) (z : ℓ¹(ι, ℝ)) := ∑ i ∈ s, (z i) ^ 2

/-- The part of the box with a specified lower bound on the
sum of squares. -/
def shell (s : Finset ι) (a : ℝ) := box s ∩ {z | a ≤ energy s z}

variable {s t : Finset ι} {a : ℝ}

theorem continuous_entry (i : ι) : Continuous fun z : ℓ¹(ι, ℝ) ↦ z i :=
  (lp.evalCLM ℝ (fun _ : ι ↦ ℝ) 1 i).continuous

theorem continuous_energy (s : Finset ι) : Continuous (energy s) :=
  continuous_finsetSum _ fun i _ ↦ (continuous_entry i).pow 2

theorem convex_box (s : Finset ι) : Convex ℝ (box s) := by
  rintro x hx y hy a b ha hb he
  refine ⟨fun i ↦ (convex_Icc (0 : ℝ) 1) (hx.1 i) (hy.1 i) ha hb he, fun i hi ↦ ?_⟩
  change a * x i + b * y i = 0
  rw [hx.2 i hi, hy.2 i hi, mul_zero, mul_zero, add_zero]

theorem isCompact_box (s : Finset ι) : IsCompact (box s) := by
  classical
  let f (u : ι → unitInterval) : ℓ¹(ι, ℝ) :=
    ∑ i ∈ s, lp.single 1 i (u i : ℝ)
  have hf : Continuous f := continuous_finsetSum _ fun i _ ↦
    (lp.singleContinuousLinearMap ℝ (fun _ : ι ↦ ℝ) 1 i).continuous.comp
      (continuous_subtypeVal.comp (continuous_apply i))
  have he (u : ι → unitInterval) (j : ι) : f u j = if j ∈ s then (u j : ℝ) else 0 := by
    simp only [f, lp.coeFn_sum, lp.coeFn_single, Finset.sum_apply, Finset.sum_pi_single]
  have heq : box s = range f := by
    ext z
    constructor
    · intro hz
      refine ⟨fun i ↦ ⟨z i, hz.1 i⟩, lp.ext (funext fun i ↦ ?_)⟩
      rw [he]
      exact ite_eq_left_iff.mpr fun hi ↦ (hz.2 i hi).symm
    · rintro ⟨u, rfl⟩
      refine ⟨fun i ↦ ?_, fun i hi ↦ (he u i).trans (ite_eq_right hi)⟩
      rw [he]
      split
      · exact (u i).property
      · exact ⟨le_rfl, zero_le_one⟩
  rw [heq]
  exact isCompact_range hf

theorem isCompact_shell (s : Finset ι) (a : ℝ) : IsCompact (shell s a) :=
  (isCompact_box s).inter_right (isClosed_le continuous_const (continuous_energy s))

theorem shell_mono (h : s ⊆ t) (a : ℝ) : shell s a ⊆ shell t a :=
  fun z hz ↦ ⟨⟨hz.1.1, fun i hi ↦ hz.1.2 i (mt (@h i) hi)⟩, (show a ≤ energy s z from
    hz.2).trans (Finset.sum_le_sum_of_subset_of_nonneg h (fun _ _ _ ↦ sq_nonneg _))⟩

theorem single_mem_shell [DecidableEq ι] {i : ι} (hi : i ∈ s)
    (ha : 0 ≤ a) (ha' : a ≤ 1) :
    lp.single (E := fun _ : ι ↦ ℝ) 1 i (Real.sqrt a) ∈ shell s a := by
  refine ⟨⟨fun j ↦ ?_, fun j hj ↦ lp.single_apply_ne 1 i _ (fun e ↦ hj (e.symm ▸ hi))⟩, ?_⟩
  · rcases eq_or_ne j i with rfl | h
    · rw [lp.single_apply_self]
      exact ⟨Real.sqrt_nonneg _, Real.sqrt_le_one.mpr ha'⟩
    rw [lp.single_apply_ne 1 i _ h]
    exact ⟨le_rfl, zero_le_one⟩
  · change a ≤ ∑ j ∈ s, _ ^ 2
    exact le_trans (by rw [lp.single_apply_self, Real.sq_sqrt ha]) <|
      Finset.single_le_sum (f := fun j ↦
        (lp.single (E := fun _ : ι ↦ ℝ) 1 i (Real.sqrt a) j) ^ 2) (fun _ _ ↦ sq_nonneg _) hi

end TopologyByExample.Banach.Pixley
