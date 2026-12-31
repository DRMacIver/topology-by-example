/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Stage
public import TopologyByExample.Forcing.PointChains.Fusion
import TopologyByExample.Forcing.HitSystems.SmallTree
import TopologyByExample.Forcing.NoNewReals.Main

/-!
# The point-family iteration

At limit stages select orders for individual point families. At all
other stages use the tree poset with codes. The iteration has small
conditions and adds no countable subsets of old sets. Its last model
satisfies CH and Souslin's hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel ProperIteration NoNewReals PartitionForcing.SmallTrees

variable {b : ZFSet.{u}} {M : CTM.{u}} (hb : b ∈ M.carrier)

/-- The iteration with the list `b` of names for point families. -/
@[expose] def iteration : CSIterSpec M (aleph2In M.carrier) :=
  limitMix (pointChoice M hb).orders.spec (smallTreeSpec M)

theorem pic : AllPic (iteration hb) :=
  allPic_mix (limits_mem aleph2In_mem) ((eligible hb).mono fun _ _ h ↦ h.proper.1)
    (isBackdrop_smallTree M).pic

theorem small_conditions (hCH : CHIn M.carrier) :
    ∀ α (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
      (csIterPoset M (iteration hb) hα).P ⊆ PartitionForcing.Small M.carrier :=
  Iterand.small_conditions_of_stage _ ((pic hb).aleph2CC hCH)
    (.mix (limits_mem aleph2In_mem) (pointChoice M hb).orders.names_small (smallTree_small M))

/-- No countable subsets of old sets are added at any stage. -/
theorem noNew_iteration {α : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    NoNew (csIterPoset M (iteration hb) hα) :=
  noNew _ (limits_mem aleph2In_mem) (fun _ h ↦ (ZFSet.mem_sep.mp h).2)
    (fun _ _ _ _ ↦ rfl) (eligible hb) (pic hb).proper α hα

/-- The last model retains CH and has no Souslin trees. -/
theorem last_model (hCH : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (iteration hb) (ZFSet.mem_insert _ _)) G) :
    CHIn (M.extend _ hG).carrier ∧ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
  ⟨(noNew_iteration hb _).chIn hG (aleph1_stage (pic hb).proper _ hG) hCH,
    not_existsBinarySouslinTreeIn_of_smallTree (pic hb) hCH (fun _ ↦ cofinally_limitMix) hG⟩

end TopologyByExample.Forcing.PointProduct.Single
