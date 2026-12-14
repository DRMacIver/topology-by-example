/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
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
import TopologyByExample.OpenProblems.FrontierMined.NamedABC
import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Solutions.BranchSpaceSweep
import TopologyByExample.OpenProblems.Solutions.CantorOrbit.Bula
import TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedHomogeneousCellularity
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt
import TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces
import TopologyByExample.OpenProblems.Solutions.HedgehogSweep
import TopologyByExample.OpenProblems.Solutions.HeisenbergBalance
import TopologyByExample.OpenProblems.Solutions.HereditaryCovering
import TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.Cases
import TopologyByExample.OpenProblems.Solutions.LargeRealcompact
import TopologyByExample.OpenProblems.Solutions.OrderedRigidity
import TopologyByExample.OpenProblems.Solutions.OtherReuse
import TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaCases
import TopologyByExample.OpenProblems.Solutions.TbeOp0058
import TopologyByExample.OpenProblems.Solutions.TbeOp0077
import TopologyByExample.OpenProblems.Solutions.TbeOp0442
import TopologyByExample.OpenProblems.Solutions.TbeOp0463
import TopologyByExample.OpenProblems.Solutions.TbeOp0635
import TopologyByExample.OpenProblems.Solutions.TbeOp0809
import TopologyByExample.OpenProblems.Solutions.TbeOp2346
import TopologyByExample.OpenProblems.Solutions.TbeOp2720
import TopologyByExample.OpenProblems.Solutions.TbeOp4561
import TopologyByExample.OpenProblems.Solutions.TbeOp4707
import TopologyByExample.OpenProblems.Solutions.TbeOp4940
import TopologyByExample.OpenProblems.Solutions.TbeOp5051
import TopologyByExample.OpenProblems.Solutions.TbeOp5094
import TopologyByExample.OpenProblems.Solutions.TbeOp5115
import TopologyByExample.OpenProblems.Solutions.TbeOp5126
import TopologyByExample.OpenProblems.Solutions.TbeOp5149
import TopologyByExample.OpenProblems.Solutions.TbeOp5197
import TopologyByExample.OpenProblems.Solutions.TbeOp5220
import TopologyByExample.OpenProblems.Solutions.TbeOp5254
import TopologyByExample.OpenProblems.Solutions.TbeOp5313
import TopologyByExample.OpenProblems.Solutions.TbeOp5349
import TopologyByExample.OpenProblems.Solutions.TbeOp5446
import TopologyByExample.OpenProblems.Solutions.TbeOp5451
import TopologyByExample.OpenProblems.Solutions.TbeOp5500
import TopologyByExample.OpenProblems.Solutions.TbeOp5511
import TopologyByExample.OpenProblems.Solutions.TbeOp5527
import TopologyByExample.OpenProblems.Solutions.TbeOp5532
import TopologyByExample.OpenProblems.Solutions.TbeOp5552
import TopologyByExample.OpenProblems.Solutions.TbeOp5600
import TopologyByExample.OpenProblems.Solutions.TbeOp5625
import TopologyByExample.OpenProblems.Solutions.TbeOp5630
import TopologyByExample.OpenProblems.Solutions.TbeOp5692
import TopologyByExample.OpenProblems.Solutions.TbeOp5711
import TopologyByExample.OpenProblems.Solutions.TbeOp5726
import TopologyByExample.OpenProblems.Solutions.TbeOp5789
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Middle
import TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small
import TopologyByExample.OpenProblems.SpmAndArxivSurveys
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 38)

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

-- TBE-OP-0058 (proved)
example : TopologyByExample.OpenProblems.Opit2Ch18To37.KnasterDendroidEpsilonRetractionOntoSubtree := TopologyByExample.OpenProblems.Solutions.TbeOp0058.knaster
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0058.knaster

-- TBE-OP-0077 (proved)
example : TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.TEquivPreservesLindelof := TopologyByExample.OpenProblems.Solutions.TbeOp0077.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0077.proved

-- TBE-OP-0635 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ3.TkachukEberleinCompactLindelofScatteredSubspaceSigmaCompact) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ3.TkachukEberleinCompactLindelofScatteredSubspaceSigmaCompact) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ3.TkachukEberleinCompactLindelofScatteredSubspaceSigmaCompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ3.TkachukEberleinCompactLindelofScatteredSubspaceSigmaCompact))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0635.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0635.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0635.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0635.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0635.proved

-- TBE-OP-0725 (proved)
example : TopologyByExample.OpenProblems.SpmAndArxivSurveys.CaoDiMaioMeccarielloWijsmanNormalIffMetrizable := TopologyByExample.OpenProblems.Solutions.TbeOp0809.normal_iff_metrizable
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0809.normal_iff_metrizable

-- TBE-OP-0809 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ2.CaoWijsmanNormalIffSeparableMetric := TopologyByExample.OpenProblems.Solutions.TbeOp0809.normal_implies_separable
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0809.normal_implies_separable

-- TBE-OP-0878 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit2Ch38To55.PestovAbelianKOmegaGroupFreeCompactAction := TopologyByExample.OpenProblems.Solutions.TbeOp0463.disproved_abelian
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0463.disproved_abelian

