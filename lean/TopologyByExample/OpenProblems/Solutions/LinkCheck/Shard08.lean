/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.FrontierMined.NamedABC
import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.Solutions.ArithmeticBihomogeneity
import TopologyByExample.OpenProblems.Solutions.BingConeSolutions
import TopologyByExample.OpenProblems.Solutions.DimHereditary
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedRefutedByImplications
import TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact
import TopologyByExample.OpenProblems.Solutions.IncidenceSquares
import TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.Cases
import TopologyByExample.OpenProblems.Solutions.LargeRealcompact
import TopologyByExample.OpenProblems.Solutions.ProblemImplications
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact
import TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaCases
import TopologyByExample.OpenProblems.Solutions.TbeOp0110
import TopologyByExample.OpenProblems.Solutions.TbeOp0164
import TopologyByExample.OpenProblems.Solutions.TbeOp0221
import TopologyByExample.OpenProblems.Solutions.TbeOp0465
import TopologyByExample.OpenProblems.Solutions.TbeOp1089
import TopologyByExample.OpenProblems.Solutions.TbeOp1315
import TopologyByExample.OpenProblems.Solutions.TbeOp1672
import TopologyByExample.OpenProblems.Solutions.TbeOp1772
import TopologyByExample.OpenProblems.Solutions.TbeOp3999
import TopologyByExample.OpenProblems.Solutions.TbeOp4612
import TopologyByExample.OpenProblems.Solutions.TbeOp4659
import TopologyByExample.OpenProblems.Solutions.TbeOp4992
import TopologyByExample.OpenProblems.Solutions.TbeOp5214
import TopologyByExample.OpenProblems.Solutions.TbeOp5404
import TopologyByExample.OpenProblems.Solutions.TbeOp5479
import TopologyByExample.OpenProblems.Solutions.TbeOp5488
import TopologyByExample.OpenProblems.Solutions.TbeOp5494
import TopologyByExample.OpenProblems.Solutions.TbeOp5563
import TopologyByExample.OpenProblems.Solutions.TbeOp5565
import TopologyByExample.OpenProblems.Solutions.TbeOp5664
import TopologyByExample.OpenProblems.Solutions.TbeOp5686
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single
import TopologyByExample.OpenProblems.Solutions.TbeOp6663.PunctureCases
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6680
import TopologyByExample.OpenProblems.Solutions.TbeOp6680.Integers
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells
import TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi
import TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits
import TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles
import TopologyByExample.OpenProblems.SpmAndArxivSurveys
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 08)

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

-- TBE-OP-0110 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.JungFinitelySeparatedEqualsFinitelyContinuous) ∨ (¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.JungFinitelySeparatedEqualsFinitelyContinuous) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.JungFinitelySeparatedEqualsFinitelyContinuous)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.JungFinitelySeparatedEqualsFinitelyContinuous))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0110.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0110.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0110.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0110.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0110.disproved

-- TBE-OP-0164 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch38To55.GlasnerMegrelishviliAbelianGroupNotReflexivelyRepresentable) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.GlasnerMegrelishviliAbelianGroupNotReflexivelyRepresentable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch38To55.GlasnerMegrelishviliAbelianGroupNotReflexivelyRepresentable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.GlasnerMegrelishviliAbelianGroupNotReflexivelyRepresentable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0164.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0164.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0164.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0164.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0164.proved

-- TBE-OP-0221 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ3.ZhaoProductOfSoberDcposIsSober) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ3.ZhaoProductOfSoberDcposIsSober) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ3.ZhaoProductOfSoberDcposIsSober)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ3.ZhaoProductOfSoberDcposIsSober))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0221.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0221.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0221.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0221.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0221.disproved

-- TBE-OP-0465 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch38To55.SmirnovNontrivialTychonoffTrivialGCompactifications) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.SmirnovNontrivialTychonoffTrivialGCompactifications) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch38To55.SmirnovNontrivialTychonoffTrivialGCompactifications)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.SmirnovNontrivialTychonoffTrivialGCompactifications))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0465.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0465.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0465.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0465.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0465.proved

-- TBE-OP-10116 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10116 := TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved10116
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact.disproved10116

-- TBE-OP-10285 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10285 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op10285
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op10285

-- TBE-OP-10589 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10589 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10589
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op10589

-- TBE-OP-10686 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10686 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op10686
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op10686

