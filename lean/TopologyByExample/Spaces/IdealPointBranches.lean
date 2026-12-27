/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointHarmonic
public import TopologyByExample.Theorems.DeltaPytkeevProperty

/-!
# The Pytkeev property on a filter tree and its first level

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.IdealPoint

open FilterTree

/-- The root and first level suffice for testing the Pytkeev property. -/
theorem System.pytkeev_tree {D : Type} (I : System D) (F : Filter D)
    (h : ∀ A, I.Small A ↔ Aᶜ ∈ F) : PytkeevSpace (Tree F) ↔ PytkeevSpace I.Domain := by
  refine ⟨fun hp ↦ hp.of_embedding (I.embedding F h), fun hp ↦ pytkeevSpace ?_⟩
  intro A ha
  obtain ⟨B, hb, hc⟩ := I.pytkeev_iff.mp hp A (fun he ↦ ha ((h A).mp he))
  refine ⟨B, hb, ?_⟩
  intro S hs
  obtain ⟨n, hn⟩ := hc Sᶜ ((h _).mpr (by rwa [compl_compl]))
  exact ⟨n, by simpa using hn⟩

theorem summable_tree_not_pytkeev : ¬PytkeevSpace SummableTree :=
  fun h ↦ harmonic_not_pytkeev ((harmonic.pytkeev_tree summableFilter (fun _ ↦ Iff.rfl)).mp h)

theorem summable_tree_not_strong : ¬FanTightness .one SummableTree :=
  fun h ↦ harmonic_not_strong
    (FanTightness.of_isEmbedding (harmonic.embedding summableFilter (fun _ ↦ Iff.rfl)) h)

end TopologyByExample.IdealPoint
