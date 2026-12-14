/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.Solutions.AlexManifolds
import TopologyByExample.OpenProblems.Solutions.BranchSpaceSweep
import TopologyByExample.OpenProblems.Solutions.CantorOrbit.Bula
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedCompactUniformUltrafilter
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval
import TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces
import TopologyByExample.OpenProblems.Solutions.OrderedRigidity
import TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaCases
import TopologyByExample.OpenProblems.Solutions.TbeOp0223.Consequences
import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Assembly
import TopologyByExample.OpenProblems.Solutions.TbeOp0382
import TopologyByExample.OpenProblems.Solutions.TbeOp0657
import TopologyByExample.OpenProblems.Solutions.TbeOp0884
import TopologyByExample.OpenProblems.Solutions.TbeOp1070
import TopologyByExample.OpenProblems.Solutions.TbeOp1572
import TopologyByExample.OpenProblems.Solutions.TbeOp1865
import TopologyByExample.OpenProblems.Solutions.TbeOp3216
import TopologyByExample.OpenProblems.Solutions.TbeOp4484
import TopologyByExample.OpenProblems.Solutions.TbeOp4806
import TopologyByExample.OpenProblems.Solutions.TbeOp5169
import TopologyByExample.OpenProblems.Solutions.TbeOp5171
import TopologyByExample.OpenProblems.Solutions.TbeOp5201
import TopologyByExample.OpenProblems.Solutions.TbeOp5284
import TopologyByExample.OpenProblems.Solutions.TbeOp5428
import TopologyByExample.OpenProblems.Solutions.TbeOp5594
import TopologyByExample.OpenProblems.Solutions.TbeOp5623
import TopologyByExample.OpenProblems.Solutions.TbeOp5666
import TopologyByExample.OpenProblems.Solutions.TbeOp5669
import TopologyByExample.OpenProblems.Solutions.TbeOp5748
import TopologyByExample.OpenProblems.Solutions.TbeOp5768
import TopologyByExample.OpenProblems.Solutions.TbeOp5769
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6663
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Integers
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6691
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists
import TopologyByExample.OpenProblems.Solutions.TbeOp6717
import TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi
import TopologyByExample.OpenProblems.TkachukCpVol4
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 50)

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

-- TBE-OP-0318 (proved)
example : TopologyByExample.OpenProblems.Opit2Ch38To55.DikranjanShakhmatovSigmaCompactGroupIndEqDim := TopologyByExample.OpenProblems.Solutions.TbeOp0316.sigma_compact
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0316.sigma_compact

-- TBE-OP-0382 (proved)
example : TopologyByExample.OpenProblems.BetaNatAndUltrafilters.CccNonPseudocompactNoRemotePoints := TopologyByExample.OpenProblems.Solutions.TbeOp0382.ccc_nonpseudocompact_no_remote
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0382.ccc_nonpseudocompact_no_remote

-- TBE-OP-0628 (disproved)
example : ¬ TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces.CpMetacompactCompactImpliesCountableTightness := TopologyByExample.OpenProblems.Solutions.TbeOp0223.disproved0628
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0223.disproved0628

-- TBE-OP-0657 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At5112GuranCountableTwoSidedCoverImpliesOmegaNarrow) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At5112GuranCountableTwoSidedCoverImpliesOmegaNarrow) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At5112GuranCountableTwoSidedCoverImpliesOmegaNarrow)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At5112GuranCountableTwoSidedCoverImpliesOmegaNarrow))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0657.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0657.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0657.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0657.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0657.disproved

-- TBE-OP-0884 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ3.ArhangelskiiBuzyakovaGroupOntoCompactIsParacompact := TopologyByExample.OpenProblems.Solutions.TbeOp0884.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0884.disproved

-- TBE-OP-10397 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10397 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op10397
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases.op10397

-- TBE-OP-1070 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.EveryLindelofClosedInLindelofLctvs := TopologyByExample.OpenProblems.Solutions.TbeOp1070.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1070.disproved

-- TBE-OP-1572 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.RecentProgress2.TkachenkoArbitraryProductRFactorizableGroupsRFactorizable) ∨ (¬ TopologyByExample.OpenProblems.RecentProgress2.TkachenkoArbitraryProductRFactorizableGroupsRFactorizable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.RecentProgress2.TkachenkoArbitraryProductRFactorizableGroupsRFactorizable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.RecentProgress2.TkachenkoArbitraryProductRFactorizableGroupsRFactorizable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1572.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1572.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1572.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1572.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1572.disproved

-- TBE-OP-1605 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.BulaOpenCantorFiberMapSurjectiveIntervalFunction) ∨ (¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.BulaOpenCantorFiberMapSurjectiveIntervalFunction) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.BulaOpenCantorFiberMapSurjectiveIntervalFunction)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.BulaOpenCantorFiberMapSurjectiveIntervalFunction))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.CantorOrbit.not_1605
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.CantorOrbit.not_1605)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.CantorOrbit.not_1605⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.CantorOrbit.not_1605⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.CantorOrbit.not_1605

-- TBE-OP-1865 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.MichaelWeakStarNormNonzeroAnnihilatorSelection := TopologyByExample.OpenProblems.Solutions.TbeOp1865.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1865.disproved

