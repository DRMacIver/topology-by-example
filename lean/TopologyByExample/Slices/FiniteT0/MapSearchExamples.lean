/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.MapSearchCode

/-!
# Examples of map-property certificates

Certificates produced by `tools/finite_t0_certificates.py --theorems`, checked by
`decide +kernel`:

* the 14-point circle model has the fixed-point property; its automorphism group has four
  elements, commutes, and every automorphism fixes a point; it is not rigid;
* a 15-point decorated circle model is rigid;
* the 4-point pseudocircle fails the fixed-point property, by an explicit map.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.MapSearch.Examples

/-! ### The circle model -/

/-- The poset code of `circleFpp`. -/
def circleFppCode : Code := ⟨[1, 2, 4, 8, 19, 38, 76, 137, 383, 735, 1029, 2058, 7263, 11439],
    by decide +kernel⟩

/-- The search problem `circleFpp`. -/
def circleFpp : Problem where
  n := 14
  downs := 70123583425773792100731925474227986781501954051690425516033
  ups := 50218346706029233025229579881711406821961700532814256846737
  edges := [(0, 4), (1, 4), (1, 5), (2, 5), (2, 6), (3, 6), (0, 7), (3, 7), (4, 8), (5, 8), (6,
      8), (4, 9), (6, 9), (7, 9), (0, 10), (2, 10), (1, 11), (3, 11), (4, 12), (6, 12), (10, 12),
      (11, 12), (5, 13), (7, 13), (10, 13), (11, 13)]
  strict := false
  accepted := []
  fuel := 64

theorem circleFpp_matches : circleFpp.Matches circleFppCode = true := by decide +kernel

/-- The certificate of `circleFpp`. -/
def circleFppTokens : List ℕ := [2, 12, 5, 0, 2, 12, 7, 0, 2, 12, 8, 0, 2, 12, 9, 0, 2, 0, 1, 2,
    2, 1, 2, 4, 5, 0, 2, 4, 11, 0, 0, 0, 2, 0, 2, 0, 2, 0, 3, 2, 10, 3, 2, 6, 7, 0, 2, 6, 11, 0,
    0, 0, 0]

theorem circleFpp_fpp : OrderFixedPointProperty circleFppCode.Space :=
  Code.orderFixedPointProperty_of_run circleFpp_matches (tokens := circleFppTokens)
    (by decide +kernel) rfl rfl

/-! ### Automorphisms of the circle model -/

/-- The poset code of `circleAut`. -/
def circleAutCode : Code := ⟨[1, 2, 4, 8, 19, 38, 76, 137, 383, 735, 1029, 2058, 7263, 11439],
    by decide +kernel⟩

/-- The search problem `circleAut`. -/
def circleAut : Problem where
  n := 14
  downs := 70123583425773792100731925474227986781501954051690425516033
  ups := 50218346706029233025229579881711406821961700532814256846737
  edges := [(0, 4), (1, 4), (1, 5), (2, 5), (2, 6), (3, 6), (0, 7), (3, 7), (4, 8), (5, 8), (6,
      8), (4, 9), (6, 9), (7, 9), (0, 10), (2, 10), (1, 11), (3, 11), (4, 12), (6, 12), (10, 12),
      (11, 12), (5, 13), (7, 13), (10, 13), (11, 13)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13], [1, 0, 3, 2, 4, 7, 6, 5, 9, 8, 11,
      10, 12, 13], [2, 3, 0, 1, 6, 7, 4, 5, 9, 8, 10, 11, 12, 13], [3, 2, 1, 0, 6, 5, 4, 7, 8, 9,
      11, 10, 12, 13]]
  fuel := 64

theorem circleAut_matches : circleAut.Matches circleAutCode = true := by decide +kernel

/-- The certificate of `circleAut`. -/
def circleAutTokens : List ℕ := [2, 4, 4, 2, 0, 0, 1, 0, 1, 1, 2, 0, 2, 1, 2, 1, 3]

theorem circleAut_run : circleAut.run circleAut.degreeState circleAutTokens = true := by
  decide +kernel

theorem circleAut_not_rigid : ¬OrderRigid circleAutCode.Space :=
  Code.not_orderRigid_of_isAutMap circleAut_matches (g := [1, 0, 3, 2, 4, 7, 6, 5, 9, 8, 11, 10,
      12, 13])
    (by decide +kernel) (by decide +kernel)

theorem circleAut_commute : OrderAutomorphismsCommute circleAutCode.Space :=
  Code.orderAutomorphismsCommute_of_run circleAut_matches circleAut_run rfl (by decide +kernel)

theorem circleAut_hfpp : OrderAutomorphismFixedPointProperty circleAutCode.Space :=
  Code.orderAutomorphismFixedPointProperty_of_run_accepted circleAut_matches circleAut_run rfl
    (by decide +kernel)

/-! ### A rigid decorated circle model -/

/-- The poset code of `decorated`. -/
def decoratedCode : Code := ⟨[1, 2, 4, 8, 17, 35, 70, 140, 265, 517, 1034, 2287, 4527, 9903,
    18255], by decide +kernel⟩

/-- The search problem `decorated`. -/
def decorated : Problem where
  n := 15
  downs := 30039182997944214847447298473889227458086614401355493851710259003393
  ups := 26960358049567167649074172408555466259824821235426092896734554454833
  edges := [(0, 4), (0, 5), (1, 5), (1, 6), (2, 6), (2, 7), (3, 7), (0, 8), (3, 8), (0, 9), (2,
      9), (1, 10), (3, 10), (5, 11), (6, 11), (7, 11), (5, 12), (7, 12), (8, 12), (5, 13), (7,
      13), (9, 13), (10, 13), (6, 14), (8, 14), (9, 14), (10, 14)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]]
  fuel := 64

theorem decorated_matches : decorated.Matches decoratedCode = true := by decide +kernel

/-- The certificate of `decorated`. -/
def decoratedTokens : List ℕ := [1, 0]

theorem decorated_run : decorated.run decorated.degreeState decoratedTokens = true := by
  decide +kernel

theorem decorated_rigid : OrderRigid decoratedCode.Space :=
  Code.orderRigid_of_run decorated_matches decorated_run rfl (by decide +kernel)

theorem decorated_commute : OrderAutomorphismsCommute decoratedCode.Space :=
  Code.orderAutomorphismsCommute_of_run decorated_matches decorated_run rfl (by decide +kernel)

theorem decorated_hfpp : OrderAutomorphismFixedPointProperty decoratedCode.Space :=
  Code.orderAutomorphismFixedPointProperty_of_run_accepted decorated_matches decorated_run rfl
    (by decide +kernel)

/-! ### The pseudocircle -/

/-- The poset code of `pseudo`. -/
def pseudoCode : Code := ⟨[1, 2, 7, 11], by decide +kernel⟩

/-- The search problem `pseudo`. -/
def pseudo : Problem where
  n := 4
  downs := 46881
  ups := 34029
  edges := [(0, 2), (1, 2), (0, 3), (1, 3)]
  strict := false
  accepted := []
  fuel := 64

theorem pseudo_matches : pseudo.Matches pseudoCode = true := by decide +kernel

theorem pseudo_not_fpp : ¬OrderFixedPointProperty pseudoCode.Space :=
  Code.not_orderFixedPointProperty_of_isFreeMap pseudo_matches (g := [1, 0, 3, 2])
    (by decide +kernel)

end TopologyByExample.FinitePoset.MapSearch.Examples
