/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.ContinuaAndDimension
import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.FrontierMined.Domains
import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.OpenProblems.Solutions.DimensionGap.Example
import TopologyByExample.OpenProblems.Solutions.DispersionDimension
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedCompactUltrafilter
import TopologyByExample.OpenProblems.Solutions.RealPowerGenerators
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.TbeOp0163
import TopologyByExample.OpenProblems.Solutions.TbeOp0311
import TopologyByExample.OpenProblems.Solutions.TbeOp0377
import TopologyByExample.OpenProblems.Solutions.TbeOp0607
import TopologyByExample.OpenProblems.Solutions.TbeOp1077
import TopologyByExample.OpenProblems.Solutions.TbeOp1443
import TopologyByExample.OpenProblems.Solutions.TbeOp2007
import TopologyByExample.OpenProblems.Solutions.TbeOp2348
import TopologyByExample.OpenProblems.Solutions.TbeOp3533
import TopologyByExample.OpenProblems.Solutions.TbeOp3870
import TopologyByExample.OpenProblems.Solutions.TbeOp4204
import TopologyByExample.OpenProblems.Solutions.TbeOp4387
import TopologyByExample.OpenProblems.Solutions.TbeOp4776
import TopologyByExample.OpenProblems.Solutions.TbeOp4927
import TopologyByExample.OpenProblems.Solutions.TbeOp4993
import TopologyByExample.OpenProblems.Solutions.TbeOp5014
import TopologyByExample.OpenProblems.Solutions.TbeOp5133
import TopologyByExample.OpenProblems.Solutions.TbeOp5186
import TopologyByExample.OpenProblems.Solutions.TbeOp5343
import TopologyByExample.OpenProblems.Solutions.TbeOp5379
import TopologyByExample.OpenProblems.Solutions.TbeOp5397
import TopologyByExample.OpenProblems.Solutions.TbeOp5407
import TopologyByExample.OpenProblems.Solutions.TbeOp5649
import TopologyByExample.OpenProblems.Solutions.TbeOp5671
import TopologyByExample.OpenProblems.Solutions.TbeOp5728
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6680
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Tips
import TopologyByExample.OpenProblems.Solutions.TbeOp6683
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaBouquetFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits
import TopologyByExample.OpenProblems.Solutions.UncountableIncidence
import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.TkachukCpOpenProblems
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 09)

GENERATED by `tools/gen_open_problem_solution_check.py` from `data/open-problems/solutions/`
and the open-problems catalogue. Do not edit by hand. Each `example` checks that an award's
`lean_declaration` establishes its side of the catalogue statement in a form that side accepts,
and `assert_standard_axioms` that it depends only on the standard axioms.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

-- Generated lines are not wrapped.
set_option linter.style.longLine false
-- This validation-only module intentionally exports no named declarations.
set_option linter.privateModule false

-- TBE-OP-0084 (proved)
example : TopologyByExample.OpenProblems.ContinuaAndDimension.MetricSpaceIndZeroLargeIndN := TopologyByExample.OpenProblems.DimensionGap.proved_0084
assert_standard_axioms TopologyByExample.OpenProblems.DimensionGap.proved_0084

-- TBE-OP-0161 (proved)
example : TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At411CompactGroupDenseCountablyTightSubspace := TopologyByExample.OpenProblems.Solutions.TbeOp0311.denseCountablyTight
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0311.denseCountablyTight

-- TBE-OP-0163 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch38To55.ChuFreeGroupTwoGeneratorsSatisfiesChuDuality) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.ChuFreeGroupTwoGeneratorsSatisfiesChuDuality) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch38To55.ChuFreeGroupTwoGeneratorsSatisfiesChuDuality)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.ChuFreeGroupTwoGeneratorsSatisfiesChuDuality))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0163.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0163.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0163.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0163.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0163.disproved

-- TBE-OP-0377 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.SetTheoreticFlagship.HereditarilyNormalDowkerSpaceZfc) ∨ (¬ TopologyByExample.OpenProblems.SetTheoreticFlagship.HereditarilyNormalDowkerSpaceZfc) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.SetTheoreticFlagship.HereditarilyNormalDowkerSpaceZfc)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.SetTheoreticFlagship.HereditarilyNormalDowkerSpaceZfc))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0377.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0377.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0377.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0377.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0377.proved

-- TBE-OP-10061 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10061 := TopologyByExample.OpenProblems.Solutions.ForkTipsExamples.op10061
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ForkTipsExamples.op10061

