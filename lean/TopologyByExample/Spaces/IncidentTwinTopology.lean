/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinBasic

/-!
# A topology specified by the old trace and the incident tails

An arbitrary set of new vertices is open. Above an old open set
the cutoffs at the anchors may be chosen independently.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Topology TopologicalSpace

variable (G : Graph)

open Space

/-- The topology obtained by keeping all old opens as traces and
attaching the incident vertices at each anchor. -/
instance : TopologicalSpace G.Space where
  IsOpen U := IsOpen (old ⁻¹' U) ∧
    ∀ a i, old (G.anchor a i) ∈ U → ∃ n, ∀ e : G.Edge,
      G.Incident e a → n ≤ G.level e → node e i ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ ⟨0, fun _ _ _ ↦ mem_univ _⟩⟩
  isOpen_inter A B hA hB := by
    refine ⟨hA.1.inter hB.1, fun a i h ↦ ?_⟩
    obtain ⟨m, hm⟩ := hA.2 a i h.1
    obtain ⟨n, hn⟩ := hB.2 a i h.2
    exact ⟨max m n, fun e he hl ↦
      ⟨hm e he ((le_max_left _ _).trans hl), hn e he ((le_max_right _ _).trans hl)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun a i h ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hS U hu).1
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp h
    obtain ⟨n, hn⟩ := (hS U hu).2 a i hx
    exact ⟨n, fun e he hl ↦ mem_sUnion.mpr ⟨U, hu, hn e he hl⟩⟩

theorem open_iff {U : Set G.Space} :
    IsOpen U ↔ IsOpen (old ⁻¹' U) ∧
      ∀ a i, old (G.anchor a i) ∈ U → ∃ n, ∀ e : G.Edge,
        G.Incident e a → n ≤ G.level e → node e i ∈ U := Iff.rfl

theorem continuous_old : Continuous (old (G := G)) :=
  continuous_def.mpr fun _ h ↦ (G.open_iff.mp h).1

theorem closed_old : IsClosed (range (old (G := G))) := by
  apply isOpen_compl_iff.mp
  rw [G.open_iff]
  refine ⟨?_, fun _ _ h ↦ (h (mem_range_self _)).elim⟩
  simp

theorem node_open (e : G.Edge) (i : Bool) : IsOpen ({node e i} : Set G.Space) := by
  rw [G.open_iff]
  simp [preimage]

theorem old_embedding : IsClosedEmbedding (old (G := G)) := by
  have hi : Function.Injective (old (G := G)) := fun _ _ h ↦ Space.old.inj h
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap G.continuous_old hi ?_
  intro A ha
  apply isOpen_compl_iff.mp
  rw [G.open_iff, preimage_compl, preimage_image_eq _ hi]
  exact ⟨ha.isOpen_compl, fun _ _ _ ↦ ⟨0, fun _ _ _ h ↦ by
    obtain ⟨_, _, h⟩ := h
    cases h⟩⟩

theorem incident_nhds {a : G.base.extra} {i : Bool} {U : Set G.Space}
    (hu : U ∈ 𝓝 (old (G.anchor a i))) :
    ∃ n, ∀ e : G.Edge, G.Incident e a → n ≤ G.level e → node e i ∈ U := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨n, hn⟩ := (G.open_iff.mp ho).2 a i hx
  exact ⟨n, fun e he hl ↦ hv (hn e he hl)⟩

end TopologyByExample.IncidentTwins.Graph
