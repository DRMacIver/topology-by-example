/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.IdealIntersections
public import TopologyByExample.Spaces.OpenRationalAxis
import all TopologyByExample.Spaces.OpenRationalAxis
import TopologyByExample.Theorems.DenseSplitting
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Two refinements of the rational plane with a marked open axis

Refine by one maximal codense ideal to obtain a submaximal space.
Refine by the intersection of a suitably chosen sequence of such ideals
to obtain a nodec ω-resolvable space. Both remain countable and
submetrizable and still fail cozero complementation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealAxis

open LocalRefinement OpenRationalAxis

/-- No point is isolated when the marked part of the axis is made open. -/
theorem crowded : ¬ HasIsolatedPoint Space := by
  rintro ⟨p, hp⟩
  by_cases h : p ∈ axis
  · have hs : ({p} : Set Space) ⊆ axis := singleton_subset_iff.mpr h
    exact closure_leaves hp (singleton_nonempty _) hs (by rwa [isClosed_singleton.closure_eq])
  obtain ⟨U, hu, hpu, he⟩ := neighbourhood hp rfl
  have hd : Dense (({p.coord.1}ᶜ : Set ℚ) ×ˢ (univ : Set ℚ)) :=
    (dense_compl_singleton _).prod dense_univ
  obtain ⟨q, hq, hn⟩ := hd.inter_open_nonempty _ hu ⟨_, hpu⟩
  have hq' : (⟨q⟩ : Space) = p := he ⟨q⟩ hq fun h' ↦ (h h').elim
  exact hn.1 (congrArg (fun x : Space ↦ x.coord.1) hq')

/-- A sequence of disjoint dense subsets of the space with marked axis. -/
theorem splitting : OmegaResolvableSpace Space := by
  have : TDSpace Space := tdSpace_of_t1Space
  have : CountablePiCharacter Space := CountablePiCharacter.of_first
  exact exists_disjoint_dense_sequence crowded

/-- Refine by a single maximal ideal. -/
abbrev Single := LocalRefinement fun _ : Space ↦ OmegaRefinement.M splitting 0

/-- Refine by all countably many ideals intersected together. -/
abbrev Many := OmegaRefinement.Space splitting

private theorem metric {J : Space → Order.Ideal (Set Space)} :
    SubmetrizableSpace (LocalRefinement J) := by
  let f := Space.coord ∘ (toBase : LocalRefinement J ≃ Space)
  have hi : Function.Injective f := inj.comp toBase.injective
  have hc : Continuous f := cont.comp continuous_toBase
  refine ⟨_, continuous_iff_le_induced.mp hc, ?_⟩
  let : TopologicalSpace (LocalRefinement J) := induced f inferInstance
  exact (IsEmbedding.induced hi).metrizableSpace

/-- The single-ideal refinement is countable. -/
theorem single_countable : Countable Single := toBase.injective.countable

/-- The original plane metric is coarser than the single-ideal topology. -/
theorem single_submetrizable : SubmetrizableSpace Single := metric

/-- The single maximal ideal ensures that every dense subset is open. -/
theorem submaximal : SubmaximalSpace Single := (OmegaRefinement.maximal splitting 0).submaximal

/-- Refinement by one maximal codense ideal preserves failure of cozero complementation. -/
theorem single_not_cozero : ¬ CozeroComplementedSpace Single := fun h ↦
  not_cozeroComplemented (cozeroComplemented_of_codense
    (OmegaRefinement.maximal splitting 0).codense h)

/-- The intersection refinement is countable. -/
theorem many_countable : Countable Many := toBase.injective.countable

/-- The original plane metric is coarser than the intersection topology. -/
theorem many_submetrizable : SubmetrizableSpace Many := metric

/-- In the intersection refinement every nowhere dense set is closed. -/
theorem nodec : NodecSpace Many := OmegaRefinement.nodec splitting

/-- The intersection refinement admits countably many disjoint dense sets. -/
theorem omegaResolvable : OmegaResolvableSpace Many := OmegaRefinement.omegaResolvable splitting

/-- The intersection refinement still fails cozero complementation. -/
theorem many_not_cozero : ¬ CozeroComplementedSpace Many := fun h ↦
  not_cozeroComplemented (cozeroComplemented_of_codense (OmegaRefinement.codense splitting) h)

end TopologyByExample.IdealAxis
