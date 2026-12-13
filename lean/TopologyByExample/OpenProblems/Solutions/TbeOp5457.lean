/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Theorems.PolishSpacesAtlasV3

/-!
# TBE-OP-5457: compact, connected, not path-connected, not FPP, not bihomogeneous Polish space

We prove
`FrontierMined.PolishSpacesRowMUA5x106ConnectedAndNotPathConnectedAndNotFixedPointProperHF68965`
using `ClosedPointWedge Circle ClosedTopologistsSineCurve`. Both summands are compact connected
Polish spaces; `Circle` lacks the fixed-point property, `ClosedTopologistsSineCurve` is not
path-connected, and the wedge point is a cut point whereas other circle points are not, breaking
homogeneity (and hence bihomogeneity).
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5457

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

private theorem circle_not_fixedPointProperty : ¬FixedPointProperty Circle := fun ⟨h⟩ ↦ by
  obtain ⟨z, hz⟩ := h (fun z : Circle ↦ -z) continuous_neg
  have h0 : (z : ℂ) = 0 := by
    have hc : (-z : Circle).val = z.val := congrArg Subtype.val hz
    simp only [Circle.coe_neg] at hc
    linear_combination -hc / 2
  have h1 : ‖(z : ℂ)‖ = 1 := Circle.norm_coe z
  rw [h0, norm_zero] at h1
  norm_num at h1

private theorem circle_isPreconnected_compl (x : Circle) : IsPreconnected ({x}ᶜ : Set Circle) := by
  let f : ℝ → Circle := fun t ↦ x * Circle.exp t
  have hf : Continuous f := continuous_const.mul Circle.exp.continuous
  have hEq : f '' Set.Ioo (0 : ℝ) (2 * Real.pi) = {x}ᶜ := by
    ext z
    simp only [Set.mem_image, Set.mem_Ioo, Set.mem_compl_iff, Set.mem_singleton_iff]
    constructor
    · rintro ⟨t, ⟨ht0, ht2⟩, rfl⟩ heq
      have h1 : Circle.exp t = 1 := by
        simpa [f] using congrArg (x⁻¹ * ·) heq
      have hc : Complex.exp (t * Complex.I) = 1 := congrArg Subtype.val h1
      rw [Complex.exp_eq_one_iff] at hc
      obtain ⟨n, hn⟩ := hc
      have hr : t = n * (2 * Real.pi) := by
        simpa [Complex.mul_re] using congrArg Complex.im hn
      have hn0 : (0 : ℝ) < n := by nlinarith [Real.pi_pos]
      have hn1 : (n : ℝ) < 1 := by nlinarith [Real.pi_pos]
      have hni0 : 0 < n := by exact_mod_cast hn0
      have hni1 : n < 1 := by exact_mod_cast hn1
      omega
    · intro hzx
      let w : Circle := x⁻¹ * z
      have hw1 : w ≠ 1 := fun hw ↦ hzx (by simpa [w] using congrArg (x * ·) hw)
      have harg_ne : Complex.arg (w : ℂ) ≠ 0 := fun ha ↦ by
        apply hw1
        apply Subtype.ext
        have habs := Complex.norm_mul_exp_arg_mul_I (w : ℂ)
        rw [Circle.norm_coe w, ha] at habs
        simpa using habs.symm
      by_cases hpos : 0 < Complex.arg (w : ℂ)
      · refine ⟨Complex.arg (w : ℂ), ⟨hpos, lt_of_le_of_lt (Complex.arg_le_pi _)
          (by linarith [Real.pi_pos])⟩, ?_⟩
        have hexp : Circle.exp (Complex.arg (w : ℂ)) = w := by
          apply Subtype.ext
          have habs := Complex.norm_mul_exp_arg_mul_I (w : ℂ)
          rw [Circle.norm_coe w] at habs
          rw [Circle.coe_exp]
          simpa using habs
        change x * Circle.exp (Complex.arg (w : ℂ)) = z
        rw [hexp]; simp [w]
      · have hneg : Complex.arg (w : ℂ) < 0 := lt_of_le_of_ne (not_lt.1 hpos) harg_ne
        refine ⟨Complex.arg (w : ℂ) + 2 * Real.pi,
          ⟨by linarith [Complex.neg_pi_lt_arg (w : ℂ)], by linarith⟩, ?_⟩
        have hexp : Circle.exp (Complex.arg (w : ℂ) + 2 * Real.pi) = w := by
          apply Subtype.ext
          have habs := Complex.norm_mul_exp_arg_mul_I (w : ℂ)
          rw [Circle.norm_coe w] at habs
          rw [Circle.coe_exp]
          have hper : ((Complex.arg (w : ℂ) + 2 * Real.pi : ℝ) : ℂ) * Complex.I =
              (Complex.arg (w : ℂ) : ℂ) * Complex.I + 2 * Real.pi * Complex.I := by
            push_cast; ring
          rw [hper, Complex.exp_add, Complex.exp_two_pi_mul_I, mul_one]
          simpa using habs
        change x * Circle.exp (Complex.arg (w : ℂ) + 2 * Real.pi) = z
        rw [hexp]; simp [w]
  rw [← hEq]
  exact isPreconnected_Ioo.image f hf.continuousOn

/-- TBE-OP-5457: `ClosedPointWedge Circle ClosedTopologistsSineCurve` is a compact, connected,
non-path-connected, non-bihomogeneous Polish space without the fixed-point property. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA5x106ConnectedAndNotPathConnectedAndNotFixedPointProperHF68965 :=
  by
  have hX : HasClosedPoint Circle := ⟨⟨1, isClosed_singleton⟩⟩
  have hY : HasClosedPoint ClosedTopologistsSineCurve :=
    ⟨⟨ClosedTopologistsSineCurve.origin, isClosed_singleton⟩⟩
  have _ : TopologicalSpace.IsCompletelyMetrizableSpace ClosedTopologistsSineCurve :=
    ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
  have _ : Nontrivial Circle := ⟨⟨1, -1, fun h ↦ by
    have := congrArg Subtype.val h; norm_num at this⟩⟩
  have _ : Nontrivial ClosedTopologistsSineCurve :=
    ⟨⟨ClosedTopologistsSineCurve.origin,
      ⟨(1, Real.sin 1), Or.inl ⟨1, ⟨zero_lt_one, le_rfl⟩, by simp⟩⟩,
      fun h ↦ by
        have := congrArg (Prod.fst ∘ Subtype.val) h
        norm_num [ClosedTopologistsSineCurve.origin] at this⟩⟩
  obtain ⟨x, hx⟩ := exists_ne (ClosedPointWedge.canonicalBasepoint hX)
  have hnb : ¬BihomogeneousSpace (ClosedPointWedge Circle ClosedTopologistsSineCurve) := fun hb ↦
    wedge_not_homogeneous_of_nonCutPoint_left ⟨x, hx, circle_isPreconnected_compl x⟩
      ⟨fun a b ↦ let ⟨e, he, _⟩ := hb.out a b; ⟨e, he⟩⟩
  exact ⟨ClosedPointWedge Circle ClosedTopologistsSineCurve, inferInstance, hnb,
    wedge_compactSpace,
    ClosedPointWedge.isCompletelyMetrizableSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    ClosedPointWedge.preconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ circle_not_fixedPointProperty (wedge_fixedPointProperty_iff.1 h).1,
    fun h ↦ ClosedTopologistsSineCurve.not_pathPreconnectedSpace
      (ClosedPointWedge.pathPreconnectedSpace_iff.1 h).2,
    wedge_separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5457
