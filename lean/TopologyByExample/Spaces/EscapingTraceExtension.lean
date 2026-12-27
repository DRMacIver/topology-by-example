/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceCoding
public import TopologyByExample.Spaces.EscapingTraceDevelopment
public import TopologyByExample.Spaces.EscapingTracePseudocompact
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactnessVariants

/-!
# Pseudocompact Moore extensions under CH

The trace construction works at weight at most the continuum under CH.
A separable regular space satisfies the required weight bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Topology TopologicalSpace Cardinal

variable {X : Type} [TopologicalSpace X] [RegularSpace X] [T1Space X]

/-- Every complete Moore space of weight at most the continuum embeds as a closed
subspace of a separable pseudocompact Moore space under CH. -/
theorem extension_ch (hc : continuum.{0} = ℵ₁) (hw : WeightAtMostContinuum X)
    (h : ∃ G : ℕ → Set (Set X), IsCompleteDevelopment G) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y),
      Develop.Moore Y ∧ SeparableSpace Y ∧ PseudocompactSpace Y ∧ IsClosedEmbedding e ∧
      ∀ (I : Type) (U : I → Set Y), (∀ i, IsOpen (U i) ∧ (U i).Nonempty) →
        LocallyFinite U → Finite I := by
  obtain ⟨G, hg⟩ := h
  rcases isEmpty_or_nonempty X with he | hn
  · refine ⟨X, inferInstance, id, ⟨⟨inferInstance, inferInstance⟩, hg.developable⟩,
      inferInstance, inferInstance, .id, fun I U hu _ ↦ ?_⟩
    have : IsEmpty I := ⟨fun i ↦ (hu i).2.elim fun x _ ↦ he.false x⟩
    infer_instance
  obtain ⟨B, hb, hs⟩ := hw.out
  obtain ⟨M, _⟩ := code_ch hc hb (hs.trans_eq hc)
  exact ⟨M.Space, inferInstance, Data.Space.old, M.moore hg, inferInstance, inferInstance,
    M.embedding, fun _ ↦ M.locally_finite⟩

theorem separable_ch (hc : continuum.{0} = ℵ₁) [SeparableSpace X]
    (h : ∃ G : ℕ → Set (Set X), IsCompleteDevelopment G) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y),
      Develop.Moore Y ∧ IsClosedEmbedding e ∧
      ∀ (I : Type) (U : I → Set Y), (∀ i, IsOpen (U i) ∧ (U i).Nonempty) →
        IsDiscreteFamily U → Finite I := by
  obtain ⟨Y, t, e, hy, _, _, he, hu⟩ := extension_ch hc
    CompactHausdorff.separable_regular_weightAtMostContinuum h
  exact ⟨Y, t, e, hy, he, fun I U ho hd ↦ hu I U ho hd.locallyFinite⟩

end TopologyByExample.EscapingTraces
