/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Backdrop
public import TopologyByExample.Forcing.SilverModels.Spec
public import TopologyByExample.Forcing.SplittingTrees.Branch
public import TopologyByExample.Forcing.SplittingTrees.Preserving
import TopologyByExample.Forcing.CreatureTower.Assembly
import TopologyByExample.Forcing.SilverModels.FreeStages

/-!
# Splitting trees and Silver reals at the stages without a task

We define the iteration of forcing with splitting trees again with nice names, so that its
conditions are small. Together with Silver forcing it can be used at the stages without a task of an
iteration which adds an uncountable `Q`-set. Both posets are row preserving and preserve Souslin
trees.

* `splitSpec`: the iteration of forcing with splitting trees with nice names.
* `splitSilver`, `isBackdrop_splitSilver`: splitting trees at the stages of a set and Silver forcing
  at the others.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.SplittingTrees

open Forcing Forcing.TransitiveModel Forcing.ProperIteration Forcing.BoundedQSet
open Forcing.FilterMiller Forcing.PartitionForcing Forcing.PartitionForcing.Different
open Forcing.RowHitting
open Forcing.Silver TrivialGluing

variable {M : CTM.{u}} {T : ZFSet.{u}}

/-- The names of the conditions are small. -/
theorem splitSpec_small : Iterand.HasSmallNames (splitSpec M) :=
  (splitBounded M).spec_small

/-- The iteration which uses splitting trees at the stages in `T` and Silver forcing at the
others. -/
noncomputable abbrev splitSilver (hT : T ∈ M.carrier) : CSIterSpec M (aleph2In M.carrier) :=
  mix (splitSpec M) (silverSpec M) hT

/-- Splitting trees and Silver forcing can be used at the stages without a task. -/
theorem isBackdrop_splitSilver (hT : T ∈ M.carrier) : IsBackdrop (splitSilver hT) where
  pic := ProperIteration.supplies_mix hT
    (supplies_split.mono fun _ _ ⟨h, he⟩ ↦ he ▸ isPicIn_split h)
    (supplies_silver.mono fun _ _ ⟨h, he⟩ ↦ he ▸ isPicIn_silver h)
  bounding := ProperIteration.supplies_mix hT
    (supplies_split.mono fun _ _ ⟨h, he⟩ ↦ he ▸ givesBounding_split h)
    supplies_silver_givesBounding
  small := .mix _ splitSpec_small silverSpec_small

/-- Splitting trees and Silver forcing are row preserving. -/
theorem splitSilver_rowPreserving (hT : T ∈ M.carrier) :
    Supplies (splitSilver hT) fun N Q ↦ RowPreserving N.carrier Q :=
  ProperIteration.supplies_mix hT
    (supplies_split.mono fun _ _ ⟨h, he⟩ ↦ he ▸ rowPreserving_split h)
    (supplies_silver_finitelyDecisive.mono fun _ _ h ↦
      PartitionPromise.rowPreserving_of_finitelyDecisive h)

/-- Splitting trees and Silver forcing preserve Souslin trees. -/
theorem splitSilver_preservesSouslin (hT : T ∈ M.carrier) :
    Supplies (splitSilver hT) PreservesSouslin :=
  ProperIteration.supplies_mix hT
    (supplies_split.mono fun _ _ ⟨h, he⟩ ↦ he ▸ preservesSouslin_split h)
    supplies_silver_preservesSouslin

end TopologyByExample.SplittingTrees
