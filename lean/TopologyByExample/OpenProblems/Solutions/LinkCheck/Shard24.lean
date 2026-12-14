/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Axioms.Independence.PFA
import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.FrontierMined.Domains
import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.GeneralAndOrdered
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.OpenProblems.Solutions.DiscreteCpStability
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt
import TopologyByExample.OpenProblems.Solutions.IncidenceSquares
import TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.Cases
import TopologyByExample.OpenProblems.Solutions.LargeRealcompact
import TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact
import TopologyByExample.OpenProblems.Solutions.TbeOp0265
import TopologyByExample.OpenProblems.Solutions.TbeOp0419
import TopologyByExample.OpenProblems.Solutions.TbeOp0659
import TopologyByExample.OpenProblems.Solutions.TbeOp0666
import TopologyByExample.OpenProblems.Solutions.TbeOp0718
import TopologyByExample.OpenProblems.Solutions.TbeOp0764
import TopologyByExample.OpenProblems.Solutions.TbeOp1901
import TopologyByExample.OpenProblems.Solutions.TbeOp2721
import TopologyByExample.OpenProblems.Solutions.TbeOp3105
import TopologyByExample.OpenProblems.Solutions.TbeOp3225
import TopologyByExample.OpenProblems.Solutions.TbeOp4406
import TopologyByExample.OpenProblems.Solutions.TbeOp4775
import TopologyByExample.OpenProblems.Solutions.TbeOp4888
import TopologyByExample.OpenProblems.Solutions.TbeOp4895
import TopologyByExample.OpenProblems.Solutions.TbeOp4899
import TopologyByExample.OpenProblems.Solutions.TbeOp5028
import TopologyByExample.OpenProblems.Solutions.TbeOp5103
import TopologyByExample.OpenProblems.Solutions.TbeOp5257
import TopologyByExample.OpenProblems.Solutions.TbeOp5286
import TopologyByExample.OpenProblems.Solutions.TbeOp5299
import TopologyByExample.OpenProblems.Solutions.TbeOp5338
import TopologyByExample.OpenProblems.Solutions.TbeOp5464
import TopologyByExample.OpenProblems.Solutions.TbeOp5469
import TopologyByExample.OpenProblems.Solutions.TbeOp5474
import TopologyByExample.OpenProblems.Solutions.TbeOp5730
import TopologyByExample.OpenProblems.Solutions.TbeOp6651
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions
import TopologyByExample.OpenProblems.Solutions.TbeOp6663
import TopologyByExample.OpenProblems.Solutions.TbeOp6663.PunctureCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Integers
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi
import TopologyByExample.OpenProblems.Solutions.TreeProfiles
import TopologyByExample.OpenProblems.Solutions.TsabanDSpace
import TopologyByExample.OpenProblems.Solutions.UncountableIncidence
import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.TkachukCpVol4
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 24)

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

-- TBE-OP-0265 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings2.RudinB2ExtremallyDisconnectedDowkerSpace) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.RudinB2ExtremallyDisconnectedDowkerSpace) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings2.RudinB2ExtremallyDisconnectedDowkerSpace)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.RudinB2ExtremallyDisconnectedDowkerSpace))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0265.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0265.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0265.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0265.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0265.proved