-- TBE-OP-10445 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10445 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10445
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10445

-- TBE-OP-10451 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10451 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10451
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10451

-- TBE-OP-10526 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10526 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10526
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10526

-- TBE-OP-10718 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10718 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10718
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10718

-- TBE-OP-1077 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ3.TkachukCompactFrechetPuncturedCellularCompactZfc) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ3.TkachukCompactFrechetPuncturedCellularCompactZfc) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ3.TkachukCompactFrechetPuncturedCellularCompactZfc)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ3.TkachukCompactFrechetPuncturedCellularCompactZfc))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1077.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1077.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1077.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1077.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1077.proved

-- TBE-OP-10892 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10892 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedCompactUltrafilter.op10892
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedCompactUltrafilter.op10892

-- TBE-OP-11062 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11062 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op11062
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op11062

-- TBE-OP-1443 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.RecentProgress2.GruenhageCkRationalsStratifiable) ∨ (¬ TopologyByExample.OpenProblems.RecentProgress2.GruenhageCkRationalsStratifiable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.RecentProgress2.GruenhageCkRationalsStratifiable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.RecentProgress2.GruenhageCkRationalsStratifiable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1443.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1443.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1443.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1443.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1443.disproved

-- TBE-OP-2007 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.RecentProgress3Part2.ArhangelskiiTkachenkoFirstCountableTychonoffParatopDieudonneComplete) ∨ (¬ TopologyByExample.OpenProblems.RecentProgress3Part2.ArhangelskiiTkachenkoFirstCountableTychonoffParatopDieudonneComplete) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.RecentProgress3Part2.ArhangelskiiTkachenkoFirstCountableTychonoffParatopDieudonneComplete)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.RecentProgress3Part2.ArhangelskiiTkachenkoFirstCountableTychonoffParatopDieudonneComplete))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2007.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2007.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2007.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2007.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2007.proved

-- TBE-OP-2348 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At524KappaNarrowTychonoffQuasiPseudocharCardBound := TopologyByExample.OpenProblems.Solutions.TbeOp2348.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2348.disproved

-- TBE-OP-3231 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At465RealPowerOmegaOneDiscreteGeneratingSubspace := TopologyByExample.OpenProblems.Solutions.RealPowerGenerators.noDiscreteGenerators
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RealPowerGenerators.noDiscreteGenerators

-- TBE-OP-3533 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpOmegaOnePlusOneSigmaMetacompact) ∨ (¬ TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpOmegaOnePlusOneSigmaMetacompact) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpOmegaOnePlusOneSigmaMetacompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.TkachukCpOpenProblems.CpOmegaOnePlusOneSigmaMetacompact))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3533.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3533.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3533.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3533.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3533.proved

-- TBE-OP-3803 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ3.ChatyrkoKarassevSmallOrBernsteinHattoriPowersCdh := TopologyByExample.OpenProblems.Solutions.TbeOp0607.disproved3803
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0607.disproved3803

-- TBE-OP-3870 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoStrongDSpacesReflectiveInTop0) ∨ (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoStrongDSpacesReflectiveInTop0) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoStrongDSpacesReflectiveInTop0)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoStrongDSpacesReflectiveInTop0))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3870.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3870.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3870.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3870.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3870.disproved

-- TBE-OP-4204 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.HoustonAndNadlerContinua.OhsudaArcwiseConnectedFreeArcMonotoneFixedSetIsCircle) ∨ (¬ TopologyByExample.OpenProblems.HoustonAndNadlerContinua.OhsudaArcwiseConnectedFreeArcMonotoneFixedSetIsCircle) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.HoustonAndNadlerContinua.OhsudaArcwiseConnectedFreeArcMonotoneFixedSetIsCircle)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.HoustonAndNadlerContinua.OhsudaArcwiseConnectedFreeArcMonotoneFixedSetIsCircle))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4204.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4204.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4204.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4204.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4204.disproved

-- TBE-OP-4387 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouCompactOpenCoincidesBaireSpace) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouCompactOpenCoincidesBaireSpace) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouCompactOpenCoincidesBaireSpace)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouCompactOpenCoincidesBaireSpace))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4387.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4387.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4387.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4387.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4387.proved

-- TBE-OP-4776 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ3.GeorgiouAlexandroffT0ExactLargeIndAndCoveringDim := TopologyByExample.OpenProblems.Solutions.TbeOp4776.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4776.proved

