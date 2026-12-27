/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidHI.Saturated
public import TopologyByExample.Theorems.TinyBundle008

/-!
# Hereditary indecomposability of a condensation

Intersecting subcontinua have nested projections. A subcontinuum
with a nondegenerate projection contains all fibres it meets.
When the projections coincide in a singleton, apply nesting
inside that fibre.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.RigidHI

open scoped unitInterval
open Filter

namespace Condensation

variable {ι B C : Type*} [MetricSpace B] [TopologicalSpace C] (D : Condensation ι B C)

variable [CompactSpace C] {A E : Set D.Space}

theorem nested_mark (h : HasNestedSubcontinua C) (i : ι)
    (ha : IsCompact A) (ha' : IsPreconnected A) (he : IsCompact E) (he' : IsPreconnected E)
    (hz : (A ∩ E).Nonempty) (hs : A ⊆ range (D.mark i)) (ht : E ⊆ range (D.mark i)) :
    A ⊆ E ∨ E ⊆ A := by
  have hi := D.mark_embedding i
  obtain ⟨z, hza, hze⟩ := hz
  obtain ⟨x, rfl⟩ := hs hza
  have hn := h _ _ (hi.isCompact_preimage ha)
    (ha'.preimage_of_isClosedMap hi.injective hi.isClosedMap hs)
    (hi.isCompact_preimage he) (he'.preimage_of_isClosedMap hi.injective hi.isClosedMap ht)
    ⟨x, hza, hze⟩
  rw [← image_preimage_eq_of_subset hs, ← image_preimage_eq_of_subset ht]
  exact hn.imp (image_mono (f := D.mark i)) (image_mono (f := D.mark i))

theorem nested_of_subset (h : HasNestedSubcontinua C)
    (ha : IsCompact A) (ha' : IsPreconnected A) (he : IsCompact E) (he' : IsPreconnected E)
    (hz : (A ∩ E).Nonempty) (hs : D.p '' A ⊆ D.p '' E) : A ⊆ E ∨ E ⊆ A := by
  rcases (D.p '' E).subsingleton_or_nontrivial with ht | ht
  · obtain ⟨z, hza, hze⟩ := hz
    have eq (x) (hx : D.p x ∈ D.p '' E) : D.p x = D.p z :=
      ht hx (mem_image_of_mem _ hze)
    by_cases h' : D.p z ∈ range D.a
    · obtain ⟨i, hi⟩ := h'
      refine D.nested_mark h i ha ha' he he' ⟨z, hza, hze⟩ ?_ ?_ <;> rw [← D.fibre_mark]
      · exact fun x hx ↦ (eq x (hs (mem_image_of_mem _ hx))).trans hi.symm
      · exact fun x hx ↦ (eq x (mem_image_of_mem _ hx)).trans hi.symm
    · exact .inl fun x hx ↦ (D.one_point (eq x (hs (mem_image_of_mem _ hx))).symm h') ▸ hze
  · exact .inl ((image_subset_iff.mp hs).trans
      (D.saturated he (he'.image D.p D.p.continuous.continuousOn) ht).le)

theorem nested (hb : HasNestedSubcontinua B) (hc : HasNestedSubcontinua C) :
    HasNestedSubcontinua D.Space := by
  rintro A E ha ha' he he' ⟨z, hza, hze⟩
  have hp := D.p.continuous
  rcases hb _ _ (ha.image hp) (ha'.image D.p hp.continuousOn)
      (he.image hp) (he'.image D.p hp.continuousOn)
      ⟨D.p z, mem_image_of_mem _ hza, mem_image_of_mem _ hze⟩ with hs | hs
  · exact D.nested_of_subset hc ha ha' he he' ⟨z, hza, hze⟩ hs
  · exact (D.nested_of_subset hc he he' ha ha' ⟨z, hze, hza⟩ hs).symm

end Condensation

end TopologyByExample.RigidHI