-- TBE-OP-1089 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ3.TkachukNonmetrizableLocallyConvexDiscretelySelective) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ3.TkachukNonmetrizableLocallyConvexDiscretelySelective) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ3.TkachukNonmetrizableLocallyConvexDiscretelySelective)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ3.TkachukNonmetrizableLocallyConvexDiscretelySelective))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1089.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1089.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1089.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1089.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1089.proved

-- TBE-OP-1315 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.MauldinZeroDimPartialTwoPointSetExtendable) ∨ (¬ TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.MauldinZeroDimPartialTwoPointSetExtendable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.MauldinZeroDimPartialTwoPointSetExtendable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.MauldinZeroDimPartialTwoPointSetExtendable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1315.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1315.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1315.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1315.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1315.disproved

-- TBE-OP-1672 (disproved)
example : ¬ TopologyByExample.OpenProblems.RecentProgress2.ShchepinOpenMapLocallyConnectedContinuumOntoArcHasSection := TopologyByExample.OpenProblems.Solutions.TbeOp1672.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1672.disproved

-- TBE-OP-1772 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.SpmAndArxivSurveys.SpmChTotallyImperfectHurewiczOntoCantor) ∨ (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.SpmChTotallyImperfectHurewiczOntoCantor) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.SpmAndArxivSurveys.SpmChTotallyImperfectHurewiczOntoCantor)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.SpmAndArxivSurveys.SpmChTotallyImperfectHurewiczOntoCantor))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1772.ch_hurewicz_onto_cantor
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1772.ch_hurewicz_onto_cantor)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1772.ch_hurewicz_onto_cantor⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1772.ch_hurewicz_onto_cantor⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1772.ch_hurewicz_onto_cantor

-- TBE-OP-3890 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ2.TkachukScatteredSokolovCompactOmegaModMonotonicallySokolov := TopologyByExample.OpenProblems.Solutions.ProblemImplications.op3890
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ProblemImplications.op3890

-- TBE-OP-3999 (proved)
example : TopologyByExample.OpenProblems.HoustonAndNadlerContinua.LelekMonotoneRetractionDiskToCircleAlmostEverywhereValueContinuous := TopologyByExample.OpenProblems.Solutions.TbeOp3999.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3999.proved

-- TBE-OP-4612 (disproved)
example : ¬ TopologyByExample.OpenProblems.QagtPartQ1.GeorgiouMegaritisRelDimEqualsMinIntermediateDim := TopologyByExample.OpenProblems.Solutions.TbeOp4612.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4612.disproved

-- TBE-OP-4659 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouExistsZIsbellDistinctIsbell := TopologyByExample.OpenProblems.Solutions.TbeOp4659.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4659.proved

-- TBE-OP-4678 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch57To70.FedorchukGDeltaHereditaryWeakMC) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch57To70.FedorchukGDeltaHereditaryWeakMC) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch57To70.FedorchukGDeltaHereditaryWeakMC)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch57To70.FedorchukGDeltaHereditaryWeakMC))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.CoverTests.tbe_op_4678
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.CoverTests.tbe_op_4678)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.CoverTests.tbe_op_4678⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.CoverTests.tbe_op_4678⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.CoverTests.tbe_op_4678

-- TBE-OP-4992 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.CompactConnectedCwComplexesRowMUA2x031NotAbelianFundamentalGroupAndNotHomH26ACCB := TopologyByExample.OpenProblems.Solutions.TbeOp4992.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4992.proved

-- TBE-OP-5214 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA8x083ConnectedAndNotPathConnectedAndFirstCountableAnHFDF924 := TopologyByExample.OpenProblems.Solutions.TbeOp5214.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5214.proved

-- TBE-OP-5404 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x052ConnectedAndNotLocallyConnectedAndNotDimAtMostOneAHBEDAF2 := TopologyByExample.OpenProblems.Solutions.TbeOp5404.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5404.proved

-- TBE-OP-5479 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x128NotConnectedAndLocallyConnectedAndNowhereLocallyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5479.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5479.proved

-- TBE-OP-5488 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA4x137TotallyPathDisconnectedAndNotTotallyDisconnectedAnHCD7A06 := TopologyByExample.OpenProblems.Solutions.TbeOp5488.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5488.proved

