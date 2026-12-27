/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LSpaces.SphereProjection
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.Connectedness

/-!
# Topology of Filippov's resolved sphere

Hereditary Lindelöfness and local path connectedness descend along the quotient. The
quotient and the original projection jointly embed the resolved disk into a product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology OnePoint Cardinal TopologicalSpace

namespace TopologyByExample.FilippovSphere

open FilippovDiskConstructions

variable (h : continuum.{0} = aleph 1)

theorem hereditarilyLindelofSpace : HereditarilyLindelofSpace (Space h) := by
  have : HereditarilyLindelofSpace (FilippovSet (luzinSet h)) :=
    hereditarilyLindelofSpace_filippovSet h
  have q := quotientMap h
  refine ⟨fun U _ ↦ ?_⟩
  rw [← image_preimage_eq U q.surjective]
  exact (HereditarilyLindelofSpace.isLindelof _).image q.continuous

theorem perfectlyNormalSpace : PerfectlyNormalSpace (Space h) := by
  have : T2Space (Space h) := t2Space h
  have : HereditarilyLindelofSpace (Space h) := hereditarilyLindelofSpace h
  exact perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

theorem pathConnectedSpace : PathConnectedSpace (Space h) := by
  have : PathConnectedSpace (FilippovSet (luzinSet h)) := pathConnectedSpace_filippovSet h
  exact (quotientMap h).surjective.pathConnectedSpace (quotientMap h).continuous

theorem pathPreconnectedSpace : PathPreconnectedSpace (Space h) := by
  have := pathConnectedSpace h
  infer_instance

theorem locallyPathConnectedSpace : LocallyPathConnectedSpace (Space h) := by
  have : LocallyPathConnectedSpace (FilippovSet (luzinSet h)) :=
    locallyPathConnectedSpace_filippovSet h
  exact (quotientMap h).locallyPathConnectedSpace

theorem locallyConnectedSpace : LocallyConnectedSpace (Space h) := by
  have := locallyPathConnectedSpace h
  infer_instance

theorem not_secondCountableTopology : ¬SecondCountableTopology (Space h) := by
  intro hsc
  have : T2Space (Space h) := t2Space h
  have : CompactSpace (FilippovSet (luzinSet h)) := compactSpace_filippovSet _
  have he : IsClosedEmbedding (fun x ↦ (collapse (inside h) x, proj x)) := by
    refine ((quotientMap h).continuous.prodMk continuous_proj).isClosedEmbedding ?_
    intro x y e
    have ep : proj x = proj y := congrArg Prod.snd e
    by_cases hx : proj x ∈ disk
    · have hy : proj y ∈ disk := ep ▸ hx
      have eq : collapse (inside h) x = collapse (inside h) y := congrArg Prod.fst e
      rw [collapse_mem (⟨x, hx⟩ : inside h), collapse_mem (⟨y, hy⟩ : inside h)] at eq
      exact congrArg Subtype.val (OnePoint.coe_injective eq)
    · exact eq_of_proj_eq_of_notMem ep (fun hz ↦ hx (luzinSet_subset_ball h hz))
  exact not_secondCountable_filippovSet (luzinSet_subset_ball h)
    (luzinSet_not_countable h) he.isEmbedding.secondCountableTopology

theorem not_metrizableSpace : ¬MetrizableSpace (Space h) := by
  intro hm
  let := TopologicalSpace.metrizableSpaceMetric (Space h)
  exact not_secondCountableTopology h inferInstance

end TopologyByExample.FilippovSphere
