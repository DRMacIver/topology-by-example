/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinPins

/-!
# The singleton fibers of a homeomorphism graph

The ambient closure of a subspace homeomorphism's graph introduces
no additional points on the vertical or horizontal lines through
the original graph.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.CDHBernstein

variable {V : Type} [TopologicalSpace V] [T2Space V] {X : Set V}

/-- Close the graph in the square of the ambient space. -/
def relation (h : X ≃ₜ X) : Set (V × V) :=
  closure (range fun x : X ↦ (x.val, (h x).val))

theorem vertical (h : X ≃ₜ X) (x : X) (y : V) (hy : (x.val, y) ∈ relation h) :
    y = (h x).val := by
  by_contra hn
  obtain ⟨U, W, ho, hw, hu, hx, hd⟩ := t2_separation hn
  obtain ⟨O, he, hO⟩ := isOpen_induced_iff.mp
    (hw.preimage (continuous_subtypeVal.comp h.continuous))
  have hm : x ∈ (Subtype.val ⁻¹' O : Set X) := hO ▸ hx
  obtain ⟨_, ⟨hz, hv⟩, z, rfl⟩ := mem_closure_iff.mp hy (O ×ˢ U) (he.prod ho) ⟨hm, hu⟩
  exact disjoint_left.mp hd hv (show z ∈ (Subtype.val ∘ h) ⁻¹' W from hO.symm ▸ hz)

theorem horizontal (h : X ≃ₜ X) (x : V) (y : X) (hx : (x, y.val) ∈ relation h) :
    x = (h.symm y).val := by
  apply vertical h.symm y x
  have hs : range (fun z : X ↦ (z.val, (h z).val)) ⊆
      Prod.swap ⁻¹' relation h.symm := by
    rintro _ ⟨z, rfl⟩
    exact subset_closure ⟨h z, Prod.ext rfl (congrArg Subtype.val (h.symm_apply_apply z))⟩
  exact closure_minimal hs (isClosed_closure.preimage continuous_swap) hx

/-- The graph lies among the singleton fibers of its closure. -/
theorem graph_pin (h : X ≃ₜ X) (x : X) : (x.val, (h x).val) ∈ pins (relation h) := by
  refine ⟨subset_closure (mem_range_self x), vertical h x, ?_⟩
  intro y hy
  exact (horizontal h y (h x) hy).trans (congrArg Subtype.val (h.symm_apply_apply x))

end TopologyByExample.CDHBernstein
