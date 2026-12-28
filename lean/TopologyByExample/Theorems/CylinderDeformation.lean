/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MappingCylinder

/-!
# Homotopy type of a mapping cylinder

The projection to height zero and the inclusion of the base
are homotopy inverses. They work in arbitrary spaces, without
separation or compactness assumptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.IsMappingCylinder

variable {K X : Type*} [TopologicalSpace K] [TopologicalSpace X]
  {q : I × K → X} (h : IsMappingCylinder q)

/-- Projection to the bottom of a cylinder. -/
noncomputable def projection (h : IsMappingCylinder q) : C(X, cylinderBase q) :=
  ⟨fun x ↦ ⟨h.slide 0 x, h.slide_zero_mem x⟩,
    (h.continuous_slide.comp (continuous_const.prodMk continuous_id)).subtype_mk _⟩

/-- The projection is a retraction. -/
theorem projection_val (x : cylinderBase q) : h.projection x.val = x :=
  Subtype.ext (h.slide_of_mem 0 x.property)

/-- The deformation to the base leaves it pointwise fixed. -/
noncomputable def deformation (h : IsMappingCylinder q) :
    ContinuousMap.HomotopyRel
      ((⟨Subtype.val, continuous_subtypeVal⟩ : C(cylinderBase q, X)).comp h.projection)
      (ContinuousMap.id X) (cylinderBase q) where
  toFun p := h.slide p.1 p.2
  continuous_toFun := h.continuous_slide
  map_zero_left _ := rfl
  map_one_left x := h.slide_one x
  prop' t _ hx := (h.slide_of_mem t hx).trans (h.slide_of_mem 0 hx).symm

/-- Homotopy equivalence with the base. -/
noncomputable def homotopyEquiv (h : IsMappingCylinder q) : X ≃ₕ cylinderBase q where
  toFun := h.projection
  invFun := ⟨Subtype.val, continuous_subtypeVal⟩
  left_inv := ⟨h.deformation.toHomotopy⟩
  right_inv := by
    have he : h.projection.comp (⟨Subtype.val, continuous_subtypeVal⟩ : C(cylinderBase q, X)) =
        ContinuousMap.id (cylinderBase q) := ContinuousMap.ext h.projection_val
    rw [he]

/-- Contractibility is equivalent to contractibility of the base. -/
theorem contractibleSpace_iff (h : IsMappingCylinder q) :
    ContractibleSpace X ↔ ContractibleSpace (cylinderBase q) :=
  h.homotopyEquiv.contractibleSpace_iff

end TopologyByExample.IsMappingCylinder
