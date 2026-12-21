/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AntipodalTip
public import TopologyByExample.Theorems.CountableTipCompact
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.SparseTwin004

/-!
# Category and continuous real functions on the antipodal space with a tip

The old copy is a Baire space without isolated points. Every open neighbourhood
of the tip omits only countably many of its points and hence is dense.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.AntipodalTip

open CountableTip

attribute [local instance] AntipodalSequences.hausdorff AntipodalSequences.nontrivial
  AntipodalSequences.path_connected AntipodalSequences.baire AntipodalSequences.second_countable

/-- Compact sets have closed traces on the original space. -/
theorem coherent : CoherentSpace Space := CountableTip.coherent

private theorem dense_trace {U : Set Space} (ho : IsOpen U) (ht : tip ∈ U) :
    Dense (old ⁻¹' U) := by
  have : PathConnectedSpace AntipodalSequences.Space := PathPreconnectedSpace.pathConnectedSpace
  simpa only [compl_compl] using dense_compl_of_countable_of_baireSpace
    ((CountableTip.isOpen_iff.mp ho).2 ht)

private theorem dense_old : DenseRange (old (X := AntipodalSequences.Space)) := by
  intro z
  cases z with
  | some x => exact subset_closure (mem_range_self x)
  | none =>
    apply mem_closure_iff.mpr
    intro U ho ht
    obtain ⟨x, hx⟩ := (dense_trace ho ht).nonempty
    exact ⟨old x, hx, mem_range_self x⟩

/-- The dense copy of the antipodal quotient is a Baire subspace. -/
theorem baire : BaireSpace Space :=
  baireSpace_of_isInducing_of_denseRange old_embedding.isInducing dense_old

/-- Every continuous real function takes the value at the tip everywhere,
since the tip has only dense open neighbourhoods. -/
theorem stronglyConnected : StronglyConnectedSpace Space := by
  constructor
  intro f x y
  have he (z : Space) : f z = f tip := by
    by_contra hn
    obtain ⟨U, V, hu, hv, hz, ht, hd⟩ := t2_separation hn
    have hv' : Dense (f ⁻¹' V) :=
      (dense_old.dense_image old_embedding.continuous
        (dense_trace (hv.preimage f.continuous) ht)).mono (image_preimage_subset _ _)
    obtain ⟨w, hw, hw'⟩ := hv'.inter_open_nonempty _ (hu.preimage f.continuous) ⟨z, hz⟩
    exact disjoint_left.mp hd hw hw'
  exact (he x).trans (he y).symm

/-- Constant real functions are bounded. -/
theorem pseudocompact : PseudocompactSpace Space := by
  have := stronglyConnected
  infer_instance

/-- Adding one point to the second countable Hausdorff quotient preserves
the continuum upper bound. -/
theorem cardinality : #Space ≤ 𝔠 := by
  change #(Option AntipodalSequences.Space) ≤ 𝔠
  rw [mk_option]
  have h : #AntipodalSequences.Space ≤ 𝔠 :=
    CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum
  exact (add_le_add h le_rfl).trans_eq (by simpa using continuum_add_nat 1)

end TopologyByExample.AntipodalTip
