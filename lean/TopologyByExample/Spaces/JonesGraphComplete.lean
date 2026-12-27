/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphBaire

/-!
# Every closed subspace of a Jones graph is Baire

Take the closure of the subspace in the plane. A relatively Gδ
part of the remainder maps to an analytic set missing the graph,
so it has countable first projection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open MeasureTheory

namespace Example

variable (A : Example)

private theorem baire_aux {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z] [PolishSpace Z]
    {f : Y → Z} (hf : IsDenseEmbedding f) {g : Z → Plane} (hg : Continuous g)
    (hi : Injective (Prod.fst ∘ g ∘ f)) (hm : ∀ z, g z ∈ A.graph → z ∈ range f) :
    BaireSpace Y := by
  apply baire_of_small_projection hf (continuous_fst.comp hg) hi
  intro S hs hsub
  have : PolishSpace S := hs.polishSpace
  have ha : AnalyticSet (g '' S) := by
    rw [image_eq_range]
    exact analyticSet_range_of_polishSpace (hg.comp continuous_subtypeVal)
  by_contra hn
  have ht : ¬(Prod.fst '' (g '' S)).Countable := by rwa [image_image]
  obtain ⟨_, h, z, hz, rfl⟩ := A.hits.analytic ha ht
  exact hsub hz (hm z h)

theorem baire : BaireSpace A.graph :=
  A.baire_aux A.dense.isDenseEmbedding_val continuous_id A.axis.injective
    (fun z hz ↦ ⟨⟨z, hz⟩, rfl⟩)

theorem complete_baire {S : Set A.graph} (hc : IsClosed S) : BaireSpace S := by
  have : PolishSpace (closure (Subtype.val '' S : Set Plane)) := isClosed_closure.polishSpace
  have hf := A.dense.isDenseEmbedding_val.subtype (· ∈ S)
  refine A.baire_aux hf continuous_subtypeVal ?_ ?_
  · exact A.axis.injective.comp Subtype.val_injective
  intro z hz
  have hm : (⟨z.val, hz⟩ : A.graph) ∈ S := hc.closure_subset (closure_subtype.mpr z.property)
  exact ⟨⟨⟨z.val, hz⟩, hm⟩, rfl⟩

end Example

end TopologyByExample.JonesGraph