-- TBE-OP-0269 (literature_resolution, consistent_not)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.ConsistentWithZFC (¬ TopologyByExample.OpenProblems.SetTheoreticFlagship.GruenhageParacompactDSpace))) ∨ (Nonempty (TopologyByExample.Forcing.ConsistentRelativeToSupercompact (¬ TopologyByExample.OpenProblems.SetTheoreticFlagship.GruenhageParacompactDSpace))) ∨ (∃ H : Prop, (H → ¬ TopologyByExample.OpenProblems.SetTheoreticFlagship.GruenhageParacompactDSpace) ∧ (Nonempty (TopologyByExample.Forcing.ConsistentWithZFC H) ∨ Nonempty (TopologyByExample.Forcing.ConsistentRelativeToSupercompact H))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TsabanDSpace.not_gruenhageParacompact_of_ch⟩
  | exact Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TsabanDSpace.not_gruenhageParacompact_of_ch⟩)
  | exact Or.inr (Or.inr (⟨_, TopologyByExample.OpenProblems.Solutions.TsabanDSpace.not_gruenhageParacompact_of_ch, Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TsabanDSpace.chConsistent⟩⟩))
  | exact Or.inr (Or.inr (⟨_, TopologyByExample.OpenProblems.Solutions.TsabanDSpace.not_gruenhageParacompact_of_ch, Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TsabanDSpace.chConsistent.toConsistentWithZFC⟩⟩))
  | exact Or.inr (Or.inr (⟨_, TopologyByExample.OpenProblems.Solutions.TsabanDSpace.not_gruenhageParacompact_of_ch, Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TsabanDSpace.chConsistent.consistentNot⟩⟩))
  | exact Or.inr (Or.inr (⟨_, TopologyByExample.OpenProblems.Solutions.TsabanDSpace.not_gruenhageParacompact_of_ch, Or.inr ⟨TopologyByExample.OpenProblems.Solutions.TsabanDSpace.chConsistent⟩⟩))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TsabanDSpace.not_gruenhageParacompact_of_ch
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TsabanDSpace.chConsistent

-- TBE-OP-0419 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.GeneralAndOrdered.MichaelNagamiQuotientSImageCompactCovering) ∨ (¬ TopologyByExample.OpenProblems.GeneralAndOrdered.MichaelNagamiQuotientSImageCompactCovering) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.GeneralAndOrdered.MichaelNagamiQuotientSImageCompactCovering)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.GeneralAndOrdered.MichaelNagamiQuotientSImageCompactCovering))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.Op0419.not_michaelNagamiQuotientSImageCompactCovering
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.Op0419.not_michaelNagamiQuotientSImageCompactCovering)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.Op0419.not_michaelNagamiQuotientSImageCompactCovering⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.Op0419.not_michaelNagamiQuotientSImageCompactCovering⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.Op0419.not_michaelNagamiQuotientSImageCompactCovering

-- TBE-OP-0666 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.ArhangelskiiEveryLindelofClosedInLindelofGroup := TopologyByExample.OpenProblems.Solutions.TbeOp0666.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0666.disproved

-- TBE-OP-0764 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.EncyclopediaAndHandbook.StoneBorelMapCoanalyticRealToMetrizableBoundedClass) ∨ (¬ TopologyByExample.OpenProblems.EncyclopediaAndHandbook.StoneBorelMapCoanalyticRealToMetrizableBoundedClass) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.EncyclopediaAndHandbook.StoneBorelMapCoanalyticRealToMetrizableBoundedClass)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.EncyclopediaAndHandbook.StoneBorelMapCoanalyticRealToMetrizableBoundedClass))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.StoneBoundedClass.stoneBorelMapCoanalyticRealToMetrizableBoundedClass
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.StoneBoundedClass.stoneBorelMapCoanalyticRealToMetrizableBoundedClass)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.StoneBoundedClass.stoneBorelMapCoanalyticRealToMetrizableBoundedClass⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.StoneBoundedClass.stoneBorelMapCoanalyticRealToMetrizableBoundedClass⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.StoneBoundedClass.stoneBorelMapCoanalyticRealToMetrizableBoundedClass

-- TBE-OP-10005 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10005 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op10005
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op10005

-- TBE-OP-10044 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10044 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op10044
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op10044

-- TBE-OP-10122 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10122 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op10122
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op10122

-- TBE-OP-10323 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10323 := TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet.op10323
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet.op10323

-- TBE-OP-1114 (disproved)
example : ¬ TopologyByExample.OpenProblems.TkachukCpVol4.InfiniteMetrizableIsSStable := TopologyByExample.OpenProblems.Solutions.DiscreteCpStability.op1114
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.DiscreteCpStability.op1114

