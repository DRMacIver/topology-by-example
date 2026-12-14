/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.CompactaAndHomogeneity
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
import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.Solutions.DimensionGap.Square
import TopologyByExample.OpenProblems.Solutions.DiscreteGeneratingSubgroups
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedCompactUniformUltrafilter
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessUltrafilterGroup
import TopologyByExample.OpenProblems.Solutions.HeSolutions
import TopologyByExample.OpenProblems.Solutions.HomogeneousCellularity
import TopologyByExample.OpenProblems.Solutions.PseudoArcExtension.Swaps
import TopologyByExample.OpenProblems.Solutions.RationalPowerdomain
import TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SakaiSplitInterval
import TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact
import TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaCases
import TopologyByExample.OpenProblems.Solutions.TbeOp0419
import TopologyByExample.OpenProblems.Solutions.TbeOp0850
import TopologyByExample.OpenProblems.Solutions.TbeOp1328
import TopologyByExample.OpenProblems.Solutions.TbeOp2270
import TopologyByExample.OpenProblems.Solutions.TbeOp3454
import TopologyByExample.OpenProblems.Solutions.TbeOp4883
import TopologyByExample.OpenProblems.Solutions.TbeOp5018
import TopologyByExample.OpenProblems.Solutions.TbeOp5099
import TopologyByExample.OpenProblems.Solutions.TbeOp5131
import TopologyByExample.OpenProblems.Solutions.TbeOp5243
import TopologyByExample.OpenProblems.Solutions.TbeOp5258
import TopologyByExample.OpenProblems.Solutions.TbeOp5283
import TopologyByExample.OpenProblems.Solutions.TbeOp5290
import TopologyByExample.OpenProblems.Solutions.TbeOp5536
import TopologyByExample.OpenProblems.Solutions.TbeOp5545
import TopologyByExample.OpenProblems.Solutions.TbeOp5617
import TopologyByExample.OpenProblems.Solutions.TbeOp5618
import TopologyByExample.OpenProblems.Solutions.TbeOp5767
import TopologyByExample.OpenProblems.Solutions.TbeOp5788
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures
import TopologyByExample.OpenProblems.Solutions.TbeOp6680
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Integers
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Tips
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included
import TopologyByExample.OpenProblems.Solutions.TbeOp6697
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Middle
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits
import TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles
import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.TkachukCpVol4
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 46)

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

-- TBE-OP-0291 (disproved)
example : ¬ TopologyByExample.OpenProblems.CompactaAndHomogeneity.VanMillHomogeneousCompactCellularityBound := TopologyByExample.OpenProblems.Solutions.HomogeneousCellularity.not_vanMillHomogeneousCompactCellularityBound
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.HomogeneousCellularity.not_vanMillHomogeneousCompactCellularityBound

-- TBE-OP-0850 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.TkachukCpVol4.MetrizableSigmaCompactTEquivToCompact) ∨ (¬ TopologyByExample.OpenProblems.TkachukCpVol4.MetrizableSigmaCompactTEquivToCompact) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.TkachukCpVol4.MetrizableSigmaCompactTEquivToCompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.TkachukCpVol4.MetrizableSigmaCompactTEquivToCompact))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0850.op0850
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0850.op0850)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0850.op0850⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0850.op0850⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0850.op0850

-- TBE-OP-10007 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10007 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedCompactUniformUltrafilter.op10007
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedCompactUniformUltrafilter.op10007

-- TBE-OP-10078 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10078 := TopologyByExample.OpenProblems.Solutions.ForkTipsExamples.op10078
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ForkTipsExamples.op10078

-- TBE-OP-10278 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10278 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op10278
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op10278

-- TBE-OP-10370 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10370 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10370
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10370

-- TBE-OP-10487 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10487 := TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures.op10487
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures.op10487

-- TBE-OP-10660 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10660 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan.op10660
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan.op10660

-- TBE-OP-10814 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10814 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessUltrafilterGroup.op10814
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessUltrafilterGroup.op10814

-- TBE-OP-11146 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11146 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op11146
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op11146

-- TBE-OP-11152 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11152 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op11152
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op11152

-- TBE-OP-1198 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.MrowkaMetricIndZeroSquareLargeInd := TopologyByExample.OpenProblems.DimensionGap.not_1198
assert_standard_axioms TopologyByExample.OpenProblems.DimensionGap.not_1198