-- TBE-OP-10046 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10046 := TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet.op10046
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet.op10046

-- TBE-OP-10132 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10132 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op10132
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op10132

-- TBE-OP-10134 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10134 := TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep.op10134
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep.op10134

-- TBE-OP-10290 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10290 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op10290
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op10290

-- TBE-OP-10294 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10294 := TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op10294
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op10294

-- TBE-OP-10655 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10655 := TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component.op10655
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component.op10655

-- TBE-OP-2239 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis166BulaOpenMapInfiniteFibersDisjointClosedOntoSubsets) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis166BulaOpenMapInfiniteFibersDisjointClosedOntoSubsets) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis166BulaOpenMapInfiniteFibersDisjointClosedOntoSubsets)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis166BulaOpenMapInfiniteFibersDisjointClosedOntoSubsets))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.CantorOrbit.not_2239
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.CantorOrbit.not_2239)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.CantorOrbit.not_2239⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.CantorOrbit.not_2239⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.CantorOrbit.not_2239

-- TBE-OP-2346 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At453CompactSubspaceExtremallyDisconnectedRegularQuasiFinite) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At453CompactSubspaceExtremallyDisconnectedRegularQuasiFinite) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At453CompactSubspaceExtremallyDisconnectedRegularQuasiFinite)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At453CompactSubspaceExtremallyDisconnectedRegularQuasiFinite))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2346.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2346.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2346.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2346.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2346.proved

-- TBE-OP-2720 (disproved)
example : ¬ TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.EveryLindelofClosedInLindelofCp := TopologyByExample.OpenProblems.Solutions.TbeOp2720.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2720.disproved

-- TBE-OP-3502 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.CpHereditarilyLindelofHigherCardFinitePowers := TopologyByExample.OpenProblems.Solutions.TbeOp0442.disproved3502
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0442.disproved3502

-- TBE-OP-3560 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At526LindelofSemiOmegaBalanced := TopologyByExample.OpenProblems.Solutions.HeisenbergBalance.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.HeisenbergBalance.disproved

-- TBE-OP-4561 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouZIsbellTopologyRegular := TopologyByExample.OpenProblems.Solutions.TbeOp4561.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4561.disproved

-- TBE-OP-4707 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ1.FedorchukPairOfOrdinaryANRsHasSWid := TopologyByExample.OpenProblems.Solutions.TbeOp4707.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4707.proved

-- TBE-OP-4940 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.TransferSumCompactOpenHomeoGroup := TopologyByExample.OpenProblems.Solutions.TbeOp4940.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4940.disproved

-- TBE-OP-5051 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x038NotFinitelyManyOrbitsAndNotT2AndNotConnected := TopologyByExample.OpenProblems.Solutions.TbeOp5051.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5051.proved

-- TBE-OP-5094 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA5x081NotRigidAndFiniteHomeomorphismGroupAndHomeoH5EA7D9 := TopologyByExample.OpenProblems.Solutions.TbeOp5094.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5094.proved

-- TBE-OP-5115 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x102NotStronglyLocallyHomogeneousAndAdmitsTopolH333EA5 := TopologyByExample.OpenProblems.Solutions.TbeOp5115.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5115.proved

-- TBE-OP-5126 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x007NotWellFilteredAndScottAndNotCoreCompaHECCBE8 := TopologyByExample.OpenProblems.Solutions.TbeOp5126.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5126.proved

-- TBE-OP-5149 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x032NotBSpaceAndCSpaceAndCountableAndBaire := TopologyByExample.OpenProblems.Solutions.TbeOp5149.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5149.proved

-- TBE-OP-5197 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA5x060T2AndLocallyPathConnectedAndNotSeparableAndLindH3282F1 := TopologyByExample.OpenProblems.Solutions.TbeOp5197.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5197.proved

-- TBE-OP-5220 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA6x091CompletelyNormalAndConnectedAndNotPathConnectedHEB38F3 := TopologyByExample.OpenProblems.Solutions.TbeOp5220.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5220.proved

-- TBE-OP-5254 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x126UrysohnAndTotallyDisconnectedAndNotTotallySeparHFBC84A := TopologyByExample.OpenProblems.Solutions.TbeOp5254.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5254.proved

-- TBE-OP-5313 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA8x199T0AndNotT1AndConnectedAndNotPathConnectedAndNotH9CDE57 := TopologyByExample.OpenProblems.Solutions.TbeOp5313.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5313.proved

-- TBE-OP-5349 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA9x238T1AndNotT2AndConnectedAndNotPathConnectedAndNotHA97F99 := TopologyByExample.OpenProblems.Solutions.TbeOp5349.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5349.proved

-- TBE-OP-5421 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x069NotContractibleAndFixedPointPropertyAndNotFiniteDiH6C066C := TopologyByExample.OpenProblems.Solutions.TbeOp5421.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5421.proved

-- TBE-OP-5446 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x095NotHasCountableDispersionSetAndNotCompactAndLocallHB238D2 := TopologyByExample.OpenProblems.Solutions.TbeOp5446.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5446.proved

