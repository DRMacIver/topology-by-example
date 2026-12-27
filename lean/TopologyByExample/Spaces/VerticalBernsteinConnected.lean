/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinProjection

/-!
# Connected patches by projection

Combine the intersections of two open sets first in the base, then inside a fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open CDHBernstein

variable {X : Set V} {S : Set ℂ}

theorem connected_patch (h : Bernstein X) {Z : Set S} (hz : IsPreconnected Z)
    {W : Set (sectionSet X S)} (hw : IsOpen W) (hc : Z ⊆ project '' W)
    (hv : ∀ z : S, IsPreconnected (into z ⁻¹' W)) :
    IsPreconnected (project ⁻¹' Z ∩ W) := by
  intro U V hu hv' he ha hb
  have hs : Z ⊆ project '' (W ∩ U) ∪ project '' (W ∩ V) := by
    intro z h
    obtain ⟨x, hx, h'⟩ := hc h
    subst z
    rcases he ⟨h, hx⟩ with h₁ | h₂
    · exact .inl ⟨x, ⟨hx, h₁⟩, rfl⟩
    · exact .inr ⟨x, ⟨hx, h₂⟩, rfl⟩
  have hn {T : Set (sectionSet X S)} (ht : ((project ⁻¹' Z ∩ W) ∩ T).Nonempty) :
      (Z ∩ project '' (W ∩ T)).Nonempty := by
    obtain ⟨x, ⟨hx, hy⟩, he⟩ := ht
    exact ⟨_, hx, x, ⟨hy, he⟩, rfl⟩
  obtain ⟨z, hz', h₁, h₂⟩ := hz _ _ (open_project h _ (hw.inter hu))
    (open_project h _ (hw.inter hv')) hs (hn ha) (hn hb)
  have hf {T : Set (sectionSet X S)} (ht : z ∈ project '' (W ∩ T)) :
      (into z ⁻¹' W ∩ into z ⁻¹' T).Nonempty := by
    obtain ⟨x, hx, hh⟩ := ht
    obtain ⟨v, rfl⟩ := in_fibre x hh
    exact ⟨v, hx⟩
  obtain ⟨v, hW, hU, hV⟩ := hv z _ _ (hu.preimage (continuous_into z))
    (hv'.preimage (continuous_into z)) (fun _ h ↦ he ⟨hz', h⟩) (hf h₁) (hf h₂)
  exact ⟨into z v, ⟨hz', hW⟩, hU, hV⟩

theorem section_connected (h : Bernstein X) :
    PreconnectedSpace (sectionSet X S) ↔ PreconnectedSpace S := by
  constructor
  · intro _
    exact (onto_project h).denseRange.preconnectedSpace continuous_project
  · intro _
    have hv (z : S) : IsPreconnected (into (X := X) z ⁻¹' univ) := by
      have := fibre_sigma h z.val
      have := RadialMore.connected (X := fibre X z.val)
      exact isPreconnected_univ
    rw [preconnectedSpace_iff_univ]
    have hc : (univ : Set S) ⊆ project '' (univ : Set (sectionSet X S)) :=
      (image_univ_of_surjective (onto_project h)).ge
    simpa only [preimage_univ, inter_univ] using
      connected_patch h isPreconnected_univ isOpen_univ hc hv

end TopologyByExample.VerticalBernstein
