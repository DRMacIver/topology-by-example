/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Axioms.Independence.PFA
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
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.FrontierMined.Domains
import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.OpenProblems.Solutions.AbelianPotentialDensity
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval
import TopologyByExample.OpenProblems.Solutions.HereditaryCovering
import TopologyByExample.OpenProblems.Solutions.IncidenceSquares
import TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.Cases
import TopologyByExample.OpenProblems.Solutions.RealPowerGenerators
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SequentiallyDiscretePSpace
import TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaCases
import TopologyByExample.OpenProblems.Solutions.TbeOp0322
import TopologyByExample.OpenProblems.Solutions.TbeOp0382
import TopologyByExample.OpenProblems.Solutions.TbeOp0434
import TopologyByExample.OpenProblems.Solutions.TbeOp0476
import TopologyByExample.OpenProblems.Solutions.TbeOp0652
import TopologyByExample.OpenProblems.Solutions.TbeOp0718
import TopologyByExample.OpenProblems.Solutions.TbeOp0928
import TopologyByExample.OpenProblems.Solutions.TbeOp1574
import TopologyByExample.OpenProblems.Solutions.TbeOp2343
import TopologyByExample.OpenProblems.Solutions.TbeOp2656.Obstruction
import TopologyByExample.OpenProblems.Solutions.TbeOp2748
import TopologyByExample.OpenProblems.Solutions.TbeOp2775
import TopologyByExample.OpenProblems.Solutions.TbeOp2820
import TopologyByExample.OpenProblems.Solutions.TbeOp4051
import TopologyByExample.OpenProblems.Solutions.TbeOp5122
import TopologyByExample.OpenProblems.Solutions.TbeOp5173
import TopologyByExample.OpenProblems.Solutions.TbeOp5294
import TopologyByExample.OpenProblems.Solutions.TbeOp5414
import TopologyByExample.OpenProblems.Solutions.TbeOp5597
import TopologyByExample.OpenProblems.Solutions.TbeOp5651
import TopologyByExample.OpenProblems.Solutions.TbeOp5677
import TopologyByExample.OpenProblems.Solutions.TbeOp5696
import TopologyByExample.OpenProblems.Solutions.TbeOp5721
import TopologyByExample.OpenProblems.Solutions.TbeOp5782
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6680
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Powers
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.UltraCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi
import TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles
import TopologyByExample.OpenProblems.Solutions.TsabanDSpace
import TopologyByExample.OpenProblems.TkachukCpOpenProblems
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 28)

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

-- TBE-OP-0012 (literature_resolution, consistent_not)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.ConsistentWithZFC (¬ TopologyByExample.OpenProblems.SetTheoreticFlagship.VanDouwenLindelofDSpace))) ∨ (Nonempty (TopologyByExample.Forcing.ConsistentRelativeToSupercompact (¬ TopologyByExample.OpenProblems.SetTheoreticFlagship.VanDouwenLindelofDSpace))) ∨ (∃ H : Prop, (H → ¬ TopologyByExample.OpenProblems.SetTheoreticFlagship.VanDouwenLindelofDSpace) ∧ (Nonempty (TopologyByExample.Forcing.ConsistentWithZFC H) ∨ Nonempty (TopologyByExample.Forcing.ConsistentRelativeToSupercompact H))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TsabanDSpace.not_vanDouwen_of_ch⟩
  | exact Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TsabanDSpace.not_vanDouwen_of_ch⟩)
  | exact Or.inr (Or.inr (⟨_, TopologyByExample.OpenProblems.Solutions.TsabanDSpace.not_vanDouwen_of_ch, Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TsabanDSpace.chConsistent⟩⟩))
  | exact Or.inr (Or.inr (⟨_, TopologyByExample.OpenProblems.Solutions.TsabanDSpace.not_vanDouwen_of_ch, Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TsabanDSpace.chConsistent.toConsistentWithZFC⟩⟩))
  | exact Or.inr (Or.inr (⟨_, TopologyByExample.OpenProblems.Solutions.TsabanDSpace.not_vanDouwen_of_ch, Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TsabanDSpace.chConsistent.consistentNot⟩⟩))
  | exact Or.inr (Or.inr (⟨_, TopologyByExample.OpenProblems.Solutions.TsabanDSpace.not_vanDouwen_of_ch, Or.inr ⟨TopologyByExample.OpenProblems.Solutions.TsabanDSpace.chConsistent⟩⟩))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TsabanDSpace.not_vanDouwen_of_ch
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TsabanDSpace.chConsistent

-- TBE-OP-0434 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.TEquivTwoCompactsTightnessEqual) ∨ (¬ TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.TEquivTwoCompactsTightnessEqual) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.TEquivTwoCompactsTightnessEqual)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.TEquivTwoCompactsTightnessEqual))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0434.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0434.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0434.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0434.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0434.proved