-- TBE-OP-5451 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x100NotCompactAndSigmaCompactAndRigidAndNotDimAtMostOne := TopologyByExample.OpenProblems.Solutions.TbeOp5451.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5451.proved

-- TBE-OP-5500 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x149NowhereLocallyCompactAndNotFiniteDimensionalAndCouHD7F2FC := TopologyByExample.OpenProblems.Solutions.TbeOp5500.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5500.proved

-- TBE-OP-5527 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchArensSpaceHasOpenOrbits := TopologyByExample.OpenProblems.Solutions.TbeOp5527.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5527.disproved

-- TBE-OP-5532 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchAttachedKnasterOmegaOneBouquetHasWeaklyLocallyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5532.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5532.disproved

-- TBE-OP-5552 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchCircleDoubledSequenceHasSeparable := TopologyByExample.OpenProblems.Solutions.TbeOp5552.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5552.proved

-- TBE-OP-5578 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchCountableMetricHedgehogHasBihomogeneous := TopologyByExample.OpenProblems.Solutions.HedgehogSweep.op5578
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.HedgehogSweep.op5578

-- TBE-OP-5600 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchEitherOrHasFiniteHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5600.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5600.disproved

-- TBE-OP-5625 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchHewittStarIndiscreteTailHasSequentiallyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5625.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5625.disproved

-- TBE-OP-5630 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchHighDimDispersionPolishSpaceHasWeaklyInfiniteDimensional := TopologyByExample.OpenProblems.Solutions.TbeOp5630.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5630.disproved

-- TBE-OP-5692 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchOscillatoryPunctiformGraphHasHomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5692.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5692.disproved

-- TBE-OP-5711 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchRealLayeredSpaceHasAbelianHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5711.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5711.proved

-- TBE-OP-5726 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchRigidCompactCombAttachmentHasFixedPointProperty := TopologyByExample.OpenProblems.Solutions.TbeOp5726.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5726.proved

-- TBE-OP-5751 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchSmythPowerdomainRationalsHasCoherent := TopologyByExample.OpenProblems.Solutions.OtherReuse.op5751
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.OtherReuse.op5751

-- TBE-OP-5789 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchVanDouwenSpaceHasSober := TopologyByExample.OpenProblems.Solutions.TbeOp5789.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5789.disproved

-- TBE-OP-6667 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6667 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op6667
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op6667

-- TBE-OP-6695 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6695 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6695
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6695

-- TBE-OP-6817 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6817 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6817
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6817

-- TBE-OP-6967 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6967 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6967
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6967

-- TBE-OP-7072 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7072 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7072
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7072

-- TBE-OP-7115 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7115 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7115
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7115

-- TBE-OP-7201 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7201 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Middle.op7201
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Middle.op7201

-- TBE-OP-7218 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7218 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7218
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7218

-- TBE-OP-7358 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7358 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7358
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7358

-- TBE-OP-7393 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7393 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt.op7393
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt.op7393

-- TBE-OP-7484 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7484 := TopologyByExample.OpenProblems.Solutions.BranchSpaceSweep.op7484
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.BranchSpaceSweep.op7484

-- TBE-OP-7487 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7487 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7487
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7487

-- TBE-OP-7605 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7605 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7605
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7605

-- TBE-OP-7654 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7654 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7654
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7654

-- TBE-OP-7666 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7666 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7666
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7666

-- TBE-OP-7721 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7721 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7721
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7721

-- TBE-OP-7797 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7797 := TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op7797
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op7797

-- TBE-OP-7871 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7871 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7871
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7871

-- TBE-OP-7886 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7886 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op7886
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op7886

-- TBE-OP-7919 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7919 := TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op7919
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op7919

-- TBE-OP-8013 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8013 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts.op8013
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts.op8013

-- TBE-OP-8025 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8025 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op8025
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op8025

-- TBE-OP-8250 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8250 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8250
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8250

-- TBE-OP-8306 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8306 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8306
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8306

-- TBE-OP-8307 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8307 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op8307
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op8307

-- TBE-OP-8554 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8554 := TopologyByExample.OpenProblems.Solutions.HereditaryCovering.op8554
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.HereditaryCovering.op8554

-- TBE-OP-8604 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8604 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op8604
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op8604

-- TBE-OP-8658 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8658 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8658
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8658

-- TBE-OP-8684 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8684 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op8684
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op8684

-- TBE-OP-8821 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8821 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedHomogeneousCellularity.op8821
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedHomogeneousCellularity.op8821

-- TBE-OP-9230 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9230 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op9230
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op9230

-- TBE-OP-9294 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9294 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op9294
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op9294

-- TBE-OP-9384 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9384)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9384))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces.independent9384⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces.independent9384⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces.independent9384
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.chIndependentOfZFC

-- TBE-OP-9586 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9586 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op9586
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op9586

-- TBE-OP-9709 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9709 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9709
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9709

-- TBE-OP-9793 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9793 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small.op9793
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small.op9793

-- TBE-OP-9887 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9887 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions.op9887
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions.op9887
