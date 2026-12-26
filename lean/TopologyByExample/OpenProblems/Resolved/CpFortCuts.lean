/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.Spaces.OmegaOne

/-!
# The compact set of ordinal cuts

The cuts of the countable ordinals, together with the empty tail, form
a compact subset of the product of lines. In any subspace containing
the cuts, this compact subset still has uncountable tightness.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set _root_.OnePoint

namespace TopologyByExample.OpenProblems.Resolved.CpFort

/-- The indicator of the tail beginning at a given countable ordinal,
or zero for the extra point. -/
public noncomputable def cut (x : OnePoint OmegaOne) (i : OmegaOne) : ℝ :=
  (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic i).indicator (fun _ ↦ 1) x

public theorem cut_zero (i : OmegaOne) : cut ∞ i = 0 :=
  indicator_of_notMem infty_notMem_image_coe _

public theorem cut_eq (β i : OmegaOne) : cut β i = if β ≤ i then 1 else 0 := by
  simp [cut, indicator, OnePoint.coe_injective.mem_set_image]

private theorem continuous_cut : Continuous cut := by
  apply continuous_pi
  intro i
  have h : IsClopen (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic i) :=
    ⟨isClosed_image_coe.mpr ⟨isClosed_Iic, OmegaOne.isCompact_Iic i⟩,
      isOpen_image_coe.mpr (OmegaOne.isOpen_Iic i)⟩
  exact h.continuous_indicator continuous_const

/-- No subspace of the product containing every cut has only countably
tight compact subsets. -/
public theorem obstruction (Y : Set (OmegaOne → ℝ)) (h : ∀ x, cut x ∈ Y) :
    ∃ B : Set Y, IsCompact B ∧ ¬CountablyTightSpace B := by
  let g (x : OnePoint OmegaOne) : Y := ⟨cut x, h x⟩
  have hg : Continuous g := continuous_cut.subtype_mk _
  refine ⟨range g, isCompact_range hg, ?_⟩
  intro ht
  let a := rangeFactorization g
  have ha : Continuous a := hg.rangeFactorization
  let t (β : OmegaOne) := a β
  have hcl : a ∞ ∈ closure (range t) := by
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨β, hβ⟩ := OnePoint.denseRange_coe.exists_mem_open (ho.preimage ha) ⟨∞, hu⟩
    exact ⟨t β, hβ, mem_range_self β⟩
  obtain ⟨C, hC, hc, hx⟩ := ht.out _ _ hcl
  have : Countable C := hc.to_subtype
  choose b hb using fun y : C ↦ hC y.property
  obtain ⟨i, hi⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  let H := {y : range g | y.val.val i = 1}
  have hh : IsClosed H := isClosed_eq
    ((continuous_apply i).comp (continuous_subtypeVal.comp continuous_subtypeVal)) continuous_const
  have hs : C ⊆ H := by
    intro y hy
    let z : C := ⟨y, hy⟩
    rw [← show t (b z) = y from hb z]
    change cut (b z) i = 1
    rw [cut_eq, ite_eq_left (show b z ≤ i from hi (mem_range_self z))]
  have h₁ : cut ∞ i = 1 := closure_minimal hs hh hx
  exact zero_ne_one ((cut_zero i).symm.trans h₁)

end TopologyByExample.OpenProblems.Resolved.CpFort
