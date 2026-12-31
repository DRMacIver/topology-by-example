/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WedgeAt

/-!
# Embedding a wedge as the two axes

If the two distinguished points are closed then the union of the
axes in the product has the wedge topology. A closed subset of the
wedge becomes a union of two closed rectangles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.WedgeAt

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {x₀ : X} {y₀ : Y}

/-- The two retractions together realise the wedge as a closed subspace. -/
theorem axes (hx : IsClosed {x₀}) (hy : IsClosed {y₀}) :
    IsClosedEmbedding (fun z : WedgeAt X Y x₀ y₀ ↦ (retractLeft z, retractRight z)) := by
  let f := fun z : WedgeAt X Y x₀ y₀ ↦ (retractLeft z, retractRight z)
  have h (z : WedgeAt X Y x₀ y₀) : (∃ a, inl a = z) ∨ ∃ b, inr b = z := by
    have hu := (range_inl_union_range_inr (x₀ := x₀) (y₀ := y₀)).ge (mem_univ z)
    exact hu
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap
    (continuous_retractLeft.prodMk continuous_retractRight) ?_ ?_
  · intro z w he
    rcases h z with ⟨a, rfl⟩ | ⟨a, rfl⟩ <;>
      rcases h w with ⟨b, rfl⟩ | ⟨b, rfl⟩ <;>
      simp only [retractLeft_inl, retractLeft_inr, retractRight_inl, retractRight_inr,
        Prod.mk.injEq] at he
    · rw [he.1]
    · rw [he.1, ← he.2, inl_base, inr_base]
    · rw [← he.1, he.2, inl_base, inr_base]
    · rw [he.2]
  intro S hs
  obtain ⟨hl, hr⟩ := (WedgeAt.isClosed_iff _).mp hs
  have he : f '' S = ((inl ⁻¹' S) ×ˢ {y₀}) ∪ ({x₀} ×ˢ (inr ⁻¹' S)) := by
    ext ⟨x, y⟩
    constructor
    · rintro ⟨z, hz, e⟩
      rcases h z with ⟨a, rfl⟩ | ⟨b, rfl⟩
      · simp only [f, retractLeft_inl, retractRight_inl, Prod.mk.injEq] at e
        exact Or.inl ⟨e.1 ▸ hz, e.2.symm⟩
      · simp only [f, retractLeft_inr, retractRight_inr, Prod.mk.injEq] at e
        exact Or.inr ⟨e.1.symm, e.2 ▸ hz⟩
    · rintro (⟨h', hy'⟩ | ⟨hx', h'⟩)
      · exact ⟨inl x, h', by
          simp only [f, retractLeft_inl, retractRight_inl]
          exact Prod.ext rfl (show y = y₀ from hy').symm⟩
      exact ⟨inr y, h', by
        simp only [f, retractLeft_inr, retractRight_inr]
        exact Prod.ext (show x = x₀ from hx').symm rfl⟩
  exact he.symm ▸ ((hl.prod hy).union (hx.prod hr))

end TopologyByExample.WedgeAt
