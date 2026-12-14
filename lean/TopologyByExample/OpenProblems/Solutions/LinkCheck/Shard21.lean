/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.GeneralAndOrdered
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt
import TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact
import TopologyByExample.OpenProblems.Solutions.FewerThanContinuumDisconnected
import TopologyByExample.OpenProblems.Solutions.HereditaryCovering
import TopologyByExample.OpenProblems.Solutions.LargeRealcompact
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SmallTranslations
import TopologyByExample.OpenProblems.Solutions.TbeOp0223.Consequences
import TopologyByExample.OpenProblems.Solutions.TbeOp0419
import TopologyByExample.OpenProblems.Solutions.TbeOp0602
import TopologyByExample.OpenProblems.Solutions.TbeOp0672
import TopologyByExample.OpenProblems.Solutions.TbeOp0826
import TopologyByExample.OpenProblems.Solutions.TbeOp1771
import TopologyByExample.OpenProblems.Solutions.TbeOp1984
import TopologyByExample.OpenProblems.Solutions.TbeOp2212
import TopologyByExample.OpenProblems.Solutions.TbeOp2364
import TopologyByExample.OpenProblems.Solutions.TbeOp2703
import TopologyByExample.OpenProblems.Solutions.TbeOp2816
import TopologyByExample.OpenProblems.Solutions.TbeOp3642
import TopologyByExample.OpenProblems.Solutions.TbeOp3946
import TopologyByExample.OpenProblems.Solutions.TbeOp4041
import TopologyByExample.OpenProblems.Solutions.TbeOp4421
import TopologyByExample.OpenProblems.Solutions.TbeOp4644
import TopologyByExample.OpenProblems.Solutions.TbeOp4852
import TopologyByExample.OpenProblems.Solutions.TbeOp5055
import TopologyByExample.OpenProblems.Solutions.TbeOp5324
import TopologyByExample.OpenProblems.Solutions.TbeOp5432
import TopologyByExample.OpenProblems.Solutions.TbeOp5485
import TopologyByExample.OpenProblems.Solutions.TbeOp5595
import TopologyByExample.OpenProblems.Solutions.TbeOp5601
import TopologyByExample.OpenProblems.Solutions.TbeOp5605
import TopologyByExample.OpenProblems.Solutions.TbeOp5695
import TopologyByExample.OpenProblems.Solutions.TbeOp5712
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Cocountable
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single
import TopologyByExample.OpenProblems.Solutions.TbeOp6663.PunctureCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.RadialCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi
import TopologyByExample.OpenProblems.Solutions.TreeProfiles
import TopologyByExample.OpenProblems.SpmAndArxivSurveys
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 21)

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

-- TBE-OP-0602 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.CccRosenthalCompactumIsSeparable) ∨ (¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.CccRosenthalCompactumIsSeparable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.CccRosenthalCompactumIsSeparable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.CccRosenthalCompactumIsSeparable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0602.ccc_separable
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0602.ccc_separable)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0602.ccc_separable⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0602.ccc_separable⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0602.ccc_separable

-- TBE-OP-0672 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch38To55.MegrelishviliCUnitIntervalReflexivelyRepresentable) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.MegrelishviliCUnitIntervalReflexivelyRepresentable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch38To55.MegrelishviliCUnitIntervalReflexivelyRepresentable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.MegrelishviliCUnitIntervalReflexivelyRepresentable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0672.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0672.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0672.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0672.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0672.disproved

-- TBE-OP-0826 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ3.TkachukCompactCountablyTightPuncturedCellularCompact) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ3.TkachukCompactCountablyTightPuncturedCellularCompact) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ3.TkachukCompactCountablyTightPuncturedCellularCompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ3.TkachukCompactCountablyTightPuncturedCellularCompact))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0826.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0826.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0826.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0826.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0826.proved

-- TBE-OP-10049 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10049 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op10049
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op10049

-- TBE-OP-10074 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10074 := TopologyByExample.OpenProblems.Solutions.FewerThanContinuumDisconnected.disproved10074
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FewerThanContinuumDisconnected.disproved10074

