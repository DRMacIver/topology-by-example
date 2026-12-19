/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PseudoTreeRigidity
import TopologyByExample.Spaces.MarkedTreeRoots
public import TopologyByExample.Theorems.PolishSpacesPseudoArcBase

/-!
# Roots in the rigid tree of pseudo-arcs

The initial pseudo-arc rules out countable dispersion, so deleting the countable
set of marks leaves infinitely many possible roots. Each has connected complement.
All points have only finitely many puncture components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample

/-- Countable dispersion pulls back along a continuous injection. -/
theorem countableDispersion_of_continuous_injective {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : Continuous f)
    (hi : Injective f) (h : HasCountableDispersionSet Y) : HasCountableDispersionSet X := by
  obtain ⟨D, hc, ht⟩ := h.exists_set
  refine ⟨f ⁻¹' D, hc.preimage hi, ?_⟩
  intro s hs hsc a ha b hb
  have him : f '' s ⊆ Dᶜ := by rintro _ ⟨x, hx, rfl⟩; exact hs hx
  exact hi (ht _ him (hsc.image _ hf.continuousOn) ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)

namespace RigidPseudoArcTree.Schedule

/-- The tree is compact, being closed in the product of pseudo-arcs. -/
theorem compact : CompactSpace Space := compactSpace_attached base parent attachment

/-- The tree is Polish. -/
theorem polish : PolishSpace Space := by
  let : IsCompletelyMetrizableSpace PseudoArcConstruction.Space :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  exact polishSpace_attached base parent attachment

/-- The initial piece gives a nondegenerate subspace. -/
theorem nontrivial : Nontrivial Space :=
  marking.nontrivial

/-- The union of the connected finite stages is dense. -/
theorem connected : PreconnectedSpace Space := marking.connected.toPreconnectedSpace

/-- Paths are constant in every coordinate. -/
theorem totallyPathDisconnected : TotallyPathDisconnectedSpace Space := by
  let := PseudoArcConstruction.totallyPathDisconnectedSpace
  exact totallyPathDisconnectedSpace_attached base parent attachment

/-- A countable dispersion set would induce one on the initial pseudo-arc. -/
theorem no_countableDispersion : ¬HasCountableDispersionSet Space := fun h ↦
  PolishSpaces.pseudoArc_not_hasCountableDispersionSet
    (countableDispersion_of_continuous_injective
      (continuous_stagePiece (o := base) (attachment := attachment) parent_lt 0)
      (stagePiece_injective parent_lt 0) h)

/-- There are finitely many components on deleting any point. -/
theorem finite_puncture (x : Space) : Finite (ConnectedComponents ({x}ᶜ : Set Space)) :=
  marking.finite_puncture x

/-- Infinitely many distinct points can serve as roots with connected complement. -/
theorem exists_roots :
    ∃ r : ℕ → Space, Injective r ∧ ∀ n, IsPreconnected ({r n}ᶜ : Set Space) :=
  marking.exists_roots

end RigidPseudoArcTree.Schedule
end TopologyByExample
