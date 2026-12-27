/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RationalTree
public import TopologyByExample.Spaces.ReducedRationalTree
import all TopologyByExample.Spaces.RationalTree
import all TopologyByExample.Spaces.ReducedRationalTree
import TopologyByExample.Theorems.RelativeSpecialization

/-!
# The separation quotient of the rational tree

Forget the labels above the current level. They occur in no test for membership
in an open set. The resulting retraction is a homotopy equivalence and identifies
the reduced tree with the separation quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.RationalTree



/-- Retain the labels through the current level. -/
def reduce (x : RationalTree) : ReducedRationalTree where
  level := x.level
  label i := if i ≤ x.level then x.lab i else 0
  bottom := ⟨cut x - 1, fun i hi ↦ by
    split
    · exact zero_below (by omega)
    · rfl⟩
  top i hi := ite_eq_right (not_le_of_gt hi)

/-- Pad the finite history with zeros above the last choice. -/
def pad (x : ReducedRationalTree) : RationalTree :=
  ⟨x.level, Finsupp.ofSupportFinite x.label (ReducedRationalTree.finite_labels x)⟩

private theorem label_of_le (x : RationalTree) {i : ℤ} (hi : i ≤ x.level) :
    (reduce x).label i = x.lab i := ite_eq_left hi

/-- Padding is a right inverse to reduction. -/
theorem reduce_pad (x : ReducedRationalTree) : reduce (pad x) = x := by
  refine ReducedRationalTree.ext rfl ?_
  funext i
  change (if i ≤ x.level then x.label i else 0) = x.label i
  split
  · rfl
  · exact (x.top i (by omega)).symm

/-- Reduction is continuous. -/
theorem continuous_reduce : Continuous reduce := by
  refine continuous_def.mpr fun S hs ↦ isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, hxU, hU⟩ := ReducedRationalTree.isOpen_iff.mp hs (reduce x) hx
  refine ⟨U, hu, ?_, fun y hy ↦ hU ⟨hy.1, fun i hi ↦ ?_, ?_⟩⟩
  · exact label_of_le x le_rfl ▸ hxU
  · change i < x.level at hi
    rw [label_of_le y (hi.le.trans hy.1), label_of_le x hi.le]
    exact hy.2.1 i hi
  · change (reduce y).label x.level ∈ U
    rw [label_of_le y hy.1]
    exact hy.2.2

/-- The zero-padded section is continuous. -/
theorem continuous_pad : Continuous pad := by
  refine continuous_def.mpr fun S hs ↦ ReducedRationalTree.isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, hxU, hU⟩ := isOpen_iff.mp hs (pad x) hx
  exact ⟨U, hu, hxU, fun _ hy ↦ hU hy⟩

/-- The labels hidden above the current vertex do not affect open membership. -/
theorem inseparable_pad_reduce (x : RationalTree) : Inseparable (pad (reduce x)) x := by
  refine inseparable_iff_forall_isOpen.mpr fun S hs ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩
  · obtain ⟨U, -, hm, hu⟩ := isOpen_iff.mp hs _ hx
    exact hu ⟨le_rfl, fun i hi ↦ (label_of_le x hi.le).symm,
      (label_of_le x le_rfl) ▸ hm⟩
  · obtain ⟨U, -, hm, hu⟩ := isOpen_iff.mp hs _ hx
    exact hu ⟨le_rfl, fun i hi ↦ label_of_le x hi.le,
      (show (reduce x).label x.level ∈ U from (label_of_le x le_rfl).symm ▸ hm)⟩

open SeparationQuotient in
/-- Truncating the labels gives the separation quotient of the rational tree. -/
def quotientHomeomorph : SeparationQuotient RationalTree ≃ₜ ReducedRationalTree where
  toFun := lift reduce (fun _ _ h ↦ (h.map continuous_reduce).eq)
  invFun := SeparationQuotient.mk ∘ pad
  left_inv q := by
    obtain ⟨x, rfl⟩ := surjective_mk q
    exact mk_eq_mk.mpr (inseparable_pad_reduce x)
  right_inv := reduce_pad
  continuous_toFun := continuous_lift continuous_reduce
  continuous_invFun := continuous_mk.comp continuous_pad

/-- Clearing the unused labels deforms the rational tree onto the reduced tree. -/
theorem deformation :
    (ContinuousMap.id RationalTree).HomotopicRel
      ⟨pad ∘ reduce, continuous_pad.comp continuous_reduce⟩ (range pad) := by
  apply SpecializationContractions.homotopicRel_of_specializes
  · intro x
    exact (inseparable_iff_specializes_and.mp (inseparable_pad_reduce x)).2
  rintro _ ⟨x, rfl⟩
  exact (congrArg pad (reduce_pad x)).symm

/-- The unreduced rational tree admits a fixed-point-free level shift. -/
theorem not_homeomorphismFixedPoint : ¬HomeomorphismFixedPointProperty RationalTree := by
  intro h
  obtain ⟨x, hx⟩ := h.out (shiftHomeo (OrderIso.addRight 1))
  have hl : x.level + 1 = x.level := congrArg level hx
  omega

/-- The fixed-point-free shift on finite histories also acts on the quotient. -/
theorem quotient_not_homeomorphismFixedPoint :
    ¬HomeomorphismFixedPointProperty (SeparationQuotient RationalTree) :=
  fun h ↦ ReducedRationalTree.not_homeomorphismFixedPoint
    ((Homeomorph.homeomorphismFixedPointProperty_iff quotientHomeomorph).mp h)

end TopologyByExample.RationalTree
