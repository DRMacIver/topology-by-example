/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PathBlockExtension
public import TopologyByExample.Spaces.DyadicTip
import TopologyByExample.Theorems.CWComplexExclusionsBase

/-!
# One-point Fréchet–Urysohn extensions of two step function quotients

The first example retains torsion in the fundamental group. The second
retains a second homology group which is torsion-free of rank one and
not finitely generated. Both have dimension at most one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample

open PathBlockExtension

namespace InducedBlocks

attribute [local instance] StepInduced.metrizable StepInduced.secondCountable
  StepInduced.pathConnected StepInduced.nontrivial StepInduced.locallyConnected
  StepInduced.countableDimensional StepInduced.aspherical StepInduced.acyclic
  StepInduced.finitelyGeneratedFundamentalGroup

/-- The extension of the induced step quotient. -/
abbrev Space := Extension StepInduced.Space

theorem t1 : T1Space Space := inferInstance

theorem frechet : FrechetUrysohnSpace Space := frechetUrysohn _

theorem connected : PreconnectedSpace Space := PathBlockExtension.connected _

theorem locallyConnected : LocallyConnectedSpace Space := PathBlockExtension.locallyConnected _

theorem dimension : DimAtMostOneSpace Space := PathBlockExtension.dimension _

theorem countableDimensional : CountableDimensionalSpace Space :=
  PathBlockExtension.countableDimensional _

theorem metacompact : MetacompactSpace Space := PathBlockExtension.metacompact _

theorem aspherical : AsphericalSpace Space := PathBlockExtension.aspherical _

theorem fgFundamentalGroup : FinitelyGeneratedFundamentalGroupSpace Space :=
  BlockTip.fgFundamentalGroup (colour _) (separate _)

theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space :=
  fun _ ↦ StepInduced.not_torsionFreeFundamentalGroup (torsion StepInduced.Space)

theorem fgHomology : FinitelyGeneratedHomologySpace Space := by
  have := CWComplexes.acyclic_finitelyGeneratedHomology (X := StepInduced.Space)
  exact BlockTip.fgHomology (colour _) (separate _)

theorem trivialFirst : TrivialFirstHomologySpace Space := by
  have := CWComplexes.acyclic_trivialFirstHomology (X := StepInduced.Space)
  exact BlockTip.trivialFirst (colour _) (separate _)

theorem torsionFreeHomology : TorsionFreeHomologySpace Space := by
  have := CWComplexes.acyclic_torsionFreeHomology (X := StepInduced.Space)
  exact BlockTip.torsionFreeHomology (colour _) (separate _)

end InducedBlocks

namespace DyadicBlocks

attribute [local instance] StepDyadic.metrizable StepDyadic.secondCountable
  StepDyadic.pathConnected StepDyadic.nontrivial StepDyadic.locallyConnected
  StepDyadic.countableDimensional StepDyadic.aspherical StepDyadic.trivialFirst
  StepDyadic.torsionFreeHomology StepDyadic.finitelyGeneratedFundamentalGroup
  StepDyadic.torsionFreeFundamentalGroup

/-- The extension of the dyadic step quotient. -/
abbrev Space := Extension StepDyadic.Space

theorem t1 : T1Space Space := inferInstance

theorem frechet : FrechetUrysohnSpace Space := frechetUrysohn _

theorem connected : PreconnectedSpace Space := PathBlockExtension.connected _

theorem locallyConnected : LocallyConnectedSpace Space := PathBlockExtension.locallyConnected _

theorem dimension : DimAtMostOneSpace Space := PathBlockExtension.dimension _

theorem countableDimensional : CountableDimensionalSpace Space :=
  PathBlockExtension.countableDimensional _

theorem metacompact : MetacompactSpace Space := PathBlockExtension.metacompact _

theorem aspherical : AsphericalSpace Space := PathBlockExtension.aspherical _

theorem fgFundamentalGroup : FinitelyGeneratedFundamentalGroupSpace Space :=
  BlockTip.fgFundamentalGroup (colour _) (separate _)

theorem torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace Space :=
  BlockTip.torsionFreeFundamentalGroup (colour _) (separate _)

theorem trivialFirst : TrivialFirstHomologySpace Space :=
  BlockTip.trivialFirst (colour _) (separate _)

theorem torsionFreeHomology : TorsionFreeHomologySpace Space :=
  BlockTip.torsionFreeHomology (colour _) (separate _)

theorem infinite : ¬ FinitelyGeneratedHomologySpace Space :=
  BlockTip.not_fgHomology (colour _) (separate _) StepDyadic.infinite

theorem finiteRational : IndependentProjection.FiniteRationalHomology Space :=
  IndependentProjection.exists_hasEuler_iff.mp
    ⟨3, BlockTip.euler_add_one (colour _) (separate _)
      (DyadicLabels.euler StepDyadic.fundamentalGroup)⟩

end DyadicBlocks

end TopologyByExample
