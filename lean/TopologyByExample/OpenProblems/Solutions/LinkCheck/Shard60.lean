/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Axioms.Independence.SmallPrecaliber
import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
import TopologyByExample.OpenProblems.ContinuaAndDimension
import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
import TopologyByExample.OpenProblems.FrontierMined.NamedABC
import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.Solutions.ClopenDispersionTreeDimension
import TopologyByExample.OpenProblems.Solutions.CorsonCcc
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval
import TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces
import TopologyByExample.OpenProblems.Solutions.FixedPointWedges
import TopologyByExample.OpenProblems.Solutions.HereditaryCovering
import TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.Cases
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaCases
import TopologyByExample.OpenProblems.Solutions.TbeOp0081
import TopologyByExample.OpenProblems.Solutions.TbeOp0179
import TopologyByExample.OpenProblems.Solutions.TbeOp0573
import TopologyByExample.OpenProblems.Solutions.TbeOp0627
import TopologyByExample.OpenProblems.Solutions.TbeOp0688
import TopologyByExample.OpenProblems.Solutions.TbeOp0906
import TopologyByExample.OpenProblems.Solutions.TbeOp1348
import TopologyByExample.OpenProblems.Solutions.TbeOp1349
import TopologyByExample.OpenProblems.Solutions.TbeOp1491
import TopologyByExample.OpenProblems.Solutions.TbeOp1859
import TopologyByExample.OpenProblems.Solutions.TbeOp3101
import TopologyByExample.OpenProblems.Solutions.TbeOp3160
import TopologyByExample.OpenProblems.Solutions.TbeOp3894
import TopologyByExample.OpenProblems.Solutions.TbeOp4000
import TopologyByExample.OpenProblems.Solutions.TbeOp4123
import TopologyByExample.OpenProblems.Solutions.TbeOp5054
import TopologyByExample.OpenProblems.Solutions.TbeOp5092
import TopologyByExample.OpenProblems.Solutions.TbeOp5321
import TopologyByExample.OpenProblems.Solutions.TbeOp5394
import TopologyByExample.OpenProblems.Solutions.TbeOp5436
import TopologyByExample.OpenProblems.Solutions.TbeOp5529
import TopologyByExample.OpenProblems.Solutions.TbeOp5568
import TopologyByExample.OpenProblems.Solutions.TbeOp5570
import TopologyByExample.OpenProblems.Solutions.TbeOp5662
import TopologyByExample.OpenProblems.Solutions.TbeOp5701
import TopologyByExample.OpenProblems.Solutions.TbeOp5713
import TopologyByExample.OpenProblems.Solutions.TbeOp5766
import TopologyByExample.OpenProblems.Solutions.TbeOp5774
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete
import TopologyByExample.OpenProblems.Solutions.TbeOp6663
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Tips
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Continuum
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaBouquetFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.TreeProfiles
import TopologyByExample.OpenProblems.Solutions.UncountableIncidence
import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.TopologicalGroups
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 60)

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

-- TBE-OP-0081 (disproved)
example : ¬ TopologyByExample.OpenProblems.TopologicalGroups.ArhangelskiiCountableNetworkGroupIndEqDim := TopologyByExample.OpenProblems.TierS.Op0081.not_arhangelskiiCountableNetworkGroupIndEqDim
assert_standard_axioms TopologyByExample.OpenProblems.TierS.Op0081.not_arhangelskiiCountableNetworkGroupIndEqDim

-- TBE-OP-0179 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions.TodorcevicConjectureMCosmic) ∨ (¬ TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions.TodorcevicConjectureMCosmic) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions.TodorcevicConjectureMCosmic)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions.TodorcevicConjectureMCosmic))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0179.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0179.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0179.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0179.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0179.disproved

-- TBE-OP-0573 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.CccSigmaIdealPositiveBorelContainsPositiveClosedModIdeal) ∨ (¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.CccSigmaIdealPositiveBorelContainsPositiveClosedModIdeal) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.CccSigmaIdealPositiveBorelContainsPositiveClosedModIdeal)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.CccSigmaIdealPositiveBorelContainsPositiveClosedModIdeal))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0573.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0573.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0573.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0573.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0573.disproved

-- TBE-OP-0627 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpLindelofRealcompactImpliesLindelof) ∨ (¬ TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpLindelofRealcompactImpliesLindelof) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpLindelofRealcompactImpliesLindelof)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpLindelofRealcompactImpliesLindelof))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0627.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0627.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0627.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0627.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0627.disproved

-- TBE-OP-0688 (disproved)
example : ¬ TopologyByExample.OpenProblems.TopologicalGroups.ComfortSorgenfreyLineClosedInLindelofGroup := TopologyByExample.OpenProblems.Solutions.TbeOp0688.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0688.disproved

