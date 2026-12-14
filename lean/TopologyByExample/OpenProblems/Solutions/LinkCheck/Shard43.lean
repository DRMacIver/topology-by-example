/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.CompactaAndHomogeneity
import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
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
import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.GeneralAndOrdered
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.Solutions.BingConeSolutions
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval
import TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact
import TopologyByExample.OpenProblems.Solutions.HedgehogSweep
import TopologyByExample.OpenProblems.Solutions.HereditaryCovering
import TopologyByExample.OpenProblems.Solutions.HilbertSmith.Results
import TopologyByExample.OpenProblems.Solutions.IncidenceSums
import TopologyByExample.OpenProblems.Solutions.LargeRealcompact
import TopologyByExample.OpenProblems.Solutions.OrderedRigidity
import TopologyByExample.OpenProblems.Solutions.PolishRemainder
import TopologyByExample.OpenProblems.Solutions.RealPowerGenerators
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaCases
import TopologyByExample.OpenProblems.Solutions.TbeOp0179
import TopologyByExample.OpenProblems.Solutions.TbeOp0461
import TopologyByExample.OpenProblems.Solutions.TbeOp0646
import TopologyByExample.OpenProblems.Solutions.TbeOp0718
import TopologyByExample.OpenProblems.Solutions.TbeOp2688
import TopologyByExample.OpenProblems.Solutions.TbeOp2698
import TopologyByExample.OpenProblems.Solutions.TbeOp3062
import TopologyByExample.OpenProblems.Solutions.TbeOp3919
import TopologyByExample.OpenProblems.Solutions.TbeOp3978
import TopologyByExample.OpenProblems.Solutions.TbeOp4033
import TopologyByExample.OpenProblems.Solutions.TbeOp4161
import TopologyByExample.OpenProblems.Solutions.TbeOp4637
import TopologyByExample.OpenProblems.Solutions.TbeOp4701
import TopologyByExample.OpenProblems.Solutions.TbeOp5024
import TopologyByExample.OpenProblems.Solutions.TbeOp5042
import TopologyByExample.OpenProblems.Solutions.TbeOp5102
import TopologyByExample.OpenProblems.Solutions.TbeOp5145
import TopologyByExample.OpenProblems.Solutions.TbeOp5224
import TopologyByExample.OpenProblems.Solutions.TbeOp5472
import TopologyByExample.OpenProblems.Solutions.TbeOp5774
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions
import TopologyByExample.OpenProblems.Solutions.TbeOp6663.PunctureCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup
import TopologyByExample.OpenProblems.Solutions.TbeOp6671
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Powers
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits
import TopologyByExample.OpenProblems.Solutions.TreeProfiles
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 43)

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

-- TBE-OP-0114 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.EncyclopediaAndHandbook.HilbertSmithConjectureFree) ∨ (¬ TopologyByExample.OpenProblems.EncyclopediaAndHandbook.HilbertSmithConjectureFree) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.EncyclopediaAndHandbook.HilbertSmithConjectureFree)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.EncyclopediaAndHandbook.HilbertSmithConjectureFree))) := by
  first
  | exact Or.inl TopologyByExample.HilbertSmith.free
  | exact Or.inr (Or.inl TopologyByExample.HilbertSmith.free)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.HilbertSmith.free⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.HilbertSmith.free⟩)))
assert_standard_axioms TopologyByExample.HilbertSmith.free

-- TBE-OP-0461 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch38To55.GalindoHernandezWuFreeGroupTwoBohrConvSeq) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.GalindoHernandezWuFreeGroupTwoBohrConvSeq) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch38To55.GalindoHernandezWuFreeGroupTwoBohrConvSeq)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.GalindoHernandezWuFreeGroupTwoBohrConvSeq))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0461.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0461.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0461.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0461.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0461.proved

-- TBE-OP-10131 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10131 := TopologyByExample.OpenProblems.Solutions.ForkPowerExamples.op10131
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ForkPowerExamples.op10131

-- TBE-OP-10494 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10494 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10494
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10494

-- TBE-OP-10544 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10544 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op10544
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op10544

-- TBE-OP-10719 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10719 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10719
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10719

-- TBE-OP-10944 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10944 := TopologyByExample.OpenProblems.Solutions.HereditaryCovering.op10944
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.HereditaryCovering.op10944

-- TBE-OP-1417 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpSquareLinearHomeoCompactMetrizable) ∨ (¬ TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpSquareLinearHomeoCompactMetrizable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpSquareLinearHomeoCompactMetrizable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpSquareLinearHomeoCompactMetrizable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Op0646.disproved_square
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Op0646.disproved_square)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Op0646.disproved_square⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Op0646.disproved_square⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Op0646.disproved_square

