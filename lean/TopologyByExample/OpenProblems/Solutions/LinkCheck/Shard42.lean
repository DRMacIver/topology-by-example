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
import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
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
import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan
import TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces
import TopologyByExample.OpenProblems.Solutions.IncidenceSums
import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Nonseparable
import TopologyByExample.OpenProblems.Solutions.PerfectNormalCcc
import TopologyByExample.OpenProblems.Solutions.RationalPowerdomain
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.StationaryProduct
import TopologyByExample.OpenProblems.Solutions.TbeOp0223.Real
import TopologyByExample.OpenProblems.Solutions.TbeOp0311
import TopologyByExample.OpenProblems.Solutions.TbeOp0316
import TopologyByExample.OpenProblems.Solutions.TbeOp0473
import TopologyByExample.OpenProblems.Solutions.TbeOp0677
import TopologyByExample.OpenProblems.Solutions.TbeOp0747
import TopologyByExample.OpenProblems.Solutions.TbeOp0801
import TopologyByExample.OpenProblems.Solutions.TbeOp0930
import TopologyByExample.OpenProblems.Solutions.TbeOp1918
import TopologyByExample.OpenProblems.Solutions.TbeOp2326
import TopologyByExample.OpenProblems.Solutions.TbeOp3010
import TopologyByExample.OpenProblems.Solutions.TbeOp3220
import TopologyByExample.OpenProblems.Solutions.TbeOp3572
import TopologyByExample.OpenProblems.Solutions.TbeOp3974
import TopologyByExample.OpenProblems.Solutions.TbeOp4924
import TopologyByExample.OpenProblems.Solutions.TbeOp4987
import TopologyByExample.OpenProblems.Solutions.TbeOp5068
import TopologyByExample.OpenProblems.Solutions.TbeOp5376
import TopologyByExample.OpenProblems.Solutions.TbeOp5392
import TopologyByExample.OpenProblems.Solutions.TbeOp5438
import TopologyByExample.OpenProblems.Solutions.TbeOp5622
import TopologyByExample.OpenProblems.Solutions.TbeOp5624
import TopologyByExample.OpenProblems.Solutions.TbeOp5665
import TopologyByExample.OpenProblems.Solutions.TbeOp5670
import TopologyByExample.OpenProblems.Solutions.TbeOp5737
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Paths
import TopologyByExample.OpenProblems.Solutions.TbeOp6663
import TopologyByExample.OpenProblems.Solutions.TbeOp6663.PunctureCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Integers
import TopologyByExample.OpenProblems.Solutions.TbeOp6683
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaBouquetFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.VaughanCharges.Problems
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 42)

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

-- TBE-OP-0311 (proved)
example : TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At412CompactGroupDenseSequentialSubspace := TopologyByExample.OpenProblems.Solutions.TbeOp0311.denseSequential
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0311.denseSequential

-- TBE-OP-0747 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.HClosedCountableClosedPseudocharacterCardLeContinuum) ∨ (¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.HClosedCountableClosedPseudocharacterCardLeContinuum) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.HClosedCountableClosedPseudocharacterCardLeContinuum)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.HClosedCountableClosedPseudocharacterCardLeContinuum))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0747.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0747.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0747.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0747.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0747.proved

-- TBE-OP-0770 (disproved)
example : ¬ TopologyByExample.OpenProblems.RecentProgress3Part2.DobrowolskiLHalfAbsoluteSelectorParacompact := TopologyByExample.OpenProblems.Solutions.SelectionObstruction.disproved0770
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SelectionObstruction.disproved0770

-- TBE-OP-0930 (proved)
example : TopologyByExample.OpenProblems.Opit2Ch18To37.BellamyNDimHiEmbedsTwoNPlusOnePseudoArcs := TopologyByExample.OpenProblems.Bellamy.bellamy_n_dim_hi
assert_standard_axioms TopologyByExample.OpenProblems.Bellamy.bellamy_n_dim_hi

-- TBE-OP-10196 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10196 := TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component.op10196
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component.op10196

-- TBE-OP-10197 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10197 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op10197
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op10197

