/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Bridge
public import TopologyByExample.Theorems.PiBases

/-!
# Countable π-weight of a bridge

For a nonempty open set other than a singleton join, refine away from the join on
one side. Include the singleton itself among the candidates in case it is open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PilotBridge

open WedgeAt

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {a : X} {b : Y}

private theorem pi_of_candidates {B : Set (Set X)} (hc : B.Countable)
    (h : ∀ U : Set X, IsOpen U → U.Nonempty → ∃ V ∈ B, IsOpen V ∧ V.Nonempty ∧ V ⊆ U) :
    CountablePiWeight X := by
  refine ⟨{V ∈ B | IsOpen V ∧ V.Nonempty}, ⟨fun _ h ↦ h.2, ?_⟩, hc.mono (sep_subset _ _)⟩
  intro U ho hn
  obtain ⟨V, hv, hv', hne, hs⟩ := h U ho hn
  exact ⟨V, ⟨hv, hv', hne⟩, hs⟩

omit [TopologicalSpace X] in
private theorem off_point {U : Set X} (hn : U.Nonempty) (h : U ≠ {a}) : (U \ {a}).Nonempty := by
  by_contra! h'
  have hs : U ⊆ {a} := sdiff_eq_empty.mp h'
  exact h (hn.subset_singleton_iff.mp hs)

private theorem pi_reflect {i : X → Y} (hi : IsEmbedding i) (ha : IsClosed ({a} : Set X))
    (ho : ∀ {U}, IsOpen U → a ∉ U → IsOpen (i '' U)) (h : CountablePiWeight Y) :
    CountablePiWeight X := by
  obtain ⟨B, ⟨hB, hr⟩, hc⟩ := h.out
  refine pi_of_candidates ((hc.image (preimage i)).insert {a}) fun U hU hn ↦ ?_
  by_cases he : U = {a}
  · exact ⟨U, Or.inl he, hU, hn, Subset.rfl⟩
  obtain ⟨V, hv, hs⟩ := hr _ (ho (hU.sdiff ha) (by simp)) ((off_point hn he).image i)
  obtain ⟨y, hy⟩ := (hB V hv).2
  obtain ⟨x, _, rfl⟩ := hs hy
  refine ⟨_, Or.inr (mem_image_of_mem _ hv), (hB V hv).1.preimage hi.continuous,
    ⟨x, hy⟩, ?_⟩
  exact fun _ hz ↦ (hi.injective.mem_set_image.mp (hs hz)).1

/-- A wedge at closed points has a countable π-base iff both factors do. -/
theorem wedge_pi_iff (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y)) :
    CountablePiWeight (WedgeAt X Y a b) ↔ CountablePiWeight X ∧ CountablePiWeight Y := by
  constructor
  · exact fun h ↦ ⟨pi_reflect (isClosedEmbedding_inl hb).isEmbedding ha
      isOpen_image_inl_of_notMem h, pi_reflect (isClosedEmbedding_inr ha).isEmbedding hb
        isOpen_image_inr_of_notMem h⟩
  rintro ⟨hx, hy⟩
  obtain ⟨B, ⟨hB, hr⟩, hc⟩ := hx.out
  obtain ⟨D, ⟨hD, hs⟩, hd⟩ := hy.out
  refine pi_of_candidates (((hc.image (image inl)).union (hd.image (image inr))).insert {glue})
    fun U hU hn ↦ ?_
  by_cases he : U = {glue}
  · exact ⟨U, Or.inl he, hU, hn, Subset.rfl⟩
  have ho := hU.sdiff (isClosed_singleton_glue ha hb)
  obtain ⟨z, hz⟩ := off_point hn he
  have hm : z ∈ range inl ∪ range inr := range_inl_union_range_inr.symm.subset (mem_univ z)
  rcases hm with ⟨x, rfl⟩ | ⟨y, rfl⟩
  · obtain ⟨V, hv, hsub⟩ := hr _ (ho.preimage WedgeAt.continuous_inl) ⟨x, hz⟩
    have hne : a ∉ V := fun h ↦ (hsub h).2 inl_base
    exact ⟨_, Or.inr (Or.inl (mem_image_of_mem _ hv)),
      isOpen_image_inl_of_notMem (hB V hv).1 hne, (hB V hv).2.image _,
      (image_subset_iff.mpr hsub).trans sdiff_subset⟩
  · obtain ⟨V, hv, hsub⟩ := hs _ (ho.preimage WedgeAt.continuous_inr) ⟨y, hz⟩
    have hne : b ∉ V := fun h ↦ (hsub h).2 inr_base
    exact ⟨_, Or.inr (Or.inr (mem_image_of_mem _ hv)),
      isOpen_image_inr_of_notMem (hD V hv).1 hne, (hD V hv).2.image _,
      (image_subset_iff.mpr hsub).trans sdiff_subset⟩

/-- A bridge has a countable π-base iff both factors do. -/
theorem pi_iff (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y)) :
    CountablePiWeight (Space a b) ↔ CountablePiWeight X ∧ CountablePiWeight Y :=
  distribute (CountablePiWeight.of_second (X := I)) (wedge_pi_iff ha isClosed_singleton)
    (wedge_pi_iff hb isClosed_singleton) (wedge_pi_iff (closed_tip ha) (closed_tip hb))

end TopologyByExample.PilotBridge