-- TBE-OP-1901 (disproved)
example : ¬ TopologyByExample.OpenProblems.TkachukCpOpenProblems.RealPowerImageInCountablyTightCompactIsMetrizable := TopologyByExample.OpenProblems.Solutions.TbeOp1901.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1901.disproved

-- TBE-OP-1933 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At536HausdorffClosedImageOfGroup := TopologyByExample.OpenProblems.Solutions.TbeOp0659.not_at536HausdorffClosedImageOfGroup
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0659.not_at536HausdorffClosedImageOfGroup

-- TBE-OP-2020 (proved)
example : TopologyByExample.OpenProblems.EncyclopediaAndHandbook.DendroidEpsilonRetractionOntoTree := TopologyByExample.OpenProblems.Solutions.TbeOp0718.encyclopedia
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0718.encyclopedia

-- TBE-OP-2721 (disproved)
example : ¬ TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.GreatestSplittingTopologyTychonoff := TopologyByExample.OpenProblems.Solutions.TbeOp2721.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2721.disproved

-- TBE-OP-3105 (disproved)
example : ¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoFirstCountableWellFilteredUpperVietorisEqualsScott := TopologyByExample.OpenProblems.Solutions.TbeOp3105.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3105.disproved

-- TBE-OP-3225 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At326OpenHomParaLocallyCompactKernelLocallyPerfect) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At326OpenHomParaLocallyCompactKernelLocallyPerfect) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At326OpenHomParaLocallyCompactKernelLocallyPerfect)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At326OpenHomParaLocallyCompactKernelLocallyPerfect))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3225.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3225.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3225.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3225.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3225.disproved

-- TBE-OP-4406 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At468SigmaProductRealsOmegaOneLocallyCompactGeneratingSubspace)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At468SigmaProductRealsOmegaOneLocallyCompactGeneratingSubspace))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4406.independentOfZFC⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4406.independentOfZFC⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4406.independentOfZFC
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.dominatingNumberEqAleph1IndependentOfZFC

-- TBE-OP-4775 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ3.GeorgiouAlexandroffT0ExactLargeAndSmallInd := TopologyByExample.OpenProblems.Solutions.TbeOp4775.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4775.proved

-- TBE-OP-4888 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.NonHausdorffFrontierT1CoreCompactNotLocallyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp4888.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4888.proved

-- TBE-OP-4895 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.NonHausdorffFrontierSoberScottNotLocallyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp4895.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4895.proved

-- TBE-OP-4899 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.NonHausdorffFrontierWellFilteredScottNotLocallyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp4899.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4899.proved

-- TBE-OP-5028 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x015StronglyLocallyHomogeneousAndT2AndNotMetrizable := TopologyByExample.OpenProblems.Solutions.TbeOp5028.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5028.proved

-- TBE-OP-5103 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA4x090NotAbelianHomeomorphismGroupAndNotOpenOrbitH537D2E := TopologyByExample.OpenProblems.Solutions.TbeOp5103.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5103.proved

-- TBE-OP-5257 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA5x129CompletelyNormalAndConnectedAndNotPathConnectedHB7CFA7 := TopologyByExample.OpenProblems.Solutions.TbeOp5257.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5257.proved

-- TBE-OP-5286 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA8x164T2AndNotCompletelyNormalAndConnectedAndNotLocalH5718C8 := TopologyByExample.OpenProblems.Solutions.TbeOp5286.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5286.proved

-- TBE-OP-5299 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA6x178CompletelyRegularAndConnectedAndSeparableAndNotHE20DC0 := TopologyByExample.OpenProblems.Solutions.TbeOp5299.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5299.proved

-- TBE-OP-5338 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA8x224T1AndPathConnectedAndNotLocallyConnectedAndFirsH7E711D := TopologyByExample.OpenProblems.Solutions.TbeOp5338.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5338.proved

-- TBE-OP-5464 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x113LocallyConnectedAndNotContractibleAndFixedPointProH52C819 := TopologyByExample.OpenProblems.Solutions.TbeOp5464.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5464.proved

