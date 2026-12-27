/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPoints

/-!
# Cut points of a subspace

Translate between the definition in the subspace and statements
about deleting points in the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {K : Set X}

/-- A punctured subspace is preconnected precisely when the
corresponding set difference is preconnected in the ambient space. -/
theorem isPreconnected_compl_singleton_subtype_iff (p : K) :
    IsPreconnected ({p}ᶜ : Set K) ↔ IsPreconnected (K \ {p.val}) := by
  rw [← IsInducing.subtypeVal.isPreconnected_image]
  have he : Subtype.val '' ({p}ᶜ : Set K) = K \ {p.val} := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ⟨y.property, fun h ↦ hy (Subtype.ext h)⟩
    · rintro ⟨hx, ht⟩
      exact ⟨⟨x, hx⟩, fun h ↦ ht (congrArg Subtype.val (mem_singleton_iff.mp h)), rfl⟩
  rw [he]

/-- A preconnected subspace has a cut point if and only if deleting
some point of the set destroys preconnectedness. -/
theorem hasCutPoint_iff_sdiff (hc : IsPreconnected K) :
    HasCutPoint K ↔ ∃ p ∈ K, ¬IsPreconnected (K \ {p}) := by
  constructor
  · intro h
    obtain ⟨p, hp⟩ := h.exists_point
    exact ⟨p, p.property, (isPreconnected_compl_singleton_subtype_iff p).not.mp hp⟩
  · rintro ⟨p, hp, ht⟩
    have := isPreconnected_iff_preconnectedSpace.mp hc
    exact ⟨⟨⟨p, hp⟩,
      (isPreconnected_compl_singleton_subtype_iff ⟨p, hp⟩).not.mpr ht⟩⟩

/-- The membership condition is redundant if points are quantified
over the entire ambient space. -/
theorem hasCutPoint_iff_exists_not_isPreconnected (hc : IsPreconnected K) :
    HasCutPoint K ↔ ∃ p, ¬IsPreconnected (K \ {p}) := by
  rw [hasCutPoint_iff_sdiff hc]
  refine ⟨fun ⟨p, _, h⟩ ↦ ⟨p, h⟩, fun ⟨p, h⟩ ↦ ⟨p, ?_, h⟩⟩
  by_contra hp
  rw [sdiff_singleton_eq_self hp] at h
  exact h hc

end TopologyByExample
