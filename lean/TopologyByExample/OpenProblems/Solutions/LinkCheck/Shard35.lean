/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.FrontierMined.Domains
import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.OpenProblems.FrontierMined.NamedABC
import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep
import TopologyByExample.OpenProblems.Solutions.CompleteErdos.Homogeneity
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessUltrafilterRudinDowker
import TopologyByExample.OpenProblems.Solutions.ExtendedIncidenceProfiles
import TopologyByExample.OpenProblems.Solutions.FewerThanContinuumDisconnected
import TopologyByExample.OpenProblems.Solutions.IncidenceSums
import TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.Cases
import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Nonseparable
import TopologyByExample.OpenProblems.Solutions.PerfectNormalCcc
import TopologyByExample.OpenProblems.Solutions.RealPowerWords
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact
import TopologyByExample.OpenProblems.Solutions.TbeOp0036
import TopologyByExample.OpenProblems.Solutions.TbeOp0160
import TopologyByExample.OpenProblems.Solutions.TbeOp0473
import TopologyByExample.OpenProblems.Solutions.TbeOp0602
import TopologyByExample.OpenProblems.Solutions.TbeOp0648
import TopologyByExample.OpenProblems.Solutions.TbeOp0718
import TopologyByExample.OpenProblems.Solutions.TbeOp1917
import TopologyByExample.OpenProblems.Solutions.TbeOp2400
import TopologyByExample.OpenProblems.Solutions.TbeOp2656.Patterns
import TopologyByExample.OpenProblems.Solutions.TbeOp2815
import TopologyByExample.OpenProblems.Solutions.TbeOp2945
import TopologyByExample.OpenProblems.Solutions.TbeOp3132
import TopologyByExample.OpenProblems.Solutions.TbeOp3135
import TopologyByExample.OpenProblems.Solutions.TbeOp3655
import TopologyByExample.OpenProblems.Solutions.TbeOp4445
import TopologyByExample.OpenProblems.Solutions.TbeOp4873
import TopologyByExample.OpenProblems.Solutions.TbeOp4882
import TopologyByExample.OpenProblems.Solutions.TbeOp4934
import TopologyByExample.OpenProblems.Solutions.TbeOp4951
import TopologyByExample.OpenProblems.Solutions.TbeOp5106
import TopologyByExample.OpenProblems.Solutions.TbeOp5146
import TopologyByExample.OpenProblems.Solutions.TbeOp5185
import TopologyByExample.OpenProblems.Solutions.TbeOp5221
import TopologyByExample.OpenProblems.Solutions.TbeOp5346
import TopologyByExample.OpenProblems.Solutions.TbeOp5359
import TopologyByExample.OpenProblems.Solutions.TbeOp5448
import TopologyByExample.OpenProblems.Solutions.TbeOp5489
import TopologyByExample.OpenProblems.Solutions.TbeOp5511
import TopologyByExample.OpenProblems.Solutions.TbeOp5650
import TopologyByExample.OpenProblems.Solutions.TbeOp5653
import TopologyByExample.OpenProblems.Solutions.TbeOp5661
import TopologyByExample.OpenProblems.Solutions.TbeOp5699
import TopologyByExample.OpenProblems.Solutions.TbeOp5715
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6680
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Integers
import TopologyByExample.OpenProblems.Solutions.TbeOp6683
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.TreeProfiles
import TopologyByExample.OpenProblems.SpmAndArxivSurveys
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 35)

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

-- TBE-OP-0036 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.RecentProgress2.SoleckiTopologicalVaughtConjecture) ∨ (¬ TopologyByExample.OpenProblems.RecentProgress2.SoleckiTopologicalVaughtConjecture) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.RecentProgress2.SoleckiTopologicalVaughtConjecture)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.RecentProgress2.SoleckiTopologicalVaughtConjecture))) := by
  first
  | exact Or.inl TopologyByExample.TierS.Op0036.not_vaught
  | exact Or.inr (Or.inl TopologyByExample.TierS.Op0036.not_vaught)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.TierS.Op0036.not_vaught⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.TierS.Op0036.not_vaught⟩)))
