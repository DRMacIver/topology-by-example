/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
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
import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt
import TopologyByExample.OpenProblems.Solutions.IncidenceSums
import TopologyByExample.OpenProblems.Solutions.OrbitReuse
import TopologyByExample.OpenProblems.Solutions.PolishReuse
import TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact
import TopologyByExample.OpenProblems.Solutions.TbeOp0020
import TopologyByExample.OpenProblems.Solutions.TbeOp0042
import TopologyByExample.OpenProblems.Solutions.TbeOp0201
import TopologyByExample.OpenProblems.Solutions.TbeOp0740
import TopologyByExample.OpenProblems.Solutions.TbeOp0750
import TopologyByExample.OpenProblems.Solutions.TbeOp0768
import TopologyByExample.OpenProblems.Solutions.TbeOp0808
import TopologyByExample.OpenProblems.Solutions.TbeOp1440
import TopologyByExample.OpenProblems.Solutions.TbeOp1757
import TopologyByExample.OpenProblems.Solutions.TbeOp1811
import TopologyByExample.OpenProblems.Solutions.TbeOp1925
import TopologyByExample.OpenProblems.Solutions.TbeOp1929
import TopologyByExample.OpenProblems.Solutions.TbeOp1978
import TopologyByExample.OpenProblems.Solutions.TbeOp1979
import TopologyByExample.OpenProblems.Solutions.TbeOp3286
import TopologyByExample.OpenProblems.Solutions.TbeOp3888
import TopologyByExample.OpenProblems.Solutions.TbeOp4004
import TopologyByExample.OpenProblems.Solutions.TbeOp4345
import TopologyByExample.OpenProblems.Solutions.TbeOp4380
import TopologyByExample.OpenProblems.Solutions.TbeOp4560
import TopologyByExample.OpenProblems.Solutions.TbeOp4699
import TopologyByExample.OpenProblems.Solutions.TbeOp4926
import TopologyByExample.OpenProblems.Solutions.TbeOp5038
import TopologyByExample.OpenProblems.Solutions.TbeOp5065
import TopologyByExample.OpenProblems.Solutions.TbeOp5076
import TopologyByExample.OpenProblems.Solutions.TbeOp5085
import TopologyByExample.OpenProblems.Solutions.TbeOp5134
import TopologyByExample.OpenProblems.Solutions.TbeOp5153
import TopologyByExample.OpenProblems.Solutions.TbeOp5175
import TopologyByExample.OpenProblems.Solutions.TbeOp5449
import TopologyByExample.OpenProblems.Solutions.TbeOp5603
import TopologyByExample.OpenProblems.Solutions.TbeOp5610
import TopologyByExample.OpenProblems.Solutions.TbeOp5635
import TopologyByExample.OpenProblems.Solutions.TbeOp5679
import TopologyByExample.OpenProblems.Solutions.TbeOp5718
import TopologyByExample.OpenProblems.Solutions.TbeOp5783
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Crowded
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete
import TopologyByExample.OpenProblems.Solutions.TbeOp6663
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
import TopologyByExample.OpenProblems.Solutions.TbeOp6680
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists
import TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi
import TopologyByExample.OpenProblems.Solutions.UltrafilterIncidenceProfiles
import TopologyByExample.OpenProblems.SpmAndArxivSurveys
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 23)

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

-- TBE-OP-0020 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.SetTheoreticFlagship.RoitmanDEqAleph1ImpliesAEqAleph1) ∨ (¬ TopologyByExample.OpenProblems.SetTheoreticFlagship.RoitmanDEqAleph1ImpliesAEqAleph1) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.SetTheoreticFlagship.RoitmanDEqAleph1ImpliesAEqAleph1)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.SetTheoreticFlagship.RoitmanDEqAleph1ImpliesAEqAleph1))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0020.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0020.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0020.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0020.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0020.proved

-- TBE-OP-0042 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.SetTheoreticFlagship.MoritaConjectureB) ∨ (¬ TopologyByExample.OpenProblems.SetTheoreticFlagship.MoritaConjectureB) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.SetTheoreticFlagship.MoritaConjectureB)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.SetTheoreticFlagship.MoritaConjectureB))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0042.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0042.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0042.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0042.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0042.proved

