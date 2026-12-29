/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcAvoidance.Pieces
import TopologyByExample.Theorems.FixedPointGraphBaire
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas

/-!
# Simultaneous avoidance for countably many pairs of compacta

For each separation condition take the open dense set of supported
isotopies realising it. Baire's theorem supplies one motion for
the whole countable family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.PanelContact

open ArcAvoidance Metric

variable {X : Type} [MetricSpace X] [CompactSpace X] {A B O : Set X}

private theorem avoid_open (ha : IsCompact A) (hb : IsCompact B) :
    IsOpen {F : Isotopy.supportedIn O | Disjoint (F.val.map 1 '' A) B} := by
  have h := Isotopy.isOpen_graph_avoids (continuous_id (X := X)) (ha.isClosed.prod hb.isClosed)
  have heq : {F : Isotopy.supportedIn O | Disjoint (F.val.map 1 '' A) B} =
      Subtype.val ⁻¹' {F : Isotopy X | ∀ x, (x, F.map 1 (id x)) ∉ A ×ˢ B} := by
    ext F
    constructor
    · intro hf x hx
      exact disjoint_left.mp hf (mem_image_of_mem _ hx.1) hx.2
    rintro hf
    apply disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩ hy
    exact hf x ⟨hx, hy⟩
  rw [heq]
  exact h.preimage continuous_subtypeVal

private theorem avoid_dense (ho : IsOpen O) (hs : A ∩ B ⊆ O) (hd : SeparablePair A B) :
    Dense {F : Isotopy.supportedIn O | Disjoint (F.val.map 1 '' A) B} := by
  refine Metric.dense_iff.mpr fun F ε hε ↦ ?_
  obtain ⟨δ, hδ, hsmall⟩ := F.val.postcompose_small hε
  have hsub : F.val.map 1 '' A ∩ Homeomorph.refl X '' B ⊆ O := by
    rintro _ ⟨⟨x, hx, rfl⟩, hy⟩
    by_cases h : x ∈ O
    · exact Isotopy.mapsTo_supportedIn F.property 1 h
    rw [F.property 1 x h] at hy ⊢
    exact hs ⟨hx, by simpa using hy⟩
  obtain ⟨G, hg, hdist, hsep⟩ := hd _ _ ho hsub hδ
  refine ⟨⟨F.val.trans G, Isotopy.trans_mem_supportedIn F.property hg⟩,
    mem_ball.mpr (hsmall G hdist), ?_⟩
  rw [image_image] at hsep
  simpa using! hsep

/-- Separate all pairs by a common isotopy supported in the given
open patch. -/
theorem avoid_countable {ι : Type} [Countable ι] (A B : ι → Set X)
    (ho : IsOpen O) (ha : ∀ i, IsCompact (A i)) (hb : ∀ i, IsCompact (B i))
    (hs : ∀ i, A i ∩ B i ⊆ O) (hd : ∀ i, SeparablePair (A i) (B i)) :
    ∃ F ∈ Isotopy.supportedIn O, ∀ i, Disjoint (F.map 1 '' A i) (B i) := by
  let W (i : ι) := {F : Isotopy.supportedIn O | Disjoint (F.val.map 1 '' A i) (B i)}
  have hw (i : ι) : IsOpen (W i) := avoid_open (ha i) (hb i)
  have hD (i : ι) : Dense (W i) := avoid_dense ho (hs i) (hd i)
  have : IsClosed (Isotopy.supportedIn O) := Isotopy.isClosed_supportedIn O
  have : Nonempty (Isotopy.supportedIn O) := ⟨⟨_, Isotopy.refl_mem_supportedIn O⟩⟩
  obtain ⟨F, hF⟩ := (dense_iInter_of_isOpen hw hD).nonempty
  exact ⟨F.val, F.property, mem_iInter.mp hF⟩

end TopologyByExample.FixedPointIndex.PanelContact