assert_standard_axioms TopologyByExample.TierS.Op0036.not_vaught

-- TBE-OP-0160 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At363RaikovCompletePreservedByHomeoGroups := TopologyByExample.OpenProblems.Solutions.TbeOp0160.not_at363RaikovCompletePreservedByHomeoGroups
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0160.not_at363RaikovCompletePreservedByHomeoGroups

-- TBE-OP-0473 (proved)
example : TopologyByExample.OpenProblems.RecentProgress2.ShakhmatovZfcFrechetGroupSquareUncountableTightness := TopologyByExample.OpenProblems.Solutions.TbeOp0473.square_uncountable_tightness
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0473.square_uncountable_tightness

-- TBE-OP-10202 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10202 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op10202
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op10202

-- TBE-OP-10237 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10237 := TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op10237
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op10237

-- TBE-OP-10472 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10472 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessUltrafilterRudinDowker.op10472
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessUltrafilterRudinDowker.op10472

-- TBE-OP-1791 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ2.TkachukMonotonicallyMonolithicCompactDenseMetrizable := TopologyByExample.OpenProblems.Solutions.TbeOp0648.dense_metrizable
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0648.dense_metrizable

-- TBE-OP-1917 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At342FirstCountableOmegaNarrowParaCcc) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At342FirstCountableOmegaNarrowParaCcc) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At342FirstCountableOmegaNarrowParaCcc)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At342FirstCountableOmegaNarrowParaCcc))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1917.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1917.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1917.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1917.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1917.proved

-- TBE-OP-2071 (proved)
example : TopologyByExample.OpenProblems.PearlTopologyProceedings2.CharatonikDendroidInverseLimitNestedTreesRetractions := TopologyByExample.OpenProblems.Solutions.TbeOp0718.inverseLimit
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0718.inverseLimit

-- TBE-OP-2195 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.CountableSpreadRosenthalCompactumIsHereditarilySeparable) ∨ (¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.CountableSpreadRosenthalCompactumIsHereditarilySeparable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.CountableSpreadRosenthalCompactumIsHereditarilySeparable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.CountableSpreadRosenthalCompactumIsHereditarilySeparable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0602.countable_spread_hereditary
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0602.countable_spread_hereditary)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0602.countable_spread_hereditary⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0602.countable_spread_hereditary⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0602.countable_spread_hereditary

-- TBE-OP-2400 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit2Ch38To55.DikranjanShakhmatovUnitaryHilbertAdmitsTransversalTopology := TopologyByExample.OpenProblems.Solutions.UnitaryTransversals.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.UnitaryTransversals.disproved

-- TBE-OP-2815 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.ProductRFactorizableAndSubgroupSigmaCompactRFactorizable) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.ProductRFactorizableAndSubgroupSigmaCompactRFactorizable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.ProductRFactorizableAndSubgroupSigmaCompactRFactorizable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.ProductRFactorizableAndSubgroupSigmaCompactRFactorizable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2815.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2815.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2815.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2815.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2815.disproved

-- TBE-OP-2945 (proved)
example : TopologyByExample.OpenProblems.SpmAndArxivSurveys.CaoWijsmanAlwaysBaireImpliesSpaceBaire := TopologyByExample.OpenProblems.Solutions.TbeOp2945.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2945.proved

-- TBE-OP-3132 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ2.TkachukSokolovHasPointCountablePiBase) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ2.TkachukSokolovHasPointCountablePiBase) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ2.TkachukSokolovHasPointCountablePiBase)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ2.TkachukSokolovHasPointCountablePiBase))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3132.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3132.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3132.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3132.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3132.disproved

-- TBE-OP-3135 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ3.TkachukAllCountableClosedImpliesCpIDenseCofinallyPolish) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ3.TkachukAllCountableClosedImpliesCpIDenseCofinallyPolish) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ3.TkachukAllCountableClosedImpliesCpIDenseCofinallyPolish)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ3.TkachukAllCountableClosedImpliesCpIDenseCofinallyPolish))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3135.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3135.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3135.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3135.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3135.disproved

