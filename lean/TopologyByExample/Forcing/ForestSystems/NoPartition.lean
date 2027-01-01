/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestSystems.ForestModel
public import TopologyByExample.Forcing.ForestSystems.ForestIterand
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A compact L-space with ladder uniformisation and no closed partition

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel TopologyByExample.Forcing.CompactLSpaces PartitionPromise Approximation

/-- At both sizes of the power of the first uncountable cardinal, there is a model
without Souslin trees or a partition of Cantor space into `ℵ₁` nonempty closed sets,
with ladder uniformisation and a compact L-space in that same model. -/
theorem realised_noPartition_uniformity_noTree_compactLSpace (power : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power false true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      CompactLSpaceIn N.carrier := by
  obtain ⟨M, hM, S, h, hs, -⟩ := exists_powerBase_groundNodes.{u}
  exact exists_forestMix_model hM.isGround h hs
    (ForestIterand.supplies_forestPoset aleph2In_mem isOrdinal_aleph2In)
    (supplies_promise_isPicIn M _ _) (supplies_promise_addsReal M _ _)
    (supplies_promise_givesBounding M _ _) (supplies_promise_keepsTight _ _) false
    (fun D ha _ hg ↦ iff_of_false Bool.false_ne_true (forestMix_noPartition D ha hg)) power

assert_standard_axioms realised_noPartition_uniformity_noTree_compactLSpace

end TopologyByExample.Forcing.UniverseProfile
