/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SorgenfreyBoxes

/-!
# Strict coordinates and mixed-topology interiors

A point of a lower-limit box which is strictly above its lower endpoint in one
coordinate is an interior point when that coordinate is given the ordinary
real topology. This is the geometric step in the finite-power argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.SorgenfreyPower

variable {ι : Type*} [Finite ι]

/-- A strict coordinate of a box gives interior in the corresponding mixed topology. -/
theorem mem_mixedInterior_of_box {U : Set (ι → ℝₗ)} {r : ℝₗ}
    {y z : ι → ℝₗ} (i : ι) (hbox : box r y ⊆ U) (hz : z ∈ box r y)
    (hstrict : y i < z i) : z ∈ mixedInterior U i := by
  classical
  let O : Set (Mixed i) :=
    {w | (∀ j : {j : ι // j ≠ i}, y j ≤ w.1 j ∧ w.1 j < y j + r) ∧
      SorgenfreyLine.toReal (y i) < w.2 ∧ w.2 < SorgenfreyLine.toReal (y i + r)}
  have hOo : IsOpen O := by
    have he : O = (⋂ j : {j : ι // j ≠ i},
        (fun w : Mixed i ↦ w.1 j) ⁻¹' Ico (y j) (y j + r)) ∩
      Prod.snd ⁻¹' Ioo (SorgenfreyLine.toReal (y i)) (SorgenfreyLine.toReal (y i + r)) := by
      ext w
      simp [O]
    rw [he]
    exact (isOpen_iInter_of_finite fun j ↦
      (SorgenfreyLine.isOpen_Ico _ _).preimage ((continuous_apply j).comp continuous_fst)).inter
      (isOpen_Ioo.preimage continuous_snd)
  have hzO : mixedEquiv i z ∈ O :=
    ⟨fun j ↦ hz j, SorgenfreyLine.toReal_lt_toReal.2 hstrict,
      SorgenfreyLine.toReal_lt_toReal.2 (hz i).2⟩
  have hOU : O ⊆ mixedEquiv i '' U := by
    intro w hw
    let x := (mixedEquiv i).symm w
    have hix : SorgenfreyLine.toReal (x i) = w.2 :=
      congrArg Prod.snd ((mixedEquiv i).apply_symm_apply w)
    have hjx (j : {j : ι // j ≠ i}) : x j = w.1 j :=
      congrArg (fun a : Mixed i ↦ a.1 j) ((mixedEquiv i).apply_symm_apply w)
    refine ⟨x, hbox ?_, (mixedEquiv i).apply_symm_apply w⟩
    intro j
    by_cases hj : j = i
    · subst j
      constructor
      · apply SorgenfreyLine.toReal_le_toReal.1
        rw [hix]
        exact hw.2.1.le
      · apply SorgenfreyLine.toReal_lt_toReal.1
        rw [hix]
        exact hw.2.2
    · simpa only [hjx ⟨j, hj⟩] using hw.1 ⟨j, hj⟩
  exact mem_interior_iff_mem_nhds.2 (Filter.mem_of_superset (hOo.mem_nhds hzO) hOU)

end TopologyByExample.SorgenfreyPower
