/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Forcing.Bridge.Basic
import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.CompactOpenQuestions
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.FrontierMined.Domains
import TopologyByExample.OpenProblems.FrontierMined.NamedABC
import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.FrontierMined.Questions
import TopologyByExample.OpenProblems.GeneralAndOrdered
import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedRefutedByImplications
import TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval
import TopologyByExample.OpenProblems.Solutions.IncidenceProfiles
import TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.Cases
import TopologyByExample.OpenProblems.Solutions.PerfectNormalSequences
import TopologyByExample.OpenProblems.Solutions.RigidDispersion
import TopologyByExample.OpenProblems.Solutions.SeparableProfiles
import TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaCases
import TopologyByExample.OpenProblems.Solutions.TbeOp0659
import TopologyByExample.OpenProblems.Solutions.TbeOp0879
import TopologyByExample.OpenProblems.Solutions.TbeOp0912
import TopologyByExample.OpenProblems.Solutions.TbeOp1171
import TopologyByExample.OpenProblems.Solutions.TbeOp1438
import TopologyByExample.OpenProblems.Solutions.TbeOp1580
import TopologyByExample.OpenProblems.Solutions.TbeOp1608
import TopologyByExample.OpenProblems.Solutions.TbeOp2456
import TopologyByExample.OpenProblems.Solutions.TbeOp2546
import TopologyByExample.OpenProblems.Solutions.TbeOp2682
import TopologyByExample.OpenProblems.Solutions.TbeOp3455
import TopologyByExample.OpenProblems.Solutions.TbeOp4553
import TopologyByExample.OpenProblems.Solutions.TbeOp4696
import TopologyByExample.OpenProblems.Solutions.TbeOp4890
import TopologyByExample.OpenProblems.Solutions.TbeOp5139
import TopologyByExample.OpenProblems.Solutions.TbeOp5198
import TopologyByExample.OpenProblems.Solutions.TbeOp5213
import TopologyByExample.OpenProblems.Solutions.TbeOp5216
import TopologyByExample.OpenProblems.Solutions.TbeOp5319
import TopologyByExample.OpenProblems.Solutions.TbeOp5333
import TopologyByExample.OpenProblems.Solutions.TbeOp5374
import TopologyByExample.OpenProblems.Solutions.TbeOp5533
import TopologyByExample.OpenProblems.Solutions.TbeOp5566
import TopologyByExample.OpenProblems.Solutions.TbeOp5998
import TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree
import TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Paths
import TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single
import TopologyByExample.OpenProblems.Solutions.TbeOp6663
import TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup
import TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational
import TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
import TopologyByExample.OpenProblems.Solutions.TbeOp6683
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded
import TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included
import TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaBouquetFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists
import TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts
import TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
import TopologyByExample.OpenProblems.TopologicalGroups
import TopologyByExample.Spaces.DuncanSpace
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open-problem solution records against their statements (shard 55)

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

-- TBE-OP-0659 (disproved)
example : ¬ TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1.At536TychonoffClosedImageOfGroup := TopologyByExample.OpenProblems.Solutions.TbeOp0659.not_at536TychonoffClosedImageOfGroup
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0659.not_at536TychonoffClosedImageOfGroup

-- TBE-OP-0879 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit2Ch38To55.PestovDiscreteUnitaryHilbertFixedPointMetricCompacta) ∨ (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.PestovDiscreteUnitaryHilbertFixedPointMetricCompacta) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit2Ch38To55.PestovDiscreteUnitaryHilbertFixedPointMetricCompacta)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit2Ch38To55.PestovDiscreteUnitaryHilbertFixedPointMetricCompacta))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.PestovUnitary.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.PestovUnitary.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.PestovUnitary.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.PestovUnitary.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PestovUnitary.proved

