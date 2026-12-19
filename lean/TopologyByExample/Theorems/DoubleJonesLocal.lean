/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DoubleJonesConnected
import Mathlib.Tactic.TypeStar

/-!
# A localised Jones argument

`DoubleJones.Data.DeletedSpace.not_completelyRegularSpace` shows that the deleted double Jones
space is not completely regular when continuous `[0, 1]`-valued functions on the full space agree
at the two ends. This file localises the argument at the upper end: if the deleted space is
regular, no open set containing the upper end is completely regular. The global statement is the
case of the whole space (a completely regular space is regular).

## Main results

* `exists_continuous_of_completelyRegularSpace_nhd`: in a regular space, a point with a completely
  regular open neighbourhood is separated by continuous `[0, 1]`-valued functions from the
  complement of each of its open neighbourhoods.
* `DoubleJones.Data.DeletedSpace.not_completelyRegularSpace_of_mem`: the localised Jones argument.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample

/-- In a regular space, a point with a completely regular open neighbourhood is separated by a
continuous `[0, 1]`-valued function from the complement of each of its open neighbourhoods:
separate it inside the completely regular neighbourhood from the complement of a closed
neighbourhood, and extend by `1`. -/
theorem exists_continuous_of_completelyRegularSpace_nhd {X : Type*} [TopologicalSpace X]
    [RegularSpace X] {p : X} {W : Set X} (hW : IsOpen W) (hpW : p ∈ W)
    [CompletelyRegularSpace W] {V : Set X} (hV : IsOpen V) (hpV : p ∈ V) :
    ∃ f : X → I, Continuous f ∧ f p = 0 ∧ EqOn f 1 Vᶜ := by
  classical
  obtain ⟨C, ⟨hCn, hCc⟩, hCWV⟩ :=
    (closed_nhds_basis p).mem_iff.1 (inter_mem (hW.mem_nhds hpW) (hV.mem_nhds hpV))
  obtain ⟨g, hg, hgp, hg1⟩ := CompletelyRegularSpace.completely_regular_isOpen (⟨p, hpW⟩ : W)
    (Subtype.val ⁻¹' interior C) (isOpen_interior.preimage continuous_subtypeVal)
    (mem_interior_iff_mem_nhds.2 hCn)
  let F : X → I := fun x ↦ if hx : x ∈ W then g ⟨x, hx⟩ else 1
  have hF1 : EqOn F 1 Cᶜ := fun x hx ↦ by
    by_cases hxW : x ∈ W
    · simp only [F, hxW, dite_true]
      exact hg1 fun h ↦ hx (interior_subset h)
    · simp [F, hxW]
  refine ⟨F, continuous_iff_continuousAt.2 fun x ↦ ?_, by simp [F, hpW, hgp],
    fun x hx ↦ hF1 fun hxC ↦ hx (hCWV hxC).2⟩
  by_cases hxW : x ∈ W
  · have : ContinuousOn F W := by
      rw [continuousOn_iff_continuous_domRestrict]
      convert hg using 1
      funext y
      simp [F, y.property]
    exact this.continuousAt (hW.mem_nhds hxW)
  · have hxC : x ∉ C := fun h ↦ hxW (hCWV h).1
    exact (continuousAt_const (y := (1 : I))).congr
      (Filter.eventuallyEq_of_mem (hCc.isOpen_compl.mem_nhds hxC) fun y hy ↦ (hF1 hy).symm)

namespace DoubleJones.Data.DeletedSpace

variable {Y : Type*} [TopologicalSpace Y]

/-- **The localised Jones argument.** If the deleted double Jones space is regular and continuous
`[0, 1]`-valued functions on the full space agree at the two ends, no open set containing the
upper end is completely regular. -/
theorem not_completelyRegularSpace_of_mem (d : Data Y) [T2Space (Space d)]
    [RegularSpace (DeletedSpace d)] (h_eq : ∀ f : C(Space d, unitInterval), f .neg = f .pos)
    {W : Set (DeletedSpace d)} (hW : IsOpen W) (hpW : pos d ∈ W) :
    ¬CompletelyRegularSpace W := by
  classical
  intro _
  obtain ⟨U, V, hu, hv, hU, hV, hd⟩ := t2_separation
    (show (Space.neg : Space d) ≠ .pos by intro h; cases h)
  obtain ⟨f, hf, hfp, hfo⟩ := exists_continuous_of_completelyRegularSpace_nhd
    hW hpW (hv.preimage continuous_subtypeVal) (show (pos d).val ∈ V from hV)
  let F (x : Space d) : unitInterval :=
    if hx : x ≠ .neg then f ⟨x, hx⟩ else 1
  have hF (x : DeletedSpace d) : F x.val = f x := by
    simp only [ne_eq, dite_not, (show x.val ≠ .neg from x.property), ↓reduceDIte, F]
  have hFU : EqOn F 1 U := by
    intro x hx
    by_cases hn : x = .neg
    · simp only [ne_eq, dite_not, hn, ↓reduceDIte, Pi.one_apply, F]
    · exact (hF ⟨x, hn⟩).trans (hfo (show x ∉ V from disjoint_left.mp hd hx))
  have hFD : ContinuousOn F ({Space.neg}ᶜ : Set (Space d)) := by
    rw [continuousOn_iff_continuous_domRestrict]
    exact hf.congr (fun x ↦ (hF x).symm)
  have hFc : Continuous F := continuous_iff_continuousAt.mpr fun x ↦ by
    by_cases hx : x = .neg
    · exact ((continuousOn_congr hFU).mpr continuousOn_const).continuousAt (hu.mem_nhds (hx ▸ hU))
    · exact hFD.continuousAt (d.isClosed_singleton_neg.isOpen_compl.mem_nhds hx)
  have eq := h_eq ⟨F, hFc⟩
  rw [show (⟨F, hFc⟩ : C(Space d, unitInterval)) .neg = 1 by simp [F],
      show (⟨F, hFc⟩ : C(Space d, unitInterval)) .pos = 0 from (hF (pos d)).trans hfp] at eq
  exact one_ne_zero eq

end DoubleJones.Data.DeletedSpace

end TopologyByExample