-- TBE-OP-10320 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10320 := TopologyByExample.OpenProblems.Solutions.KnasterBetaBouquetExamples.op10320
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.KnasterBetaBouquetExamples.op10320

-- TBE-OP-10587 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10587 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op10587
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op10587

-- TBE-OP-10588 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10588 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op10588
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op10588

-- TBE-OP-10731 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10731 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan.op10731
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan.op10731

-- TBE-OP-11041 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11041 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Paths.op11041
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Paths.op11041

-- TBE-OP-1161 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ2.ArhangelskiiCechCompleteLindelofGroupDimEqIndEqLargeInd := TopologyByExample.OpenProblems.Solutions.TbeOp0316.cech_complete
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0316.cech_complete

-- TBE-OP-1918 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At346ConnectedGroupHomeoOmegaNarrowGroup) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At346ConnectedGroupHomeoOmegaNarrowGroup) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At346ConnectedGroupHomeoOmegaNarrowGroup)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At346ConnectedGroupHomeoOmegaNarrowGroup))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1918.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1918.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1918.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1918.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1918.disproved

-- TBE-OP-2104 (disproved)
example : ¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.ArhangelskiiP24CountablyCompactSquareTightnessEqual := TopologyByExample.OpenProblems.Solutions.TbeOp0677.not_tychonoff_tightness_square
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0677.not_tychonoff_tightness_square

-- TBE-OP-2718 (disproved)
example : ¬ TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpMetacompactImpliesRealcompact := TopologyByExample.OpenProblems.Solutions.TbeOp0223.disproved2718
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0223.disproved2718

-- TBE-OP-3010 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ3.BanakhProtasovOrbitClosureFiberImpliesPPoint := TopologyByExample.OpenProblems.Solutions.TbeOp3010.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3010.proved

-- TBE-OP-3220 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At162ProductGDeltaTightGroupsGDeltaTight := TopologyByExample.OpenProblems.Solutions.TbeOp3220.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3220.disproved

-- TBE-OP-3234 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At553ProductOTightAndKGroupOTight := TopologyByExample.OpenProblems.Solutions.TbeOp0473.not_product_with_k_group
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0473.not_product_with_k_group

-- TBE-OP-3517 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ2.TkachukPerfectlyNormalCompactCpOntoSigmaCompactCosmic := TopologyByExample.OpenProblems.Solutions.TbeOp3517.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3517.disproved

-- TBE-OP-3572 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.SigmaDiscreteSpaceFreeGroupSigmaDiscrete) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.SigmaDiscreteSpaceFreeGroupSigmaDiscrete) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.SigmaDiscreteSpaceFreeGroupSigmaDiscrete)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.SigmaDiscreteSpaceFreeGroupSigmaDiscrete))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3572.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3572.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3572.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3572.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3572.proved

-- TBE-OP-3974 (disproved)
example : ¬ TopologyByExample.OpenProblems.RecentProgress3Part1.CountablyCompactTotallyMinimalDerivedSubgroupTotallyMinimal := TopologyByExample.OpenProblems.Solutions.TbeOp3974.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3974.disproved

-- TBE-OP-4924 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.ImplicationPolishCompactTotallyPathDiscWeaklyInfiniteDim := TopologyByExample.OpenProblems.Solutions.TbeOp4924.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4924.disproved

-- TBE-OP-4960 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.FrontierMined.TransferProductHausdorffCountablyMetacompact) ∨ (¬ TopologyByExample.OpenProblems.FrontierMined.TransferProductHausdorffCountablyMetacompact) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.TransferProductHausdorffCountablyMetacompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.TransferProductHausdorffCountablyMetacompact))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.StationaryProduct.hausdorff
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.StationaryProduct.hausdorff)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.StationaryProduct.hausdorff⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.StationaryProduct.hausdorff⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.StationaryProduct.hausdorff

-- TBE-OP-4987 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.CompactConnectedCwComplexesRowMUA3x026FiniteFundamentalGroupAndNotHomogenHAA4273 := TopologyByExample.OpenProblems.Solutions.TbeOp4987.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4987.proved

