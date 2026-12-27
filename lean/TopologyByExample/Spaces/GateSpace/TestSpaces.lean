/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Consequences
public import TopologyByExample.Spaces.GateRigid.Paths
public import TopologyByExample.Theorems.UnstablePointWeakSources
public import TopologyByExample.Theorems.GateWeakObstruction
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Strong infinite dimension of both gate spaces

Avoidance over weakly infinite-dimensional spaces rules out proper
maps to such spaces from the puncture and every neighbourhood of the
apex. In particular each of the three spaces in the construction is
strongly infinite-dimensional.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.Gate

open scoped unitInterval NNReal

open GateSpace GateRigid UnstablePoint


/-- All maps from a source admitting compatible indices contract in the puncture. -/
theorem nullhomotopic_of_compatible {Y : Type*} [TopologicalSpace Y]
    (hc : HasCompatibleIndices Y) (f : C(Y, Puncture)) : f.Nullhomotopic := by
  let := metrizableSpaceMetric Model
  have := model_contractible
  have := puncture_nonempty
  exact (counterexample.1.cylinder_of_compatible_indices hc).nullhomotopic f

variable {Z : Type*} [TopologicalSpace Z] [WeaklyInfiniteDimensionalSpace Z]

/-- Every map from a paracompact weakly infinite-dimensional space contracts. -/
theorem nullhomotopic_of_weakDimension [ParacompactSpace Z] (f : C(Z, Puncture)) :
    f.Nullhomotopic :=
  nullhomotopic_of_compatible WeaklyInfiniteDimensionalSpace.hasCompatibleIndices f

/-- The puncture admits no proper map to any weakly infinite-dimensional space. -/
theorem puncture_no_proper_weakDimension (p : Puncture → Z) : ¬IsProperMap p :=
  fun hp ↦ puncture_not_contractible ((contractible_iff_id_nullhomotopic _).mpr
    (nullhomotopic_of_compatible (.of_proper_weaklyInfiniteDimensional hp)
      (ContinuousMap.id _)))

/-- No neighbourhood of the apex admits such a map either. -/
theorem no_proper_weakDimension_nhds {K : Set Model} (hk : K ∈ 𝓝 (apex projection))
    (p : K → Z) : ¬IsProperMap p := by
  let := metrizableSpaceMetric Model
  exact counterexample.1.no_proper_weaklyInfiniteDimensional_nhds not_instantPush hk p

/-- The puncture is strongly infinite-dimensional. -/
theorem puncture_not_weakDimension : ¬WeaklyInfiniteDimensionalSpace Puncture :=
  fun _ ↦ puncture_no_proper_weakDimension _ isProperMap_id

/-- The model is strongly infinite-dimensional. -/
theorem model_not_weakDimension : ¬WeaklyInfiniteDimensionalSpace Model := by
  let := metrizableSpaceMetric Model
  intro h
  exact not_instantPush (instantPush_iff_cylinder.mpr
    (counterexample.1.cylinder_of_compatible_indices
      WeaklyInfiniteDimensionalSpace.hasCompatibleIndices))


/-- The parameter space cannot map properly to a weakly infinite-dimensional
space, as it contains the product of rays as a closed subspace. -/
theorem rigid_no_proper_weakDimension (p : B → Z) : ¬IsProperMap p := by
  have h : IsClosedEmbedding sectionMap :=
    Function.LeftInverse.isClosedEmbedding projection_sectionMap projection.continuous
      sectionMap.continuous
  exact fun hp ↦ not_proper_to_weaklyInfiniteDimensional _ (hp.comp h.isProperMap)

/-- The rigid parameter space is strongly infinite-dimensional. -/
theorem rigid_not_weakDimension : ¬WeaklyInfiniteDimensionalSpace B :=
  fun _ ↦ rigid_no_proper_weakDimension _ isProperMap_id

/-- The rigid parameter space is separable and completely metrizable. -/
theorem rigid_complete : SeparableSpace B ∧ IsCompletelyMetrizableSpace B :=
  ⟨inferInstance, inferInstance⟩

/-- Every pair of parameters can be joined by a path. -/
theorem rigid_paths : PathPreconnectedSpace B :=
  ⟨GateRigid.pathConnectedSpace.joined⟩

/-- The canonical section distinguishes the constant zero and one parameters. -/
theorem rigid_nontrivial : Nontrivial B :=
  (show Function.LeftInverse projection sectionMap from projection_sectionMap).injective.nontrivial


/-- The model is separable and completely metrizable. -/
theorem model_complete : SeparableSpace Model ∧ IsCompletelyMetrizableSpace Model := by
  have := model_polish
  exact ⟨inferInstance, inferInstance⟩

/-- The puncture is separable and completely metrizable. -/
theorem puncture_complete : SeparableSpace Puncture ∧ IsCompletelyMetrizableSpace Puncture := by
  have := puncture_polish
  exact ⟨inferInstance, inferInstance⟩

/-- The lower tips remain distinct after puncturing. -/
theorem puncture_nontrivial : Nontrivial Puncture := by
  have := rigid_nontrivial
  have h : Function.LeftInverse (fun p : Puncture ↦ GateSpace.base p.val)
      (fun b ↦ (⟨tip projection b, tip_ne_apex _ _⟩ : Puncture)) :=
    base_tip projection
  exact h.injective.nontrivial

/-- The apex belongs to the model. -/
theorem model_nonempty : Nonempty Model := ⟨apex projection⟩

end TopologyByExample.Gate