-- TBE-OP-3556 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At465RealPowerOmegaOneMetrizableGeneratingSubspace := TopologyByExample.OpenProblems.Solutions.RealPowerWords.noMetrizableGenerators
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RealPowerWords.noMetrizableGenerators

-- TBE-OP-3655 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ1.TodorovValovIndecomposableContinuumIsAlexandroffContinuumManifold := TopologyByExample.OpenProblems.Solutions.TbeOp3655.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3655.proved

-- TBE-OP-3806 (proved)
example : TopologyByExample.OpenProblems.RecentProgress3Part1.UniquelyHomogeneousSpacesArbitrarilyLargeWeight := TopologyByExample.OpenProblems.Solutions.TbeOp2656.largeWeight
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2656.largeWeight

-- TBE-OP-4445 (disproved)
example : ¬ TopologyByExample.OpenProblems.HoustonAndNadlerContinua.KuperbergSuperstableImpliesStableMetric := TopologyByExample.OpenProblems.Solutions.TbeOp4445.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4445.disproved

-- TBE-OP-4873 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier22T2AndNotUrysohnAndCountCompact := TopologyByExample.OpenProblems.Solutions.TbeOp4873.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4873.proved

-- TBE-OP-4882 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.NonHausdorffFrontierDSpaceCoreCompactNotLocallyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp4882.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4882.proved

-- TBE-OP-4934 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.FrontierMined.TransferCountablePowerBaire) ∨ (¬ TopologyByExample.OpenProblems.FrontierMined.TransferCountablePowerBaire) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.TransferCountablePowerBaire)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.TransferCountablePowerBaire))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4934.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4934.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4934.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4934.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4934.disproved

-- TBE-OP-4951 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ3.GeorgiouAlexandroffT0LargeIndExactKernelCardGeTwo := TopologyByExample.OpenProblems.Solutions.TbeOp4951.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4951.proved

-- TBE-OP-5106 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x093NotCompactOpenHomeoGroupAndNotStrongly2HomoH86B25A := TopologyByExample.OpenProblems.Solutions.TbeOp5106.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5106.proved

-- TBE-OP-5146 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x029NotBSpaceAndCSpaceAndNotCoherentAndCountable := TopologyByExample.OpenProblems.Solutions.TbeOp5146.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5146.proved

-- TBE-OP-5185 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x046NotCompletelyNormalAndZeroDimensionalAndFirstCoH458E46 := TopologyByExample.OpenProblems.Solutions.TbeOp5185.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5185.proved

-- TBE-OP-5221 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA8x092T0AndCompletelyNormalAndNotPathConnectedAndLocaHBE83CC := TopologyByExample.OpenProblems.Solutions.TbeOp5221.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5221.proved

-- TBE-OP-5346 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA7x233UrysohnAndNotCompletelyRegularAndConnectedAndNoH78013B := TopologyByExample.OpenProblems.Solutions.TbeOp5346.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5346.proved

-- TBE-OP-5359 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x004TotallyPathDisconnectedAndNotDimAtMostOneAndCountaHD5B607 := TopologyByExample.OpenProblems.Solutions.TbeOp5359.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5359.proved

-- TBE-OP-5373 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x018NotLocallyConnectedAndFixedPointPropertyAndNotDimAH9C2BD5 := TopologyByExample.OpenProblems.Solutions.TbeOp5373.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5373.proved

-- TBE-OP-5448 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA5x097ConnectedAndNotPathConnectedAndNotFixedPointProperH533203 := TopologyByExample.OpenProblems.Solutions.TbeOp5448.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5448.proved

-- TBE-OP-5489 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x138TotallyDisconnectedAndNotZeroDimensionalAndNotNowhHEB808C := TopologyByExample.OpenProblems.Solutions.TbeOp5489.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5489.proved