-- TBE-OP-5068 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x055BihomogeneousAndNotStronglyLocallyHomogeneoH09EA65 := TopologyByExample.OpenProblems.Solutions.TbeOp5068.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5068.proved

-- TBE-OP-5127 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x008ScottAndNotLocallyCompactAndNotCountabHDB031C := TopologyByExample.OpenProblems.Solutions.RationalPowerdomain.op5127
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RationalPowerdomain.op5127

-- TBE-OP-5218 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA5x087RegularAndNotNormalAndLocallyConnectedAndFirstCH300F82 := TopologyByExample.OpenProblems.Solutions.VaughanCharges.op5218
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.VaughanCharges.op5218

-- TBE-OP-5376 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x021LocallyConnectedAndHasCountableDispersionSetAndNotHA047A4 := TopologyByExample.OpenProblems.Solutions.TbeOp5376.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5376.proved

-- TBE-OP-5392 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x039LocallyConnectedAndNotCountableDimensionalAndWeaklH2D1F34 := TopologyByExample.OpenProblems.Solutions.TbeOp5392.solution
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5392.solution

-- TBE-OP-5438 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x086NotTotallyDisconnectedAndNotLocallyCompactAndNotCoH4FED55 := TopologyByExample.OpenProblems.Solutions.TbeOp5438.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5438.proved

-- TBE-OP-5622 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchHewittCondensedLongPlankHasCountablyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5622.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5622.disproved

-- TBE-OP-5624 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchHewittStarIndiscreteLoopHasSequentiallyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5624.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5624.disproved

-- TBE-OP-5665 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchMisraE0HasStronglyLocallyHomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5665.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5665.disproved

-- TBE-OP-5670 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchModifiedTelophaseHasBihomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5670.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5670.disproved

-- TBE-OP-5737 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchRswSpaceHasOpenOrbits := TopologyByExample.OpenProblems.Solutions.TbeOp5737.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5737.disproved

-- TBE-OP-6623 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00011000000100001000000 := TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6623
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6623

-- TBE-OP-6625 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00011000000100101000000 := TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6625
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6625

-- TBE-OP-6631 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00011000001100001000000 := TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6631
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6631

-- TBE-OP-6673 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6673 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6673
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6673

-- TBE-OP-6734 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6734 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6734
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6734

-- TBE-OP-6782 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6782 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op6782
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op6782

-- TBE-OP-6888 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6888 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts.op6888
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts.op6888

-- TBE-OP-7019 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7019 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7019
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7019

-- TBE-OP-7041 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7041 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7041
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7041

-- TBE-OP-7059 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7059 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7059
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7059

-- TBE-OP-7116 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7116 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7116
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7116

-- TBE-OP-7229 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7229 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7229
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7229

-- TBE-OP-7235 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7235 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op7235
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op7235

-- TBE-OP-7248 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7248 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7248
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7248

-- TBE-OP-7266 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7266 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7266
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7266

-- TBE-OP-7272 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7272 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7272
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7272

-- TBE-OP-7416 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7416 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7416
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7416

-- TBE-OP-7440 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7440)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7440))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.PerfectNormalCcc.op7440⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.PerfectNormalCcc.op7440⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PerfectNormalCcc.op7440
example : True := (fun _ ↦ trivial) @TopologyByExample.OpenProblems.Solutions.PerfectNormal.models4829

-- TBE-OP-7496 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7496 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7496
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7496

-- TBE-OP-7575 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7575 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7575
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7575

-- TBE-OP-7743 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7743 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts.op7743
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts.op7743

-- TBE-OP-7768 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7768 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7768
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7768

-- TBE-OP-7792 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7792 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op7792
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase.op7792

-- TBE-OP-8144 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8144 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8144
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8144

-- TBE-OP-8545 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8545 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8545
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8545

-- TBE-OP-8689 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8689 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.op8689
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.op8689

-- TBE-OP-8883 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8883 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8883
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8883

-- TBE-OP-9025 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9025 := TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op9025
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op9025

-- TBE-OP-9420 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9420 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op9420
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op9420

-- TBE-OP-9679 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9679)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9679))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces.independent9679⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces.independent9679⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces.independent9679
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.chIndependentOfZFC