-- TBE-OP-3216 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.TkachukCpVol4.LEquivPreservesKappaPseudocompact) ∨ (¬ TopologyByExample.OpenProblems.TkachukCpVol4.LEquivPreservesKappaPseudocompact) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.TkachukCpVol4.LEquivPreservesKappaPseudocompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.TkachukCpVol4.LEquivPreservesKappaPseudocompact))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3216.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3216.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3216.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3216.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3216.proved

-- TBE-OP-3658 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ1.TodorovValovSidMetricCompactumContainsAlexandroffWidManifold := TopologyByExample.OpenProblems.Solutions.AlexManifolds.not_3658
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.AlexManifolds.not_3658

-- TBE-OP-4484 (disproved)
example : ¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis14FiniteToOneOpenMapChainableLocalHomeoDecomposition := TopologyByExample.OpenProblems.Solutions.TbeOp4484.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4484.disproved

-- TBE-OP-4806 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ1.AlZoubiAlphaClosedSubspaceOfAlphaAlphaParacompact := TopologyByExample.OpenProblems.Solutions.TbeOp4806.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4806.proved

-- TBE-OP-5169 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x024RegularAndNotCompletelyRegularAndNotTotallySepaHD2C607 := TopologyByExample.OpenProblems.Solutions.TbeOp5169.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5169.proved

-- TBE-OP-5171 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x027PerfectlyNormalAndLocallyConnectedAndNotLocallyH3B335A := TopologyByExample.OpenProblems.Solutions.TbeOp5171.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5171.proved

-- TBE-OP-5201 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA5x066RegularAndNotNormalAndLocallyConnectedAndSeparaHD7319C := TopologyByExample.OpenProblems.Solutions.TbeOp5201.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5201.proved

-- TBE-OP-5284 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA9x162T0AndNotT1AndConnectedAndNotPathConnectedAndNotH7DE5CC := TopologyByExample.OpenProblems.Solutions.TbeOp5284.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5284.proved

-- TBE-OP-5428 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x076PathConnectedAndNotBiconnectedAndNotContractibleAndRigid := TopologyByExample.OpenProblems.Solutions.TbeOp5428.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5428.proved

-- TBE-OP-5594 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchDoubleArrowHasCountableHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5594.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5594.disproved

-- TBE-OP-5623 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchHewittCondensedRudinArcHasSeparable := TopologyByExample.OpenProblems.Solutions.TbeOp5623.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5623.disproved

-- TBE-OP-5666 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchModifiedFortHasAbelianHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5666.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5666.disproved

-- TBE-OP-5669 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchModifiedFortHasHomeomorphismFixedPointProperty := TopologyByExample.OpenProblems.Solutions.TbeOp5669.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5669.disproved

-- TBE-OP-5748 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchScottArensBernsteinSpaceHasSigmaCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5748.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5748.disproved

-- TBE-OP-5768 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchThreeSphereHasCountableDenseHomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5768.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5768.proved

-- TBE-OP-5769 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchThreeSphereHasTorsionHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5769.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5769.disproved

-- TBE-OP-6660 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6660 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op6660
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op6660

-- TBE-OP-6687 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6687 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op6687
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op6687

-- TBE-OP-6691 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6691 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.op6691
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.op6691

-- TBE-OP-6705 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6705 := TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures.op6705
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures.op6705

-- TBE-OP-6979 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6979 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op6979
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op6979

-- TBE-OP-6985 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6985 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op6985
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op6985

-- TBE-OP-7049 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7049 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7049
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7049

-- TBE-OP-7159 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7159 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7159
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7159

-- TBE-OP-7384 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7384 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7384
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7384

-- TBE-OP-7524 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7524 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7524
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7524

-- TBE-OP-7607 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7607 := TopologyByExample.OpenProblems.Solutions.TbeOp6717.op7607
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6717.op7607

-- TBE-OP-7682 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7682 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7682
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7682

-- TBE-OP-7701 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7701 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7701
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7701

-- TBE-OP-7714 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7714 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op7714
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op7714

-- TBE-OP-7716 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7716 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7716
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7716

-- TBE-OP-7749 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7749 := TopologyByExample.OpenProblems.Solutions.BranchSpaceSweep.op7749
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.BranchSpaceSweep.op7749

-- TBE-OP-7814 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7814 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op7814
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op7814

-- TBE-OP-7822 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7822 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7822
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7822

-- TBE-OP-7905 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7905 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op7905
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases.op7905

-- TBE-OP-7944 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7944 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7944
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7944

-- TBE-OP-7968 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7968)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7968))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces.independent7968⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces.independent7968⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces.independent7968
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.chIndependentOfZFC

-- TBE-OP-7969 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7969 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7969
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7969

-- TBE-OP-8018 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8018 := TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op8018
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.OrderedRigidity.op8018

-- TBE-OP-8113 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8113 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8113
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8113

-- TBE-OP-8414 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8414 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op8414
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op8414

-- TBE-OP-9026 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9026 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op9026
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op9026

-- TBE-OP-9131 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9131 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9131
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9131

-- TBE-OP-9183 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9183 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedCompactUniformUltrafilter.op9183
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedCompactUniformUltrafilter.op9183

-- TBE-OP-9819 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9819 := TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op9819
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op9819

-- TBE-OP-9834 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9834 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op9834
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op9834

-- TBE-OP-9845 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9845 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op9845
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op9845

-- TBE-OP-9888 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9888 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op9888
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op9888

-- TBE-OP-9892 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9892 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9892
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9892