-- TBE-OP-0201 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch01To17.HrusakZfcPlusRamseyMadFamily) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch01To17.HrusakZfcPlusRamseyMadFamily) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch01To17.HrusakZfcPlusRamseyMadFamily)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch01To17.HrusakZfcPlusRamseyMadFamily))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0201.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0201.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0201.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0201.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0201.proved

-- TBE-OP-0740 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch18To37.KojmanShelahWatsonEveryDowkerCardGeAlephOmegaPlusOne) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch18To37.KojmanShelahWatsonEveryDowkerCardGeAlephOmegaPlusOne) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch18To37.KojmanShelahWatsonEveryDowkerCardGeAlephOmegaPlusOne)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch18To37.KojmanShelahWatsonEveryDowkerCardGeAlephOmegaPlusOne))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0740.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0740.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0740.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0740.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0740.disproved

-- TBE-OP-0750 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ2.NyikosZfcCountableProductFrechetNotFrechet) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ2.NyikosZfcCountableProductFrechetNotFrechet) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ2.NyikosZfcCountableProductFrechetNotFrechet)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ2.NyikosZfcCountableProductFrechetNotFrechet))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0750.nyikosZfcCountableProductFrechetNotFrechet
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0750.nyikosZfcCountableProductFrechetNotFrechet)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0750.nyikosZfcCountableProductFrechetNotFrechet⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0750.nyikosZfcCountableProductFrechetNotFrechet⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0750.nyikosZfcCountableProductFrechetNotFrechet

-- TBE-OP-0768 (disproved)
example : ¬ TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.NewtonianCapacityOnUnitBallIsRamsey := TopologyByExample.OpenProblems.Solutions.TbeOp0768.not_ramsey
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0768.not_ramsey

-- TBE-OP-0808 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlNewClassicWatsonFiniteLatticeIntervalTop) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlNewClassicWatsonFiniteLatticeIntervalTop) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlNewClassicWatsonFiniteLatticeIntervalTop)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlNewClassicWatsonFiniteLatticeIntervalTop))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0808.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0808.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0808.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0808.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0808.disproved

-- TBE-OP-10039 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10039 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op10039
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op10039

-- TBE-OP-10254 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10254 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op10254
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op10254

-- TBE-OP-10584 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10584 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10584
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10584

-- TBE-OP-1434 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ3.TkachukBetaNatRemainderCpIDiscretelyGSelective := TopologyByExample.OpenProblems.Solutions.TbeOp1434.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1434.proved

-- TBE-OP-1757 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch01To17.TsabanNullAdditiveRealToCantor) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch01To17.TsabanNullAdditiveRealToCantor) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch01To17.TsabanNullAdditiveRealToCantor)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch01To17.TsabanNullAdditiveRealToCantor))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1757.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1757.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1757.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1757.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1757.proved

-- TBE-OP-1811 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.LawsonMisloveFunctionSpaceCoreCompactIntoLDomain) ∨ (¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.LawsonMisloveFunctionSpaceCoreCompactIntoLDomain) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.LawsonMisloveFunctionSpaceCoreCompactIntoLDomain)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.LawsonMisloveFunctionSpaceCoreCompactIntoLDomain))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1811.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1811.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1811.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1811.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1811.proved

-- TBE-OP-1925 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At453CompactSubspaceExtremallyDisconnectedTychonoffQuasiFinite) ∨ (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At453CompactSubspaceExtremallyDisconnectedTychonoffQuasiFinite) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At453CompactSubspaceExtremallyDisconnectedTychonoffQuasiFinite)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At453CompactSubspaceExtremallyDisconnectedTychonoffQuasiFinite))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1925.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1925.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1925.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1925.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1925.proved

-- TBE-OP-1929 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At523KappaNarrowHausdorffParaPseudocharCardBound := TopologyByExample.OpenProblems.Solutions.TbeOp1929.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1929.disproved

