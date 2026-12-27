/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchMarkers
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.Separation

/-!
# Spread and complete normality

The separable closure of the sample has continuum many discrete
markers. The Jones inequality rules out complete normality there
and in every carrier containing it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches

open Set Topology TopologicalSpace Cardinal

namespace Carrier

/-- A separable subspace containing a discrete set of the full cardinality. -/
def LargeSample (D : Carrier) : Prop :=
  ∃ A ⊆ D.region, SeparableSpace A ∧
    ∃ S ⊆ A, IsDiscrete S ∧ #S = 𝔠

variable (D : Carrier)

theorem not_countable_spread (h : D.LargeSample) : ¬CountableSpread D.Space := by
  rintro hc
  obtain ⟨A, ha, -, S, hs, hd, he⟩ := h
  let f := (Subtype.val : D.Space → D.system.Space)
  have hi : S ⊆ range f := fun x hx ↦ ⟨⟨x, ha (hs hx)⟩, rfl⟩
  have hm := mk_preimage_of_subset_range f S hi
  have hp := hc.out _ (hd.preimage continuous_subtypeVal.continuousOn Subtype.val_injective)
  exact aleph0_lt_continuum.not_ge (he.symm.trans_le (hm.trans hp.le_aleph0))

theorem not_completely_normal (h : D.LargeSample) : ¬CompletelyNormalSpace D.Space := by
  intro hc
  obtain ⟨A, ha, hA, S, hs, hd, he⟩ := h
  have := (IsEmbedding.inclusion ha).isInducing.completelyNormalSpace
  let f := (Subtype.val : A → D.system.Space)
  have hi : S ⊆ range f := fun x hx ↦ ⟨⟨x, hs hx⟩, rfl⟩
  have hp : IsDiscrete (f ⁻¹' S) :=
    hd.preimage continuous_subtypeVal.continuousOn Subtype.val_injective
  have := isDiscrete_iff_discreteTopology.mp hp
  exact not_completelyNormalSpace_of_continuum_le_mk
    (he.symm.trans_le (mk_preimage_of_subset_range f S hi)) inferInstance

end Carrier

namespace Forest

variable {T : Forest}

theorem Marked.large (h : T.Marked) (A : Set T.system.Space) (hc : IsClosed A)
    (hs : #A = 𝔠) (ha : T.core ⊆ A) :
    Carrier.LargeSample ⟨T.system, A, hc, hs⟩ :=
  ⟨T.core, ha, T.core_separable, T.marks, h.marks_subset, h.discrete, T.marks_size⟩

theorem Marked.large_full (h : T.Marked) : (Carrier.full T.system).LargeSample :=
  h.large _ _ _ (subset_univ _)

theorem Marked.large_core (h : T.Marked) : h.carrier.LargeSample :=
  h.large _ _ _ Subset.rfl

end Forest

end TopologyByExample.TwinPatches