-- TBE-OP-10461 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10461 := TopologyByExample.OpenProblems.Solutions.HereditaryCovering.op10461
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.HereditaryCovering.op10461

-- TBE-OP-10581 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10581 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10581
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10581

-- TBE-OP-10688 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10688) ∨ (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10688) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10688)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10688))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op10688
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op10688)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op10688⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op10688⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op10688

-- TBE-OP-10876 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10876 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10876
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10876

-- TBE-OP-1771 (proved)
example : TopologyByExample.OpenProblems.SpmAndArxivSurveys.SpmChHurewiczSquareMengerNotHurewicz := TopologyByExample.OpenProblems.Solutions.TbeOp1771.ch_hurewicz_square_menger_not_hurewicz
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1771.ch_hurewicz_square_menger_not_hurewicz

-- TBE-OP-1857 (disproved)
example : ¬ TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpMetacompactImpliesCountableTightness := TopologyByExample.OpenProblems.Solutions.TbeOp0223.disproved1857
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0223.disproved1857

-- TBE-OP-1984 (disproved)
example : ¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.ExponentiallyCompleteMetricContinuumIsHilbertCube := TopologyByExample.OpenProblems.Solutions.TbeOp1984.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1984.disproved

-- TBE-OP-2212 (proved)
example : TopologyByExample.OpenProblems.GeneralAndOrdered.ArhangelskiiCompactCleavableOverCoveringDim := TopologyByExample.OpenProblems.Solutions.TbeOp2212.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2212.proved

-- TBE-OP-2364 (proved)
example : TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.EveryAbelianGroupSubgroupCountablyCompactCountablyTight := TopologyByExample.OpenProblems.Solutions.TbeOp2364.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2364.proved

-- TBE-OP-2703 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ2.CaoZsilinszkyVietorisBaireImpliesAllWijsmanBaire := TopologyByExample.OpenProblems.Solutions.TbeOp2703.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2703.disproved

-- TBE-OP-2816 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.QuotientOfBigMFactorizableGroupBigMFactorizable) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.QuotientOfBigMFactorizableGroupBigMFactorizable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.QuotientOfBigMFactorizableGroupBigMFactorizable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.QuotientOfBigMFactorizableGroupBigMFactorizable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2816.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2816.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2816.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2816.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2816.proved

-- TBE-OP-3078 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit2Ch57To70.LinRegularQuotientCompactImageIsCompactCoveringCompact := TopologyByExample.OpenProblems.Solutions.Op0419.not_linRegularQuotientCompactImageIsCompactCoveringCompact
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.Op0419.not_linRegularQuotientCompactImageIsCompactCoveringCompact

-- TBE-OP-3642 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis152BellamyTContinuousQuotientLocallyConnected) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis152BellamyTContinuousQuotientLocallyConnected) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis152BellamyTContinuousQuotientLocallyConnected)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis152BellamyTContinuousQuotientLocallyConnected))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3642.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3642.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3642.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3642.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3642.proved

-- TBE-OP-3946 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit2Ch38To55.MegrelishviliUnitaryHilbertActionEquinormal := TopologyByExample.OpenProblems.Solutions.TbeOp3946.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3946.disproved

-- TBE-OP-4041 (disproved)
example : ¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis34BellamyTreeLikeMapCommutingPeriodicHomeoFpp := TopologyByExample.OpenProblems.Solutions.TbeOp4041.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4041.disproved

-- TBE-OP-4421 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.QuotientRThreeFactorizableParatopologicalGroup) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.QuotientRThreeFactorizableParatopologicalGroup) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.QuotientRThreeFactorizableParatopologicalGroup)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.QuotientRThreeFactorizableParatopologicalGroup))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4421.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4421.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4421.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4421.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4421.proved

-- TBE-OP-4644 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlJ05SubparacompactFreeFiniteActionMigrant) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlJ05SubparacompactFreeFiniteActionMigrant) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlJ05SubparacompactFreeFiniteActionMigrant)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlJ05SubparacompactFreeFiniteActionMigrant))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4644.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4644.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4644.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4644.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4644.proved

