/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanelContact.Sparse
import TopologyByExample.Theorems.FixedPointPanelContact.Clip
import TopologyByExample.Theorems.FixedPointPanelContact.Relabel
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Putting the two projections out of coincidence

Relabel the interior of the strip so that no vertical fibre
meeting the source has its foot in the image of any contact.
The set of fibres meeting the source remains nowhere dense.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.PanelContact

open Crossing

local notation "V" => ℝ × ℝ × ℝ

variable {X : Type} [MetricSpace X] {e : V → X} {a b : ℝ}
  {l r : ℝ → ℝ} {C O B : Set X} {f : X ≃ₜ X}

namespace Clear

variable (H : Clear f O C B e a b l r)

include H

private theorem active_contacts :
    strip id a b l r ∩ e ⁻¹' C ⊆ active a b l r := by
  rintro _ ⟨⟨s, hs, z, hz, rfl⟩, hc⟩
  have h := H.strict hs hz hc
  have hl := (h.1.trans h.2).ne
  exact ⟨⟨hs.1.lt_of_ne (fun he ↦ hl (he ▸ H.heights.left)),
    hs.2.lt_of_ne (fun he ↦ hl (he.symm ▸ H.heights.right))⟩, h⟩

private theorem relabel (hk : interior (hits e a b l r C) = ∅)
    (ht : interior (returns f e a b l r) = ∅) :
    ∃ (F : V ≃ₜ V) (h : ℝ ≃o ℝ), Relabel F a b l r ∧
      hits (e ∘ F.symm) a b l r C ⊆ h '' hits e a b l r C ∧
      Disjoint (h '' hits e a b l r C) (returns f e a b l r) := by
  let D := strip id a b l r ∩ e ⁻¹' C
  have heq : hits e a b l r C = Prod.fst '' D := by
    ext s
    constructor
    · rintro ⟨hs, z, hz, hc⟩
      exact ⟨(s, 0, z), ⟨⟨s, hs, z, hz, rfl⟩, hc⟩, rfl⟩
    rintro ⟨_, ⟨⟨u, hu, z, hz, rfl⟩, hc⟩, rfl⟩
    exact ⟨hu, z, hz, hc⟩
  have hD : IsCompact D :=
    H.heights.compact.inter_right (H.source.isClosed.preimage H.chart.continuous)
  have hn : (active a b l r)ᶜ.Nonempty := ⟨(a, 0, 0), fun h ↦ (lt_irrefl a) h.1.1⟩
  rw [heq] at hk
  obtain ⟨F, h, hfix, hsnd, hmove, hdis⟩ := move_inside
    (isOpen_active H.heights) hn hD H.active_contacts hk H.compact_returns.isClosed ht
  have hF : Relabel F a b l r := ⟨hfix, hsnd⟩
  rw [heq]
  refine ⟨F, h, hF, ?_, hdis⟩
  rintro s ⟨hs, z, hz, hc⟩
  have hd : F.symm (s, 0, z) ∈ D := ⟨hF.symm.maps ⟨s, hs, z, hz, rfl⟩, hc⟩
  refine ⟨_, mem_image_of_mem _ hd, ?_⟩
  rw [← hmove _ hd, F.apply_symm_apply]

/-- Preserve both edges and separate the two contact projections. -/
theorem separate [CompactSpace X] :
    ∃ g, SameEdges e g a b l r ∧ Clear f O C B g a b l r ∧
      interior (hits g a b l r C) = ∅ ∧
      Disjoint (hits g a b l r C) (returns f g a b l r) := by
  obtain ⟨u, hu, H', hk, ht⟩ := H.sparse
  obtain ⟨F, h, hF, hs, hd⟩ := H'.relabel hk ht
  have heq := hF.symm.same u
  refine ⟨u ∘ F.symm, fun s h' ↦
    ⟨(heq s h').1.trans (hu s h').1, (heq s h').2.trans (hu s h').2⟩,
    hF.symm.clear H', ?_, hd.mono hs ?_⟩
  · apply Set.eq_empty_of_subset_empty
    refine (interior_mono hs).trans ?_
    change interior (h.toHomeomorph '' hits u a b l r C) ⊆ ∅
    rw [← h.toHomeomorph.image_interior, hk, image_empty]
  · rintro s ⟨h', hx⟩
    rw [(heq s h').1] at hx
    exact ⟨h', hF.symm.subset u hx⟩

end Clear

assert_standard_axioms Clear.separate

end TopologyByExample.FixedPointIndex.PanelContact
