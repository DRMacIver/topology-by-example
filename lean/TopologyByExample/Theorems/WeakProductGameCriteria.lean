/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductAxes
public import TopologyByExample.Theorems.WeakProductDirectSum
public import TopologyByExample.Theorems.WeakProductWStrategy
public import TopologyByExample.Theorems.WeakProductProximal

/-!
# Three factorwise tests for neighbourhood games

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Games

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}

theorem wSpace_iff : WSpace (Space b) ↔ ∀ i, WSpace (X i) :=
  ⟨fun _ i ↦ WSpace.of_inducing (axis_embedding b i).isInducing, wSpace⟩

theorem proximal_iff [∀ i, T1Space (X i)] :
    ProximalSpace (Space b) ↔ ∀ i, ProximalSpace (X i) :=
  ⟨fun _ i ↦ ProximalSpace.of_closedEmbedding (axis_closed b i), proximal⟩

theorem wGroup_iff : EmbedsInWGroup (Space b) ↔ ∀ i, EmbedsInWGroup (X i) := by
  refine ⟨fun _ i ↦ EmbedsInWGroup.of_embedding (axis_embedding b i), fun h ↦ ?_⟩
  choose G t g w e he using fun i ↦ (h i).out
  choose H ht using fun i ↦ (g i).out
  let c := fun i ↦ e i (b i)
  let f : Space b → Space c := fun x ↦ ⟨fun i ↦ e i (x.val i),
    (supp_finite x).subset fun i hi h ↦ hi (congrArg (e i) h)⟩
  have hm : IsEmbedding (Subtype.val ∘ f) :=
    (IsEmbedding.piMap he).comp IsEmbedding.subtypeVal
  exact ⟨Space c, inferInstance, groupable c, wSpace w, f,
    IsEmbedding.of_comp (IsInducing.subtypeVal.continuous_iff.mpr hm.continuous)
      continuous_subtypeVal hm⟩

end Games

end TopologyByExample.WeakProduct