-- TBE-OP-1652 (proved)
example : TopologyByExample.OpenProblems.PearlTopologyProceedings2.CharatonikEveryDendroidIsAar := TopologyByExample.OpenProblems.Solutions.TbeOp0718.aar
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0718.aar

-- TBE-OP-2185 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.CompactaAndHomogeneity.GruenhageMooreSquareNoUncountableDiscreteCosmic) ∨ (¬ TopologyByExample.OpenProblems.CompactaAndHomogeneity.GruenhageMooreSquareNoUncountableDiscreteCosmic) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.CompactaAndHomogeneity.GruenhageMooreSquareNoUncountableDiscreteCosmic)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.CompactaAndHomogeneity.GruenhageMooreSquareNoUncountableDiscreteCosmic))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0179.disproved_squareNoUncountableDiscrete
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0179.disproved_squareNoUncountableDiscrete)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0179.disproved_squareNoUncountableDiscrete⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0179.disproved_squareNoUncountableDiscrete⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0179.disproved_squareNoUncountableDiscrete

-- TBE-OP-2688 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit2Ch57To70.LinOpenCompactImageAlephZeroSpaceIsAlephZero := TopologyByExample.OpenProblems.Solutions.TbeOp2688.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2688.disproved

-- TBE-OP-2698 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ2.CaoAllFinitePowersBaireWijsmanBaire) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ2.CaoAllFinitePowersBaireWijsmanBaire) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ2.CaoAllFinitePowersBaireWijsmanBaire)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ2.CaoAllFinitePowersBaireWijsmanBaire))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2698.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2698.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2698.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2698.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2698.disproved

-- TBE-OP-3062 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch01To17.BonanzingaMatveevStarLindelofPropertyAExtentBound) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch01To17.BonanzingaMatveevStarLindelofPropertyAExtentBound) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch01To17.BonanzingaMatveevStarLindelofPropertyAExtentBound)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch01To17.BonanzingaMatveevStarLindelofPropertyAExtentBound))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3062.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3062.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3062.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3062.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3062.disproved

-- TBE-OP-3230 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At463RealPowerOmegaOneDiscreteSubspaceDiscreteGrasp := TopologyByExample.OpenProblems.Solutions.RealPowerGenerators.noDiscreteSum
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RealPowerGenerators.noDiscreteSum

-- TBE-OP-3919 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At221NonIdempotentUltrafilterTopologyHausdorff) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At221NonIdempotentUltrafilterTopologyHausdorff) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At221NonIdempotentUltrafilterTopologyHausdorff)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At221NonIdempotentUltrafilterTopologyHausdorff))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3919.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3919.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3919.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3919.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3919.proved

-- TBE-OP-3978 (proved)
example : TopologyByExample.OpenProblems.RecentProgress3Part2.TkachenkoClosureFeeblyCompactSubgroupRegularParatopIsSubgroup := TopologyByExample.OpenProblems.Solutions.TbeOp3978.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3978.proved

-- TBE-OP-4033 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis150BellamyTContinuousDecomposableEmptyInteriorSingletons) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis150BellamyTContinuousDecomposableEmptyInteriorSingletons) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis150BellamyTContinuousDecomposableEmptyInteriorSingletons)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis150BellamyTContinuousDecomposableEmptyInteriorSingletons))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4033.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4033.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4033.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4033.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4033.proved

-- TBE-OP-4161 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At468SigmaProductRealsOmegaOneDiscreteGeneratingSubspace)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At468SigmaProductRealsOmegaOneDiscreteGeneratingSubspace))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4161.independentOfZFC⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4161.independentOfZFC⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4161.independentOfZFC
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.chIndependentOfZFC

-- TBE-OP-4637 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.GeneralAndOrdered.LSigmaCountableTightness) ∨ (¬ TopologyByExample.OpenProblems.GeneralAndOrdered.LSigmaCountableTightness) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.GeneralAndOrdered.LSigmaCountableTightness)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.GeneralAndOrdered.LSigmaCountableTightness))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4637.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4637.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4637.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4637.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4637.disproved

-- TBE-OP-4701 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ1.FedorchukDisconnectedTrLIndEqualsTrInd := TopologyByExample.OpenProblems.Solutions.TbeOp4701.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4701.proved

-- TBE-OP-5024 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x011NotFiniteHomeomorphismGroupAndCountableHomeH478E3B := TopologyByExample.OpenProblems.Solutions.TbeOp5024.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5024.proved

