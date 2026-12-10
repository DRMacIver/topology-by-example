/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0DecideProfile

/-!
# Examples of the cheap tests on poset codes

The seventeen tests of `FiniteT0Decide` run by `decide +kernel` on the small codes of
`FiniteT0Code`, on a fourteen-point finite model of the circle and on a fifty-four-point
decorated non-Hausdorff suspension, both from the finite-space study's constructions. The
values agree with the finite-poset search.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

/-- The seventeen cheap tests, in the order of the property coordinates. -/
def Code.cheapChecks (c : Code) : List Bool :=
  [c.checkDiscrete, c.checkIndiscrete, c.checkEmpty, c.checkSizeOne, c.checkAlmostDiscrete,
    c.checkUniquelyHomogeneous, c.checkNormal, c.checkCompletelyNormal, c.checkSemiregular,
    c.checkExtremallyDisconnected, c.checkDimAtMostOne, c.checkConnected,
    c.checkHereditarilyConnected, c.checkHyperconnected, c.checkUltraconnected,
    c.checkBiconnected, c.checkDispersionPoint]

/-- A fourteen-point finite model of the circle (`circle_model` in the study's constructions). -/
def circleModelCode : Code :=
  ⟨[1, 2, 4, 8, 19, 38, 76, 137, 383, 735, 1029, 2058, 7263, 11439], by decide +kernel⟩

/-- A fifty-four-point decorated non-Hausdorff suspension of a triangulated projective plane
(`decorated-suspension` in the study's constructions). -/
def decoratedSuspensionCode : Code :=
  ⟨[1, 3, 4, 12, 28, 37, 69, 229, 261, 805, 1349, 4077, 4101, 8197, 28677, 32773, 102405,
    172037, 520197, 524293, 1572901, 2097157, 6815749, 10485829, 33030373, 33554437, 67108869,
    234881029, 268435461, 536870917, 1879048197, 2147483653, 6710886405, 10770972677,
    17783848965, 68685922309, 68719476741, 137438953477, 481036337157, 549755813893,
    1717986918405, 2336495763461, 4947869433861, 17523701448709, 17661173956613,
    35321811046405, 70369281056773, 264365706080261, 281477124718597, 563499709235461,
    1989641722397477, 2251799815815173, 7074406029955077, 11897283362858309], by decide +kernel⟩

example : sierpinskiCode.cheapChecks = [false, false, false, false, true, false, true, true,
    false, true, true, true, true, true, true, true, true] := by decide +kernel

example : pseudocircleCode.cheapChecks = [false, false, false, false, false, false, false,
    false, false, false, true, true, false, false, false, false, false] := by decide +kernel

example : discrete3Code.cheapChecks = [true, false, false, false, false, false, true, true,
    true, true, true, false, false, false, false, false, false] := by decide +kernel

example : circleModelCode.cheapChecks = [false, false, false, false, false, false, false,
    false, false, false, false, true, false, false, false, false, false] := by decide +kernel

example : decoratedSuspensionCode.cheapChecks = [false, false, false, false, false, false,
    false, false, true, false, true, true, false, false, false, false, false] := by
  decide +kernel

/-- The Sierpiński space has a dispersion point. -/
example : HasDispersionPoint sierpinskiCode.Space :=
  Code.holds_of_cheapCheck (p := .hasDispersionPoint) (by decide +kernel)

/-- The pseudocircle is not hyperconnected. -/
example : ¬PreirreducibleSpace pseudocircleCode.Space :=
  Code.not_holds_of_cheapCheck (p := .hyperconnected) (by decide +kernel)

/-- The decorated suspension is semiregular but not normal. -/
example : SemiregularSpace decoratedSuspensionCode.Space ∧
    ¬NormalSpace decoratedSuspensionCode.Space :=
  ⟨Code.holds_of_cheapCheck (p := .semiregular) (by decide +kernel),
    Code.not_holds_of_cheapCheck (p := .normal) (by decide +kernel)⟩

end TopologyByExample.FinitePoset
