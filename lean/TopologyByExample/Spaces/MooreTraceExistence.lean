/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceDevelopment
public import TopologyByExample.Spaces.MooreTraceCoding

/-!
# Separable Moore extensions at weight at most ℵ₁

The finite-pattern representation and the lifting theorem
give a closed embedding into a separable Moore space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set Cardinal TopologicalSpace Topology

variable {X : Type} [TopologicalSpace X] {B : Set (Set X)}

/-- Extension data from an integer representation of a small base. -/
def represented [Nonempty X] (hb : IsTopologicalBasis B) (hs : #B ≤ ℵ₁) : Data X where
  base := B
  basis := hb
  trace := (representation (Subtype.val : B → Set X) hs).choose
  valid := (representation (Subtype.val : B → Set X) hs).choose_spec.traces

theorem represented_patterns [Nonempty X] (hb : IsTopologicalBasis B) (hs : #B ≤ ℵ₁) :
    Represents (fun i : (represented hb hs).base ↦ i.val) (represented hb hs).trace univ :=
  (representation (Subtype.val : B → Set X) hs).choose_spec

/-- Every Moore space of weight at most ℵ₁ embeds as a closed
subspace of a separable Moore space. -/
theorem moore_extension (h : Develop.Moore X) (hb : IsTopologicalBasis B) (hs : #B ≤ ℵ₁) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y),
      Develop.Moore Y ∧ SeparableSpace Y ∧ IsClosedEmbedding e := by
  rcases isEmpty_or_nonempty X with he | hn
  · exact ⟨X, inferInstance, id, h, inferInstance, .id⟩
  let M := represented hb hs
  exact ⟨M.Space, inferInstance, Data.Space.old, M.moore, inferInstance, M.embedding⟩

end TopologyByExample.MooreTraces