-- TBE-OP-5042 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x029NotHomogeneousAndOpenOrbitsAndNotCountableDH142ED2 := TopologyByExample.OpenProblems.Solutions.TbeOp5042.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5042.proved

-- TBE-OP-5102 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA4x089NotFiniteHomeomorphismGroupAndNotFinitelyMaH77A1A0 := TopologyByExample.OpenProblems.Solutions.TbeOp5102.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5102.proved

-- TBE-OP-5145 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA5x027T1AndNotKcSpaceAndWellFilteredAndCoherHE40CF9 := TopologyByExample.OpenProblems.Solutions.TbeOp5145.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5145.disproved

-- TBE-OP-5224 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA5x095RegularAndNotConnectedAndLocallyPathConnectedAnH858FDA := TopologyByExample.OpenProblems.Solutions.TbeOp5224.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5224.proved

-- TBE-OP-5368 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x013BihomogeneousAndNotCountableDenseHomogeneousAndNotHFED566 := TopologyByExample.OpenProblems.Solutions.PolishRemainder.op5368
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PolishRemainder.op5368

-- TBE-OP-5472 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x121TotallyPathDisconnectedAndNotFixedPointPropertyAndH2CDB16 := TopologyByExample.OpenProblems.Solutions.TbeOp5472.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5472.proved

-- TBE-OP-5582 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchCountableMetricHedgehogHasHomogeneous := TopologyByExample.OpenProblems.Solutions.HedgehogSweep.op5582
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.HedgehogSweep.op5582

-- TBE-OP-5583 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchCountableMetricHedgehogHasSigmaCompact := TopologyByExample.OpenProblems.Solutions.HedgehogSweep.op5583
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.HedgehogSweep.op5583

-- TBE-OP-5773 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchTopologistsSineCurveChainHasFiniteDimensional := TopologyByExample.OpenProblems.Solutions.TbeOp5773.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5773.proved

-- TBE-OP-6185 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001010011100001011000 := TopologyByExample.OpenProblems.Solutions.TreeProfiles.op6185
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TreeProfiles.op6185

-- TBE-OP-6568 (disproved)
example : ¬ TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001000000101001100000 := TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6568
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6568

-- TBE-OP-6604 (disproved)
example : ¬ TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001100000111001100000 := TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6604
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6604

-- TBE-OP-6609 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001100001100101000000 := TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6609
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6609

-- TBE-OP-6671 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6671 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.op6671
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.op6671

-- TBE-OP-6682 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6682 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op6682
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op6682

-- TBE-OP-6728 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6728 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6728
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6728

-- TBE-OP-6803 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6803 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6803
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6803

-- TBE-OP-6866 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6866 := TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op6866
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op6866

-- TBE-OP-6889 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6889 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6889
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6889

-- TBE-OP-7129 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7129 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7129
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7129

-- TBE-OP-7206 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7206 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7206
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7206

-- TBE-OP-7459 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7459 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7459
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7459

-- TBE-OP-7534 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7534 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7534
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7534

-- TBE-OP-7590 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7590 := TopologyByExample.OpenProblems.Solutions.BingCone.op7590
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.BingCone.op7590

-- TBE-OP-7608 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7608 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7608
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7608

-- TBE-OP-7684 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7684 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7684
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7684

-- TBE-OP-7689 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7689 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op7689
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op7689

-- TBE-OP-7864 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7864 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op7864
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op7864

-- TBE-OP-7910 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7910 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op7910
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op7910

-- TBE-OP-7914 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7914 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7914
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7914

-- TBE-OP-7936 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7936 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7936
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7936

-- TBE-OP-8152 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8152 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8152
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8152

-- TBE-OP-8345 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8345 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8345
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8345

-- TBE-OP-8352 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8352 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8352
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8352

-- TBE-OP-8413 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8413)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8413))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact.independent8413⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact.independent8413⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact.independent8413
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.chIndependentOfZFC

-- TBE-OP-8938 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8938 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op8938
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op8938

-- TBE-OP-9140 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9140 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9140
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9140

-- TBE-OP-9267 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9267 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9267
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9267

-- TBE-OP-9402 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9402 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions.op9402
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions.op9402

-- TBE-OP-9414 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9414 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9414
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9414

-- TBE-OP-9439 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9439 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op9439
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op9439

-- TBE-OP-9682 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9682 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9682
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9682

-- TBE-OP-9732 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9732 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9732
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9732

-- TBE-OP-9742 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9742 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions.op9742
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions.op9742

-- TBE-OP-9760 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9760) ∨ (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9760) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9760)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9760))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op9760
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op9760)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op9760⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op9760⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op9760
