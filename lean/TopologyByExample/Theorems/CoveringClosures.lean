/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Covering.Basic
import Mathlib.Tactic.TypeStar

/-!
# Point closures under covering maps

In a trivialization about a specialization of the image point, the whole
specialization lifts in the sheet containing the original point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace IsCoveringMap

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- Specializations lift along a covering map, inside the sheet of the given point. -/
theorem specializingMap (hf : IsCoveringMap f) : SpecializingMap f := by
  intro x y hs
  change f x ⤳ y at hs
  obtain ⟨-, U, hyU, ho, -, e, he⟩ := hf y
  let a : f ⁻¹' U := ⟨x, hs.mem_open ho hyU⟩
  let b : U × (f ⁻¹' {y}) := (⟨y, hyU⟩, (e a).2)
  have h : e a ⤳ b := by
    refine specializes_prod.mpr ⟨(subtype_specializes_iff _ _).mpr ?_, specializes_rfl⟩
    change (e a).1.val ⤳ y
    rw [he]
    exact hs
  have h' := h.map e.symm.continuous
  rw [e.symm_apply_apply] at h'
  refine ⟨e.symm b, h'.map continuous_subtypeVal, ?_⟩
  rw [← he, e.apply_symm_apply]

/-- A covering takes the closure of each point onto the closure of its image. -/
theorem image_closure_singleton (hf : IsCoveringMap f) (x : X) :
    f '' closure {x} = closure {f x} :=
  (specializingMap_iff_closure_singleton hf.continuous).mp hf.specializingMap x

/-- Finite point closures descend along a covering map. -/
theorem finite_closure (hf : IsCoveringMap f) {x : X} (h : (closure {x}).Finite) :
    (closure {f x}).Finite := by
  rw [← hf.image_closure_singleton]
  exact h.image f

end IsCoveringMap
