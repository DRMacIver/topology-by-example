/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Spaces.OmegaOnePlusOne
import Mathlib.Analysis.Real.Cardinality

/-!
# Rational cuts missing the image of a function on the closed ordinal interval

Every continuous real-valued function on the closed ordinal interval has compact
countable image. Cover the image by short intervals with rational endpoints
missing it. The endpoints of a finite subcover have a common positive distance
from the image, and the comparisons they induce determine real values to within
the prescribed error.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set OnePoint

namespace TopologyByExample.OpenProblems.Resolved.CpOrdinalBins

private theorem countable_image (f : CpSpace (OnePoint OmegaOne)) :
    (range f.val).Countable := by
  let g (x : OmegaOne) := f.val x
  have hg : Continuous g := f.property.comp continuous_coe
  obtain ⟨a, ha⟩ := OmegaOnePlusOne.exists_forall_ge_apply_eq hg
  refine (((OmegaOne.countable_Iic a).image g).insert (f.val ∞)).mono ?_
  rintro _ ⟨x, rfl⟩
  cases x using OnePoint.rec with
  | infty => exact mem_insert _ _
  | coe x =>
    apply mem_insert_of_mem
    rcases le_total x a with h | h
    · exact ⟨x, h, rfl⟩
    · exact ⟨a, le_refl a, (ha x h).symm⟩

private theorem gap (f : CpSpace (OnePoint OmegaOne)) (a b : ℝ) (hab : a < b) :
    ∃ r : ℚ, a < (r : ℝ) ∧ (r : ℝ) < b ∧ (r : ℝ) ∉ range f.val := by
  have hn : ¬ Ioo a b ⊆ range f.val :=
    fun h ↦ hab.not_ge (Cardinal.Real.Ioo_countable_iff.mp ((countable_image f).mono h))
  obtain ⟨x, hx, hx'⟩ := not_subset.mp hn
  obtain ⟨r, hr, hr'⟩ := Rat.denseRange_cast.exists_mem_open
    (isOpen_Ioo.inter (isCompact_range f.property).isClosed.isOpen_compl)
      (show (Ioo a b ∩ (range f.val)ᶜ).Nonempty from ⟨x, hx, hx'⟩)
  exact ⟨r, hr.1, hr.2, hr'⟩

/-- A finite list of rational thresholds works uniformly with a positive margin.
The comparison is valid against an arbitrary real number. -/
public theorem bins (f : CpSpace (OnePoint OmegaOne)) (ε : ℝ) (hε : 0 < ε) :
    ∃ (Γ : Finset ℚ) (δ : ℝ), 0 < δ ∧ (∀ x, ∀ r ∈ Γ, δ ≤ |f.val x - r|) ∧
      ∀ x (y : ℝ), (∀ r ∈ Γ, ((r : ℝ) < f.val x ↔ (r : ℝ) < y)) → |f.val x - y| < ε := by
  classical
  choose l ll lr hl using fun x ↦ gap f _ _ (sub_lt_self (f.val x) (half_pos hε))
  choose r rl rr hr using fun x ↦ gap f _ _ (lt_add_of_pos_right (f.val x) (half_pos hε))
  let U (x : OnePoint OmegaOne) := Ioo (l x : ℝ) (r x : ℝ)
  have hK := isCompact_range f.property
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U (fun _ ↦ isOpen_Ioo) (by
    rintro _ ⟨x, rfl⟩
    exact mem_iUnion.mpr ⟨x, lr x, rl x⟩)
  let Γ := t.image l ∪ t.image r
  have hΓ (q : ℚ) (hq : q ∈ Γ) : (q : ℝ) ∉ range f.val := by
    rcases Finset.mem_union.mp hq with h | h
    · obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp h
      exact hl x
    · obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp h
      exact hr x
  have hS := (Γ.finite_toSet.image ((↑) : ℚ → ℝ)).isCompact
  have hd : Continuous (fun p : ℝ × ℝ ↦ |p.1 - p.2|) := by fun_prop
  obtain ⟨δ, hδ, hdist⟩ := (hK.prod hS).exists_forall_le' hd.continuousOn
    (a := 0) (by
      rintro ⟨x, y⟩ ⟨hx, q, hq, hqy⟩
      exact abs_pos.mpr (sub_ne_zero.mpr fun h ↦ hΓ q hq ((hqy.trans h.symm).symm ▸ hx)))
  refine ⟨Γ, δ, hδ, fun x q hq ↦ hdist (f.val x, q)
    ⟨mem_range_self x, q, hq, rfl⟩, fun x y hy ↦ ?_⟩
  obtain ⟨z, hz, hx⟩ := mem_iUnion₂.mp (ht (mem_range_self x))
  have hxl : (l z : ℝ) < f.val x := hx.1
  have hxr : f.val x < (r z : ℝ) := hx.2
  have hyl := (hy (l z) (Finset.mem_union_left _ (Finset.mem_image_of_mem l hz))).mp hxl
  have hyr := le_of_not_gt (mt (hy (r z)
    (Finset.mem_union_right _ (Finset.mem_image_of_mem r hz))).mpr hxr.not_gt)
  rw [abs_lt]
  constructor <;> linarith [ll z, rr z]

end TopologyByExample.OpenProblems.Resolved.CpOrdinalBins