-- TBE-OP-0476 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.RecentProgress3Part2.ArhangelskiiFirstCountableHausdorffParatopGroupSubmetrizable) ∨ (¬ TopologyByExample.OpenProblems.RecentProgress3Part2.ArhangelskiiFirstCountableHausdorffParatopGroupSubmetrizable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.RecentProgress3Part2.ArhangelskiiFirstCountableHausdorffParatopGroupSubmetrizable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.RecentProgress3Part2.ArhangelskiiFirstCountableHausdorffParatopGroupSubmetrizable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0476.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0476.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0476.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0476.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0476.proved

-- TBE-OP-0652 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At242GuranRegularParaContinuousIsoToGroup) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At242GuranRegularParaContinuousIsoToGroup) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At242GuranRegularParaContinuousIsoToGroup)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At242GuranRegularParaContinuousIsoToGroup))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0652.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0652.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0652.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0652.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0652.disproved

-- TBE-OP-0682 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ3.DikranjanLocallyCompactGroupSubgroupOfLocallyCompactMinimal := TopologyByExample.OpenProblems.Solutions.TbeOp0322.not_subgroup
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0322.not_subgroup

-- TBE-OP-0718 (proved)
example : TopologyByExample.OpenProblems.PearlTopologyProceedings2.CharatonikKnasterDendroidSmallRetractionsOntoTrees := TopologyByExample.OpenProblems.Solutions.TbeOp0718.knaster
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0718.knaster

-- TBE-OP-0928 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.RogersTreeLikeSubcontinuaHyperspaceFPP) ∨ (¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.RogersTreeLikeSubcontinuaHyperspaceFPP) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.RogersTreeLikeSubcontinuaHyperspaceFPP)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.RogersTreeLikeSubcontinuaHyperspaceFPP))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0928.not_rogers
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0928.not_rogers)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0928.not_rogers⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0928.not_rogers⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0928.not_rogers

-- TBE-OP-10141 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10141 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op10141
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op10141

-- TBE-OP-10465 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10465 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op10465
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op10465

-- TBE-OP-10896 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10896 := TopologyByExample.OpenProblems.Solutions.HereditaryCovering.op10896
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.HereditaryCovering.op10896

-- TBE-OP-11050 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11050 := TopologyByExample.OpenProblems.Solutions.HereditaryCovering.op11050
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.HereditaryCovering.op11050

-- TBE-OP-11061 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11061 := TopologyByExample.OpenProblems.Solutions.HereditaryCovering.op11061
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.HereditaryCovering.op11061

-- TBE-OP-1574 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.RecentProgress2.TkachenkoProductTwoRFactorizableGroupsRFactorizable) ∨ (¬ TopologyByExample.OpenProblems.RecentProgress2.TkachenkoProductTwoRFactorizableGroupsRFactorizable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.RecentProgress2.TkachenkoProductTwoRFactorizableGroupsRFactorizable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.RecentProgress2.TkachenkoProductTwoRFactorizableGroupsRFactorizable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1574.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1574.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1574.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1574.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1574.disproved

-- TBE-OP-1971 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch38To55.DikranjanShakhmatovPotentialDensityAbelian) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.DikranjanShakhmatovPotentialDensityAbelian) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch38To55.DikranjanShakhmatovPotentialDensityAbelian)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.DikranjanShakhmatovPotentialDensityAbelian))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.AbelianPotentialDensity.not_potentially_dense
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.AbelianPotentialDensity.not_potentially_dense)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.AbelianPotentialDensity.not_potentially_dense⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.AbelianPotentialDensity.not_potentially_dense⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.AbelianPotentialDensity.not_potentially_dense

-- TBE-OP-2153 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.LindelofNonCompactHasRemotePoint) ∨ (¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.LindelofNonCompactHasRemotePoint) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.LindelofNonCompactHasRemotePoint)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.LindelofNonCompactHasRemotePoint))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0382.not_lindelof_noncompact_has_remote
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0382.not_lindelof_noncompact_has_remote)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0382.not_lindelof_noncompact_has_remote⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0382.not_lindelof_noncompact_has_remote⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0382.not_lindelof_noncompact_has_remote

-- TBE-OP-2343 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At445NonDiscreteLindelofPGroupMaximalNoIsolatedStrongerTopology := TopologyByExample.OpenProblems.Solutions.TbeOp2343.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2343.disproved

-- TBE-OP-2656 (proved)
example : TopologyByExample.OpenProblems.RecentProgress3Part1.TychonoffUniquelyHomogeneousNotHomeoSemitopologicalGroup := TopologyByExample.OpenProblems.Solutions.TbeOp2656.uniquelyHomogeneous
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2656.uniquelyHomogeneous

-- TBE-OP-2748 (disproved)
example : ¬ TopologyByExample.OpenProblems.TkachukCpOpenProblems.CompactCpOrthocompact := TopologyByExample.OpenProblems.Solutions.TbeOp2748.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2748.disproved

-- TBE-OP-2775 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At162ProductGDeltaTightCountablePseudocharGroups := TopologyByExample.OpenProblems.Solutions.TbeOp2775.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2775.disproved

-- TBE-OP-2820 (proved)
example : TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2.SubgroupLindelofSigmaGroupMapsOntoIntPowContinuum := TopologyByExample.OpenProblems.Solutions.TbeOp2820.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2820.proved

