/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Indices
public import TopologyByExample.Slices.Dispersion.Circle
import all TopologyByExample.Slices.Dispersion.TailCover
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.CWComplexExclusionsBase

/-!
# Direct examples from the circle and subsingletons

Rotating the circle gives a fixed-point-free map, while rotating the
punctured chart identifies each punctured circle with a line. For a
subsingleton the fixed-point property is equivalent to nonemptiness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.PilotPriorDirect

open Pilot CWComplexes LocalHomotopy PolishSpaces Refinements

/-- The direct assignment with nonzero first homology. -/
def circleRow : Signs :=
  ⟨true, true, true, true, true, true, true, true,
    true, true, true, false, true, true, false, false⟩

/-- The circle realizes the row with nontrivial first homology. -/
theorem circle : circleRow.Matches Circle := by
  obtain ⟨-, ha, hb, hz, hp, hg, hd, hm, hs, hc, ht, hh, hw⟩ := circleSummand
  have := Circle.locallyPathConnectedSpace
  have := injectivelyPathConnectedSpace_of_t2_pathPreconnected (X := Circle)
  have := locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected (X := Circle)
  simp only [circleRow, Signs.Matches, Bool.false_eq_true, iff_false, iff_true]
  refine ⟨ha, hb, hz, hp, hg.mpr trivial, hd.mpr trivial,
    .of_locallyInjectivelyPathConnectedSpace, hm, hs, hc, ht.mpr trivial,
    hh.mp, hw, .of_injectivelyPathConnectedSpace, ?_, ?_⟩
  · intro h
    have := Circle.nontrivial
    obtain ⟨a, ha⟩ := exists_ne (1 : Circle)
    obtain ⟨x, hx⟩ := h.out (fun x ↦ a * x) (continuous_const.mul continuous_id)
    exact ha (mul_right_cancel (hx.trans (one_mul x).symm))
  intro h
  obtain ⟨x, hx⟩ := h.exists_point
  obtain ⟨e⟩ := Circle.nonempty_onePoint_real_homeomorph
  let p := (OnePoint.infty : OnePoint ℝ)
  let f := e.trans (Homeomorph.mulLeft (x / e p))
  have he : f p = x := div_mul_cancel _ _
  apply hx
  apply f.isPreconnected_preimage.mp
  rw [preimage_compl, show f ⁻¹' {x} = {p} by rw [← he]; ext; simp, OnePoint.compl_infty]
  exact isPreconnected_range OnePoint.continuous_coe

/-- The two direct assignments of subsingletons. -/
def tiny (f : Bool) : Signs :=
  ⟨true, true, true, true, true, true, true, true,
    true, true, true, true, true, true, f, false⟩

private theorem tiny_matches {X : Type} [TopologicalSpace X] [Subsingleton X]
    {f : Bool} (hf : Nonempty X ↔ f) : (tiny f).Matches X := by
  have ha (s : Set X) : ArcConnectedSpace s :=
    ⟨fun x y h ↦ (h (Subsingleton.elim x y)).elim⟩
  have hm : SemiContractible X := by
    apply semi_of_weak
    intro x
    have : Nonempty X := ⟨x⟩
    have := CWComplexes.nonempty_subsingleton_contractible (X := X)
    exact weak_of_contractible x
  simp only [tiny, Signs.Matches, Bool.false_eq_true, iff_false, iff_true]
  refine ⟨Alpha.firstCountable, inferInstance, countableDimensional_of_subsingleton,
    CountablePiWeight.of_second, subsingleton_finitelyGeneratedHomology,
    HasCountableDispersionSet.of_countable,
    ⟨fun _ U ho hx ↦ ⟨U, ho, hx, Subset.rfl, ha U⟩⟩, hm, strong_of_paracompact,
    subparacompact_compact, subsingleton_torsionFreeFundamentalGroup,
    subsingleton_trivialFirstHomology, ⟨_, isBasis_countableBasis _,
      (le_aleph0_iff_set_countable.mpr (countable_countableBasis _)).trans aleph0_le_continuum⟩,
    ⟨fun x y h ↦ (h (Subsingleton.elim x y)).elim⟩, Iff.trans ?_ hf, ?_⟩
  · refine ⟨fun _ ↦ nonempty_of_fixedPointProperty, fun ⟨x⟩ ↦ ?_⟩
    exact ⟨fun _ _ ↦ ⟨x, Subsingleton.elim _ _⟩⟩
  intro h
  obtain ⟨x, hx⟩ := h.exists_point
  exact hx (Set.Subsingleton.isPreconnected fun _ _ _ _ ↦ Subsingleton.elim _ _)

/-- The empty and singleton spaces select the two fixed-point signs. -/
theorem tiny_choice (f : Bool) :
    ∃ (X : Type) (_ : TopologicalSpace X), (tiny f).Matches X := by
  cases f with
  | false => exact ⟨Empty, inferInstance, tiny_matches (by simp)⟩
  | true => exact ⟨Unit, inferInstance, tiny_matches (by simp only [iff_true]; infer_instance)⟩

end TopologyByExample.PilotPriorDirect