-- TBE-OP-4852 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.SharpnessCompactT2RadialCccCardLeCDropCompact := TopologyByExample.OpenProblems.Solutions.TbeOp4852.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4852.disproved

-- TBE-OP-5055 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x042NotCompactOpenHomeoGroupAndNotHomeomorphismHB3F264 := TopologyByExample.OpenProblems.Solutions.TbeOp5055.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5055.proved

-- TBE-OP-5324 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA9x210T0AndNotT1AndNormalAndConnectedAndNotLocallyConH30EE17 := TopologyByExample.OpenProblems.Solutions.TbeOp5324.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5324.proved

-- TBE-OP-5432 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x080NotConnectedAndNotLocallyConnectedAndNotTotallyPatHBB0DB5 := TopologyByExample.OpenProblems.Solutions.TbeOp5432.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5432.proved

-- TBE-OP-5485 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x134ConnectedAndNotContractibleAndNowhereLocallyCompacH26C540 := TopologyByExample.OpenProblems.Solutions.TbeOp5485.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5485.proved

-- TBE-OP-5595 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchDoubleArrowHasStrongly2Homogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5595.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5595.proved

-- TBE-OP-5601 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchEitherOrHasFinitelyManyOrbits := TopologyByExample.OpenProblems.Solutions.TbeOp5601.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5601.proved

-- TBE-OP-5605 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchErdosNormExtensionHasHomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5605.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5605.disproved

-- TBE-OP-5695 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchPlaneHasStrongly2Homogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5695.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5695.proved

-- TBE-OP-5712 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchRealLayeredSpaceHasMetrizable := TopologyByExample.OpenProblems.Solutions.TbeOp5712.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5712.disproved

-- TBE-OP-6225 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00011011011100101011000 := TopologyByExample.OpenProblems.Solutions.TreeProfiles.op6225
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TreeProfiles.op6225

-- TBE-OP-6273 (disproved)
example : ¬ TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001011101100011100100 := TopologyByExample.OpenProblems.Solutions.SmallTranslations.not_6273
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SmallTranslations.not_6273

-- TBE-OP-6681 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6681 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op6681
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op6681

-- TBE-OP-6765 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6765 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6765
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6765

-- TBE-OP-6768 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6768 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6768
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6768

-- TBE-OP-6793 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6793 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6793
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6793

-- TBE-OP-6819 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6819 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6819
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6819

-- TBE-OP-6901 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6901 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6901
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6901

-- TBE-OP-7142 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7142 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7142
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7142

-- TBE-OP-7428 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7428 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op7428
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op7428

-- TBE-OP-7430 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7430 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7430
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7430

-- TBE-OP-7633 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7633 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7633
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7633

-- TBE-OP-7732 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7732 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7732
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7732

-- TBE-OP-7799 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7799 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7799
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7799

-- TBE-OP-8154 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8154 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt.op8154
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt.op8154

-- TBE-OP-8161 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8161 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op8161
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op8161

-- TBE-OP-8196 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8196 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op8196
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op8196

-- TBE-OP-8281 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8281 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8281
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8281

-- TBE-OP-8331 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8331 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8331
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8331

-- TBE-OP-9086 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9086 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Cocountable.op9086
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Cocountable.op9086

-- TBE-OP-9327 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9327 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op9327
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op9327

-- TBE-OP-9553 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9553 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small.op9553
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small.op9553

-- TBE-OP-9591 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9591 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op9591
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op9591

-- TBE-OP-9678 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9678)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9678))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact.independent9678⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact.independent9678⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact.independent9678
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.chIndependentOfZFC

-- TBE-OP-9691 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9691 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op9691
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op9691

-- TBE-OP-9837 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9837 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.RadialCases.op9837
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.RadialCases.op9837

-- TBE-OP-9941 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9941 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op9941
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op9941

-- TBE-OP-9968 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9968 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op9968
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op9968
