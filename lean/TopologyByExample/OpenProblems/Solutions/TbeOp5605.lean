/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.Spaces.ErdosNormExtension

/-!
# TBE-OP-5605: the Erdős norm-graph extension is not homogeneous

By `ErdosNormExtension.zero_mem_of_isClopen`, every clopen neighbourhood of `point` contains
`ErdosNormExtension.ofErdos 0`, so `point` cannot be separated from `ofErdos 0` by a clopen set.
By contrast, any point `z ∉ {point, ofErdos 0}` is the unique point in its fibre of the continuous
map `ErdosNormExtension.coordinates : ErdosNormExtension → (ℕ → dyadicValues)` into a
zero-dimensional Hausdorff space, and therefore can be separated from every other point by a clopen
set. Since this property is preserved by homeomorphisms, no autohomeomorphism maps `point` to any
point outside `{point, ofErdos 0}`. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5605

open TopologyByExample TopologyByExample.OpenProblems Set Topology
open scoped lp
open ErdosNormExtension

/-- Any point `z` of `ErdosNormExtension` outside `{point, ofErdos 0}` can be separated from any
other point `w ≠ z` by a clopen set. -/
theorem exists_isClopen_sep {z w : ErdosNormExtension}
    (hzp : z ≠ point) (hz0 : z ≠ ofErdos 0) (hzw : z ≠ w) :
    ∃ U : Set ErdosNormExtension, IsClopen U ∧ z ∈ U ∧ w ∉ U := by
  have hcoord_ne : coordinates z ≠ coordinates w := by
    intro hEq
    rcases eq_point_or_mem_range z with rfl | ⟨x, rfl⟩
    · exact hzp rfl
    rcases eq_point_or_mem_range w with rfl | ⟨y, rfl⟩
    · apply hz0
      congr 1
      apply Subtype.ext
      apply lp.ext
      funext n
      exact congrArg Subtype.val (congrFun hEq n)
    · exact hzw (congrArg ofErdos (original_eq_of_coordinates_eq hEq))
  have hd : dyadicValues.Countable := (Set.countable_range _).insert 0
  let _ : ZeroDimensionalSpace dyadicValues := hd.zeroDimensionalSpace
  obtain ⟨V, hVcl, hzV, hwV⟩ :=
    exists_isClopen_mem_of_isOpen (isOpen_ne (x := coordinates w)) hcoord_ne
  exact ⟨coordinates ⁻¹' V, hVcl.preimage continuous_coordinates, hzV, fun hw ↦ hwV hw rfl⟩

/-- Every autohomeomorphism of `ErdosNormExtension` sends `point` into `{point, ofErdos 0}`. -/
theorem image_point_mem_pair (h : ErdosNormExtension ≃ₜ ErdosNormExtension) :
    h point = point ∨ h point = ofErdos 0 := by
  by_contra hnot
  push Not at hnot
  have hne : h point ≠ h (ofErdos 0) := h.injective.ne (ofErdos_ne_point 0).symm
  obtain ⟨U, hUcl, hpU, h0U⟩ := exists_isClopen_sep hnot.1 hnot.2 hne
  exact h0U (zero_mem_of_isClopen (hUcl.preimage h.continuous) hpU)

/-- TBE-OP-5605: `ErdosNormExtension` is not homogeneous. -/
theorem disproved : ¬ FrontierMined.PartialMatchErdosNormExtensionHasHomogeneous := by
  intro hhom
  let e0 : CompleteErdosSpace :=
    ⟨lp.single 2 (0 : ℕ) (1 : ℝ), fun n ↦ by
      by_cases hn : n = 0
      · subst hn; right; exact ⟨0, by simp⟩
      · left; simp [lp.single_apply, hn]⟩
  let z0 : ErdosNormExtension := ofErdos e0
  obtain ⟨h, hh⟩ := hhom.out point z0
  rcases image_point_mem_pair h with hp | h0
  · exact ofErdos_ne_point e0 (hh.symm.trans hp)
  · have heq := congrArg (fun z : ErdosNormExtension ↦ z.val.1 0) (hh.symm.trans h0)
    change (lp.single 2 (0 : ℕ) (1 : ℝ) : ℓ²(ℕ, ℝ)) 0 = (0 : ℓ²(ℕ, ℝ)) 0 at heq
    simp [lp.single_apply] at heq

end TopologyByExample.OpenProblems.Solutions.TbeOp5605
