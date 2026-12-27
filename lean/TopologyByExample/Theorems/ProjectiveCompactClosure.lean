/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorCopiesRothberger
public import TopologyByExample.Theorems.FunctionallyCountableScattered
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.PseudocompactMeta
import Mathlib.Topology.TietzeExtension

/-!
# Compact closures of pseudocompact images

For projectively Rothberger domains every pseudocompact part of
a real image is countable. Passing through compact Hausdorff
targets gives scatteredness of the closure of such an image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.ProjectivelyRothberger

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  [PseudocompactSpace Y] {p : Y → X}

private theorem compact_range {W : Type*} [TopologicalSpace W] [MetrizableSpace W]
    {g : Y → W} (hg : Continuous g) : IsCompact (range g) := by
  rw [isCompact_iff_compactSpace]
  have : ParacompactSpace (range g) := paracompactSpace_of_pseudoMetrizableSpace
  have := PseudocompactSpace.of_surjective hg.rangeFactorization rangeFactorization_surjective
  exact compactSpace_of_pseudocompact_metacompact

/-- A pseudocompact part of a continuous real image is countable. -/
theorem countable_range (h : ProjectivelyRothberger X) (hp : Continuous p)
    {g : X → ℝ} (hg : Continuous g) : (range (g ∘ p)).Countable := by
  have hc := CompactSetsCountable.of_rothberger (h.range_image hg)
    (fun _ ↦ isClosed_singleton.isGδ) _ (compact_range (hg.rangeFactorization.comp hp))
  exact (hc.image Subtype.val).mono <| by
    rintro _ ⟨y, rfl⟩
    exact ⟨_, mem_range_self y, rfl⟩

variable [CompactSpace Z] [T2Space Z]

/-- The closure of the image of a pseudocompact part in a compact
Hausdorff space is functionally countable. -/
theorem functionallyCountable_closure (h : ProjectivelyRothberger X) (hp : Continuous p)
    {f : X → Z} (hf : Continuous f) : FunctionallyCountable (closure (range (f ∘ p))) := by
  intro g hg
  obtain ⟨G, hG⟩ := ContinuousMap.exists_restrict_eq isClosed_closure
    (⟨g, hg⟩ : C(closure (range (f ∘ p)), ℝ))
  refine (h.countable_range hp (G.continuous.comp hf)).mono ?_
  rintro _ ⟨z, rfl⟩
  have hc := compact_range ((G.continuous.comp hf).comp hp)
  have hs : closure (range (f ∘ p)) ⊆ G ⁻¹' range ((G ∘ f) ∘ p) := by
    refine closure_minimal ?_ (hc.isClosed.preimage G.continuous)
    rintro _ ⟨y, rfl⟩
    exact mem_range_self y
  exact (show G z = g z from congr($hG z)) ▸ hs z.property

/-- In compact Hausdorff targets the closure is scattered. -/
theorem scattered_closure (h : ProjectivelyRothberger X) (hp : Continuous p)
    {f : X → Z} (hf : Continuous f) : ScatteredSpace (closure (range (f ∘ p))) := by
  have : CompactSpace (closure (range (f ∘ p))) :=
    isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  exact (h.functionallyCountable_closure hp hf).scattered

end TopologyByExample.ProjectivelyRothberger
