/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Category
public import TopologyByExample.Forcing.PointKept.Stage
public import TopologyByExample.Forcing.ProperIteration.Stages
import TopologyByExample.Forcing.SuppliedRates.Large

/-!
# Preserving the covering number by avoiding narrow lists

Start with CH and the ground points chosen by recursion. The test systems of these
points satisfy the hypotheses of the preservation theorem for countable support
iterations. Thus every new real lies on a nowhere dense tree coded in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PointKept

open TransitiveModel PartitionForcing PartitionTight CreatureQSet ProperIteration RandomPoint

/-- Proper iterands preserving points for the lengths `k` of the good-families forcing
keep the covering number for meagre sets small. -/
theorem meagreCovering_of_steps {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)}
    (hCH : CHIn M.carrier) (hp : CSIterAllProper M S)
    (hstep : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      StepsFor Num.k (M.extend _ hK) ((csIterStageQ M S hγ).eval hK))
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  have h0 := empty_mem M.carrier
  obtain ⟨l, hl, -, h1, -, hlarge⟩ := SuppliedRates.exists_large_power S h0 h0
  obtain ⟨ι, r, U, h⟩ := RandomGuess.exists_isGround hCH
  obtain ⟨F, a₀, z₁, hF⟩ := exists_family h
  refine meagreCovering_of_supplied h (subset_genericExtension _ hG.one_mem)
    (iter_aleph1 hp _ hG).symm (SuppliedRates.suppliedR_iterate hF hp lineParam_mem hl
      (fun γ hγ K hK ↦ (hlarge γ (ZFSet.mem_insert_of_mem _ hγ) K hK).1.1)
      (fun γ hγ K hK _ _ hT ↦ ?_) _ hG)
  obtain ⟨δ, hδ, rfl⟩ := hT
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  exact @hstep γ hγ K hK l (hsub hl) (hlarge γ _ K hK).1
    ((iter_aleph1 hp _ hK).symm ▸ h1) _ (hsub (h.ptY_mem hδ))

end TopologyByExample.Forcing.PointKept
