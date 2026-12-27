/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.CubeTail
public import TopologyByExample.Theorems.SparseTwin004
import Mathlib.Tactic.Linarith

/-!
# The Hilbert cube and its pseudo-boundary

The union of the coordinate faces is an absorbing boundary. Its complement
is a countable product of open intervals, hence a countable product of lines.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.Banach

open Unknot

theorem mem_compl_pseudoBoundary {x : Cube} :
    x ∈ pseudoBoundaryᶜ ↔ ∀ i, (x i : ℝ) ∈ Ioo (0 : ℝ) 1 := by
  simp [pseudoBoundary]

theorem isSigmaCompact_pseudoBoundary : IsSigmaCompact pseudoBoundary := by
  let A := fun i : ℕ ↦ {x : Cube | (x i : ℝ) ∉ Ioo (0 : ℝ) 1}
  have he : pseudoBoundary = ⋃ i, A i := by ext; simp [A, pseudoBoundary]
  rw [he]
  exact isSigmaCompact_iUnion_of_isCompact _ fun i ↦ (isOpen_Ioo.isClosed_compl.preimage
    (continuous_subtypeVal.comp (continuous_apply i))).isCompact

private theorem shrink_cube {ε : ℝ} (hε : 0 < ε) :
    ∃ f : Cube → Cube, Continuous f ∧ (∀ x, f x ∉ pseudoBoundary) ∧
      ∀ x i, |(f x i : ℝ) - x i| < ε := by
  let r := min (ε / 2) (1 / 2)
  have hr : 0 < r := lt_min (half_pos hε) (by norm_num)
  have hr' : r ≤ 1 / 2 := min_le_right ..
  have hre : r ≤ ε / 2 := min_le_left ..
  let t : I := ⟨r, hr.le, by linarith⟩
  let c : I := ⟨1 / 2, by constructor <;> norm_num⟩
  let f := fun (x : Cube) (i : ℕ) ↦ Icc.convexComb (x i) c t
  have hf : Continuous f := by
    refine continuous_pi fun i ↦ ?_
    change Continuous (fun x : Cube ↦ Icc.convexComb (x i) c t)
    exact Icc.continuous_convexComb_prod.comp (f := fun x : Cube ↦ (x i, c, t))
      ((continuous_apply i).prodMk continuous_const)
  have h (x : Cube) (i : ℕ) : (f x i : ℝ) ∈ Ioo (0 : ℝ) 1 ∧ |(f x i : ℝ) - x i| < ε := by
    have hlo := (x i).property.1
    have hhi := (x i).property.2
    change (1 - r) * (x i : ℝ) + r * (1 / 2) ∈ Ioo (0 : ℝ) 1 ∧
      |(1 - r) * (x i : ℝ) + r * (1 / 2) - x i| < ε
    rw [mem_Ioo, abs_lt]
    constructor <;> constructor <;> nlinarith
  exact ⟨f, hf, fun x ↦ mem_compl_pseudoBoundary.mpr fun i ↦ (h x i).1,
    fun x i ↦ (h x i).2⟩

/-- The pseudo-boundary of the cube is an absorbing boundary. -/
theorem isAbsorbingBoundary_pseudoBoundary : IsAbsorbingBoundary pseudoBoundary := by
  refine ⟨isSigmaCompact_pseudoBoundary, fun U ho hd ↦ ?_, fun C hc hs U ho hd ↦ ?_⟩
  · obtain ⟨D, ε, hε, h⟩ := close_of_diagonal ho hd
    obtain ⟨f, hf, hm, he⟩ := shrink_cube hε
    exact ⟨f, hf, hm, fun x ↦ h _ _ (fun i _ ↦ he x i)⟩
  · obtain ⟨D, ε, hε, h⟩ := close_of_diagonal ho hd
    obtain ⟨f, hf, hm, hfix, he⟩ := embed_pseudoBoundary hc hs D
    refine ⟨f, hf, hm, hfix, fun x ↦ h _ _ fun i hi ↦ ?_⟩
    rwa [he x i hi, sub_self, abs_zero]

/-- The pseudo-interior written as a product of open intervals. -/
def pseudoInteriorIntervals : ↥(pseudoBoundaryᶜ) ≃ₜ (ℕ → Ioo (0 : ℝ) 1) where
  toFun x i := ⟨(x.val i).val, mem_compl_pseudoBoundary.mp x.property i⟩
  invFun y := ⟨fun i ↦ ⟨(y i).val, (y i).property.1.le, (y i).property.2.le⟩,
    mem_compl_pseudoBoundary.mpr fun i ↦ (y i).property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_pi fun i ↦
    (continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal)).subtype_mk _
  continuous_invFun := (continuous_pi fun i ↦
    (continuous_subtypeVal.comp (continuous_apply i)).subtype_mk _).subtype_mk _

/-- The complement of the pseudo-boundary is homeomorphic to the
countable product of real lines. -/
def pseudoInteriorReal : ↥(pseudoBoundaryᶜ) ≃ₜ (ℕ → ℝ) :=
  pseudoInteriorIntervals.trans (Homeomorph.piCongrRight fun _ ↦
    SeparatedRealSubsets.intervalReal 0 1 zero_lt_one)

end TopologyByExample.Banach