-- TBE-OP-1328 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.RecentProgress3Part2.RepovsSemenovMinkowskiSumContinuousSplittingEuclidean) ∨ (¬ TopologyByExample.OpenProblems.RecentProgress3Part2.RepovsSemenovMinkowskiSumContinuousSplittingEuclidean) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.RecentProgress3Part2.RepovsSemenovMinkowskiSumContinuousSplittingEuclidean)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.RecentProgress3Part2.RepovsSemenovMinkowskiSumContinuousSplittingEuclidean))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1328.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1328.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1328.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1328.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1328.disproved

-- TBE-OP-1867 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.CountableTightnessEmbedsInCountablyTightCp) ∨ (¬ TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.CountableTightnessEmbedsInCountablyTightCp) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.CountableTightnessEmbedsInCountablyTightCp)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.CountableTightnessEmbedsInCountablyTightCp))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.SakaiSplitInterval.disproved_tight
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.SakaiSplitInterval.disproved_tight)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.SakaiSplitInterval.disproved_tight⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.SakaiSplitInterval.disproved_tight⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SakaiSplitInterval.disproved_tight

-- TBE-OP-2270 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoDReflectionPreservesProducts) ∨ (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoDReflectionPreservesProducts) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoDReflectionPreservesProducts)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoDReflectionPreservesProducts))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2270.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2270.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2270.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2270.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2270.proved

-- TBE-OP-3079 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit2Ch57To70.LinRegularQuotientCompactImageIsCompactCoveringSImage := TopologyByExample.OpenProblems.Solutions.Op0419.not_linRegularQuotientCompactImageIsCompactCoveringSImage
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.Op0419.not_linRegularQuotientCompactImageIsCompactCoveringSImage

-- TBE-OP-3228 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At337GroupGeneratedByTwoMetrizableSubgroupsSubparacompact := TopologyByExample.OpenProblems.Solutions.DiscreteGeneratingSubgroups.subparacompact_disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.DiscreteGeneratingSubgroups.subparacompact_disproved

-- TBE-OP-3454 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.EncyclopediaAndHandbook.NagataMetricHereditarilyClosurePreservingBalls) ∨ (¬ TopologyByExample.OpenProblems.EncyclopediaAndHandbook.NagataMetricHereditarilyClosurePreservingBalls) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.EncyclopediaAndHandbook.NagataMetricHereditarilyClosurePreservingBalls)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.EncyclopediaAndHandbook.NagataMetricHereditarilyClosurePreservingBalls))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3454.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3454.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3454.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3454.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3454.disproved

-- TBE-OP-4883 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.FrontierMined.NonHausdorffFrontierFirstCountableScottNotLocallyCompact) ∨ (¬ TopologyByExample.OpenProblems.FrontierMined.NonHausdorffFrontierFirstCountableScottNotLocallyCompact) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.NonHausdorffFrontierFirstCountableScottNotLocallyCompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.NonHausdorffFrontierFirstCountableScottNotLocallyCompact))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4883.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4883.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4883.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4883.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4883.proved

-- TBE-OP-5018 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA2x005TorsionHomeomorphismGroupAndNotCompactOpenHHCD1428 := TopologyByExample.OpenProblems.Solutions.TbeOp5018.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5018.proved

-- TBE-OP-5099 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x086BihomogeneousAndHomeomorphismFixedPointPropH322326 := TopologyByExample.OpenProblems.Solutions.TbeOp5099.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5099.proved

-- TBE-OP-5124 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x005DSpaceAndNotSoberAndScottAndLocallyCompact) ∨ (¬ TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x005DSpaceAndNotSoberAndScottAndLocallyCompact) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x005DSpaceAndNotSoberAndScottAndLocallyCompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x005DSpaceAndNotSoberAndScottAndLocallyCompact))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.HeSolutions.op5124
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.HeSolutions.op5124)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.HeSolutions.op5124⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.HeSolutions.op5124⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.HeSolutions.op5124

-- TBE-OP-5131 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x013WellFilteredAndScottAndNotCoreCompactAH99D4CB := TopologyByExample.OpenProblems.Solutions.TbeOp5131.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5131.proved

