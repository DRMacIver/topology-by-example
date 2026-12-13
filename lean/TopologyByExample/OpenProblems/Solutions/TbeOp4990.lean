/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Theorems.CWComplexOperators
public import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# TBE-OP-4990: a compact connected CW-complex with infinite fundamental group, neither aspherical
nor homogeneous

The statement asks for a compact connected CW-complex with infinite fundamental group that is
neither aspherical nor homogeneous. The answer is yes: attach an arc by one endpoint to the compact
connected Lie group $S^1 \times S^3$. The result is a compact connected CW-complex homotopy
equivalent to $S^1 \times S^3$, so its fundamental group is $\mathbb{Z}$ and its third homotopy
group is nontrivial; and it is not homogeneous, because removing the attaching point disconnects it
while removing the free end of the arc does not (removing a point from $S^1 \times S^3$ leaves a
connected set). A short argument from the library's facts about attached arcs; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4990

open TopologyByExample TopologyByExample.OpenProblems
open Set CWManifolds

/-- The base space `Circle × ThreeSphere`. -/
abbrev B : Type := Circle × ThreeSphere

/-- The witness: `Circle × ThreeSphere` with a stick attached at `(1, 1)`. -/
abbrev W : Type := CWStick B (1, 1)

private instance : PathConnectedSpace Circle := by
  have : PathConnectedSpace (EuclSphere 1) := euclSphere_pathConnected 0
  exact pathConnectedSpace_of_homotopyEquiv circleHomeomorphEuclSphereOne.toHomotopyEquiv

private instance : PathConnectedSpace ThreeSphere := threeSphere_pathConnectedSpace

private instance : Nontrivial ThreeSphere := threeSphere_nontrivial

private instance : HomogeneousSpace B := by
  have : HomogeneousSpace Circle := topologicalGroup_homogeneous Circle
  have : HomogeneousSpace ThreeSphere := threeSphere_homogeneous
  exact PolishSpaces.prod_homogeneous

private instance : CWComplexSpace B := by
  have := circle_cwComplexSpace
  have := threeSphere_cwComplexSpace
  exact CWComplexes.prod_cwComplex_of_locallyCompact_left (X := Circle) (Y := ThreeSphere)

/-- Removing the point `(1, 1)` from `Circle × ThreeSphere` leaves a preconnected set. -/
theorem compl_singleton_isPreconnected :
    IsPreconnected ({((1 : Circle), (1 : ThreeSphere))}ᶜ : Set B) := by
  have hA : IsPreconnected (univ ×ˢ ({(1 : ThreeSphere)}ᶜ : Set ThreeSphere)) :=
    (isPreconnected_univ (α := Circle)).prod threeSphere_compl_singleton_isPreconnected
  obtain ⟨s₀, hs₀⟩ := exists_ne (1 : ThreeSphere)
  refine isPreconnected_of_forall ((1 : Circle), s₀) fun y hy ↦ ?_
  by_cases hy2 : y.2 = 1
  · have hy1 : y.1 ≠ 1 := fun h ↦ hy (Prod.ext h hy2)
    refine ⟨({y.1} ×ˢ univ) ∪ univ ×ˢ ({(1 : ThreeSphere)}ᶜ : Set ThreeSphere), ?_,
      Or.inr ⟨mem_univ _, hs₀⟩, Or.inl ⟨rfl, mem_univ _⟩, ?_⟩
    · rintro z (⟨hz1, -⟩ | ⟨-, hz2⟩) hz
      · exact hy1 (hz1 ▸ (Prod.ext_iff.1 (mem_singleton_iff.1 hz)).1)
      · exact hz2 (Prod.ext_iff.1 (mem_singleton_iff.1 hz)).2
    · refine (isPreconnected_singleton.prod isPreconnected_univ).union (y.1, s₀)
        ⟨rfl, mem_univ _⟩ ⟨mem_univ _, hs₀⟩ hA
  · refine ⟨univ ×ˢ ({(1 : ThreeSphere)}ᶜ : Set ThreeSphere), ?_, ⟨mem_univ _, hs₀⟩,
      ⟨mem_univ _, hy2⟩, hA⟩
    rintro z ⟨-, hz2⟩ hz
    exact hz2 (Prod.ext_iff.1 (mem_singleton_iff.1 hz)).2

private instance : Nonempty Circle := ⟨1⟩

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-4990: there is a compact connected CW-complex with infinite fundamental group that is
neither aspherical nor homogeneous. -/
theorem proved :
    CompactConnectedCwComplexesRowMUA3x029NotFiniteFundamentalGroupAndNotAsphHB56800 :=
  ⟨W, inferInstance, (cwStick_aspherical_iff).not.2 fun h ↦
      threeSphere_not_aspherical (CWComplexes.prod_aspherical_iff.1 h).2,
    cwStick_compactSpace, cwStick_connectedSpace.toPreconnectedSpace, cwStick_cwComplexSpace,
    (cwStick_finiteFundamentalGroup_iff).not.2 fun h ↦
      circle_not_finiteFundamentalGroup (CWComplexes.prod_finiteFundamentalGroup_iff.1 h).1,
    cwStick_not_homogeneous compl_singleton_isPreconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4990
