/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.TowerFamilyModels
public import TopologyByExample.Forcing.DenseChains.Extension
public import TopologyByExample.Forcing.TreeNormality.Extension
import TopologyByExample.Forcing.Souslin.TreeSize
import TopologyByExample.Forcing.SouslinExtension.Cardinals

/-!
# Chains and tower families after adding a branch

The branch extension adds no reals. The two cardinal hypotheses used to keep the ground
tower family also let us meet every list of dense families by a chain in the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DenseChain

open TransitiveModel TowerFamily

/-- A branch through a Souslin tree over a model of `𝔱 = 𝔠 = ℵ₂` gives both principles
about chains of subsets of the natural numbers. -/
theorem of_treeExtension {M N : CTM.{u}} (h : TreeExtension M N)
    (ht : TowerNumberEqContinuumIn M.carrier) (hc : ContinuumEqAleph2In M.carrier) :
    LargeTowerFamilyIn N.carrier ∧ PrincipleIn N.carrier := by
  refine ⟨h.treeStep.keepsCardinals.largeTowerFamilyIn ht
    (continuumEqAleph2In_implies_not_chIn hc) (h.continuumEqAleph2In hc).2, ?_⟩
  cases h with
  | mk hS hT hG =>
    exact principleIn_extend M _ hG ht hc
      (hasInjectionIn_trans hS aleph1In_mem aleph2In_mem (hT.hasInjectionIn_aleph1 hS)
        (hasInjectionIn_of_subset aleph1In_mem
          (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)))
      (souslinTree_powersetIn_omega_eq M hS hT hG)

end TopologyByExample.Forcing.DenseChain
