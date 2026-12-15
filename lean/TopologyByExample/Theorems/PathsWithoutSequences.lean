/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CuratedHundredResolutions

/-!
# Paths without injective convergent sequences

An arc gives an injective convergent sequence, so local arc connectedness makes the space
discrete in their absence. Without injectivity a path can still have finite image, which
suffices for every continuous real function to agree at its endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A locally arc-connected space without injective convergent sequences is discrete. -/
theorem discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence
    [LocallyInjectivelyPathConnectedSpace X] (h : ¬ HasNontrivialConvergentSequence X) :
    DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  obtain ⟨V, hVo, hxV, _, hV⟩
      := LocallyInjectivelyPathConnectedSpace.exists_open x univ isOpen_univ trivial
  have hn : ¬ HasNontrivialConvergentSequence V := by
    rintro ⟨f, a, hi, ht⟩
    exact h ⟨Subtype.val ∘ f, a.val, Subtype.val_injective.comp hi,
      (continuous_subtypeVal.tendsto a).comp ht⟩
  have := injectivelyPathConnected_not_hasNontrivialConvergentSequence_subsingleton hn
  have he : V = {x} := Set.eq_singleton_iff_unique_mem.mpr ⟨hxV, fun y hy ↦
    congrArg Subtype.val (Subsingleton.elim (⟨y, hy⟩ : V) ⟨x, hxV⟩)⟩
  rwa [← he]

/-- Without injective convergent sequences, every sequentially compact image is finite. -/
theorem finite_range_of_seqCompact_of_no_injective_sequence
    {Y : Type*} [TopologicalSpace Y] [SeqCompactSpace Y] {f : Y → X}
    (hf : Continuous f) (h : ¬ HasNontrivialConvergentSequence X) : (range f).Finite := by
  by_contra hi
  let e := Set.Infinite.natEmbedding (range f) hi
  choose u hu using fun n ↦ (e n).property
  have hinj : Function.Injective (f ∘ u) := by
    intro i j hij
    exact e.injective (Subtype.ext ((hu i).symm.trans (hij.trans (hu j))))
  obtain ⟨y, φ, hφ, hy⟩ := SeqCompactSpace.tendsto_subseq u
  exact h ⟨(f ∘ u) ∘ φ, f y, hinj.comp hφ.injective, (hf.tendsto y).comp hy⟩

/-- Path preconnectedness implies strong connectedness in the absence of injective
convergent sequences. -/
theorem stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence
    [PathPreconnectedSpace X] (h : ¬ HasNontrivialConvergentSequence X) :
    StronglyConnectedSpace X := by
  refine ⟨fun f x y ↦ ?_⟩
  obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
  have hp := finite_range_of_seqCompact_of_no_injective_sequence p.continuous h
  have hc := (isPreconnected_range p.continuous).image f f.continuous.continuousOn
  exact hc.isDiscrete_iff_subsingleton.mp (hp.image f).isDiscrete
    (mem_image_of_mem f ⟨0, p.source⟩) (mem_image_of_mem f ⟨1, p.target⟩)

end TopologyByExample
