/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Avoid
import TopologyByExample.Forcing.Cardinals.SmallSubsets
import TopologyByExample.Forcing.Proper.AlephTwoChain

/-!
# The power set of `ω₁` after a mixed iteration

If a countable support iteration of length `ω₂` over a model of GCH has small conditions, proper
iterands and the `ℵ₂`-chain condition, then `2^ℵ₁ ≤ ℵ₂` in the last model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.Different

open TransitiveModel

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {S : CSIterSpec M (aleph2In M.carrier)}

/-- Under GCH in the ground model, `2^ℵ₁ ≤ ℵ₂` in the extension by an iteration with small
conditions and the `ℵ₂`-chain condition. -/
theorem powerset_aleph1_le (hGCH : GCHIn M.carrier) (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ Small M.carrier)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    HasInjectionIn (M.extend _ hG).carrier (powersetIn (M.extend _ hG).carrier
      (aleph1In (M.extend _ hG).carrier)) (aleph2In (M.extend _ hG).carrier) := by
  let P := csIterPoset M S (ZFSet.mem_insert _ _)
  let W := (M.extend P hG).carrier
  have hsub : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
  have hal := proper_and_aleph2CC_preserves_alephNat M P (csIter_isProper S hprop) hcc hG
  have e1 : aleph1In W = aleph1In M.carrier := hal 1
  have e2 : aleph2In W = aleph2In M.carrier := hal 2
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have hA := antichainsIn_mem P
  have hP2 : HasInjectionIn M.carrier P.P (aleph2In M.carrier) :=
    hasInjectionIn_trans P.P_mem small_mem h2 (hasInjectionIn_of_subset P.P_mem hPs)
      (small_card hGCH)
  have hA2 : HasInjectionIn M.carrier (antichainsIn M.carrier P) (aleph2In M.carrier) :=
    hasInjectionIn_aleph2_of_small_subsets_of_gch hGCH hA P.P_mem hP2
      (fun A hA ↦ let ⟨hAM, h⟩ := (mem_antichainsIn P).mp hA
        (mem_powersetIn P.P_mem).mpr ⟨hAM, h.1⟩)
      fun A hA ↦ let ⟨hAM, h⟩ := (mem_antichainsIn P).mp hA; hcc A hAM h
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_trans (funsIn_mem h1 hA) (funsIn_mem h1 h2) h2
    (hasInjectionIn_funsIn_of_codomain h1 hA h2 hA2)
    (hasInjectionIn_funsIn_aleph1_aleph2_of_gch hGCH)
  change HasInjectionIn W (powersetIn W (aleph1In W)) (aleph2In W)
  rw [e1, e2]
  exact hasInjectionIn_trans (powersetIn_mem (hsub h1)) (hsub (funsIn_mem h1 hA)) (hsub h2)
    (ccc_powersetIn_injects_funsIn_antichains M P hG h1) ⟨f, hsub hf, hfi⟩

end TopologyByExample.Forcing.PartitionForcing.Different