-- TBE-OP-0912 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.HoustonAndNadlerContinua.BellamyWeaklyChainableUniquelyArcwiseConnectedFpp) ∨ (¬ TopologyByExample.OpenProblems.HoustonAndNadlerContinua.BellamyWeaklyChainableUniquelyArcwiseConnectedFpp) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.HoustonAndNadlerContinua.BellamyWeaklyChainableUniquelyArcwiseConnectedFpp)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.HoustonAndNadlerContinua.BellamyWeaklyChainableUniquelyArcwiseConnectedFpp))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0912.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp0912.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp0912.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp0912.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp0912.disproved

-- TBE-OP-10567 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10567 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10567
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op10567

-- TBE-OP-10679 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10679 := TopologyByExample.OpenProblems.Solutions.PerfectNormalSequences.op10679
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.PerfectNormalSequences.op10679

-- TBE-OP-10784 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10784 := TopologyByExample.OpenProblems.Solutions.TbeOp6663.op10784
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6663.op10784

-- TBE-OP-1171 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.RecentProgress2.TkacenkoCccGroupIsRFactorizable) ∨ (¬ TopologyByExample.OpenProblems.RecentProgress2.TkacenkoCccGroupIsRFactorizable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.RecentProgress2.TkacenkoCccGroupIsRFactorizable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.RecentProgress2.TkacenkoCccGroupIsRFactorizable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1171.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1171.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1171.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1171.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1171.disproved

-- TBE-OP-1438 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.QagtPartQ3.TkachukCpICofinallyPolishImpliesPseudocompact) ∨ (¬ TopologyByExample.OpenProblems.QagtPartQ3.TkachukCpICofinallyPolishImpliesPseudocompact) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.QagtPartQ3.TkachukCpICofinallyPolishImpliesPseudocompact)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.QagtPartQ3.TkachukCpICofinallyPolishImpliesPseudocompact))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1438.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1438.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1438.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1438.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1438.proved

-- TBE-OP-1580 (disproved)
example : ¬ TopologyByExample.OpenProblems.RecentProgress3Part1.SolvableCountablyCompactTotallyMinimalIsCompact := TopologyByExample.OpenProblems.Solutions.TbeOp1580.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1580.disproved

-- TBE-OP-1608 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.RogersContinuousPlaneDecompositionHereditarilyIndecomposable) ∨ (¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.RogersContinuousPlaneDecompositionHereditarilyIndecomposable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.RogersContinuousPlaneDecompositionHereditarilyIndecomposable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.RogersContinuousPlaneDecompositionHereditarilyIndecomposable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1608.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp1608.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp1608.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp1608.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp1608.disproved

-- TBE-OP-2456 (disproved)
example : ¬ TopologyByExample.OpenProblems.TopologicalGroups.MoscowCompactSeparatelyContinuousMaltsevIsMaltsev := TopologyByExample.OpenProblems.Solutions.TbeOp2456.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2456.disproved

-- TBE-OP-2546 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings2.ArhangelskiiS22ShapirovskiiDenseDensityBoundsPiWeight) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.ArhangelskiiS22ShapirovskiiDenseDensityBoundsPiWeight) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings2.ArhangelskiiS22ShapirovskiiDenseDensityBoundsPiWeight)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings2.ArhangelskiiS22ShapirovskiiDenseDensityBoundsPiWeight))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2546.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp2546.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp2546.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp2546.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2546.proved

-- TBE-OP-2682 (disproved)
example : ¬ TopologyByExample.OpenProblems.Opit2Ch01To17.OkunevLSigmaOmegaCompactMetricValuedUscImage := TopologyByExample.OpenProblems.Solutions.TbeOp2682.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp2682.disproved

-- TBE-OP-3455 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.GeneralAndOrdered.BennettLutzerFirstCountableMonotonicallyCompactLOTS) ∨ (¬ TopologyByExample.OpenProblems.GeneralAndOrdered.BennettLutzerFirstCountableMonotonicallyCompactLOTS) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.GeneralAndOrdered.BennettLutzerFirstCountableMonotonicallyCompactLOTS)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.GeneralAndOrdered.BennettLutzerFirstCountableMonotonicallyCompactLOTS))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3455.proved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp3455.proved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp3455.proved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp3455.proved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp3455.proved

