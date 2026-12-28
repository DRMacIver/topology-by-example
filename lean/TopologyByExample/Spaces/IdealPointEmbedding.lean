/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointMaps

/-!
# Closed copies from traces of ideals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.IdealPoint

namespace System

variable {D E : Type} (I : System D) (J : System E) (f : D → E)

theorem closed_labels (A : Set D) : IsClosed (I.point '' A) ↔ I.Small A := by
  refine ⟨fun h ↦ ?_, fun h ↦ isOpen_compl_iff.mp ?_⟩
  · have hx : I.star ∈ (I.point '' A)ᶜ := by
      rintro ⟨d, _, hd⟩
      exact I.point_ne d hd
    apply I.mono _ (I.isOpen_iff.mp h.isOpen_compl hx)
    exact fun _ hd he ↦ he (mem_image_of_mem _ hd)
  exact I.isOpen_iff.mpr fun _ ↦ I.mono
    (fun _ hd ↦ I.injective.mem_set_image.mp (not_not.mp hd)) h

theorem closed_lift : IsClosedMap (I.lift J f) ↔ ∀ A, I.Small A → J.Small (f '' A) := by
  constructor
  · intro h A ha
    rw [← J.closed_labels, image_image]
    have he := h _ ((I.closed_labels _).mpr ha)
    rw [image_image] at he
    exact he
  intro h A ha
  apply isOpen_compl_iff.mp
  apply J.isOpen_iff.mpr
  intro hx
  have hi : I.star ∈ Aᶜ := fun hm ↦ hx (mem_image_of_mem (I.lift J f) hm)
  apply J.mono _ (h _ (I.isOpen_iff.mp ha.isOpen_compl hi))
  intro e he
  obtain ⟨(_ | d), hd, hd'⟩ := not_not.mp he
  · exact (hi hd).elim
  exact ⟨d, not_not.mpr hd, J.injective hd'⟩

/-- A trace ideal gives a closed copy of the smaller space. -/
theorem closed_embedding (hf : Injective f) : IsClosedEmbedding (I.lift J f) ↔
    ∀ A, I.Small A ↔ J.Small (f '' A) := by
  rw [IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap,
    continuous_lift, closed_lift]
  constructor
  · rintro ⟨h, _, g⟩ A
    exact ⟨g A, fun ha ↦ I.mono (subset_preimage_image _ _) (h _ ha)⟩
  intro h
  refine ⟨fun A ha ↦ (h _).mpr (J.mono (image_preimage_subset f A) ha),
    ?_, fun A ↦ (h A).mp⟩
  exact Option.map_injective hf

end System

end TopologyByExample.IdealPoint
