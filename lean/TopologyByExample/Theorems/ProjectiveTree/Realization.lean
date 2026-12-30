/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveTree.Images
public import TopologyByExample.Theorems.ProjectiveTree.Markers
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.Paracompactness

/-!
# Small second-countable spaces as open images of weak P-spaces

The marker construction presents any given nonempty second-countable
space of size at most aleph one as an open continuous image of a
totally separated hereditarily Lindelöf space with all countable sets
closed. Its other second-countable T₀ images are countable unions of
images of the given space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

open Cardinal hiding univ

variable {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y]

namespace Data

variable (D : Data Y)

omit [SecondCountableTopology Y] in
/-- The colour map is onto. -/
theorem onto_colour : Surjective D.colour := by
  intro y
  obtain ⟨s⟩ := D.presentation.tree.nonempty
  obtain ⟨x,-,hx⟩ := D.presentation.full s y
  exact ⟨x,hx⟩

/-- Every subspace is Lindelöf. -/
theorem hereditarily_lindelof : HereditarilyLindelofSpace D.Space :=
  D.presentation.hereditarily_lindelof

/-- For a completely regular colour space every open cover can be shrunk. -/
theorem shrinking [CompletelyRegularSpace Y] : ShrinkingSpace D.Space := by
  have := D.hereditarily_lindelof
  have : ParacompactSpace D.Space := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact shrinking_of_normal_paracompact

/-- Projective σ-compactness follows from σ-compactness of the colours. -/
theorem projectively_sigma_compact [SigmaCompactSpace Y] : ProjectivelySigmaCompact D.Space :=
  D.presentation.projectively_sigma_compact

end Data

/-- Assuming a binary Souslin tree, every nonempty second-countable
space of size at most aleph one occurs as an open continuous image
of a totally separated hereditarily Lindelöf weak P-space of size
aleph one. Every second-countable T₀ image of the latter is a
countable union of continuous images of the original space. -/
theorem realization [Nonempty Y] (ht : ExistsBinarySouslinTree) (hc : #Y ≤ ℵ₁) :
    ∃ (X : Type) (_ : TopologicalSpace X), #X = ℵ₁ ∧ TotallySeparatedSpace X ∧
      CountableSetsClosed X ∧ HereditarilyLindelofSpace X ∧
      (∃ p : X → Y, Continuous p ∧ IsOpenMap p ∧ Surjective p) ∧
      ∀ (Z : Type) [TopologicalSpace Z] [SecondCountableTopology Z] [T0Space Z],
        ∀ f : X → Z, Continuous f →
          ∃ F : ℕ → Y → Z, (∀ n, Continuous (F n)) ∧ range f = ⋃ n, range (F n) := by
  let D := data ht hc
  exact ⟨D.Space,inferInstance,D.cardinality,D.totally_separated,
    D.countable_closed,D.hereditarily_lindelof,
    ⟨D.colour,D.continuous_colour,D.presentation.open_colour,D.onto_colour⟩,
    fun _ _ _ _ _ hf ↦ D.presentation.countable_images hf⟩

end TopologyByExample.ProjectiveTree
