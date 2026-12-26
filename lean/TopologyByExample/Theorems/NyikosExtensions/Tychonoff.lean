/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NyikosExtensions.Regular
import TopologyByExample.Theorems.NyikosExtensions.Functions
import Mathlib.Tactic.TFAE

/-!
# Tychonoff countably compact extensions

Under 𝔟 = 𝔰 = 𝔠 every first countable Tychonoff space of weight below the
continuum has a first countable countably compact Tychonoff dense extension.
This addresses Question 3.9 in Bardyla, Nyikos and Zdomskyy, *Countably compact
extensions and cardinal characteristics of the continuum*. The cardinal
conditions are also necessary, even for the version with cardinality in
place of weight.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Nyikos

open CardinalCharacteristics OpenProblems

/-- Embeddability as a dense subspace of a first countable countably compact
Tychonoff space. -/
def HasTychonoffExtension (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y), T35Space Y ∧ FirstCountableTopology Y ∧
    CountablyCompactSpace Y ∧ ∃ e : X → Y, IsEmbedding e ∧ DenseRange e

/-- The Tychonoff extension theorem under 𝔟 = 𝔰 = 𝔠. -/
theorem tychonoff_extension (hb : boundingNumber = 𝔠) (hs : splittingNumber = 𝔠)
    {X : Type} [TopologicalSpace X] [T35Space X] [FirstCountableTopology X]
    (h : topWeight X < 𝔠) : HasTychonoffExtension X := by
  rcases isEmpty_or_nonempty X with he | hx
  · exact ⟨X, inferInstance, inferInstance, inferInstance, inferInstance,
      id, IsEmbedding.id, denseRange_id⟩
  have : Nonempty (Point X) := ⟨Point.base (Classical.choice hx)⟩
  obtain ⟨s, hgood, hc⟩ := Coordinates.initial h
  obtain ⟨t, ht, hcomp⟩ := Iteration.complete Coordinates.stable (Coordinates.canAdvance hb hs)
    (fun _ h h' ↦ mk_le_continuum (h.weight.trans h')) s hgood hc
  exact ⟨t.1, inferInstance, ht.t35Space, inferInstance, hcomp,
    Point.includeBase ht.seed, Point.isEmbedding_includeBase ht.seed,
    Point.denseRange_includeBase ht.seed⟩

/-- The Tychonoff extension equivalences, with the two size bounds. -/
theorem tychonoff_tfae :
    List.TFAE [boundingNumber = 𝔠 ∧ splittingNumber = 𝔠,
      ∀ (X : Type) [TopologicalSpace X] [T35Space X] [FirstCountableTopology X],
        topWeight X < 𝔠 → HasTychonoffExtension X,
      ∀ (X : Type) [TopologicalSpace X] [T35Space X] [FirstCountableTopology X],
        #X < 𝔠 → HasTychonoffExtension X] := by
  tfae_have 1 → 2 := fun h X _ _ _ hw ↦ tychonoff_extension h.1 h.2 hw
  tfae_have 2 → 3 := fun H X _ _ _ h ↦ H X (topWeight_lt_of_mk_lt h)
  tfae_have 3 → 1 := by
    intro H
    refine bounds_of_embeddings fun X _ _ _ _ _ h ↦ ?_
    obtain ⟨Y, t, _, h₂, h₃, e, he, -⟩ := H X h
    exact ⟨Y, t, inferInstance, h₂, h₃, e, he⟩
  tfae_finish

end TopologyByExample.Nyikos