-- TBE-OP-1978 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit2Ch38To55.PestovInfiniteSymmetricGroupKirchbergProperty := TopologyByExample.OpenProblems.Solutions.TbeOp1978.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1978.disproved

-- TBE-OP-1979 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit2Ch38To55.ZambakhidzeCompactGroupLiftOrbitCompactification := TopologyByExample.OpenProblems.Solutions.TbeOp1979.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1979.disproved

-- TBE-OP-3286 (proved)
example : TopologyByExample.OpenProblems.RecentProgress2.ArhangelskiiMinimalPGroupExists := TopologyByExample.OpenProblems.Solutions.TbeOp3286.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3286.proved

-- TBE-OP-3888 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ2.TkachukMonotonicallyRetractableRealcompactIsLindelof) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ2.TkachukMonotonicallyRetractableRealcompactIsLindelof) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ2.TkachukMonotonicallyRetractableRealcompactIsLindelof)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ2.TkachukMonotonicallyRetractableRealcompactIsLindelof))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3888.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3888.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3888.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3888.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3888.disproved

-- TBE-OP-4004 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.HoustonAndNadlerContinua.WardFinitePosetClosedUnionFpp) ∨ (¬ TopologyByExample.OpenProblems.HoustonAndNadlerContinua.WardFinitePosetClosedUnionFpp) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.HoustonAndNadlerContinua.WardFinitePosetClosedUnionFpp)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.HoustonAndNadlerContinua.WardFinitePosetClosedUnionFpp))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4004.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4004.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4004.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4004.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4004.disproved

-- TBE-OP-4345 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlP23PseudocompactKappaMetricNonKappaBeta) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlP23PseudocompactKappaMetricNonKappaBeta) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlP23PseudocompactKappaMetricNonKappaBeta)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlP23PseudocompactKappaMetricNonKappaBeta))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4345.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4345.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4345.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4345.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4345.disproved

-- TBE-OP-4380 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoKBSobReflectiveInTopK) ∨ (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoKBSobReflectiveInTopK) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoKBSobReflectiveInTopK)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.XuZhaoKBSobReflectiveInTopK))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4380.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4380.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4380.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4380.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4380.disproved

-- TBE-OP-4560 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouZIsbellTopologyCompletelyRegular := TopologyByExample.OpenProblems.Solutions.TbeOp4560.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4560.disproved

-- TBE-OP-4699 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlO10RefinableMapPreservesAnrExtendability) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlO10RefinableMapPreservesAnrExtendability) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlO10RefinableMapPreservesAnrExtendability)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlO10RefinableMapPreservesAnrExtendability))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4699.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4699.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4699.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4699.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4699.proved

-- TBE-OP-4926 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.ImplicationT0CdhGroupStronglyLocallyHomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp4926.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4926.disproved

-- TBE-OP-5038 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x025AbelianHomeomorphismGroupAndNotUniquelyHomoH115A0F := TopologyByExample.OpenProblems.Solutions.TbeOp5038.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5038.proved

-- TBE-OP-5065 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x052CompactOpenHomeoGroupAndStronglyLocallyHomoH0D1E82 := TopologyByExample.OpenProblems.Solutions.TbeOp5065.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5065.proved

-- TBE-OP-5076 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA4x063BihomogeneousAndNotCountableDenseHomogeneouH29D96E := TopologyByExample.OpenProblems.Solutions.TbeOp5076.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5076.proved

-- TBE-OP-5077 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA4x064CompactOpenHomeoGroupAndNotStrongly2HomogenHE19E47 := TopologyByExample.OpenProblems.Solutions.OrbitReuse.op5077
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.OrbitReuse.op5077

-- TBE-OP-5085 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.HomeomorphismGroupsRowMUA3x072BihomogeneousAndNotStronglyLocallyHomogeneoHF8B5A3 := TopologyByExample.OpenProblems.Solutions.TbeOp5085.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5085.proved

-- TBE-OP-5134 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x016T1AndNotCoreCompactAndCompactAndFirstCH27F3F3 := TopologyByExample.OpenProblems.Solutions.TbeOp5134.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5134.proved