-- TBE-OP-4553 (proved)
example : TopologyByExample.OpenProblems.QagtPartQ3.BeshimovUniversalNormalSpaceBoundedWeakDensity := TopologyByExample.OpenProblems.Solutions.TbeOp4553.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4553.proved

-- TBE-OP-4696 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlG39UniformLimitSemiConfluentOntoKelley) ∨ (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlG39UniformLimitSemiConfluentOntoKelley) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlG39UniformLimitSemiConfluentOntoKelley)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlG39UniformLimitSemiConfluentOntoKelley))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4696.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4696.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4696.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4696.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4696.disproved

-- TBE-OP-4875 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.DuncanSpaceZeroDimensional := TopologyByExample.DuncanSpace.not_zeroDimensionalSpace
assert_standard_axioms TopologyByExample.DuncanSpace.not_zeroDimensionalSpace

-- TBE-OP-4890 (literature_resolution)
set_option linter.unreachableTactic false in
set_option linter.unusedTactic false in
example :
    (TopologyByExample.OpenProblems.FrontierMined.NonHausdorffFrontierWellFilteredNonSoberFirstCountable) ∨ (¬ TopologyByExample.OpenProblems.FrontierMined.NonHausdorffFrontierWellFilteredNonSoberFirstCountable) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC TopologyByExample.OpenProblems.FrontierMined.NonHausdorffFrontierWellFilteredNonSoberFirstCountable)) ∨ (Nonempty (TopologyByExample.Forcing.IndependentOfZFC (¬ TopologyByExample.OpenProblems.FrontierMined.NonHausdorffFrontierWellFilteredNonSoberFirstCountable))) := by
  first
  | exact Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4890.disproved
  | exact Or.inr (Or.inl TopologyByExample.OpenProblems.Solutions.TbeOp4890.disproved)
  | exact Or.inr (Or.inr (Or.inl ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4890.disproved⟩))
  | exact Or.inr (Or.inr (Or.inr (⟨TopologyByExample.OpenProblems.Solutions.TbeOp4890.disproved⟩)))
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp4890.disproved

-- TBE-OP-5139 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.NonHausdorffDomainTheoryRowMUA4x021ScottAndCoreCompactAndCountableAndNotFHB176F0 := TopologyByExample.OpenProblems.Solutions.TbeOp5139.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5139.disproved

-- TBE-OP-5198 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA4x061NotCompletelyNormalAndZeroDimensionalAndFirstCoH34F989 := TopologyByExample.OpenProblems.Solutions.TbeOp5198.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5198.proved

-- TBE-OP-5213 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA7x082NotRegularAndNormalAndConnectedAndNotLindelofAnHEA97E4 := TopologyByExample.OpenProblems.Solutions.TbeOp5213.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5213.proved

-- TBE-OP-5216 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA6x085NormalAndConnectedAndNotPathConnectedAndLocallyH899754 := TopologyByExample.OpenProblems.Solutions.TbeOp5216.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5216.proved

-- TBE-OP-5319 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA8x205T1AndNormalAndNotConnectedAndNotTotallyDisconneH993ED7 := TopologyByExample.OpenProblems.Solutions.TbeOp5319.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5319.proved

-- TBE-OP-5333 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.OtherPropertiesRowMUA7x219T0AndCompletelyNormalAndLocallyPathConnectedAndHCF5FEB := TopologyByExample.OpenProblems.Solutions.TbeOp5333.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5333.proved

-- TBE-OP-5374 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PolishSpacesRowMUA3x019LocallyConnectedAndNotHasCountableDispersionSetAndH2B7D97 := TopologyByExample.OpenProblems.Solutions.TbeOp5374.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5374.proved

