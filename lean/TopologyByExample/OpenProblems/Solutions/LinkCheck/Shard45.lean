/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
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
import TopologyByExample.OpenProblems.FrontierMined.NamedABC
import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.OpenProblems.Solutions.ComplexPlane.Results
import TopologyByExample.OpenProblems.Solutions.CorsonPerfectlyNormal
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedHomogeneousCellularity
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval
import TopologyByExample.OpenProblems.Solutions.ExtendedIncidenceProfiles
import TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact
import TopologyByExample.OpenProblems.Solutions.HereditaryCovering
import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Nonseparable
import TopologyByExample.OpenProblems.Solutions.PseudoArcExtension.Power
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.TbeOp0226
import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Assembly
import TopologyByExample.OpenProblems.Solutions.TbeOp1125
import TopologyByExample.OpenProblems.Solutions.TbeOp1651
import TopologyByExample.OpenProblems.Solutions.TbeOp1824
import TopologyByExample.OpenProblems.Solutions.TbeOp2332
import TopologyByExample.OpenProblems.Solutions.TbeOp2393
import TopologyByExample.OpenProblems.Solutions.TbeOp2870
import TopologyByExample.OpenProblems.Solutions.TbeOp3077
import TopologyByExample.OpenProblems.Solutions.TbeOp3116
import TopologyByExample.OpenProblems.Solutions.TbeOp3567
import TopologyByExample.OpenProblems.Solutions.TbeOp3884
import TopologyByExample.OpenProblems.Solutions.TbeOp4136
import TopologyByExample.OpenProblems.Solutions.TbeOp4138
import TopologyByExample.OpenProblems.Solutions.TbeOp4143
import TopologyByExample.OpenProblems.Solutions.TbeOp4760
import TopologyByExample.OpenProblems.Solutions.TbeOp5027
import TopologyByExample.OpenProblems.Solutions.TbeOp5113
import TopologyByExample.OpenProblems.Solutions.TbeOp5118
import TopologyByExample.OpenProblems.Solutions.TbeOp5143
import TopologyByExample.OpenProblems.Solutions.TbeOp5223
import TopologyByExample.OpenProblems.Solutions.TbeOp5433
import TopologyByExample.OpenProblems.Solutions.TbeOp5559
import TopologyByExample.OpenProblems.Solutions.TbeOp5563
import TopologyByExample.OpenProblems.Solutions.TbeOp5652
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6720
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi
import TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles
import TopologyByExample.OpenProblems.Solutions.VaughanCharges.Problems
import TopologyByExample.OpenProblems.SpmAndArxivSurveys
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 45)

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

-- TBE-OP-0226 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ3.TkachukCpHasDenseCountablyTightSubspace := TopologyByExample.OpenProblems.Solutions.TbeOp0226.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0226.disproved

-- TBE-OP-0316 (proved)
example : TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.SigmaCompactGroupClassicalDimensionsCoincide := TopologyByExample.OpenProblems.Solutions.TbeOp0316.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0316.proved

-- TBE-OP-10501 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10501 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op10501
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op10501

-- TBE-OP-11054 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11054 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op11054
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op11054

-- TBE-OP-1125 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At444RegularLindelofPParaIsGroup) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At444RegularLindelofPParaIsGroup) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At444RegularLindelofPParaIsGroup)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At444RegularLindelofPParaIsGroup))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1125.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1125.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1125.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1125.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1125.proved

-- TBE-OP-1651 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings2.CharatonikBaconRayCompactificationWithMeanIsArc) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.CharatonikBaconRayCompactificationWithMeanIsArc) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings2.CharatonikBaconRayCompactificationWithMeanIsArc)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.CharatonikBaconRayCompactificationWithMeanIsArc))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1651.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1651.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1651.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1651.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1651.disproved

-- TBE-OP-1824 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch01To17.PaniaguaRamirezAlexandroffDoubleLSigmaOmega) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch01To17.PaniaguaRamirezAlexandroffDoubleLSigmaOmega) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch01To17.PaniaguaRamirezAlexandroffDoubleLSigmaOmega)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch01To17.PaniaguaRamirezAlexandroffDoubleLSigmaOmega))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1824.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1824.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1824.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1824.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1824.proved