-- TBE-OP-5494 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA6x143NotLocallyConnectedAndNotCompactAndLocallyCompactAHE5AC4C := TopologyByExample.OpenProblems.Solutions.TbeOp5494.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5494.proved

-- TBE-OP-5563 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchCompactClopenTransversalHasBihomogeneous := TopologyByExample.OpenProblems.Solutions.TbeOp5563.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5563.disproved

-- TBE-OP-5565 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchCompactComplementHasCoreCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5565.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5565.proved

-- TBE-OP-5647 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchKirchSpaceHasBihomogeneous := TopologyByExample.OpenProblems.Solutions.ArithmeticBihomogeneity.kirch
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ArithmeticBihomogeneity.kirch

-- TBE-OP-5664 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchMisraE0HasOpenOrbits := TopologyByExample.OpenProblems.Solutions.TbeOp5664.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5664.disproved

-- TBE-OP-5686 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchOmegaOneTailLongCircleHasSeparable := TopologyByExample.OpenProblems.Solutions.TbeOp5686.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5686.disproved

-- TBE-OP-6321 (disproved)
example : ¬ TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001111101100101100000 := TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles.op6321
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TotallySeparatedProfiles.op6321

-- TBE-OP-6415 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00101011001100001001000 := TopologyByExample.OpenProblems.Solutions.IncidenceSquares.op6415
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IncidenceSquares.op6415

-- TBE-OP-6567 (disproved)
example : ¬ TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001000000101001000000 := TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6567
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits.op6567

-- TBE-OP-6668 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6668 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6668
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6668

-- TBE-OP-6710 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6710 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6710
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op6710

-- TBE-OP-6786 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6786 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6786
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6786

-- TBE-OP-7062 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7062 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7062
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7062

-- TBE-OP-7164 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7164 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7164
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op7164

-- TBE-OP-7245 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7245 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7245
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7245

-- TBE-OP-7342 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7342 := TopologyByExample.OpenProblems.Solutions.BingCone.op7342
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.BingCone.op7342

-- TBE-OP-7400 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7400 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7400
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7400

-- TBE-OP-7462 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7462 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7462
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7462

-- TBE-OP-7475 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7475 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7475
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7475

-- TBE-OP-7510 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7510 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7510
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7510

-- TBE-OP-7548 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7548 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7548
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op7548

-- TBE-OP-7704 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7704 := TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells.op7704
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells.op7704

-- TBE-OP-7742 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7742 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7742
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7742

-- TBE-OP-7882 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7882 := TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op7882
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op7882

-- TBE-OP-7943 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7943 := TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7943
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6680.op7943

-- TBE-OP-8055 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8055 := TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op8055
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op8055

-- TBE-OP-8106 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8106 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op8106
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op8106

-- TBE-OP-8264 (independent)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8264)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8264))) := by
  first
  | exact Or.inl ⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact.independent8264⟩
  | exact Or.inr (⟨TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact.independent8264⟩)
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact.independent8264
example : True := (fun _ ↦ trivial) @TopologyByExample.Forcing.chIndependentOfZFC

-- TBE-OP-8570 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8570 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8570
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8570

-- TBE-OP-8585 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8585 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedRefutedByImplications.op8585
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedRefutedByImplications.op8585

-- TBE-OP-8607 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8607 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8607
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op8607

-- TBE-OP-8640 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8640 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8640
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8640

-- TBE-OP-8674 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8674 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op8674
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op8674

-- TBE-OP-8745 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8745 := TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op8745
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op8745

-- TBE-OP-8836 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8836 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op8836
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op8836

-- TBE-OP-8862 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8862 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8862
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8862

-- TBE-OP-9008 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9008 := TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op9008
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi.op9008

-- TBE-OP-9079 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9079 := TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op9079
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.LargeRealcompact.op9079

-- TBE-OP-9168 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9168 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op9168
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete.op9168

-- TBE-OP-9170 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9170 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9170
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op9170

-- TBE-OP-9379 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9379 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op9379
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric.op9379

-- TBE-OP-9405 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9405 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op9405
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op9405

-- TBE-OP-9434 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9434 := TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op9434
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op9434

-- TBE-OP-9477 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9477 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op9477
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op9477

-- TBE-OP-9672 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9672 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9672
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op9672

-- TBE-OP-9821 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9821 := TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op9821
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples.op9821

-- TBE-OP-9899 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9899 := TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component.op9899
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component.op9899