-- TBE-OP-5469 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA5x118NotTotallyDisconnectedAndLocallyCompactAndNotHomogHE785A3 := TopologyByExample.OpenProblems.Solutions.TbeOp5469.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5469.proved

-- TBE-OP-5474 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA5x123LocallyConnectedAndContractibleAndNotRigidAndNotEmH59C79F := TopologyByExample.OpenProblems.Solutions.TbeOp5474.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5474.proved

-- TBE-OP-5730 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchRigidNowhereLocallyCompactPolishHasLocallyConnected := TopologyByExample.OpenProblems.Solutions.TbeOp5730.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5730.disproved

-- TBE-OP-6193 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001110011100001011000 := TopologyByExample.OpenProblems.Solutions.UncountableIncidence.op6193
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.UncountableIncidence.op6193

-- TBE-OP-6241 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00011111011100101011000 := TopologyByExample.OpenProblems.Solutions.UncountableIncidence.op6241
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.UncountableIncidence.op6241

-- TBE-OP-6258 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00111010011100001011000 := TopologyByExample.OpenProblems.Solutions.TreeProfiles.op6258
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TreeProfiles.op6258

-- TBE-OP-6427 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00101110001100001001000 := TopologyByExample.OpenProblems.Solutions.IncidenceSquares.op6427
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IncidenceSquares.op6427

-- TBE-OP-6652 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6652) ∨ (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6652) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6652)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6652))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp6651.op6652
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp6651.op6652)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp6651.op6652⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp6651.op6652⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.op6652

-- TBE-OP-6716 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6716 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6716
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6716

-- TBE-OP-6844 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6844 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op6844
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op6844

-- TBE-OP-6910 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6910 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op6910
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op6910

-- TBE-OP-6984 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6984 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op6984
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op6984

-- TBE-OP-6986 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6986 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6986
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6986

-- TBE-OP-7010 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7010 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7010
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7010

-- TBE-OP-7029 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7029 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7029
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7029

-- TBE-OP-7297 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7297 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7297
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7297

-- TBE-OP-7306 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7306 := TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved7306
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved7306

-- TBE-OP-7332 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7332 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7332
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7332

-- TBE-OP-7372 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7372 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7372
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7372

-- TBE-OP-7550 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7550 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7550
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7550

-- TBE-OP-7567 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7567 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7567
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7567

-- TBE-OP-7570 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7570 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7570
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7570

-- TBE-OP-7581 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7581 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7581
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7581

-- TBE-OP-7631 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7631 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7631
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7631

-- TBE-OP-7736 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7736 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts.op7736
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts.op7736

-- TBE-OP-7802 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7802 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7802
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7802

-- TBE-OP-7907 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7907 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7907
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7907

-- TBE-OP-7921 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7921 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7921
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7921

-- TBE-OP-8005 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8005 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8005
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8005

-- TBE-OP-8149 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8149 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op8149
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op8149

-- TBE-OP-8425 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8425 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8425
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8425

-- TBE-OP-8571 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8571 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions.op8571
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions.op8571

-- TBE-OP-8635 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8635 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8635
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8635

-- TBE-OP-8638 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8638 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8638
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8638

-- TBE-OP-8779 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8779 := TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op8779
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op8779

-- TBE-OP-8856 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8856 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt.op8856
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt.op8856

-- TBE-OP-8983 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8983 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8983
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8983

-- TBE-OP-9406 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9406 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op9406
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op9406

-- TBE-OP-9602 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9602 := TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op9602
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op9602

-- TBE-OP-9659 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9659) ∨ (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9659) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9659)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9659))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op9659
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op9659)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op9659⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op9659⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op9659

-- TBE-OP-9782 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9782 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op9782
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op9782

-- TBE-OP-9909 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9909 := TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op9909
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op9909

-- TBE-OP-9976 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9976 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions.op9976
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions.op9976
