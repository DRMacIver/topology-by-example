/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Observe
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Homeomorphisms and closures in the open charts

The chart gives both a homeomorphism onto the strip and an embedding
into the ordinary plane. The latter transfers the prescribed closures
back to the surface.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open SpecialAronszajn Cardinal Filter Topology

namespace Plan

variable (e : Plan)

-- Point has a different topology for each enumeration, with no preferred global instance.
set_option linter.concreteInstances false

variable [t : TopologicalSpace Point] (h : t = e.space)

include h

/-- The chart domain with the subspace topology is an open strip. -/
def coordinates (i : Stage) : (e.row i).domain ≃ₜ Strip where
  toFun p := (p.val.x, ⟨(e.row i).z p.val, (e.row i).pos _, p.property⟩)
  invFun x := ⟨(e.row i).read x, (e.row i).mem x⟩
  left_inv p := Subtype.ext ((e.row i).read_self p p.property)
  right_inv x := Prod.ext rfl (Subtype.ext ((e.row i).height_read x))
  continuous_toFun :=
    ((e.continuous_collapse h).fst.comp continuous_subtypeVal).prodMk
      (((e.continuous_height h i).comp continuous_subtypeVal).subtype_mk _)
  continuous_invFun := (e.continuous_read h i).subtype_mk _

theorem coord_embedding (i : Stage) :
    IsEmbedding ((e.row i).coord ∘ (Subtype.val : (e.row i).domain → Point)) :=
  (IsEmbedding.id.prodMap IsEmbedding.subtypeVal).comp (e.coordinates h i).isEmbedding

theorem transfer (i : Stage) {p : Point} {D : Set Point} (hp : p ∈ (e.row i).domain)
    (hd : D ⊆ (e.row i).domain)
    (hc : (e.row i).coord p ∈ closure ((e.row i).coord '' D)) : p ∈ closure D := by
  let A : Set (e.row i).domain := Subtype.val ⁻¹' D
  have ha : Subtype.val '' A = D := image_preimage_eq_of_subset (by rwa [Subtype.range_val])
  have hm : (⟨p, hp⟩ : (e.row i).domain) ∈ closure A := by
    rw [(e.coord_embedding h i).closure_eq_preimage_closure_image, image_comp, ha]
    exact hc
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, ha] at hm
  exact hm

end Plan

end TopologyByExample.NormalSurface