-- TBE-OP-0906 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ContinuaAndDimension.LocallyCompactWeakSelectionWeaklyOrderable) ∨ (¬ TopologyByExample.OpenProblems.ContinuaAndDimension.LocallyCompactWeakSelectionWeaklyOrderable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ContinuaAndDimension.LocallyCompactWeakSelectionWeaklyOrderable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ContinuaAndDimension.LocallyCompactWeakSelectionWeaklyOrderable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0906.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0906.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0906.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0906.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0906.disproved

-- TBE-OP-10360 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10360 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10360
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10360

-- TBE-OP-10400 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10400 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10400
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10400

-- TBE-OP-10473 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10473 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10473
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10473

-- TBE-OP-10641 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10641 := TopologyByExample.OpenProblems.Solutions.HereditaryCovering.op10641
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.HereditaryCovering.op10641

-- TBE-OP-10728 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10728 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Continuum.op10728
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Continuum.op10728

-- TBE-OP-1348 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch38To55.KoszmiderSubsequentialCompleteNoIndependentC) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.KoszmiderSubsequentialCompleteNoIndependentC) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch38To55.KoszmiderSubsequentialCompleteNoIndependentC)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.KoszmiderSubsequentialCompleteNoIndependentC))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1348.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1348.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1348.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1348.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1348.disproved

-- TBE-OP-1349 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch57To70.LvivScatteredCompactSeparatelyContinuousMean) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch57To70.LvivScatteredCompactSeparatelyContinuousMean) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch57To70.LvivScatteredCompactSeparatelyContinuousMean)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch57To70.LvivScatteredCompactSeparatelyContinuousMean))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1349.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1349.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1349.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1349.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1349.disproved

-- TBE-OP-1491 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At3310UncountablePowerSorgenfreyHomeoGroup) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At3310UncountablePowerSorgenfreyHomeoGroup) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At3310UncountablePowerSorgenfreyHomeoGroup)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At3310UncountablePowerSorgenfreyHomeoGroup))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1491.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1491.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1491.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1491.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1491.disproved

-- TBE-OP-1859 (disproved)
example : ¬ TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.IsbellTopologyTychonoff := TopologyByExample.OpenProblems.Solutions.TbeOp1859.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1859.disproved

-- TBE-OP-3101 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.RecentProgress3Part2.TallProductivelyLindelofCompactGDeltaAlephOneIsMenger) ∨ (¬ TopologyByExample.OpenProblems.RecentProgress3Part2.TallProductivelyLindelofCompactGDeltaAlephOneIsMenger) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.RecentProgress3Part2.TallProductivelyLindelofCompactGDeltaAlephOneIsMenger)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.RecentProgress3Part2.TallProductivelyLindelofCompactGDeltaAlephOneIsMenger))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3101.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3101.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3101.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3101.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3101.proved

-- TBE-OP-3160 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ3.TkachukFirstCountablePseudocompactNonScatteredCpBanakh) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ3.TkachukFirstCountablePseudocompactNonScatteredCpBanakh) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ3.TkachukFirstCountablePseudocompactNonScatteredCpBanakh)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ3.TkachukFirstCountablePseudocompactNonScatteredCpBanakh))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3160.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3160.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3160.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3160.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3160.proved

-- TBE-OP-3894 (disproved)
example : ¬ TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpHereditarilyOrthocompact := TopologyByExample.OpenProblems.Solutions.TbeOp3894.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3894.disproved

-- TBE-OP-4000 (proved)
example : TopologyByExample.OpenProblems.HoustonAndNadlerContinua.LelekNonseparatingPlanarContinuousBijectionHomeo := TopologyByExample.OpenProblems.Solutions.TbeOp4000.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4000.proved

-- TBE-OP-4123 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ2.CaoPseudocompleteWijsmanPseudocomplete := TopologyByExample.OpenProblems.Solutions.TbeOp4123.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4123.proved

-- TBE-OP-5054 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x041NotFinitelyManyOrbitsAndNotHomeomorphismFixHF6291A := TopologyByExample.OpenProblems.Solutions.TbeOp5054.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5054.proved

-- TBE-OP-5092 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA4x079BihomogeneousAndNotAdmitsTopologicalGroupStH92BAF0 := TopologyByExample.OpenProblems.Solutions.TbeOp5092.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5092.proved

-- TBE-OP-5321 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA9x207T0AndNotT1AndNotConnectedAndLocallyConnectedAndH8C64C8 := TopologyByExample.OpenProblems.Solutions.TbeOp5321.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5321.proved

-- TBE-OP-5394 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x041HasCountableDispersionSetAndNotDimAtMostOneAndWeakH659DB0 := TopologyByExample.OpenProblems.Solutions.TbeOp5394.solution
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5394.solution