-- TBE-OP-5533 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.PartialMatchBaireMetricCHasAbelianHomeomorphismGroup := TopologyByExample.OpenProblems.Solutions.TbeOp5533.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5533.disproved

-- TBE-OP-5566 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.PartialMatchCompactComplementHasLocallyCompact := TopologyByExample.OpenProblems.Solutions.TbeOp5566.proved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5566.proved

-- TBE-OP-5998 (disproved)
example : ¬ TopologyByExample.OpenProblems.CompactOpenQuestions.CompactOpenGroupKuleszaSpace := TopologyByExample.OpenProblems.Solutions.TbeOp5998.disproved
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp5998.disproved

-- TBE-OP-6252 (proved)
example : TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00101110011100001001000 := TopologyByExample.OpenProblems.Solutions.IncidenceProfiles.op6252
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.IncidenceProfiles.op6252

-- TBE-OP-6269 (disproved)
example : ¬ TopologyByExample.OpenProblems.HomeomorphismProfiles.HomeomorphismProfile00001011101100001100100 := TopologyByExample.OpenProblems.Solutions.SeparableProfiles.op6269
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SeparableProfiles.op6269

-- TBE-OP-6690 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6690 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op6690
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op6690

-- TBE-OP-6733 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6733 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op6733
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op6733

-- TBE-OP-6871 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6871 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6871
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op6871

-- TBE-OP-6948 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6948 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op6948
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op6948

-- TBE-OP-6980 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6980 := TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op6980
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut.op6980

-- TBE-OP-7061 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7061 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7061
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op7061

-- TBE-OP-7080 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7080 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7080
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7080

-- TBE-OP-7105 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7105 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7105
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7105

-- TBE-OP-7191 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7191 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts.op7191
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts.op7191

-- TBE-OP-7200 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7200 := TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7200
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational.op7200

-- TBE-OP-7217 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7217 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Paths.op7217
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Paths.op7217

-- TBE-OP-7222 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7222 := TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7222
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup.op7222

-- TBE-OP-7227 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7227 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedRefutedByImplications.op7227
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedRefutedByImplications.op7227

-- TBE-OP-7298 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7298 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7298
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7298

-- TBE-OP-7325 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7325 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Paths.op7325
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Paths.op7325

-- TBE-OP-7383 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7383 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op7383
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included.op7383

-- TBE-OP-7502 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7502 := TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7502
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists.op7502

-- TBE-OP-7734 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7734 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7734
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op7734

-- TBE-OP-7819 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7819 := TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7819
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex.op7819

-- TBE-OP-7894 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7894 := TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7894
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.SigmaGroup.op7894

-- TBE-OP-8189 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8189 := TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op8189
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.op8189

-- TBE-OP-8219 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8219 := TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8219
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star.op8219

-- TBE-OP-8259 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8259 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8259
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8259

-- TBE-OP-8328 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8328 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8328
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8328

-- TBE-OP-8619 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8619 := TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op8619
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded.op8619

-- TBE-OP-8649 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8649 := TopologyByExample.OpenProblems.Solutions.KnasterBetaBouquetExamples.op8649
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.KnasterBetaBouquetExamples.op8649

-- TBE-OP-8795 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8795 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8795
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8795

-- TBE-OP-8817 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8817 := TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8817
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree.op8817

-- TBE-OP-8881 (disproved)
example : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8881 := TopologyByExample.OpenProblems.Solutions.TbeOp6683.op8881
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6683.op8881

-- TBE-OP-8890 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8890 := TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8890
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.RigidDispersion.op8890

-- TBE-OP-9137 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9137 := TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op9137
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single.op9137

-- TBE-OP-9506 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9506 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9506
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9506

-- TBE-OP-9559 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9559 := TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op9559
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval.op9559

-- TBE-OP-9627 (proved)
example : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9627 := TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9627
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant.op9627