-- TBE-OP-2332 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At132AbelianCancellationDiscreteInt) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At132AbelianCancellationDiscreteInt) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At132AbelianCancellationDiscreteInt)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At132AbelianCancellationDiscreteInt))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2332.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2332.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2332.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2332.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2332.disproved

-- TBE-OP-2393 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch38To55.ComfortDeterminedCompactAbelianWeightThreshold) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.ComfortDeterminedCompactAbelianWeightThreshold) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch38To55.ComfortDeterminedCompactAbelianWeightThreshold)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.ComfortDeterminedCompactAbelianWeightThreshold))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2393.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2393.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2393.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2393.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2393.proved

-- TBE-OP-2870 (disproved)
example : ¬ TopologyByExample.OpenProblems.RecentProgress3Part1.SolvableSequentiallyCompleteTotallyMinimalIsCompact := TopologyByExample.OpenProblems.Solutions.TbeOp2870.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2870.disproved

-- TBE-OP-3077 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit2Ch38To55.ClementinoHofmannConvDiscreteFibrationIsLocalHomeo := TopologyByExample.OpenProblems.Solutions.TbeOp3077.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3077.disproved

-- TBE-OP-3116 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.CpContinuousSurjectionOntoSquareCompactMetrizable) ∨ (¬ TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.CpContinuousSurjectionOntoSquareCompactMetrizable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.CpContinuousSurjectionOntoSquareCompactMetrizable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.CpContinuousSurjectionOntoSquareCompactMetrizable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3116.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3116.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3116.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3116.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3116.proved

-- TBE-OP-3567 (proved)
example : TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.MoscowGroupActionDieudonneKRSpaceExtendsToDieudonne := TopologyByExample.OpenProblems.Solutions.TbeOp3567.action_kr
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3567.action_kr

-- TBE-OP-3884 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ2.TkachukHereditarilyMonotonicallySokolovCosmic) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ2.TkachukHereditarilyMonotonicallySokolovCosmic) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ2.TkachukHereditarilyMonotonicallySokolovCosmic)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ2.TkachukHereditarilyMonotonicallySokolovCosmic))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3884.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3884.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3884.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3884.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3884.proved

-- TBE-OP-4136 (disproved)
example : ¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.LinZhangSeqQuotientSMapOnMetricIsPseudoSeqCovering := TopologyByExample.OpenProblems.Solutions.TbeOp4136.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4136.disproved

-- TBE-OP-4138 (disproved)
example : ¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoPointwiseFunctionSpaceStrongDSpace := TopologyByExample.OpenProblems.Solutions.TbeOp4138.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4138.disproved

-- TBE-OP-4143 (proved)
example : TopologyByExample.OpenProblems.Opit2Ch01To17.GeorgiouIliadisMynardLocallyFiniteSierpinskiConsonance := TopologyByExample.OpenProblems.Solutions.TbeOp4143.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4143.proved

-- TBE-OP-4760 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouTwoPointDiscreteIsbellDiffers := TopologyByExample.OpenProblems.Solutions.TbeOp4760.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4760.proved

-- TBE-OP-4969 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.CompactConnectedCwComplexesRowMUA2x008NotRationallyAcyclicAndFixedPointProperty := TopologyByExample.ComplexPlane.tbe_op_4969
assert_standard_axioms TopologyByExample.ComplexPlane.tbe_op_4969

-- TBE-OP-5027 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x014OpenOrbitsAndHomeomorphismFixedPointPropertH421487 := TopologyByExample.OpenProblems.Solutions.TbeOp5027.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5027.proved

-- TBE-OP-5113 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA4x100NotCompactOpenHomeoGroupAndNotUniquelyHomogH848AE1 := TopologyByExample.OpenProblems.Solutions.TbeOp5113.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5113.proved

-- TBE-OP-5118 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x105NotAbelianHomeomorphismGroupAndStrongly2HomHE677D2 := TopologyByExample.OpenProblems.Solutions.TbeOp5118.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5118.proved

-- TBE-OP-5143 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x025NotBSpaceAndCSpaceAndNotCompactAndCountable := TopologyByExample.OpenProblems.Solutions.TbeOp5143.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5143.proved

