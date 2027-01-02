/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.PartialCover
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.Transversal.FullCover

/-!
# Subspaces determining the transversal dichotomies at a point

A subspace suffices if each set converging to the point has only finitely
many points outside it. This applies both to neighbourhoods and to
subspaces with finite complement. In a homogeneous space a single point
suffices to test either dichotomy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {x : X}

/-- An embedding determines the local dichotomies when its image contains
almost all of each set converging to the image point. -/
theorem transversalAt_iff_of_embedding {f : X → Y} (hf : IsEmbedding f)
    (h : ∀ A, Converges (f x) A → (A \ range f).Finite) :
    (FullAt (f x) ↔ FullAt x) ∧ (PartialAt (f x) ↔ PartialAt x) := by
  let e := hf.toHomeomorph
  have he : e.symm ⟨f x, mem_range_self x⟩ = x := e.symm_apply_apply x
  have hc (D : Set Y) : Transversal.AbsorbsOn (f x) D (fun _ ↦ range f) :=
    fun A _ ha ↦ ⟨0, h A ha⟩
  have hsub := converges_image_iff hf (rfl : f x = f x)
  have him := converges_image_iff e.symm.isEmbedding he
  refine ⟨⟨fun ht ↦ ht.restrict hf.injective hsub, fun ht ↦ ?_⟩,
    ⟨fun ht ↦ ht.restrict hf.injective hsub, fun ht ↦ ?_⟩⟩
  · exact fullAt_of_cover fun D _ _ ↦ ⟨_, hc D, fun _ ↦
      ⟨mem_range_self x, ht.restrict e.symm.injective him⟩⟩
  · exact partialAt_of_cover fun D _ _ ↦ ⟨_, hc D, fun _ ↦
      ⟨mem_range_self x, ht.restrict e.symm.injective him⟩⟩

/-- Both dichotomies at a point can be tested in any neighbourhood of it. -/
theorem transversalAt_iff_of_mem_nhds {U : Set X} (h : U ∈ 𝓝 x) :
    (FullAt x ↔ FullAt (⟨x, mem_of_mem_nhds h⟩ : U)) ∧
    (PartialAt x ↔ PartialAt (⟨x, mem_of_mem_nhds h⟩ : U)) := by
  apply transversalAt_iff_of_embedding (x := (⟨x, mem_of_mem_nhds h⟩ : U))
    IsEmbedding.subtypeVal
  intro A ha
  rw [Subtype.range_val]
  exact ha U h

/-- In a homogeneous space the dichotomies at one point decide the
corresponding properties of the whole space. -/
theorem transversalAt_iff_of_homogeneous [HomogeneousSpace X] (x : X) :
    (FullAt x ↔ FullTransversalDichotomy X) ∧
    (PartialAt x ↔ PartialTransversalDichotomy X) := by
  refine ⟨⟨fun h ↦ ⟨fun y ↦ ?_⟩, fun h ↦ h.out x⟩,
    ⟨fun h ↦ ⟨fun y ↦ ?_⟩, fun h ↦ h.out x⟩⟩
  · obtain ⟨e, he⟩ := HomogeneousSpace.out y x
    exact h.restrict e.injective (converges_image_iff e.isEmbedding he)
  · obtain ⟨e, he⟩ := HomogeneousSpace.out y x
    exact h.restrict e.injective (converges_image_iff e.isEmbedding he)

end TopologyByExample.Alpha
