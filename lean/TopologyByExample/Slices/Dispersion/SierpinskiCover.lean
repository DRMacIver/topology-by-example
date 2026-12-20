/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Sierpinski
public import TopologyByExample.Theorems.Refinements
import Mathlib.Tactic.TypeStar

/-!
# Refinements for the Sierpiński product

Restrict each cover to the bottom copy and pull the refinements back along the
projection. Specialization guarantees subordination to the original cover.
The proof works in both directions and for both covering properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PilotSierpinski

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem cover_pull {i : X → Y} {r : Y → X} (hi : Continuous i) (hr : Continuous r)
    (he : ∀ y, y ⤳ i (r y))
    {P : (ℕ → Set (Set X)) → Prop} {Q : (ℕ → Set (Set Y)) → Prop}
    (h : CoverRefinable X P) (hp : ∀ V, P V → Q (fun n ↦ preimage r '' V n)) :
    CoverRefinable Y Q := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hq⟩ := h.refineCover (preimage i '' U)
    (by rintro _ ⟨u, hu, rfl⟩; exact (ho _ hu).preimage hi)
    (by rw [sUnion_image, ← preimage_sUnion, hc, preimage_univ])
  refine ⟨_, fun n ↦ ⟨?_, ?_, ?_⟩, hp V hq⟩
  · rintro _ ⟨v, h, rfl⟩
    exact ((hv n).isOpen v h).preimage hr
  · rw [sUnion_image, ← preimage_sUnion, (hv n).cover, preimage_univ]
  · rintro _ ⟨v, h, rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hs⟩ := (hv n).refines v h
    exact ⟨u, hu, fun y hy ↦ (he y).mem_open (ho u hu) (hs hy)⟩

private theorem strong_pull {i : X → Y} {r : Y → X} (hi : Continuous i) (hr : Continuous r)
    (he : ∀ y, y ⤳ i (r y)) (h : StronglyParacompactSpace X) : StronglyParacompactSpace Y := by
  refine cover_pull hi hr he h fun V hv ↦ ?_
  rintro _ ⟨t, ht, rfl⟩
  refine ((hv t ht).image (preimage r)).subset ?_
  rintro _ ⟨⟨v, hm, rfl⟩, y, hy, hy'⟩
  exact ⟨v, ⟨hm, r y, hy, hy'⟩, rfl⟩

private theorem subpara_pull {i : X → Y} {r : Y → X} (hi : Continuous i) (hr : Continuous r)
    (he : ∀ y, y ⤳ i (r y)) (h : SubparacompactSpace X) : SubparacompactSpace Y := by
  refine cover_pull hi hr he h fun V hv y ↦ ?_
  obtain ⟨n, hn⟩ := hv (r y)
  refine ⟨n, (hn.image (preimage r)).anti ?_⟩
  rintro _ ⟨⟨v, hm, rfl⟩, hy⟩
  exact ⟨v, ⟨hm, hy⟩, rfl⟩

/-- Each point specializes to the corresponding point of the bottom level. -/
theorem specializes_bottom (z : X × Prop) : z ⤳ level False z.1 := by
  obtain ⟨x, p⟩ := z
  by_cases h : p
  · rw [eq_true h]; exact top_specializes _ _
  rw [eq_false h]; exact specializes_rfl

/-- The product has the same strong paracompactness sign as its base. -/
theorem stronglyParacompactSpace_iff :
    StronglyParacompactSpace (X × Prop) ↔ StronglyParacompactSpace X :=
  ⟨strong_pull continuous_fst (embedding_level False).continuous (fun _ ↦ specializes_rfl),
   strong_pull (embedding_level False).continuous continuous_fst specializes_bottom⟩

/-- The product has the same subparacompactness sign as its base. -/
theorem subparacompactSpace_iff :
    SubparacompactSpace (X × Prop) ↔ SubparacompactSpace X :=
  ⟨subpara_pull continuous_fst (embedding_level False).continuous (fun _ ↦ specializes_rfl),
   subpara_pull (embedding_level False).continuous continuous_fst specializes_bottom⟩

end TopologyByExample.PilotSierpinski