-- TBE-OP-5573 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.FrontierMined.PartialMatchCompleteErdosSpaceHasHomogeneous) ∨ (¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchCompleteErdosSpaceHasHomogeneous) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.PartialMatchCompleteErdosSpaceHasHomogeneous)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchCompleteErdosSpaceHasHomogeneous))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.ErdosHomogeneity.op5573
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.ErdosHomogeneity.op5573)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.ErdosHomogeneity.op5573⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.ErdosHomogeneity.op5573⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ErdosHomogeneity.op5573

-- TBE-OP-5650 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchLongLineHasStrongly2Homogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5650.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5650.proved

-- TBE-OP-5653 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchLongRayHasStrongly2Homogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5653.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5653.disproved

-- TBE-OP-5661 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchMisraE0HasCompactOpenHomeoGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5661.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5661.proved

-- TBE-OP-5699 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchPseudoArcHasStronglyLocallyHomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5699.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5699.disproved

-- TBE-OP-5715 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchRealPowerHasStronglyLocallyHomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5715.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5715.proved

-- TBE-OP-6250 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00101010011100001011000 := TopologyByExample.OpenProblems.Solutions.TreeProfiles.op6250
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TreeProfiles.op6250

-- TBE-OP-6422 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00101100001010001001000 := TopologyByExample.OpenProblems.Solutions.ExtendedIncidenceProfiles.op6422
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExtendedIncidenceProfiles.op6422

-- TBE-OP-6643 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00011100001100001000000 := TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6643
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6643

-- TBE-OP-6736 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6736 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op6736
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op6736

-- TBE-OP-6757 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6757 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6757
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6757

-- TBE-OP-6792 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6792 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6792
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6792

-- TBE-OP-6854 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6854 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6854
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6854

-- TBE-OP-6892 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6892 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6892
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6892

-- TBE-OP-6949 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6949 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6949
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6949

-- TBE-OP-7033 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7033 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7033
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7033

-- TBE-OP-7060 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7060 := TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved7060
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved7060

-- TBE-OP-7157 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7157 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7157
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7157

-- TBE-OP-7180 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7180 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7180
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7180

-- TBE-OP-7210 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7210 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7210
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7210

-- TBE-OP-7291 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7291 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7291
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7291

-- TBE-OP-7399 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7399 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7399
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7399

-- TBE-OP-7407 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7407 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7407
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7407

-- TBE-OP-7664 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7664 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7664
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7664

-- TBE-OP-7673 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7673 := TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op7673
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op7673

-- TBE-OP-7724 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7724 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7724
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7724

-- TBE-OP-7727 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7727 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7727
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7727

-- TBE-OP-7796 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7796 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7796
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7796

-- TBE-OP-7812 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7812 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7812
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7812

-- TBE-OP-7825 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7825 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7825
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7825

-- TBE-OP-7980 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7980 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7980
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7980

-- TBE-OP-8050 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8050 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8050
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8050

-- TBE-OP-8140 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8140)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8140))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.PerfectNormalCcc.op8140⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.PerfectNormalCcc.op8140⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PerfectNormalCcc.op8140
example : True := (fun _ ↦ trivial) @TopologyByExample.OpenProblems.Solutions.PerfectNormal.models4829

-- TBE-OP-8180 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8180 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8180
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8180

-- TBE-OP-8293 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8293 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8293
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8293

-- TBE-OP-8316 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8316 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op8316
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op8316

-- TBE-OP-8542 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8542 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op8542
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op8542

-- TBE-OP-8784 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8784 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8784
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8784

-- TBE-OP-8959 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8959 := TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep.op8959
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep.op8959

-- TBE-OP-8978 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8978 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.op8978
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.op8978

-- TBE-OP-9255 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9255 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9255
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9255

-- TBE-OP-9345 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9345 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9345
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9345

-- TBE-OP-9599 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9599 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op9599
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op9599

-- TBE-OP-9607 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9607 := TopologyByExample.OpenProblems.Solutions.FewerThanContinuumDisconnected.disproved9607
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FewerThanContinuumDisconnected.disproved9607
