/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.NowhereDenseRefinementProperties
public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.CutPoints

/-!
# Sequential pseudocompactness and cut points in the α-topology

For sequential pseudocompactness one can use the original interiors
of refined open sets. A cut point remains a cut point, and connectedness
is preserved.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.NowhereDenseRefinement

variable {X : Type*} [TopologicalSpace X]

/-- Sequential pseudocompactness is unchanged by the α-topology. -/
theorem sequentiallyPseudocompact_iff :
    SequentiallyPseudocompactSpace (NowhereDenseRefinement X) ↔
      SequentiallyPseudocompactSpace X := by
  refine ⟨fun h ↦ h.dense_image continuous_forget forget.surjective.denseRange, fun h ↦ ?_⟩
  intro U ho hn
  obtain ⟨x, φ, hp, he⟩ := h (fun n ↦ interior (forget.symm ⁻¹' U n))
    (fun _ ↦ isOpen_interior) fun n ↦ interior_nonempty (ho n) (hn n)
  refine ⟨forget.symm x, φ, hp, fun V hv ↦ ?_⟩
  obtain ⟨W, hw, hx, E, hE, -, hV⟩ := IdealRefinement.mem_nhds_iff.mp hv
  filter_upwards [he W (hw.mem_nhds hx)] with n hm
  obtain ⟨y, ⟨hy, hy'⟩, hye⟩ := codense E hE _ (hw.inter isOpen_interior) hm
  exact ⟨forget.symm y, hV ⟨hy, hye⟩, interior_subset (s := forget.symm ⁻¹' U (φ n)) hy'⟩

/-- The α-topology of a cut-point space is a cut-point space. -/
theorem cutPointSpace [CutPointSpace X] : CutPointSpace (NowhereDenseRefinement X) where
  toPreconnectedSpace := preconnected_iff.mpr inferInstance
  toNonempty := Nonempty.map (forget (X := X)).symm inferInstance
  cut x := by
    intro h
    apply CutPointSpace.cut (forget x)
    have he : forget ⁻¹' ({forget x} : Set X) = {x} := by
      rw [← image_singleton, preimage_image_eq _ forget.injective]
    rw [← he, ← preimage_compl] at h
    simpa only [image_preimage_eq _ forget.surjective] using
      h.image _ continuous_forget.continuousOn

end TopologyByExample.NowhereDenseRefinement
