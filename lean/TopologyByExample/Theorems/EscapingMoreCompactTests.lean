/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapingMoreDetection
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CountableMetrizableOrbits
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace

/-!
# Compact tests for the isolated-point obstruction

A nonclosed set in a compactly coherent space has infinite
intersection with some compact set when the space is Hausdorff.
Sequential compactness of that set is enough.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedSequences

open Set Topology Filter Function

variable {Y : Type*} [TopologicalSpace Y] [T2Space Y] [CompactlyCoherentSpace Y]

theorem Detects.coherent (D : Set Y) (h : ∀ K : Set Y, IsCompact K → SeqCompactSpace K) :
    Detects D := by
  intro S _ hn
  rw [CompactlyCoherentSpace.isClosed_iff] at hn
  push Not at hn
  obtain ⟨K, hk, he⟩ := hn
  have hi : (Subtype.val ⁻¹' S : Set K).Infinite := fun hf ↦ he hf.isClosed
  let j := hi.natEmbedding
  let a : ℕ → K := fun n ↦ j n
  have ha : Injective a := Subtype.val_injective.comp j.injective
  have := h K hk
  obtain ⟨q, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq a
  exact ⟨Subtype.val ∘ a ∘ φ, q.val, Subtype.val_injective.comp (ha.comp hφ.injective),
    fun n ↦ (j (φ n)).property, (continuous_subtypeVal.tendsto q).comp ht⟩

theorem Detects.scattered [ScatteredSpace Y] (D : Set Y) : Detects D := by
  apply Detects.coherent
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : ScatteredSpace K :=
    ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  exact CompactHausdorff.compact_t2_scattered_seqCompact

theorem compact_scattered [ScatteredSpace Y] [CompactOpenHomeoGroup Y]
    (hn : ¬ DiscreteTopology Y) : CompactSpace Y :=
  compact_of_detection dense_isolated_of_scattered (fun _ h ↦ h) hn (Detects.scattered _)

end TopologyByExample.IsolatedSequences
