/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CurveTestsPower
public import TopologyByExample.Theorems.ThinPlaneSets

/-!
# Algebraic topology of arbitrary plane sets of empty interior

A plane set of empty interior may be unbounded and far from closed. Each
compact subset still has covering dimension at most one. Applying the
compact tests gives asphericity and torsion restrictions on the whole
space. This covers all frontiers of closed plane sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {S : Set ℂ}

/-- Continuous maps from compact spaces into a plane set with empty interior
factor through compacta of covering dimension at most one. -/
theorem compactTest_of_emptyInterior (hs : interior S = ∅) : CurveHomology.CompactTest S := by
  intro A _ _ _ _ f
  let g := fun x ↦ (f x : ℂ)
  have hg : Continuous g := continuous_subtypeVal.comp f.continuous
  have hm : range g ⊆ S := range_subset_iff.mpr fun x ↦ (f x).property
  have hd := dimAtMostOneSpace_of_isCompact_emptyInterior (isCompact_range hg)
    (eq_empty_of_subset_empty ((interior_mono hm).trans hs.le))
  refine ⟨range g, inferInstance, inferInstance, hd,
    ⟨Set.rangeFactorization g, hg.rangeFactorization⟩, ⟨inclusion hm, continuous_inclusion hm⟩, ?_⟩
  rfl

/-- Asphericity, torsion-free fundamental groups and the integral homology
of a curve follow for any such set. -/
theorem curveGroups_of_emptyInterior (hs : interior S = ∅) :
    AsphericalSpace S ∧ TorsionFreeFundamentalGroupSpace S ∧ CurveHomology.Conclusion S :=
  CurveTests.conclusion (CurveTests.of_strict (compactTest_of_emptyInterior hs))

/-- The frontier of any closed plane set has trivial higher homotopy
groups, torsion-free fundamental groups, torsion-free integral homology,
and no integral homology in degrees two or higher. -/
theorem curveGroups_frontier (hs : IsClosed S) :
    AsphericalSpace (frontier S) ∧ TorsionFreeFundamentalGroupSpace (frontier S) ∧
      CurveHomology.Conclusion (frontier S) :=
  curveGroups_of_emptyInterior (interior_frontier hs)

end TopologyByExample
