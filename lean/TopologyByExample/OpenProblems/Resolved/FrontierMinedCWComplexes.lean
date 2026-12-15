/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.OpenProblems.Resolved.Helpers.General
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWSuspendedPlane
public import TopologyByExample.Spaces.CWThetaProductsTubes
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.KleinBottle
public import TopologyByExample.Spaces.Presentation.Results
public import TopologyByExample.Theorems.CWComplexOperators
public import TopologyByExample.Theorems.CWHopf
public import TopologyByExample.Theorems.CWLefschetz
public import TopologyByExample.Theorems.CWTorsion
public import TopologyByExample.Theorems.CWWhiteheadContractible
public import TopologyByExample.Theorems.Consolidated.AsphericalCW
public import TopologyByExample.Theorems.Consolidated.CWFirstHomology
public import TopologyByExample.Theorems.Consolidated.ComplexPlane
public import TopologyByExample.Theorems.Consolidated.LefschetzPart02
public import TopologyByExample.Theorems.Consolidated.Sweep30Part03
public import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedCWComplexes`

Consolidated from 25 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CWFrontier.lean
section _Consolidated_001

/-!
# Compact connected CW-complexes in the open-problem catalogue

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CWFrontier

open FrontierMined CWComplexes CWManifolds

/-- Rational acyclicity forces a fixed point for every continuous self-map. -/
theorem row4968 :
    ¬CompactConnectedCwComplexesRowMUA2x007RationallyAcyclicAndNotFixedPointProperty := by
  rintro ⟨X, t, hc, _, hw, hn, hr⟩
  exact hn cw_compact_rationallyAcyclic_fixedPointProperty

/-- A compact connected aspherical CW-complex has torsion-free fundamental group. -/
theorem row4972 :
    ¬CompactConnectedCwComplexesRowMUA2x011NotTorsionFreeFundamentalGroupAndAsH6C95BB := by
  rintro ⟨X, t, ha, hc, hp, hw, hn⟩
  exact hn cw_compact_connected_aspherical_torsionFree

/-- Apply the fixed-point theorem for rationally acyclic complexes to homeomorphisms. -/
theorem row4978 :
    ¬CompactConnectedCwComplexesRowMUA2x017RationallyAcyclicAndNotHomeomorphisH3744E9 := by
  rintro ⟨X, t, hc, _, hw, hn, hr⟩
  have : FixedPointProperty X := cw_compact_rationallyAcyclic_fixedPointProperty
  exact hn HomeoGroups.fixedPointProperty_hfpp

/-- The two-sphere is simply connected and the cup square obstruction rules out an H-space. -/
theorem row4979 :
    CompactConnectedCwComplexesRowMUA2x018SimplyConnectedAndNotHSpace := by
  have := Sphere.pathConnectedSpace
  exact ⟨EuclSphere 2, inferInstance, Sphere.compactSpace, inferInstance,
    sphere_cwComplexSpace, sphere_not_hSpace, sphere_simplyConnected⟩

/-- A simply connected aspherical CW-complex contracts by cellular extension. -/
theorem row4981 :
    ¬CompactConnectedCwComplexesRowMUA3x020NotContractibleAndSimplyConnectedAnH573429 := by
  rintro ⟨X, t, ha, _, _, hn, hw, hs⟩
  exact hn cw_simplyConnected_aspherical_contractible

/-- The product of a circle and a two-sphere with an attached interval is a witness. -/
theorem row4982 :
    CompactConnectedCwComplexesRowMUA3x021AbelianFundamentalGroupAndNotFiniteH1F3BC7 := by
  exact ⟨CircleSphereStick, inferInstance, CircleSphereStick.abelian, CircleSphereStick.compact,
    CircleSphereStick.connected, CircleSphereStick.cw, CircleSphereStick.infiniteGroup,
    CircleSphereStick.noHSpace⟩

/-- The circle factor gives nontrivial first homology in the sphere product with a stem. -/
theorem row4985 :
    CompactConnectedCwComplexesRowMUA3x024AbelianFundamentalGroupAndNotHSpaceH4F6701 := by
  have := CircleSphereStick.abelian
  have := CircleSphereStick.connected
  have := CircleSphereStick.cw
  refine ⟨CircleSphereStick, inferInstance, CircleSphereStick.abelian, CircleSphereStick.compact,
    CircleSphereStick.connected, CircleSphereStick.cw, CircleSphereStick.noHSpace, ?_⟩
  intro ht
  have hn : ¬Subsingleton CircleSphereStick := fun _ ↦
    CircleSphereStick.infiniteGroup subsingleton_finiteFundamentalGroup
  have :=
    cw_connected_abelianFundamentalGroup_trivialFirstHomology_not_subsingleton_simplyConnected hn
  exact CircleSphereStick.infiniteGroup simplyConnected_finiteFundamentalGroup

/-- Integral acyclicity implies rational acyclicity, so the fixed-point theorem applies. -/
theorem row4989 :
    ¬CompactConnectedCwComplexesRowMUA2x028AcyclicAndNotFixedPointProperty := by
  rintro ⟨X, t, ha, hc, _, hw, hn⟩
  have : RationallyAcyclicSpace X := acyclic_rationallyAcyclic
  exact hn cw_compact_rationallyAcyclic_fixedPointProperty

/-- Simply connected aspherical CW-complexes are contractible and hence acyclic. -/
theorem row4991 :
    ¬CompactConnectedCwComplexesRowMUA3x030SimplyConnectedAndAsphericalAndNotAcyclic := by
  rintro ⟨X, t, hn, ha, _, _, hw, hs⟩
  have : ContractibleSpace X := cw_simplyConnected_aspherical_contractible
  exact hn contractible_acyclic

/-- The circle times the two-sphere is homogeneous but cannot be a topological group. -/
theorem row4996 :
    CompactConnectedCwComplexesRowMUA3x035NotFiniteFundamentalGroupAndHomogenH8D8AF4 := by
  have := circle_cwComplexSpace
  have := sphere_cwComplexSpace
  have : PathConnectedSpace (EuclSphere 2) := Sphere.pathConnectedSpace
  have : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
  have : HomogeneousSpace Circle := topologicalGroup_homogeneous Circle
  have : CompactSpace (EuclSphere 2) := Sphere.compactSpace
  refine ⟨Circle × EuclSphere 2, inferInstance, ?_, inferInstance, inferInstance,
    prod_cwComplex_of_locallyCompact_left, ?_, PolishSpaces.prod_homogeneous⟩
  · intro hg
    have hs : AdmitsHSpaceStructure (Circle × EuclSphere 2) :=
      admitsTopologicalGroupStructure_admitsHSpaceStructure
    exact sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp hs).2
  · intro hf
    exact circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp hf).1

end TopologyByExample.OpenProblems.Solutions.CWFrontier

end
end _Consolidated_001

-- Source: CWHopfEuler.lean
section _Consolidated_002

/-!
# Euler characteristic of compact connected CW H-spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CWHopfEuler

open FrontierMined CWComplexes

/-- Noncontractibility forces vanishing Euler characteristic. -/
theorem row4970 :
    ¬CompactConnectedCwComplexesRowMUA3x009NotContractibleAndHSpaceAndNotEulerH93CE36 := by
  rintro ⟨X, t, hc, hp, hn, hw, he, hs⟩
  exact he (cw_compact_connected_hSpace_not_contractible_eulerZero hn)

/-- Nontrivial reduced homology rules out contractibility. -/
theorem row4971 :
    ¬CompactConnectedCwComplexesRowMUA3x010HSpaceAndNotAcyclicAndNotEulerCharaH57C081 := by
  rintro ⟨X, t, hn, hc, hp, hw, he, hs⟩
  exact he (cw_compact_connected_hSpace_not_contractible_eulerZero fun _ ↦ hn contractible_acyclic)

end TopologyByExample.OpenProblems.Solutions.CWHopfEuler

end
end _Consolidated_002

-- Source: Presentation/Results.lean
section _Consolidated_003

/-!
# The two catalogue statements for the acyclic presentation complex

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Presentation

open OpenProblems.FrontierMined Five

/-- TBE-OP-4973. An acyclic compact connected CW complex need not be contractible. -/
theorem tbe_op_4973 : CompactConnectedCwComplexesRowMUA2x012NotContractibleAndAcyclic := by
  have := acyclic.pathConnected
  exact ⟨Space, inferInstance, acyclic, compact, inferInstance, not_contractible, cw⟩

/-- TBE-OP-4988. An acyclic compact connected CW complex need not be aspherical. -/
theorem tbe_op_4988 : CompactConnectedCwComplexesRowMUA2x027NotAsphericalAndAcyclic := by
  have := acyclic.pathConnected
  exact ⟨Space, inferInstance, acyclic, not_aspherical, compact, inferInstance, cw⟩

end TopologyByExample.Presentation

end
end _Consolidated_003

-- Source: TbeOp4963.lean
section _Consolidated_004

/-!
# Infinitely many homeomorphism orbits on a compact connected CW-complex

The oscillating mapping cylinder is a contractible finite example.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4963

/-- A compact connected CW-complex with infinitely many homeomorphism orbits. -/
theorem proved : FrontierMined.CompactConnectedCwComplexesRowMUA1x002NotFinitelyManyOrbits := by
  have := OscillatingCylinder.contractible
  exact ⟨OscillatingCylinder, inferInstance, OscillatingCylinder.compact, inferInstance,
    OscillatingCylinder.cw, OscillatingCylinder.infinite_orbits⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4963

end
end _Consolidated_004

-- Source: TbeOp4965.lean
section _Consolidated_005

/-!
# Resolution of TBE-OP-4965

The Klein bottle `KleinBottle` is a compact connected CW-complex that is aspherical
(covered by the contractible plane `ℝ × ℝ`) and whose integral homology has 2-torsion
(`H₁(K; ℤ) ≅ ℤ ⊕ ℤ/2ℤ`), so it does not have torsion-free homology.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

/-- Resolution of `TBE-OP-4965`: the Klein bottle is an aspherical compact connected
CW-complex without torsion-free integral homology. -/
theorem tbe_op_4965 :
    FrontierMined.CompactConnectedCwComplexesRowMUA2x004AsphericalAndNotTorsionFreeHomology :=
  ⟨KleinBottle, inferInstance, KleinBottle.asphericalSpace, inferInstance, inferInstance,
    KleinBottle.cwComplexSpace, KleinBottle.not_torsionFreeHomologySpace⟩

end TopologyByExample.OpenProblems.Solutions

end
end _Consolidated_005

-- Source: TbeOp4966.lean
section _Consolidated_006

/-!
# Resolution of TBE-OP-4966

The Klein bottle `KleinBottle` is a compact connected CW-complex with torsion-free
fundamental group (`π₁(K) ≅ ℤ ⋊ ℤ`) whose integral homology has 2-torsion
(`H₁(K; ℤ) ≅ ℤ ⊕ ℤ/2ℤ`), so it does not have torsion-free homology.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

open FrontierMined in
/-- Resolution of `TBE-OP-4966`: the Klein bottle is a compact connected CW-complex with
torsion-free fundamental group and non-torsion-free integral homology. -/
theorem tbe_op_4966 :
    CompactConnectedCwComplexesRowMUA2x005TorsionFreeFundamentalGroupAndNotToH3894A4 :=
  ⟨KleinBottle, inferInstance, inferInstance, inferInstance, KleinBottle.cwComplexSpace,
    KleinBottle.torsionFreeFundamentalGroupSpace, KleinBottle.not_torsionFreeHomologySpace⟩

end TopologyByExample.OpenProblems.Solutions

end
end _Consolidated_006

-- Source: TbeOp4976.lean
section _Consolidated_007

/-!
# A simply connected example with integral homology torsion

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4976

open FrontierMined

/-- The suspension of the projective plane has trivial first homology and torsion in degree two. -/
theorem proved :
    CompactConnectedCwComplexesRowMUA2x015TrivialFirstHomologyAndNotTorsionFrH879AE5 :=
  ⟨SuspendedPlane, inferInstance, SuspendedPlane.compact, SuspendedPlane.connected,
    SuspendedPlane.cwComplexSpace, SuspendedPlane.torsion, SuspendedPlane.trivialFirst⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4976

end
end _Consolidated_007

-- Source: TbeOp4981.lean
section _Consolidated_008

/-!
# Resolution of TBE-OP-4981

By Whitehead's theorem for finite CW-complexes
(`CWComplexes.cw_compact_simplyConnected_aspherical_contractible`), every compact, simply
connected, aspherical CW-complex is contractible.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

open FrontierMined in
/-- Resolution of `TBE-OP-4981`: no compact simply connected aspherical CW-complex fails to
be contractible. -/
theorem tbe_op_4981 :
    ¬ CompactConnectedCwComplexesRowMUA3x020NotContractibleAndSimplyConnectedAnH573429 := by
  rintro ⟨X, tX, hAsph, hComp, _, hNotContr, hCW, hSC⟩
  exact hNotContr (@CWComplexes.cw_compact_simplyConnected_aspherical_contractible
    X tX hCW hComp hSC hAsph)

end TopologyByExample.OpenProblems.Solutions

end
end _Consolidated_008

-- Source: TbeOp4990.lean
section _Consolidated_009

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

end
end _Consolidated_009

-- Source: TbeOp4991.lean
section _Consolidated_010

/-!
# Resolution of TBE-OP-4991

By Whitehead's theorem for finite CW-complexes
(`CWComplexes.cw_compact_simplyConnected_aspherical_acyclic`), every compact, simply
connected, aspherical CW-complex is contractible and therefore integrally acyclic.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

open FrontierMined in
/-- Resolution of `TBE-OP-4991`: no compact simply connected aspherical CW-complex fails to
be integrally acyclic. -/
theorem tbe_op_4991 :
    ¬ CompactConnectedCwComplexesRowMUA3x030SimplyConnectedAndAsphericalAndNotAcyclic := by
  rintro ⟨X, tX, hNotAcyc, hAsph, hComp, _, hCW, hSC⟩
  exact hNotAcyc (@CWComplexes.cw_compact_simplyConnected_aspherical_acyclic
    X tX hCW hComp hSC hAsph)

end TopologyByExample.OpenProblems.Solutions

end
end _Consolidated_010

-- Source: TbeOp4996.lean
section _Consolidated_011

/-!
# Resolution of `TBE-OP-4996` (Klein bottle)

The Klein bottle `TopologyByExample.KleinBottle` is a compact, connected, homogeneous CW-complex
whose fundamental group `ℤ ⋊ ℤ` is infinite and non-abelian; by Eckmann–Hilton, it does not admit
a topological group structure. This resolves `TBE-OP-4996` affirmatively in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4996

/-- Resolution of `TBE-OP-4996`: the Klein bottle is a compact connected homogeneous CW-complex
with infinite fundamental group that does not admit a topological group structure. -/
theorem compactConnectedCwComplexesRowMUA3x035 :
    CompactConnectedCwComplexesRowMUA3x035NotFiniteFundamentalGroupAndHomogenH8D8AF4 :=
  ⟨KleinBottle, inferInstance,
    KleinBottle.not_admitsTopologicalGroupStructure,
    inferInstance,
    inferInstance,
    KleinBottle.cwComplexSpace,
    KleinBottle.not_finiteFundamentalGroupSpace,
    KleinBottle.homogeneousSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4996

end
end _Consolidated_011

-- Source: TbeOp4962.lean
section _Consolidated_012

/-!
# TBE-OP-4962: a compact connected CW-complex that is not an H-space and has dimension above one

The statement asks for a compact connected CW-complex with the listed properties. The answer is yes:
`FigureEight × RealProjectiveThreeSpace` is a compact connected CW-complex that is not an H-space
(the figure eight factor is not one) and has dimension greater than one (real projective three-space
is a factor). A short argument from the library's product lemmas; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4962

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29GFigureEightRP3

/-- TBE-OP-4962: there is a compact connected CW-complex that is not an H-space and has dimension
above one. -/
theorem proved :
    FrontierMined.CompactConnectedCwComplexesRowMUA2x001NotHSpaceAndNotDimAtMostOne :=
  ⟨W, inferInstance, compactSpace, preconnectedSpace, cwComplexSpace, not_dimAtMostOneSpace,
    not_admitsHSpaceStructure⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4962

end
end _Consolidated_012

-- Source: TbeOp4964.lean
section _Consolidated_013

/-!
# TBE-OP-4964: a compact connected CW-complex with nonabelian fundamental group and dimension above
one

The statement asks for a compact connected CW-complex with the listed properties. The answer is yes:
`FigureEight × RealProjectiveThreeSpace` is a compact connected CW-complex that has nonabelian
fundamental group (the figure eight factor) and dimension greater than one (real projective
three-space is a factor). A short argument from the library's product lemmas; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4964

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29GFigureEightRP3

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-4964: there is a compact connected CW-complex with nonabelian fundamental group and
dimension above one. -/
theorem proved :
    CompactConnectedCwComplexesRowMUA2x003NotAbelianFundamentalGroupAndNotDimHE0557E :=
  ⟨W, inferInstance, not_abelianFundamentalGroupSpace, compactSpace, preconnectedSpace,
    cwComplexSpace, not_dimAtMostOneSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4964

end
end _Consolidated_013

-- Source: TbeOp4967.lean
section _Consolidated_014

/-!
# TBE-OP-4967: a compact connected CW-complex that is neither aspherical nor an H-space

The statement asks for a compact connected CW-complex with the listed properties. The answer is yes:
`FigureEight × RealProjectiveThreeSpace` is a compact connected CW-complex that is not aspherical
(the higher homotopy of real projective three-space survives in the product) and is not an H-space
(the figure eight factor is not one). A short argument from the library's product lemmas; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4967

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29GFigureEightRP3

/-- TBE-OP-4967: there is a compact connected CW-complex that is neither aspherical nor an H-space.
-/
theorem proved :
    FrontierMined.CompactConnectedCwComplexesRowMUA2x006NotAsphericalAndNotHSpace :=
  ⟨W, inferInstance, not_asphericalSpace, compactSpace, preconnectedSpace, cwComplexSpace,
    not_admitsHSpaceStructure⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4967

end
end _Consolidated_014

-- Source: TbeOp4977.lean
section _Consolidated_015

/-!
# TBE-OP-4977: a compact connected CW-complex with infinite fundamental group, not aspherical, with
no topological group structure

The statement asks for a compact connected CW-complex with the listed properties. The answer is yes:
`FigureEight × RealProjectiveThreeSpace` is a compact connected CW-complex that has infinite
fundamental group (the figure eight factor), is not aspherical (the higher homotopy of real
projective three-space survives in the product), and is not an H-space (the figure eight factor is
not one), so it admits no topological group structure. A short argument from the library's product
lemmas; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4977

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29GFigureEightRP3

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-4977: there is a compact connected CW-complex with infinite fundamental group, not
aspherical, with no topological group structure. -/
theorem proved :
    CompactConnectedCwComplexesRowMUA3x016NotFiniteFundamentalGroupAndNotAsphHCA4E0C :=
  ⟨W, inferInstance, not_admitsTopologicalGroupStructure, not_asphericalSpace, compactSpace,
    preconnectedSpace, cwComplexSpace, not_finiteFundamentalGroupSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4977

end
end _Consolidated_015

-- Source: TbeOp4992.lean
section _Consolidated_016

/-!
# TBE-OP-4992: a compact connected CW-complex with nonabelian fundamental group and a
fixed-point-free homeomorphism

The statement asks for a compact connected CW-complex with the listed properties. The answer is yes:
`FigureEight × RealProjectiveThreeSpace` is a compact connected CW-complex that has nonabelian
fundamental group (the figure eight factor), and the product of the identity with a fixed-point-free
homeomorphism of real projective three-space has no fixed point. A short argument from the library's
product lemmas; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4992

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29GFigureEightRP3

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-4992: there is a compact connected CW-complex with nonabelian fundamental group and a
fixed-point-free homeomorphism. -/
theorem proved :
    CompactConnectedCwComplexesRowMUA2x031NotAbelianFundamentalGroupAndNotHomH26ACCB :=
  ⟨W, inferInstance, not_abelianFundamentalGroupSpace, compactSpace, preconnectedSpace,
    cwComplexSpace, not_homeomorphismFixedPointProperty⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4992

end
end _Consolidated_016

-- Source: TbeOp4994.lean
section _Consolidated_017

/-!
# TBE-OP-4994: a compact connected CW-complex with torsion in its fundamental group, no topological
group structure and a fixed-point-free homeomorphism

The statement asks for a compact connected CW-complex with the listed properties. The answer is yes:
`FigureEight × RealProjectiveThreeSpace` is a compact connected CW-complex that has torsion in its
fundamental group (the factor of order two from real projective three-space), has a fixed-point-free
homeomorphism (the identity times one of real projective three-space), and is not an H-space (the
figure eight factor is not one), so it admits no topological group structure. A short argument from
the library's product lemmas; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4994

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29GFigureEightRP3

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-4994: there is a compact connected CW-complex with torsion in its fundamental group, no
topological group structure and a fixed-point-free homeomorphism. -/
theorem proved :
    CompactConnectedCwComplexesRowMUA3x033NotTorsionFreeFundamentalGroupAndNoHFD997C :=
  ⟨W, inferInstance, not_admitsTopologicalGroupStructure, compactSpace, preconnectedSpace,
    cwComplexSpace, not_homeomorphismFixedPointProperty, not_torsionFreeFundamentalGroupSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4994

end
end _Consolidated_017

-- Source: TbeOp4983.lean
section _Consolidated_018

/-!
# TBE-OP-4983: a compact connected non-aspherical CW-complex, neither homogeneous nor HFPP

The statement asks for a compact connected CW-complex that is not aspherical, is not homogeneous,
and does not have the homeomorphism fixed-point property. The answer is yes: take the Euclidean
3-sphere `S³` with two arcs `[0, 1]` attached at antipodal points `±e₀` (`Sphere3DoubleStick`).
It is a compact connected CW-complex homotopy equivalent to `S³` (hence not aspherical); it is
not homogeneous because removing the midpoint of an attached arc disconnects it while removing its
tip does not; and the antipodal map on `S³` combined with swapping the two arcs is a
fixed-point-free autohomeomorphism. A short geometric argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4983

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30GDoubleStick

/-- TBE-OP-4983: `Sphere3DoubleStick` (`S³` with two antipodal sticks) is a compact connected
CW-complex that is neither aspherical, nor homogeneous, nor HFPP. -/
theorem proved :
    CompactConnectedCwComplexesRowMUA3x022NotAsphericalAndNotHomogeneousAndNoH52F309 :=
  ⟨Sphere3DoubleStick, inferInstance,
    sphere3DoubleStick_not_aspherical,
    sphere3DoubleStick_compactSpace,
    sphere3DoubleStick_preconnectedSpace,
    sphere3DoubleStick_cwComplexSpace,
    sphere3DoubleStick_not_hfpp,
    sphere3DoubleStick_not_homogeneous⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4983

end
end _Consolidated_018

-- Source: TbeOp4987.lean
section _Consolidated_019

/-!
# TBE-OP-4987: a compact connected CW-complex with finite π₁, neither homogeneous nor HFPP

The statement asks for a compact connected CW-complex with finite fundamental group that is
neither homogeneous nor has the homeomorphism fixed-point property. The answer is yes: take the
Euclidean 3-sphere `S³` with two arcs `[0, 1]` attached at antipodal points `±e₀`
(`Sphere3DoubleStick`). It is a compact connected CW-complex homotopy equivalent to `S³` (hence
simply connected, so its fundamental group is finite); it is not homogeneous because removing the
midpoint of an attached arc disconnects it while removing its tip does not; and the antipodal map
on `S³` combined with swapping the two arcs is a fixed-point-free autohomeomorphism. A short
geometric argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4987

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30GDoubleStick

/-- TBE-OP-4987: `Sphere3DoubleStick` (`S³` with two antipodal sticks) is a compact connected
CW-complex with finite fundamental group that is neither homogeneous nor HFPP. -/
theorem proved :
    CompactConnectedCwComplexesRowMUA3x026FiniteFundamentalGroupAndNotHomogenHAA4273 :=
  ⟨Sphere3DoubleStick, inferInstance,
    sphere3DoubleStick_compactSpace,
    sphere3DoubleStick_preconnectedSpace,
    sphere3DoubleStick_cwComplexSpace,
    sphere3DoubleStick_finiteFundamentalGroup,
    sphere3DoubleStick_not_hfpp,
    sphere3DoubleStick_not_homogeneous⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4987

end
end _Consolidated_019

-- Source: TbeOp4993.lean
section _Consolidated_020

/-!
# TBE-OP-4993: a 1-dimensional compact connected CW-complex, neither homogeneous nor HFPP

The statement asks for a compact connected CW-complex of covering dimension at most one that is
neither homogeneous nor has the homeomorphism fixed-point property. The answer is yes: take the
Euclidean circle `S¹` with two arcs `[0, 1]` attached at antipodal points `±e₀`
(`Sphere1DoubleStick`). It is a compact connected CW-complex of covering dimension at most one
(as an iterated wedge of `S¹` and `[0, 1]`); it is not homogeneous because removing the midpoint
of an attached arc disconnects it while removing its tip does not; and the antipodal map on `S¹`
combined with swapping the two arcs is a fixed-point-free autohomeomorphism. A short geometric
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4993

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30GDoubleStick

/-- TBE-OP-4993: `Sphere1DoubleStick` (`S¹` with two antipodal sticks) is a compact connected
CW-complex of covering dimension at most one that is neither homogeneous nor HFPP. -/
theorem proved :
    CompactConnectedCwComplexesRowMUA3x032DimAtMostOneAndNotHomogeneousAndNotHC8CAF7 :=
  ⟨Sphere1DoubleStick, inferInstance,
    sphere1DoubleStick_compactSpace,
    sphere1DoubleStick_preconnectedSpace,
    sphere1DoubleStick_cwComplexSpace,
    sphere1DoubleStick_dimAtMostOne,
    sphere1DoubleStick_not_hfpp,
    sphere1DoubleStick_not_homogeneous⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4993

end
end _Consolidated_020

-- Source: CWFirstHomology/Suspension.lean
section _Consolidated_021

/-!
# The suspension of the real projective plane

The suspension is simply connected, but its second integral homology is cyclic of order two.
This gives positive answers to TBE-OP-4966 and TBE-OP-4976.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.ProjectiveSuspension

open CWManifolds CWComplexes FrontierMined

local instance : CompactSpace RealProjectivePlane := RealProjectivePlane.compactSpace

local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected

local instance : CWComplexSpace RealProjectivePlane := realProjectivePlane_cwComplexSpace

local instance : SimplyConnectedSpace (Suspension RealProjectivePlane) :=
  Suspension.simplyConnected

/-- The suspension isomorphism and degree-one Hurewicz compute the second homology. -/
def secondHomology :
    SingularHomology ℤ (Suspension RealProjectivePlane) 2 ≃ₗ[ℤ] ZMod 2 := by
  let x : RealProjectivePlane := Classical.arbitrary _
  have := realProjectivePlane_abelianFundamentalGroup
  let e := Classical.choice (realProjectivePlane_fundamentalGroupMulEquiv x)
  let h : SingularHomology ℤ RealProjectivePlane 1 ≃+ ZMod 2 :=
    MulEquiv.toAdditiveLeft ((abelianFundamentalGroupMulEquivH1 x).symm.trans e)
  exact (Suspension.homologyEquiv ℤ (n := 1) le_rfl).trans h.toIntLinearEquiv

/-- There is nontrivial integral homology torsion in degree two. -/
theorem not_torsionFreeHomology :
    ¬TorsionFreeHomologySpace (Suspension RealProjectivePlane) := by
  intro h
  have he := h.out 2 (secondHomology.symm 1) 2 (by decide) (by
    rw [← map_nsmul, show (2 : ℕ) • (1 : ZMod 2) = 0 by decide, map_zero])
  exact one_ne_zero (secondHomology.symm.injective (he.trans (map_zero _).symm))

/-- TBE-OP-4966. The fundamental group is torsion-free but the homology is not. -/
theorem proved4966 :
    CompactConnectedCwComplexesRowMUA2x005TorsionFreeFundamentalGroupAndNotToH3894A4 :=
  ⟨Suspension RealProjectivePlane, inferInstance, inferInstance, inferInstance,
    Suspension.cwComplexSpace, simplyConnected_torsionFreeFundamentalGroup,
    not_torsionFreeHomology⟩

/-- TBE-OP-4976. First homology vanishes even though higher homology has torsion. -/
theorem proved4976 :
    CompactConnectedCwComplexesRowMUA2x015TrivialFirstHomologyAndNotTorsionFrH879AE5 :=
  ⟨Suspension RealProjectivePlane, inferInstance, inferInstance, inferInstance,
    Suspension.cwComplexSpace, not_torsionFreeHomology, simplyConnected_trivialFirstHomology⟩

end TopologyByExample.OpenProblems.Solutions.ProjectiveSuspension

end
end _Consolidated_021

-- Source: CWFirstHomology/Wedge.lean
section _Consolidated_022

/-!
# Two projective planes joined at a point

The fundamental group is infinite even though the space has the fixed-point
property and vanishing reduced rational homology. This gives positive answers
to TBE-OP-4974 and TBE-OP-4984.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.ProjectiveWedge

open CWManifolds FrontierMined WedgeCover

/-- TBE-OP-4974. An infinite fundamental group is compatible with the fixed-point property. -/
theorem proved4974 :
    CompactConnectedCwComplexesRowMUA2x013NotFiniteFundamentalGroupAndFixedPoH8DCB8F := by
  let x : RealProjectivePlane := Classical.arbitrary _
  let := realProjectivePlaneWedge_pathConnectedSpace x x
  exact ⟨WedgeAt RealProjectivePlane RealProjectivePlane x x, inferInstance,
    realProjectivePlaneWedge_compactSpace x x, inferInstance,
    realProjectivePlaneWedge_cwComplexSpace x x, projectivePlane_not_finiteFundamentalGroup x,
    realProjectivePlaneWedge_fixedPointProperty x x⟩

/-- TBE-OP-4984. An infinite fundamental group is compatible with rational acyclicity. -/
theorem proved4984 :
    CompactConnectedCwComplexesRowMUA2x023NotFiniteFundamentalGroupAndRationaH987B9B := by
  let x : RealProjectivePlane := Classical.arbitrary _
  let := realProjectivePlaneWedge_pathConnectedSpace x x
  exact ⟨WedgeAt RealProjectivePlane RealProjectivePlane x x, inferInstance,
    realProjectivePlaneWedge_compactSpace x x, inferInstance,
    realProjectivePlaneWedge_cwComplexSpace x x, projectivePlane_not_finiteFundamentalGroup x,
    realProjectivePlaneWedge_rationallyAcyclic x x⟩

end TopologyByExample.OpenProblems.Solutions.ProjectiveWedge

end
end _Consolidated_022

-- Source: AsphericalCW/Results.lean
section _Consolidated_023

/-!
# Three obstructions for compact aspherical CW complexes

The universal covering contracts. Consequently the fundamental group is
torsion-free, and a simply connected space in this class is contractible.
In particular its reduced integral homology then vanishes.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-4972. Asphericity excludes torsion in the fundamental group. -/
theorem tbe_op_4972 :
    ¬CompactConnectedCwComplexesRowMUA2x011NotTorsionFreeFundamentalGroupAndAsH6C95BB := by
  rintro ⟨X, t, ha, hk, _, hc, ht⟩
  exact ht torsionFree

/-- TBE-OP-4981. Simply connected aspherical compact CW complexes contract. -/
theorem tbe_op_4981 :
    ¬CompactConnectedCwComplexesRowMUA3x020NotContractibleAndSimplyConnectedAnH573429 := by
  rintro ⟨X, t, ha, hk, _, hn, hc, hs⟩
  exact hn contractible

/-- TBE-OP-4991. Such a space is also acyclic. -/
theorem tbe_op_4991 :
    ¬CompactConnectedCwComplexesRowMUA3x030SimplyConnectedAndAsphericalAndNotAcyclic := by
  rintro ⟨X, t, hn, ha, hk, _, hc, hs⟩
  have : ContractibleSpace X := contractible
  exact hn CWComplexes.contractible_acyclic

end TopologyByExample.AsphericalCW

end
end _Consolidated_023

-- Source: Lefschetz/Results.lean
section _Consolidated_024

/-!
# Fixed points on acyclic compact CW complexes

The rationally acyclic fixed-point theorem applies to homeomorphisms
as well as to arbitrary continuous self-maps. Integral acyclicity also
suffices by change of coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-4968. A rationally acyclic compact CW complex has the fixed-point property. -/
theorem tbe_op_4968 :
    ¬CompactConnectedCwComplexesRowMUA2x007RationallyAcyclicAndNotFixedPointProperty := by
  rintro ⟨X, t, hk, _, hc, hn, ha⟩
  exact hn (fixedPoint X)

/-- TBE-OP-4978. In particular every self-homeomorphism has a fixed point. -/
theorem tbe_op_4978 :
    ¬CompactConnectedCwComplexesRowMUA2x017RationallyAcyclicAndNotHomeomorphisH3744E9 := by
  rintro ⟨X, t, hk, _, hc, hn, ha⟩
  exact hn ⟨fun e ↦ (fixedPoint X).out e e.continuous⟩

/-- TBE-OP-4989. Integral acyclicity implies rational acyclicity. -/
theorem tbe_op_4989 :
    ¬CompactConnectedCwComplexesRowMUA2x028AcyclicAndNotFixedPointProperty := by
  rintro ⟨X, t, ha, hk, _, hc, hn⟩
  have : RationallyAcyclicSpace X := CWComplexes.acyclic_rationallyAcyclic
  exact hn (fixedPoint X)

end TopologyByExample.Lefschetz

end
end _Consolidated_024

-- Source: ComplexPlane/Results.lean
section _Consolidated_025

/-!
# Two fixed-point questions for compact connected CW complexes

The complex projective plane has nonzero second rational homology.
It is homogeneous, and every continuous self-map has a fixed point.
In particular every self-homeomorphism fixes a point.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology
open scoped LinearAlgebra.Projectivization

namespace TopologyByExample.ComplexPlane

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-4969. The fixed-point property does not imply rational acyclicity. -/
theorem tbe_op_4969 :
    CompactConnectedCwComplexesRowMUA2x008NotRationallyAcyclicAndFixedPointProperty := by
  have := plane_path
  exact ⟨Plane, inferInstance, plane_compact, inferInstance, plane_cw,
    plane_fixedPoint, plane_not_acyclic⟩

/-- TBE-OP-4986. The example is homogeneous and every homeomorphism fixes a point. -/
theorem tbe_op_4986 :
    CompactConnectedCwComplexesRowMUA3x025NotRationallyAcyclicAndHomogeneousAH0865BE := by
  have := plane_path
  exact ⟨Plane, inferInstance, plane_compact, inferInstance, plane_cw,
    ⟨fun e ↦ plane_fixedPoint.out e e.continuous⟩, plane_homogeneous, plane_not_acyclic⟩

end TopologyByExample.ComplexPlane

end
end _Consolidated_025
