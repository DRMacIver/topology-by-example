/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UnitPresentation
public import TopologyByExample.Theorems.RadialMore

/-!
# A σ-connected H-space with a nonabelian fundamental group

A closed fibre containing a tip must contain the attachment point. All tips
therefore receive the same label, and together they are dense.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Set

namespace TopologyByExample

open UnitTips.Space in
/-- The space with tips and a unit has no nontrivial countable closed partition. -/
theorem UnitTips.sigmaConnected {X : Type} [TopologicalSpace X] (p : X) :
    RadialMore.SigmaConnected (UnitTips.Space p) := by
  constructor
  intro f hf x y
  have ht (i : OmegaOne) : f (tip i) = f (base p) := by
    by_contra h
    exact ((hf (f (tip i))).isOpen_compl.2.1 (Ne.symm h) i) rfl
  have hc (z : UnitTips.Space p) : f z = f (base p) := by
    by_contra h
    have ho := (hf (f (base p))).isOpen_compl
    cases z with
    | tip i => exact h (ht i)
    | base a =>
      obtain ⟨i, hi⟩ := (ho.2.2.1 a h).exists
      exact hi (ht i)
    | e =>
      obtain ⟨i, hi⟩ := (ho.2.2.2 h).exists
      exact hi (ht i)
  exact (hc x).trans (hc y).symm

namespace UnitPresentation

/-- The additional unit lies in the same closed partition class as every base point. -/
theorem sigmaConnected : RadialMore.SigmaConnected Space :=
  UnitTips.sigmaConnected vertex

/-- Even σ-connectedness of an H-space does not force all fundamental groups to commute. -/
theorem sigmaConnected_example :
    AdmitsHSpaceStructure Space ∧ RadialMore.SigmaConnected Space ∧
      ¬ AbelianFundamentalGroupSpace Space :=
  ⟨hSpace, sigmaConnected, not_abelian⟩

end UnitPresentation
end TopologyByExample
