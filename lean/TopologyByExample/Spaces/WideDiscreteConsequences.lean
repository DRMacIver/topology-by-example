/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteExtent
public import TopologyByExample.Spaces.WideDiscreteDensity
public import TopologyByExample.Theorems.LeafBundle026
public import TopologyByExample.Theorems.Subspaces.Refinements
public import TopologyByExample.Theorems.SeqDiscreteTransfers
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.LeafBundle016
import all TopologyByExample.Theorems.LeafBundle016

/-!
# Refinements, convergent sequences and radiality in uncountable powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open Cardinal

variable {I X : Type} [TopologicalSpace X] [T1Space X] [SecondCountableTopology X]

theorem not_meta [Uncountable I] (h : ¬CompactSpace X) :
    ¬MetaLindelofSpace (I → X) := by
  obtain ⟨_, he⟩ := at_omega (I := I) h
  intro hm
  have := Subspaces.metaLindelof he hm
  have : SeparableSpace (OmegaOne × Bool → ℕ) := separable (by
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' (OrdinalCardinalities.omegaOne.le.trans aleph_one_le_continuum)
      ((mk_le_aleph0 (α := Bool)).trans aleph0_le_continuum)).trans_eq
      (mul_eq_self aleph0_le_continuum))
  have : LindelofSpace (OmegaOne × Bool → ℕ) := Refinements.lindelof_of_meta_separable
  have ht := Cuts.closed.isLindelof.countable_of_isDiscrete Cuts.discrete
  exact aleph0_lt_aleph_one.not_ge
    (Cuts.card.ge.trans (le_aleph0_iff_set_countable.mpr ht))

theorem not_radial [Uncountable I] (h : ¬CompactSpace X) : ¬RadialSpace (I → X) := by
  obtain ⟨f, hf⟩ := factor h
  have he : IsEmbedding (fun v : I → ℕ ↦ fun i ↦ f (v i)) :=
    IsEmbedding.piMap fun _ ↦ hf.isEmbedding
  obtain ⟨e⟩ := (le_def _ _).mp
    (OrdinalCardinalities.omegaOne.trans_le
      (aleph_one_le_iff.mpr (show ℵ₀ < #I from aleph0_lt_mk)))
  exact fun _ ↦ (excluded_power e).2 (CompactHausdorff.radial_of_isEmbedding he)

theorem sequence [Infinite I] (h : ¬CompactSpace X) :
    ¬SequentiallyDiscreteSpace (I → X) := by
  obtain ⟨f, hf⟩ := factor h
  have he : IsEmbedding (fun v : I → ℕ ↦ fun i ↦ f (v i)) :=
    IsEmbedding.piMap fun _ ↦ hf.isEmbedding
  exact fun _ ↦ DiscreteNaturalsPower.not_sequentiallyDiscreteSpace
    (sequentiallyDiscreteSpace_of_isEmbedding he)

end TopologyByExample.WideDiscrete
