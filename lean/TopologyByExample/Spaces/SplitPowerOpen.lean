/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerProducts

/-!
# Matching inside open sets

Partner restrictions may be imposed separately for every point,
as long as the possible partners on both sides are dense.
The resulting homeomorphism fixes the complement of the open set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

namespace Tests.Schedulable

variable {I X J : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X]
  {T : Tests X J} [Countable I] {W D E : Set (I → X)}

theorem partners (h : T.Schedulable) (ho : IsOpen W) (hw : D ⊆ W) (hv : E ⊆ W)
    {P : (I → X) → (I → X) → Prop} (hp : Flexible W D E P)
    (hq : Flexible W E D (fun x y ↦ P y x)) (hd : D.Countable) (he : E.Countable) :
    ∃ f : (I → X) ≃ₜ (I → X), EqOn f id Wᶜ ∧ (∀ x ∈ D, P x (f x)) ∧ f '' D = E := by
  obtain ⟨c, hc⟩ := h.control (hd.union he)
  exact c.match_local (subset_union_left.trans hc) (subset_union_right.trans hc)
    ho hw hv hp hq hd he

theorem supported (h : T.Schedulable) (ho : IsOpen W) (hw : D ⊆ W) (hv : E ⊆ W)
    (hp : W ⊆ closure D) (hq : W ⊆ closure E) (hd : D.Countable) (he : E.Countable) :
    ∃ f : (I → X) ≃ₜ (I → X), EqOn f id Wᶜ ∧ f '' D = E := by
  obtain ⟨f, hf, -, heq⟩ := h.partners ho hw hv (P := fun _ _ ↦ True)
    (fun _ _ ↦ by simpa using hq) (fun _ _ ↦ by simpa using hp) hd he
  exact ⟨f, hf, heq⟩

theorem open_cdh (h : T.Schedulable) (ho : IsOpen W) :
    CountableDenseHomogeneousSpace W := by
  constructor
  intro A B ha da hb db
  have hs (D : Set W) : Subtype.val '' D ⊆ W := by
    rintro _ ⟨x, _, rfl⟩
    exact x.property
  have hc (D : Set W) (hd : Dense D) : W ⊆ closure (Subtype.val '' D) := by
    intro x hx
    have hm : (⟨x, hx⟩ : W) ∈ closure D := hd _
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image] at hm
    exact hm
  obtain ⟨f, hf, he⟩ :=
    h.supported ho (hs A) (hs B) (hc A da) (hc B db) (ha.image _) (hb.image _)
  let g : W ≃ₜ W := f.sets (Set.ext fun _ ↦ (inside hf).symm)
  refine ⟨g, (Subtype.val_injective.image_injective ?_)⟩
  rw [image_image, ← he, image_image]
  rfl

end Tests.Schedulable

end TopologyByExample.SplitPower
