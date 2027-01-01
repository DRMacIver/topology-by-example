/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestSystems.ForestMix
public import TopologyByExample.Forcing.LadderRows.General
public import TopologyByExample.Forcing.JointProfiles.Values
public import TopologyByExample.Forcing.PartitionPromise.Uniformity
public import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cardinal characteristics of the ladder and forest iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel CccPrecaliber PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R p q h E F a b x y : ZFSet.{u}} {j : ℕ}

open ProperIteration ProperPreservation RowHitting UniverseProfile LadderPoset
  PartitionForcing.Different PartitionPromise Approximation

variable {M : CTM.{u}} {L : ZFSet.{u}} {A F : CSIterSpec M (aleph2In M.carrier)}
  {G : Set ZFSet.{u}}

/-- The wide tree iterand for an iteration of length `ω₂`. -/
noncomputable abbrev wideAt (M : CTM.{u}) := wideSpec M aleph2In_mem isOrdinal_aleph2In

/-- The promise iterand for an iteration of length `ω₂`. -/
noncomputable abbrev promiseAt (M : CTM.{u}) := promiseSpec M aleph2In_mem isOrdinal_aleph2In

/-- Promises at the limit stages exclude partitions of Cantor space into
`ℵ₁` nonempty closed sets. -/
theorem forestMix_noPartition (D : System M.carrier E L)
    (ha : CHStages (forestMix D (promiseAt M) (wideAt M) F))
    (hg : IsGeneric (csIterPoset M (forestMix D (promiseAt M) (wideAt M) F)
      (ZFSet.mem_insert _ _)) G) :
    ¬ ClosedPartitionIn (M.extend _ hg).carrier :=
  BoundedQSet.not_closedPartitionIn_of_avoiding
    ((promiseStages_limitMix _ _ _ _).avoiding_of_chStages ha hg)

/-- The bounding steps give a dominating family of size `ℵ₁`, and the wide tree stages
make every set of `ℵ₁` reals meagre. -/
theorem forestMix_values (D : System M.carrier E L) (hCH : CHIn M.carrier)
    (ha : CHStages (forestMix D A (wideAt M) F))
    (hg : IsGeneric (csIterPoset M (forestMix D A (wideAt M) F)
      (ZFSet.mem_insert _ _)) G)
    (hb : Bounding M.carrier (M.extend _ hg).carrier) {P : Bool}
    (hP : P ↔ ClosedPartitionIn (M.extend _ hg).carrier) :
    InvariantValues (M.extend _ hg).carrier true false false false true false P :=
  .of_dominating (hb.dominatingNumberEqAleph1In (subset_genericExtension _ hg.one_mem)
    hCH (iter_aleph1 ha.proper (ZFSet.mem_insert _ _) hg))
    (iff_of_true rfl (ha.not_meagreUniformity hg
      (supplies_wide_makesMeagre M _ _).cofinally_nonlimit)) hP

assert_standard_axioms forestMix_noPartition
assert_standard_axioms forestMix_values

end TopologyByExample.Forcing.CompactLSpaces
