/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticDendrites
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticMainTopology
public import TopologyByExample.Theorems.CurveGroups
public import TopologyByExample.Theorems.ThinPlaneSets
import TopologyByExample.Theorems.DendriteRecognition
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Spaces.CWCircleBase

/-!
# The group trichotomy for locally connected quadratic Julia sets

If the filled Julia set has empty interior, the Julia set is a
dendrite. With one interior component it is a Jordan curve. In every
other locally connected case the fundamental group is nonabelian and
uncountable, and first homology is uncountable even with rational
coefficients. The proof uses only the elementary structure of the
Fatou components and general theorems on curves.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric TauCeti

namespace TopologyByExample

variable {c : ℂ}

/-- Every quadratic Julia set has covering dimension at most one. -/
theorem dimAtMostOneSpace_juliaSet (c : ℂ) : DimAtMostOneSpace (juliaSet c) :=
  dimAtMostOneSpace_frontier (isCompact_filledJuliaSet c)

private theorem compact_julia (c : ℂ) : CompactSpace (juliaSet c) :=
  isCompact_iff_compactSpace.mp (isCompact_juliaSet c)

attribute [local instance] dimAtMostOneSpace_juliaSet compact_julia

section

variable [LocallyConnectedSpace (juliaSet c)]

/-- Local connectedness gives local path connectedness. -/
theorem locallyPathConnectedSpace_juliaSet : LocallyPathConnectedSpace (juliaSet c) :=
  LocallyConnectedPaths.locallyPathConnectedSpace

/-- A locally connected quadratic Julia set is path connected. -/
theorem pathConnectedSpace_juliaSet : PathConnectedSpace (juliaSet c) := by
  have := isConnected_iff_connectedSpace.mp
    (isConnected_juliaSet_of_mem (c := c) mem_mandelbrotSet_of_locallyConnectedSpace_juliaSet)
  have := locallyPathConnectedSpace_juliaSet (c := c)
  exact .of_locallyPathConnectedSpace

private theorem lc_filled : LocallyConnectedSpace (filledJuliaSet c) :=
  (locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).mpr inferInstance

attribute [local instance] locallyPathConnectedSpace_juliaSet pathConnectedSpace_juliaSet lc_filled

/-- For locally connected Julia sets, the two cases with at most one
bounded Fatou component are precisely the dendrites and the Jordan curves. -/
theorem semiSimple_juliaSet_iff_dendrite_or_jordan :
    LocalHomotopy.SemiSimple (juliaSet c) ↔
      DendriteSpace (juliaSet c) ∨ IsJordanCurve (juliaSet c) := by
  rw [semiSimple_juliaSet_iff, dendriteSpace_juliaSet_iff,
    and_iff_right (inferInstance : LocallyConnectedSpace (juliaSet c))]
  rcases (interior (filledJuliaSet c)).eq_empty_or_nonempty with he | hn
  · rw [he]
    exact iff_of_true isPreconnected_empty (Or.inl rfl)
  · rw [or_iff_right hn.ne_empty]
    exact (isJordanCurve_juliaSet_iff hn).symm

/-- In the locally connected case the fundamental group is abelian
exactly when there is at most one bounded Fatou component. -/
theorem abelianFundamentalGroup_juliaSet_iff :
    AbelianFundamentalGroupSpace (juliaSet c) ↔ IsPreconnected (interior (filledJuliaSet c)) := by
  rw [← semiSimple_juliaSet_iff]
  refine ⟨fun _ ↦ LocalHomotopy.semiSimple_of_local_no_circle
    PolishSpaces.locally_no_circle_of_abelian, fun h ↦ ?_⟩
  rcases semiSimple_juliaSet_iff_dendrite_or_jordan.mp h with hd | hj
  · have := simplyConnectedSpace_juliaSet_iff.mpr ((dendriteSpace_juliaSet_iff c).mp hd).2
    exact CWComplexes.simplyConnected_abelianFundamentalGroup
  · obtain ⟨e⟩ := isJordanCurve_iff.mp hj
    exact (Homeomorph.abelianFundamentalGroupSpace_iff e).mpr
      CWManifolds.circle_abelianFundamentalGroup

/-- Countability gives the same test on the fundamental group. -/
theorem countable_fundamentalGroup_juliaSet_iff (x : juliaSet c) :
    Countable (FundamentalGroup (juliaSet c) x) ↔ IsPreconnected (interior (filledJuliaSet c)) :=
  (semiSimple_iff_countable_fundamentalGroup_of_curve x).symm.trans semiSimple_juliaSet_iff

/-- The size of first homology detects multiple bounded Fatou components. -/
theorem countable_firstHomology_juliaSet_iff :
    Countable (SingularHomology ℤ (juliaSet c) 1) ↔ IsPreconnected (interior (filledJuliaSet c)) :=
  semiSimple_iff_countable_firstHomology_of_curve.symm.trans semiSimple_juliaSet_iff

/-- The detection still works over the rational numbers. -/
theorem countable_rat_firstHomology_juliaSet_iff :
    Countable (SingularHomology ℚ (juliaSet c) 1) ↔ IsPreconnected (interior (filledJuliaSet c)) :=
  semiSimple_iff_countable_rat_firstHomology_of_curve.symm.trans semiSimple_juliaSet_iff

/-- A locally connected Julia set is a dendrite, a Jordan curve, or a
curve with uncountable groups and nonabelian fundamental group. -/
theorem juliaSet_group_trichotomy :
    DendriteSpace (juliaSet c) ∨ IsJordanCurve (juliaSet c) ∨
      (¬AbelianFundamentalGroupSpace (juliaSet c)) ∧
      (∀ x, Uncountable (FundamentalGroup (juliaSet c) x)) ∧
      Uncountable (SingularHomology ℤ (juliaSet c) 1) ∧
      Uncountable (SingularHomology ℚ (juliaSet c) 1) := by
  by_cases h : IsPreconnected (interior (filledJuliaSet c))
  · exact or_assoc.mp (Or.inl
      (semiSimple_juliaSet_iff_dendrite_or_jordan.mp (semiSimple_juliaSet_iff.mpr h)))
  exact Or.inr (Or.inr ⟨fun a ↦ h (abelianFundamentalGroup_juliaSet_iff.mp a),
    fun x ↦ not_countable_iff.mp (fun a ↦ h ((countable_fundamentalGroup_juliaSet_iff x).mp a)),
    not_countable_iff.mp fun a ↦ h (countable_firstHomology_juliaSet_iff.mp a),
    not_countable_iff.mp fun a ↦ h (countable_rat_firstHomology_juliaSet_iff.mp a)⟩)

end

/-- Among attracting parameters the main cardioid is singled out by
the countability of rational first homology. -/
theorem countable_rat_firstHomology_juliaSet_iff_mainCardioid (hc : c ∈ quadraticAttractors) :
    Countable (SingularHomology ℚ (juliaSet c) 1) ↔ c ∈ mainCardioidMap '' ball 0 1 := by
  have := locallyConnectedSpace_juliaSet_of_attracting hc
  exact countable_rat_firstHomology_juliaSet_iff.trans
    (isPreconnected_interior_filledJuliaSet_iff_mainCardioid hc)

end TopologyByExample
