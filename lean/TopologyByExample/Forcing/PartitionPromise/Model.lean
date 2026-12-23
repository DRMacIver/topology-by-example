/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionPromise.Avoid
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.LargePower.Ground
import TopologyByExample.Forcing.PartitionForcing.Cardinals
import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.PartitionForcing.SouslinLimit
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Splitting

/-!
# No partition into `ℵ₁` closed sets with `2^ℵ₁ > 𝔠`

Start with a model of CH with a Souslin tree and `2^ℵ₁ > ℵ₂`, and iterate the forcing with promises
`ω₂` times with countable support. In the result `𝔡 = non(ℳ) = ℵ₁` and `𝔠 = ℵ₂ < 2^ℵ₁`, the Souslin
tree survives, and Cantor space has no partition into `ℵ₁` closed sets. The usual iteration with
bookkeeping handles only `ℵ₂` families. Here every family is dealt with by genericity.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionForcing ProperIteration PartitionPromise

/-- A model with a Souslin tree in which `𝔡 = non(ℳ) = ℵ₁`, `𝔠 = ℵ₂ < 2^ℵ₁`, and Cantor space has
no partition into `ℵ₁` closed sets. -/
theorem PartitionPromise.exists_ctm_noPartition_large_power :
    ∃ N : CTM.{u}, ExistsBinarySouslinTreeIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      ¬ PowerAleph1EqContinuumIn N.carrier ∧ DominatingNumberEqAleph1In N.carrier ∧
      MeagreUniformityEqAleph1In N.carrier ∧ ¬ ClosedPartitionIn N.carrier := by
  obtain ⟨M, hCH, ⟨T, hT, hTS⟩, hp⟩ := exists_ctm_ch_large_power.{u}
  have hκ := aleph2In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  let S := promiseSpec M hκ ho
  have hs {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies S Φ) (γ)
      (hγ : γ ∈ aleph2In M.carrier) (K)
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K) :
      Φ (M.extend _ hK) ((csIterStageQ M S hγ).eval hK) :=
    h γ hγ _ rfl _ (csIterStageQ_QP _ hγ) (csIterStageQ_Qle _ hγ) (csIterStageQ_Qone _ hγ) K hK
  have hAll : AllPic S := hs (supplies_promise_isPicIn M hκ ho)
  have hFD := hs (supplies_promise_finitelyDecisive M hκ ho)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M S (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  have hsub := subset_genericExtension _ hG.one_mem
  have h1 := ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  have hsl := slalom_iteration hFD _ (ZFSet.mem_insert _ _) G hG
  exact ⟨M.extend _ hG, ⟨T, hsub hT, souslin_iteration hFD hT hTS _ (ZFSet.mem_insert _ _) G hG⟩,
    hAll.continuumEqAleph2In hCH hG fun α hα ↦ ⟨α, hα, fun _ h ↦ h, fun hβ K hK ↦
      hs (supplies_promise_addsReal M hκ ho) α hβ K hK⟩,
    hAll.not_powerAleph1EqContinuumIn hCH hG hp, hsl.dominatingNumberEqAleph1In hsub hCH h1,
    hsl.meagreUniformityEqAleph1In hsub hCH h1, not_closedPartitionIn_of_avoiding
      ((promiseStages_promiseSpec hκ ho).avoiding hCH hAll hG)⟩

namespace UniverseProfile

/-- `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = non(ℳ) = ℵ₁` with `2^ℵ₁ > 𝔠 > ℵ₁`, and Cantor space is not a union of
`ℵ₁` disjoint nonempty closed sets. -/
theorem realised_noPartition_power :
    (withTree true true false false false false false false).Realised.{u} := by
  obtain ⟨N, hT, hc, hp, hd, hn, hP⟩ := exists_ctm_noPartition_large_power.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hs := dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hd
  have hcov := dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  refine realised_of_power N ?_ hT
  constructor <;> simp [withTree, *]

end UniverseProfile

end TopologyByExample.Forcing
