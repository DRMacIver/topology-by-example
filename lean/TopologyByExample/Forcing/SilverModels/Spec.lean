/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.ProperPreservation.Iterate
public import TopologyByExample.Forcing.SilverModels.SplittingReal
public import TopologyByExample.Forcing.SouslinFree.Countable.Iterand
import TopologyByExample.Forcing.PartitionPromise.Rows

/-!
# The iterand of Silver forcing

* `silverSpec`: the iteration of Silver forcing of length `ω₂`.
* `supplies_silver`: the iterand is Silver forcing. So it is finitely decisive, gives bounding
  extensions, preserves Souslin trees and rows, has the Laver property, and splits the infinite sets
  of the preceding model.
* `silverSpec_small`: the names of the conditions are small.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Silver

open TransitiveModel ProperIteration ProperPreservation PartitionForcing
open PartitionForcing.Different PartitionPromise RowHitting

variable (M : CTM.{u})

/-- The iteration of Silver forcing. -/
@[expose] noncomputable def silverSpec : CSIterSpec M (aleph2In M.carrier) :=
  (silverBounded M).spec aleph2In_mem isOrdinal_aleph2In

variable {M}

/-- The iterand is Silver forcing. -/
theorem supplies_silver : Supplies (silverSpec M) fun N Q ↦
    ∃ h : M.carrier ⊆ N.carrier, Q = silver h :=
  (silverBounded M).supplies_spec _ _

/-- The iterand is finitely decisive. -/
theorem supplies_silver_finitelyDecisive :
    Supplies (silverSpec M) fun N Q ↦ FinitelyDecisive N.carrier Q :=
  supplies_silver.mono fun _ _ ⟨h, he⟩ ↦ he ▸ silver_finitelyDecisive h

/-- The iterand satisfies the isomorphism condition. -/
theorem supplies_silver_isPicIn : Supplies (silverSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_silver.mono fun _ _ ⟨h, he⟩ ↦ he ▸ isPicIn_silver h

/-- The iterand gives bounding extensions. -/
theorem supplies_silver_givesBounding : Supplies (silverSpec M) GivesBounding :=
  supplies_silver_finitelyDecisive.mono fun _ _ ↦ givesBounding_of_finitelyDecisive

/-- The iterand preserves Souslin trees. -/
theorem supplies_silver_preservesSouslin : Supplies (silverSpec M) PreservesSouslin :=
  supplies_silver_finitelyDecisive.mono fun _ _ ↦ preservesSouslin_of_finitelyDecisive

/-- The iterand preserves indexed rows, hence also ordinary rows. -/
theorem supplies_silver_indexedRows :
    Supplies (silverSpec M) fun N Q ↦ IndexedRows.RowPreserving N.carrier Q :=
  supplies_silver_finitelyDecisive.mono fun _ _ h ↦
    IndexedRows.rowPreserving_of_meetsTraces (meetsTraces_of_finitelyDecisive h)

/-- The iterand is row preserving. -/
theorem supplies_silver_rowPreserving :
    Supplies (silverSpec M) fun N Q ↦ RowPreserving N.carrier Q :=
  supplies_silver_indexedRows.mono fun _ _ ↦ RowPreserving.of_indexed

/-- The iterand has the Laver property. -/
theorem supplies_silver_hasLaverProperty :
    Supplies (silverSpec M) fun _ Q ↦ HasLaverProperty Q :=
  supplies_silver_finitelyDecisive.mono fun _ _ ↦ hasLaverProperty_of_finitelyDecisive

/-- The iterand splits the infinite sets of the previous model. -/
theorem supplies_silver_addsSplitting : Supplies (silverSpec M) AddsSplitting :=
  supplies_silver.mono fun _ _ ⟨h, he⟩ ↦ he ▸ addsSplitting_silver h

/-- The names of the conditions are small. -/
theorem silverSpec_small : Iterand.HasSmallNames (silverSpec M) :=
  (silverBounded M).spec_small

end TopologyByExample.Forcing.Silver