-- TBE-OP-5153 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x004CompletelyNormalAndNotPerfectlyNormalAndSequentHE411A6 := TopologyByExample.OpenProblems.Solutions.TbeOp5153.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5153.proved

-- TBE-OP-5175 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA6x032NormalAndConnectedAndNotFirstCountableAndSeparaH062151 := TopologyByExample.OpenProblems.Solutions.TbeOp5175.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5175.proved

-- TBE-OP-5449 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x098NowhereLocallyCompactAndNotDimAtMostOneAndWeaklyInHFE4232 := TopologyByExample.OpenProblems.Solutions.TbeOp5449.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5449.proved

-- TBE-OP-5603 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchErdosNormExtensionHasCountableDenseHomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5603.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5603.disproved

-- TBE-OP-5610 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchFortissimoSierpinskiHasFinitelyManyOrbits := TopologyByExample.OpenProblems.Solutions.TbeOp5610.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5610.proved

-- TBE-OP-5635 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchIntegerBroomHasHomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5635.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5635.disproved

-- TBE-OP-5679 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchOmegaOneHasHomeomorphismFixedPointProperty := TopologyByExample.OpenProblems.Solutions.TbeOp5679.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5679.proved

-- TBE-OP-5718 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchRealProjectivePlaneHasStrongly2Homogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5718.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5718.proved

-- TBE-OP-5729 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchRigidNowhereLocallyCompactPolishHasConnected := TopologyByExample.OpenProblems.Solutions.PolishReuse.op5729
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PolishReuse.op5729

-- TBE-OP-5783 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchTwoLimitLatticeHasWellFiltered := TopologyByExample.OpenProblems.Solutions.TbeOp5783.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5783.proved

-- TBE-OP-6406 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00101000001010001001000 := TopologyByExample.OpenProblems.Solutions.UltrafilterIncidenceProfiles.op6406
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.UltrafilterIncidenceProfiles.op6406

-- TBE-OP-6579 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001000001100001000000 := TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6579
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6579

-- TBE-OP-6615 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001100001110001000000 := TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6615
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IncidenceSums.op6615

-- TBE-OP-6678 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6678 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6678
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6678

-- TBE-OP-6718 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6718 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6718
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6718

-- TBE-OP-6744 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6744 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6744
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6744

-- TBE-OP-6745 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6745 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6745
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6745

-- TBE-OP-6780 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6780 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6780
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6780

-- TBE-OP-7069 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7069 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7069
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone.op7069

-- TBE-OP-7081 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7081 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7081
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7081

-- TBE-OP-7230 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7230 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7230
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7230

-- TBE-OP-7252 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7252 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7252
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7252

-- TBE-OP-7333 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7333 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7333
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7333

-- TBE-OP-7353 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7353 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7353
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7353

-- TBE-OP-7402 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7402 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7402
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts.op7402

-- TBE-OP-7494 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7494 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7494
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7494

-- TBE-OP-7517 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7517 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7517
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7517

-- TBE-OP-7562 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7562 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7562
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op7562

-- TBE-OP-7573 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7573 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7573
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7573

-- TBE-OP-7599 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7599 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7599
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op7599

-- TBE-OP-7685 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7685 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7685
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7685

-- TBE-OP-7942 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7942 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7942
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7942

-- TBE-OP-7977 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7977 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt.op7977
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt.op7977

-- TBE-OP-8290 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8290 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Crowded.op8290
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Crowded.op8290

-- TBE-OP-8454 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8454 := TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved8454
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved8454

-- TBE-OP-8610 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8610 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8610
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8610

-- TBE-OP-8845 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8845 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8845
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8845

-- TBE-OP-9134 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9134 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op9134
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op9134

-- TBE-OP-9181 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9181 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op9181
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op9181

-- TBE-OP-9274 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9274 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op9274
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op9274

-- TBE-OP-9444 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9444 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9444
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op9444

-- TBE-OP-9583 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9583 := TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet.op9583
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet.op9583

-- TBE-OP-9683 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9683 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt.op9683
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt.op9683

-- TBE-OP-9871 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9871 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9871
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9871

-- TBE-OP-9893 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9893 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9893
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9893