-- TBE-OP-3554 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At462RealPowerOmegaOneDiscreteSubspaceCountablyCompactGrasp := TopologyByExample.OpenProblems.Solutions.RealPowerGenerators.noDiscreteCountablyCompactGrasp
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RealPowerGenerators.noDiscreteCountablyCompactGrasp

-- TBE-OP-4051 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ1.FedorchukMetacompactCountableDimIsCSpace := TopologyByExample.OpenProblems.Solutions.TbeOp4051.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4051.disproved

-- TBE-OP-5122 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x003DSpaceAndCoreCompactAndNotLocallyCompaHA10CBC := TopologyByExample.OpenProblems.Solutions.TbeOp5122.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5122.proved

-- TBE-OP-5173 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x030RegularAndTotallyDisconnectedAndNotZeroDimensioH44ECBF := TopologyByExample.OpenProblems.Solutions.TbeOp5173.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5173.proved

-- TBE-OP-5294 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x172RegularAndNotCompletelyRegularAndNotConnectedAnHAC2248 := TopologyByExample.OpenProblems.Solutions.TbeOp5294.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5294.proved

-- TBE-OP-5414 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x062NotCountableDenseHomogeneousAndNotLinearlyOrderablHD28C62 := TopologyByExample.OpenProblems.Solutions.TbeOp5414.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5414.proved

-- TBE-OP-5597 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchEitherOrHasAbelianHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5597.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5597.disproved

-- TBE-OP-5651 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchLongRayHasCountableHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5651.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5651.disproved

-- TBE-OP-5677 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchNestedRectanglesHasRigid := TopologyByExample.OpenProblems.Solutions.TbeOp5677.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5677.disproved

-- TBE-OP-5696 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchPointPlusSierpinskiHasHomeomorphismFixedPointProperty := TopologyByExample.OpenProblems.Solutions.TbeOp5696.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5696.proved

-- TBE-OP-5721 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchRealsContinuumPowerHasStronglyLocallyHomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5721.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5721.proved

-- TBE-OP-5782 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchTwoLimitLatticeHasSober := TopologyByExample.OpenProblems.Solutions.TbeOp5782.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5782.proved

-- TBE-OP-6341 (disproved)
example : ¬ TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001111101110001100100 := TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles.op6341
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles.op6341

-- TBE-OP-6375 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00100010001100001001000 := TopologyByExample.OpenProblems.Solutions.IncidenceSquares.op6375
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IncidenceSquares.op6375

-- TBE-OP-6829 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6829 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6829
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op6829

-- TBE-OP-6852 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6852 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6852
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6852

-- TBE-OP-6896 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6896 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6896
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6896

-- TBE-OP-6991 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6991 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op6991
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op6991

-- TBE-OP-7026 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7026 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7026
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7026

-- TBE-OP-7050 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7050 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op7050
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op7050

-- TBE-OP-7054 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7054 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7054
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7054

-- TBE-OP-7385 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7385 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op7385
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op7385

-- TBE-OP-7507 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7507 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7507
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7507

-- TBE-OP-7678 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7678 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7678
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7678

-- TBE-OP-7694 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7694 := TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op7694
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op7694

-- TBE-OP-7754 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7754 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7754
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7754

-- TBE-OP-7865 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7865 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts.op7865
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts.op7865

-- TBE-OP-7978 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7978 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7978
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7978

-- TBE-OP-8034 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8034 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op8034
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op8034

-- TBE-OP-8098 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8098 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8098
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8098

-- TBE-OP-8168 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8168 := TopologyByExample.OpenProblems.Solutions.SequentiallyDiscretePSpace.disproved8168
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SequentiallyDiscretePSpace.disproved8168

-- TBE-OP-8231 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8231 := TopologyByExample.OpenProblems.Solutions.SequentiallyDiscretePSpace.disproved8231
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SequentiallyDiscretePSpace.disproved8231

-- TBE-OP-8340 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8340 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8340
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8340

-- TBE-OP-8373 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8373 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8373
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8373

-- TBE-OP-8556 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8556 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8556
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8556

-- TBE-OP-8593 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8593 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op8593
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op8593

-- TBE-OP-8657 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8657 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8657
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8657

-- TBE-OP-8663 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8663 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8663
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8663

-- TBE-OP-8906 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8906 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op8906
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op8906

-- TBE-OP-8974 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8974 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op8974
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op8974

-- TBE-OP-9017 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9017 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.UltraCases.op9017
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.UltraCases.op9017

-- TBE-OP-9298 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9298 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9298
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9298

-- TBE-OP-9419 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9419 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op9419
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op9419

-- TBE-OP-9527 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9527 := TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op9527
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op9527

-- TBE-OP-9549 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9549 := TopologyByExample.OpenProblems.Solutions.ForkPowerExamples.op9549
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ForkPowerExamples.op9549

-- TBE-OP-9690 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9690 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9690
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9690

-- TBE-OP-9734 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9734 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op9734
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op9734

-- TBE-OP-9852 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9852 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9852
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9852

-- TBE-OP-9860 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9860 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small.op9860
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small.op9860

-- TBE-OP-9866 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9866 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op9866
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op9866

-- TBE-OP-9954 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9954 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op9954
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op9954
