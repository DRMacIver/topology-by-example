/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchCarrier
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.Door

/-!
# Separable samples of large spread

A discrete set of full cardinality in the sample forces failure
of complete normality and excludes the Toronto property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches.Carrier

open Set Cardinal Topology TopologicalSpace
open TwinPatches (code_size)

variable {Y : Type} [TopologicalSpace Y]

/-- A separable subspace containing a discrete set of the full cardinality. -/
def LargeSample (D : Carrier Y) : Prop :=
  ∃ A ⊆ D.region, SeparableSpace A ∧
    ∃ S ⊆ A, IsDiscrete S ∧ #S = 𝔠

variable (D : Carrier Y)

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


/-- A full-sized family of isolated points. -/
def ManyIsolated : Prop :=
  ∃ f : Code → D.Space, Function.Injective f ∧ ∀ a, IsOpen ({f a} : Set D.Space)

theorem not_ccc (h : D.ManyIsolated) :
    ¬∀ S : Set (Set D.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  obtain ⟨f, hi, ho⟩ := h
  let u := fun a : Code ↦ ({f a} : Set D.Space)
  have hu : Function.Injective u := singleton_injective.comp hi
  intro hc
  have hs : (range u).Countable := by
    apply hc
    · exact forall_mem_range.mpr fun a ↦ ⟨ho a, singleton_nonempty _⟩
    · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ h
      exact disjoint_singleton.mpr (fun e ↦ h (congrArg (fun x : D.Space ↦ ({x} : Set D.Space)) e))
  exact aleph0_lt_continuum.not_ge ((mk_range_eq _ hu |>.trans code_size).symm.trans_le
    hs.le_aleph0)

theorem not_toronto [Nonempty Y] [Countable Y] (h : D.LargeSample) : ¬TorontoSpace D.Space := by
  intro ht
  apply D.not_completely_normal h
  obtain ⟨A, ha, _, S, hs, hd, he⟩ := h
  let f := (Subtype.val : D.Space → D.system.Space)
  have hi : S ⊆ range f := fun x hx ↦ ⟨⟨x, ha (hs hx)⟩, rfl⟩
  have hk : #(f ⁻¹' S) = #D.Space := by
    refine le_antisymm (mk_subtype_le _) ?_
    exact D.size.trans_le (he.symm.trans_le (mk_preimage_of_subset_range f S hi))
  have hp : IsDiscrete (f ⁻¹' S) :=
    hd.preimage continuous_subtypeVal.continuousOn Subtype.val_injective
  obtain ⟨e⟩ := ht.out _ (Cardinal.eq.mp hk.symm)
  have := isDiscrete_iff_discreteTopology.mp hp
  exact e.isEmbedding.isInducing.completelyNormalSpace

end TopologyByExample.FibrePatches.Carrier