-- TBE-OP-5206 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA5x072CompletelyRegularAndNotNormalAndLocallyConnecteH835956 := TopologyByExample.OpenProblems.Solutions.VaughanCharges.op5206
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.VaughanCharges.op5206

-- TBE-OP-5223 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA9x094ConnectedAndLocallyConnectedAndNotLocallyPathCoH791BBF := TopologyByExample.OpenProblems.Solutions.TbeOp5223.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5223.proved

-- TBE-OP-5433 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x081NotTotallyPathDisconnectedAndNotLocallyCompactAndNH8DCF00 := TopologyByExample.OpenProblems.Solutions.TbeOp5433.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5433.proved

-- TBE-OP-5487 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x136TotallyDisconnectedAndNowhereLocallyCompactAndNotHH6D7F01 := TopologyByExample.OpenProblems.Solutions.TbeOp5487.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5487.proved

-- TBE-OP-5559 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchCollapsedBernsteinSetHasSeparable := TopologyByExample.OpenProblems.Solutions.TbeOp5559.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5559.proved

-- TBE-OP-5587 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchCountablePowerPseudoArcHasFixedPointProperty := TopologyByExample.OpenProblems.Solutions.PseudoArcExtension.countablePower_fixedPointProperty
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PseudoArcExtension.countablePower_fixedPointProperty

-- TBE-OP-5652 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchLongRayHasFiniteHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5652.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5652.disproved

-- TBE-OP-6312 (disproved)
example : ¬ TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001111101100001100000 := TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles.op6312
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles.op6312

-- TBE-OP-6385 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00100100001000001001000 := TopologyByExample.OpenProblems.Solutions.ExtendedIncidenceProfiles.op6385
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExtendedIncidenceProfiles.op6385

-- TBE-OP-6677 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6677 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6677
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6677

-- TBE-OP-6723 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6723 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.op6723
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.op6723

-- TBE-OP-6783 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6783 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op6783
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op6783

-- TBE-OP-6830 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6830 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6830
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6830

-- TBE-OP-6914 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6914)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6914))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.CorsonPerfectlyNormal.independent6914⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.CorsonPerfectlyNormal.independent6914⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.CorsonPerfectlyNormal.independent6914
example : True := (fun _ ↦ trivial) @TopologyByExample.OpenProblems.Solutions.PerfectNormal.models4829

-- TBE-OP-6960 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6960 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6960
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6960

-- TBE-OP-7024 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7024 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7024
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7024

-- TBE-OP-7027 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7027 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7027
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7027

-- TBE-OP-7037 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7037 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7037
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7037

-- TBE-OP-7043 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7043 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7043
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7043

-- TBE-OP-7051 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7051 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7051
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7051

-- TBE-OP-7066 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7066 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7066
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7066

-- TBE-OP-7219 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7219 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7219
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7219

-- TBE-OP-7363 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7363 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7363
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7363

-- TBE-OP-7451 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7451 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op7451
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op7451

-- TBE-OP-7498 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7498 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7498
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7498

-- TBE-OP-7571 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7571 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7571
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7571

-- TBE-OP-7619 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7619 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7619
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7619

-- TBE-OP-7651 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7651 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7651
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7651

-- TBE-OP-7687 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7687 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7687
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7687

-- TBE-OP-8118 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8118 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op8118
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op8118

-- TBE-OP-8289 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8289 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8289
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8289

-- TBE-OP-8347 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8347 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8347
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8347

-- TBE-OP-8822 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8822 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedHomogeneousCellularity.op8822
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedHomogeneousCellularity.op8822

-- TBE-OP-9039 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9039 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9039
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9039

-- TBE-OP-9312 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9312 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op9312
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op9312

-- TBE-OP-9590 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9590 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op9590
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op9590

-- TBE-OP-9713 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9713 := TopologyByExample.OpenProblems.Solutions.HereditaryCovering.op9713
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.HereditaryCovering.op9713

-- TBE-OP-9741 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9741)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9741))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact.independent9741⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact.independent9741⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact.independent9741
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.chIndependentOfZFC

-- TBE-OP-9858 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9858 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op9858
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op9858

-- TBE-OP-9986 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9986 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op9986
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op9986
