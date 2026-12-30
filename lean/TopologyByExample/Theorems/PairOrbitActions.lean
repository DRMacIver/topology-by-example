/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Actions on invariant pairs

If each point has at most one other possible image, then every autohomeomorphism is
its own inverse. In particular, all autohomeomorphisms commute.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- The homeomorphism group is abelian if every orbit has at most two points. -/
theorem abelian_of_pair_orbits
    (h : ∀ x : X, ∃ y : X, ∀ f : X ≃ₜ X, f x = x ∨ f x = y) :
    AbelianHomeomorphismGroup X := by
  have invol (f : X ≃ₜ X) : f.symm = f := by
    ext x
    rw [Homeomorph.symm_apply_eq]
    obtain ⟨y, hy⟩ := h x
    rcases hy f with he | he
    · rw [he, he]
    rcases hy (f.trans f) with ht | ht
    · exact ht.symm
    · have hf : f x = x := f.injective (ht.trans he.symm)
      rw [hf, hf]
  refine ⟨fun f g ↦ ?_⟩
  calc
    f.trans g = (f.trans g).symm := (invol _).symm
    _ = g.symm.trans f.symm := rfl
    _ = g.trans f := by rw [invol, invol]

end TopologyByExample.HomeoGroups