-- TBE-OP-5436 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x084NotConnectedAndHomogeneousAndNotAdmitsTopologicalGH10236B := TopologyByExample.OpenProblems.Solutions.TbeOp5436.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5436.proved

-- TBE-OP-5445 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x094ConnectedAndNotPathConnectedAndNotCompactAndLocallHCC537D := TopologyByExample.OpenProblems.Solutions.FixedPointWedges.op5445
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FixedPointWedges.op5445

-- TBE-OP-5529 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchArensSquareHasBihomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5529.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5529.disproved

-- TBE-OP-5553 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.FrontierMined.PartialMatchClopenDispersionTreeHasCountableDimensional) ∨ (¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchClopenDispersionTreeHasCountableDimensional) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.PartialMatchClopenDispersionTreeHasCountableDimensional)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchClopenDispersionTreeHasCountableDimensional))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.ClopenDispersionTreeDimension.proved_5553
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.ClopenDispersionTreeDimension.proved_5553)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.ClopenDispersionTreeDimension.proved_5553⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.ClopenDispersionTreeDimension.proved_5553⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ClopenDispersionTreeDimension.proved_5553

-- TBE-OP-5568 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchCompactT1NonCompactOpenHomeoSpaceHasHomeomorphismFixedPointProperty := TopologyByExample.OpenProblems.Solutions.TbeOp5568.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5568.proved

-- TBE-OP-5570 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchCompactT1NonCompactOpenHomeoSpaceHasTorsionHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5570.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5570.disproved

-- TBE-OP-5662 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchMisraE0HasCountableHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5662.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5662.disproved

-- TBE-OP-5701 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchRationalAffinePlaneCoLineSpaceHasCountableHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5701.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5701.proved

-- TBE-OP-5713 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchRealLayeredSpaceHasTorsionHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5713.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5713.disproved

-- TBE-OP-5766 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchTelophaseHasFinitelyManyOrbits := TopologyByExample.OpenProblems.Solutions.TbeOp5766.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5766.proved

-- TBE-OP-5771 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchTopologistsSineCurveChainHasContractible := TopologyByExample.OpenProblems.Solutions.TbeOp5771.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5771.disproved

-- TBE-OP-5775 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchTopologistsSineCurveChainHasHomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5775.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5775.disproved

-- TBE-OP-6197 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001110011100101001000 := TopologyByExample.OpenProblems.Solutions.UncountableIncidence.op6197
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.UncountableIncidence.op6197

-- TBE-OP-6261 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00111011011100001011000 := TopologyByExample.OpenProblems.Solutions.TreeProfiles.op6261
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TreeProfiles.op6261

-- TBE-OP-6665 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6665 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op6665
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op6665

-- TBE-OP-6707 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6707 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6707
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6707

-- TBE-OP-6795 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6795 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6795
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6795

-- TBE-OP-6868 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6868 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6868
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6868

-- TBE-OP-6912 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6912 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op6912
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op6912

-- TBE-OP-6977 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6977 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op6977
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op6977

-- TBE-OP-6996 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6996 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6996
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6996

-- TBE-OP-6999 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6999 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op6999
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op6999

-- TBE-OP-7138 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7138 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7138
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7138

-- TBE-OP-7294 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7294 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7294
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7294

-- TBE-OP-7351 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7351 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7351
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7351

-- TBE-OP-7634 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7634 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7634
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7634

-- TBE-OP-7660 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7660 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7660
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7660

-- TBE-OP-7722 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7722 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op7722
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op7722

-- TBE-OP-7760 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7760 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7760
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7760

-- TBE-OP-8056 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8056 := TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op8056
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op8056

-- TBE-OP-8456 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8456 := TopologyByExample.OpenProblems.Solutions.KnasterBetaBouquetExamples.op8456
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.KnasterBetaBouquetExamples.op8456

-- TBE-OP-8538 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8538 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8538
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8538

-- TBE-OP-8924 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8924 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8924
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8924

-- TBE-OP-9110 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9110 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9110
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9110

-- TBE-OP-9149 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9149)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9149))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces.independent9149⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces.independent9149⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces.independent9149
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.chIndependentOfZFC

-- TBE-OP-9206 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9206)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9206))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.CorsonCcc.independent9206⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.CorsonCcc.independent9206⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.CorsonCcc.independent9206
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.existsCccComplexIndependentOfZFC

-- TBE-OP-9224 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9224 := TopologyByExample.OpenProblems.Solutions.ForkTipsExamples.op9224
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ForkTipsExamples.op9224

-- TBE-OP-9428 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9428 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9428
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9428

-- TBE-OP-9764 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9764 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9764
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9764

-- TBE-OP-9911 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9911 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op9911
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op9911
