/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceCovering
public import TopologyByExample.Spaces.EscapingTraceLocal
public import TopologyByExample.Spaces.EscapingTraceIsolated
public import TopologyByExample.Spaces.EscapingTraceSize
public import TopologyByExample.Spaces.EscapingTraceCharacterization
public import TopologyByExample.Spaces.EscapingTraceDelta
public import TopologyByExample.Theorems.SparseTwin013

/-!
# Obstructions inherited by the extension

Noncompactness of countably based metric spaces obstructs both normality
and countable paracompactness. Incompleteness of the development gives
a further obstruction to having all closed sets be G-delta.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology TopologicalSpace Filter Cardinal

variable {X : Type} [TopologicalSpace X] (M : Data X)

instance : Infinite M.Space := Infinite.of_injective _ M.added_injective

instance : Nonempty M.Space := ⟨added 0⟩

theorem nondiscrete : ¬ DiscreteTopology M.Space := by
  obtain ⟨i, _⟩ := M.meets univ infinite_univ
  obtain ⟨x, _⟩ := Filter.nonempty_of_mem (show Set.univ ∈ (M.point i : Filter X) from univ_mem)
  have : Nonempty X := ⟨x⟩
  exact M.not_discrete

theorem not_weakly_local (h : ¬ WeaklyLocallyCompactSpace X) :
    ¬ WeaklyLocallyCompactSpace M.Space :=
  mt M.weakly_locally_compact_iff.mp h

theorem not_countably_compact (h : ¬ CountablyCompactSpace X) :
    ¬ CountablyCompactSpace M.Space :=
  fun _ ↦ h M.embedding.countablyCompactSpace

theorem not_countably_paracompact (h : ¬ CountablyCompactSpace X) :
    ¬ CountablyParacompactSpace M.Space :=
  mt M.countably_compact_iff_countably_paracompact.mpr (M.not_countably_compact h)

theorem not_normal [T1Space X] (h : ¬ CountablyCompactSpace X) : ¬ NormalSpace M.Space :=
  fun _ ↦ M.not_countably_compact h M.countably_compact_of_normal

theorem not_developable [RegularSpace X]
    (h : ¬ ∃ G : ℕ → Set (Set X), IsCompleteDevelopment G) :
    ¬ Develop.Developable M.Space :=
  mt M.complete_iff.mp h

theorem not_gdelta [RegularSpace X] [Develop.Developable X]
    (h : ¬ ∃ G : ℕ → Set (Set X), IsCompleteDevelopment G) :
    ¬ GDeltaSpace M.Space :=
  fun hd ↦ h (M.complete_of_avoidance (M.gdelta_space_iff.mp hd).2)

theorem complete_moore [RegularSpace X] [T1Space X]
    (h : ∃ G : ℕ → Set (Set X), IsCompleteDevelopment G) :
    Develop.Moore M.Space := by
  obtain ⟨G, hg⟩ := h
  exact M.moore hg

theorem closed_discrete {κ : Cardinal} (h : ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ κ ≤ #D) :
    ∃ D : Set M.Space, IsClosed D ∧ IsDiscrete D ∧ κ ≤ #D := by
  obtain ⟨D, hc, hd, hs⟩ := h
  exact ⟨_, M.old_closed D hc, hd.image M.embedding.isEmbedding.isInducing,
    hs.trans_eq (mk_image_eq M.old_injective).symm⟩

theorem not_countable_extent (h : ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) :
    ¬ ∀ D : Set M.Space, ¬ D.Countable → ∃ p, AccPt p (𝓟 D) := by
  intro he
  obtain ⟨D, hd, hi, hs⟩ := M.closed_discrete h
  exact aleph0_lt_continuum.not_ge (hs.trans (countableExtent_iff.mp he D hd hi).le_aleph0)

theorem not_total (h : ¬ TotallyDisconnectedSpace X) : ¬ TotallyDisconnectedSpace M.Space :=
  fun _ ↦ h (M.embedding.isEmbedding.isTotallyDisconnected_range.mp
    (isTotallyDisconnected_of_totallyDisconnectedSpace _))

end TopologyByExample.EscapingTraces.Data