-- TBE-OP-5136 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x018WellFilteredAndScottAndNotLocallyCompaH8EBF62 := TopologyByExample.OpenProblems.Solutions.RationalPowerdomain.op5136
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RationalPowerdomain.op5136

-- TBE-OP-5243 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA8x115T1AndNotUrysohnAndConnectedAndNotPathConnectedAH9489FB := TopologyByExample.OpenProblems.Solutions.TbeOp5243.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5243.proved

-- TBE-OP-5258 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA5x130CompletelyNormalAndPathConnectedAndNotLocallyPaH4047DC := TopologyByExample.OpenProblems.Solutions.TbeOp5258.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5258.proved

-- TBE-OP-5283 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA9x161RegularAndNormalAndNotCompletelyNormalAndPathCoH16DA35 := TopologyByExample.OpenProblems.Solutions.TbeOp5283.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5283.proved

-- TBE-OP-5290 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA10x168T0AndNotT1AndNormalAndNotCompletelyNormalAndNoH1630CC := TopologyByExample.OpenProblems.Solutions.TbeOp5290.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5290.proved

-- TBE-OP-5536 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchBaloghDowkerHasSeparable := TopologyByExample.OpenProblems.Solutions.TbeOp5536.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5536.disproved

-- TBE-OP-5545 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchBridgeTreeCorkscrewHasFirstCountable := TopologyByExample.OpenProblems.Solutions.TbeOp5545.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5545.disproved

-- TBE-OP-5617 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchHartModifiedCocountableHasCoreCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5617.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5617.disproved

-- TBE-OP-5618 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchHellyModDoubleArrowHasLocallyConnected := TopologyByExample.OpenProblems.Solutions.TbeOp5618.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5618.proved

-- TBE-OP-5697 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchPseudoArcHasBihomogeneous := TopologyByExample.OpenProblems.Solutions.PseudoArcExtension.pseudoArc_bihomogeneous
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PseudoArcExtension.pseudoArc_bihomogeneous

-- TBE-OP-5767 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchTelophaseHasHomeomorphismFixedPointProperty := TopologyByExample.OpenProblems.Solutions.TbeOp5767.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5767.proved

-- TBE-OP-5788 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchUncountableStarHasLindelof := TopologyByExample.OpenProblems.Solutions.TbeOp5788.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5788.disproved

-- TBE-OP-6316 (disproved)
example : ¬ TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001111101100011100000 := TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles.op6316
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles.op6316

-- TBE-OP-6597 (disproved)
example : ¬ TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001100000101001000000 := TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6597
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6597

-- TBE-OP-6666 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6666 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op6666
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op6666

-- TBE-OP-6697 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6697 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.op6697
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.op6697

-- TBE-OP-6823 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6823 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6823
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6823

-- TBE-OP-7028 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7028 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op7028
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op7028

-- TBE-OP-7073 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7073 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7073
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7073

-- TBE-OP-7107 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7107 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7107
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7107

-- TBE-OP-7310 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7310 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7310
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7310

-- TBE-OP-7356 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7356 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7356
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7356

-- TBE-OP-7645 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7645 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op7645
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op7645

-- TBE-OP-7890 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7890 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7890
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7890

-- TBE-OP-8079 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8079 := TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures.op8079
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures.op8079

-- TBE-OP-8122 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8122 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op8122
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op8122

-- TBE-OP-8186 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8186 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op8186
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op8186

-- TBE-OP-8232 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8232 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8232
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8232

-- TBE-OP-8253 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8253 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Middle.op8253
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Middle.op8253

-- TBE-OP-8270 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8270 := TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved8270
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved8270

-- TBE-OP-8285 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8285 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small.op8285
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small.op8285

-- TBE-OP-8694 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8694 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op8694
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op8694

-- TBE-OP-8943 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8943 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op8943
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op8943

-- TBE-OP-9084 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9084 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op9084
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op9084

-- TBE-OP-9234 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9234 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9234
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9234

-- TBE-OP-9269 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9269 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op9269
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op9269

-- TBE-OP-9304 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9304 := TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op9304
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op9304

-- TBE-OP-9378 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9378 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op9378
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op9378

-- TBE-OP-9408 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9408 := TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet.op9408
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet.op9408

-- TBE-OP-9654 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9654 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9654
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9654

-- TBE-OP-9769 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9769 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op9769
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op9769