-- TBE-OP-4927 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.ImplicationCompactT0HomogeneousBihomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp4927.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4927.disproved

-- TBE-OP-4993 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.CompactConnectedCwComplexesRowMUA3x032DimAtMostOneAndNotHomogeneousAndNotHC8CAF7 := TopologyByExample.OpenProblems.Solutions.TbeOp4993.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4993.proved

-- TBE-OP-5014 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA2x001NotFiniteHomeomorphismGroupAndTorsionHomeomH011D50 := TopologyByExample.OpenProblems.Solutions.TbeOp5014.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5014.proved

-- TBE-OP-5133 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x015TDAndNotT1AndCoreCompactAndNotLocallyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5133.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5133.proved

-- TBE-OP-5186 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x047T2AndNotUrysohnAndNotLocallyConnectedAndCountabHF0293C := TopologyByExample.OpenProblems.Solutions.TbeOp5186.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5186.proved

-- TBE-OP-5343 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA10x229NotCompletelyRegularAndNormalAndNotCompletelyNH06CFD3 := TopologyByExample.OpenProblems.Solutions.TbeOp5343.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5343.proved

-- TBE-OP-5379 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x026NotHasIsolatedPointAndNotCountableDimensionalAndWeH1A47B8 := TopologyByExample.OpenProblems.Solutions.TbeOp5379.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5379.proved

-- TBE-OP-5397 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x045PathConnectedAndNotFixedPointPropertyAndLocallyComH84B380 := TopologyByExample.OpenProblems.Solutions.TbeOp5397.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5397.proved

-- TBE-OP-5407 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x055NotConnectedAndTotallyPathDisconnectedAndNotPunctiH0513E4 := TopologyByExample.OpenProblems.Solutions.TbeOp5407.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5407.proved

-- TBE-OP-5628 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchHighDimDispersionPolishSpaceHasFiniteDimensional := TopologyByExample.OpenProblems.Solutions.DispersionDimension.op5628
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.DispersionDimension.op5628

-- TBE-OP-5649 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchKnasterOmegaOneBouquetHasSequentiallyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5649.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5649.disproved

-- TBE-OP-5671 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchModifiedTelophaseHasSober := TopologyByExample.OpenProblems.Solutions.TbeOp5671.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5671.proved

-- TBE-OP-5728 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchRigidCompactCombAttachmentHasWeaklyInfiniteDimensional := TopologyByExample.OpenProblems.Solutions.TbeOp5728.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5728.proved

-- TBE-OP-6188 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001010011100101001000 := TopologyByExample.OpenProblems.Solutions.UncountableIncidence.op6188
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.UncountableIncidence.op6188

-- TBE-OP-6599 (disproved)
example : ¬ TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001100000101101000000 := TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6599
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6599

-- TBE-OP-6709 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6709 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6709
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6709

-- TBE-OP-6808 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6808 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6808
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6808

-- TBE-OP-6951 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6951 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6951
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6951

-- TBE-OP-7063 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7063 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7063
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7063

-- TBE-OP-7171 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7171 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7171
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7171

-- TBE-OP-7260 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7260 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7260
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7260

-- TBE-OP-7319 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7319 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7319
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7319

-- TBE-OP-7542 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7542 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op7542
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op7542

-- TBE-OP-7566 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7566 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts.op7566
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts.op7566

-- TBE-OP-7574 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7574 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7574
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7574

-- TBE-OP-7884 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7884 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7884
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7884

-- TBE-OP-7945 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7945 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7945
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7945

-- TBE-OP-8051 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8051 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8051
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8051

-- TBE-OP-8110 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8110 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op8110
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op8110

-- TBE-OP-8163 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8163 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8163
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8163

-- TBE-OP-8288 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8288 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.op8288
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.op8288

-- TBE-OP-8339 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8339 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op8339
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op8339

-- TBE-OP-8568 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8568 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op8568
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op8568

-- TBE-OP-8646 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8646 := TopologyByExample.OpenProblems.Solutions.KnasterBetaBouquetExamples.op8646
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.KnasterBetaBouquetExamples.op8646

-- TBE-OP-8833 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8833 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8833
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8833

-- TBE-OP-8849 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8849 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8849
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8849

-- TBE-OP-9153 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9153 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op9153
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op9153

-- TBE-OP-9359 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9359 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9359
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9359

-- TBE-OP-9656 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9656 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.op9656
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.op9656

-- TBE-OP-9660 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9660 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9660
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9660
