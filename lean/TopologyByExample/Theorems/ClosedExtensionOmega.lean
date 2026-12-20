/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.OmegaLindelofPowers
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Spaces.SorgenfreyLine
import Mathlib.Tactic.TypeStar

/-!
# Countable ω-subcovers on a closed extension

A finite set in the original space may be tested together with the
additional point. This allows us to work with the same indices on both sides.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.ClosedExtension

open CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- Countable ω-subcovers are preserved and reflected by closed extension. -/
theorem omegaLindelof_iff :
    CountableSubcover .omega (ClosedExtension X) ↔ CountableSubcover .omega X := by
  constructor
  · intro h
    refine ⟨fun U hu ↦ ?_⟩
    let V (i : U) := insert point (some '' i.val)
    have cov (s : Set (ClosedExtension X)) (hs : s.Finite) : ∃ i : U, s ⊆ V i := by
      obtain ⟨u, hu, hsub⟩ := hu.2.2.2 _ (hs.preimage some_injective.injOn)
      refine ⟨⟨u, hu⟩, fun x hx ↦ ?_⟩
      cases x with
      | point => exact mem_insert _ _
      | coe y => exact mem_insert_of_mem _ (mem_image_of_mem _ (hsub hx))
    obtain ⟨I, hi, hc⟩ := h.thin_omega V
      (fun i ↦ isOpen_insert_point_image (hu.2.1 _ i.property)) cov
    refine ⟨Subtype.val '' I, image_subset_iff.mpr fun i _ ↦ i.property, hi.image _, ?_⟩
    intro s hs
    obtain ⟨i, hI, hsub⟩ := hc _ ((show s.Finite from hs).image some)
    refine ⟨_, mem_image_of_mem _ hI, ?_⟩
    simpa only [V, image_subset_iff, preimage_some_insert_point, preimage_some_image_some]
      using hsub
  · intro h
    refine ⟨fun U hu ↦ ?_⟩
    let A := {u ∈ U | point ∈ u}
    let V (i : A) := some ⁻¹' i.val
    have cov (s : Set X) (hs : s.Finite) : ∃ i : A, s ⊆ V i := by
      obtain ⟨u, hu, hsub⟩ := hu.2.2.2 _ ((hs.image some).insert point)
      exact ⟨⟨u, hu, hsub (mem_insert _ _)⟩, fun x hx ↦
        hsub (mem_insert_of_mem _ (mem_image_of_mem _ hx))⟩
    obtain ⟨I, hi, hc⟩ := h.thin_omega V
      (fun i ↦ continuous_some.isOpen_preimage _ (hu.2.1 _ i.property.1)) cov
    refine ⟨Subtype.val '' I, image_subset_iff.mpr fun i _ ↦ i.property.1, hi.image _, ?_⟩
    intro s hs
    obtain ⟨i, hI, hsub⟩ := hc _ ((show s.Finite from hs).preimage some_injective.injOn)
    refine ⟨_, mem_image_of_mem _ hI, fun x hx ↦ ?_⟩
    cases x with
    | point => exact i.property.2
    | coe y => exact hsub hx

end TopologyByExample.ClosedExtension
