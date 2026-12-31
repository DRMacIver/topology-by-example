/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanelContact.Data
import TopologyByExample.Theorems.ArcAvoidance.Verticals

/-!
# A free neighbourhood of all contact fibres

The compact family of vertical guide segments can be moved off
its image once the two parameter projections are disjoint. The
small correction preserves the map on the whole source compactum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.PanelContact

open Crossing ArcAvoidance

local notation "V" => ℝ × ℝ × ℝ

variable {X : Type} [MetricSpace X] {e : V → X} {a b : ℝ}
  {l r : ℝ → ℝ} {C O B : Set X} {f : X ≃ₜ X}

/-- The union of those vertical segments meeting the source. -/
def guides (e : V → X) (a b : ℝ) (l r : ℝ → ℝ) (C : Set X) : Set X :=
  {x | ∃ s ∈ hits e a b l r C, ∃ z ∈ Icc (l s) (r s), e (s, 0, z) = x}

omit [MetricSpace X] in
theorem guides_sub : guides e a b l r C ⊆ strip e a b l r := by
  rintro _ ⟨s, hs, z, hz, rfl⟩
  exact ⟨s, hs.1, z, hz, rfl⟩

namespace Clear

variable (H : Clear f O C B e a b l r)

include H

private theorem compact_guides : IsCompact (guides e a b l r C) := by
  have heq : guides e a b l r C =
      e '' (strip id a b l r ∩ Prod.fst ⁻¹' hits e a b l r C) := by
    ext x
    constructor
    · rintro ⟨s, hs, z, hz, rfl⟩
      exact ⟨_, ⟨⟨s, hs.1, z, hz, rfl⟩, hs⟩, rfl⟩
    rintro ⟨_, ⟨⟨s, _, z, hz, rfl⟩, hs⟩, rfl⟩
    exact ⟨s, hs, z, hz, rfl⟩
  rw [heq]
  exact (H.heights.compact.inter_right
    (H.compact_hits.isClosed.preimage continuous_fst)).image H.chart.continuous

private theorem no_return (hd : Disjoint (hits e a b l r C) (returns f e a b l r))
    (x : X) (hx : x ∈ C ∩ guides e a b l r C) : f x ∉ guides e a b l r C := by
  rintro ⟨s, hs, z, hz, heq⟩
  have him := mem_image_of_mem f hx.1
  rw [H.image] at him
  rcases him with ⟨u, hu, he⟩ | hb
  · have hsu : s = u := congrArg Prod.fst (H.chart.injective (heq.trans he.symm))
    subst u
    apply disjoint_left.mp hd hs
    refine ⟨hu, ?_⟩
    change e (s, 0, l s) = f x at he
    rw [he, f.symm_apply_apply]
    exact guides_sub hx.2
  obtain ⟨ht, y, hy, hc⟩ := hs
  have h := H.strict ht hy hc
  exact H.clear s ht (h.1.trans h.2) z hz (heq.symm ▸ hb)

/-- One small correction frees the union of all contact fibres. -/
theorem free_guides [LocallyCompactSpace X] (hn : interior (hits e a b l r C) = ∅)
    (hd : Disjoint (hits e a b l r C) (returns f e a b l r)) :
    ∃ J : Isotopy X, Supported J O ∧ (∀ x ∈ C, J.map 1 (f x) = f x) ∧
      (∀ x, J.map 1 (f x) = x ↔ f x = x) ∧
      ∃ U, IsOpen U ∧ guides e a b l r C ⊆ U ∧ U ⊆ O ∧
        Disjoint ((f.trans (J.map 1)) '' U) U := by
  refine free_guide H.patch H.free H.source H.compact_guides (guides_sub.trans H.inside)
    (separable_verticals H.chart H.compact_hits hn H.compact_guides ?_) (H.no_return hd)
  rintro _ ⟨s, hs, z, _, rfl⟩
  exact ⟨s, hs, z, rfl⟩

end Clear

end TopologyByExample.FixedPointIndex.PanelContact
