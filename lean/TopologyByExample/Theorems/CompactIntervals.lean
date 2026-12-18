/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.SparseTwin005
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.DimensionPairs
public import Mathlib.Topology.Spectral.Prespectral

/-!
# Compact subspaces of the compact complement line

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

open Topology Set

namespace TopologyByExample.CompactComplement

/-- Composing a continuous injection from a compact space into the usual line with
the identity into the coarser topology still gives a closed embedding. -/
theorem closedEmbedding_of_compact {K : Type*} [TopologicalSpace K] [CompactSpace K]
    {f : K → ℝ} (hf : Continuous f) (hi : Function.Injective f) :
    IsClosedEmbedding (ofReal ∘ f) := by
  refine .of_continuous_injective_isClosedMap (continuous_ofReal.comp hf)
    (toReal.symm.injective.comp hi) fun s hs ↦ isClosed_iff.mpr (.inr ?_)
  rw [image_comp, Set.preimage_image_eq _ (show Function.Injective ofReal from
    toReal.symm.injective)]
  exact hs.isCompact.image hf

/-- A closed copy of the interval obstructs a compact open basis. -/
theorem not_prespectralSpace : ¬ PrespectralSpace CompactComplement := by
  intro h
  have : PrespectralSpace unitInterval := PrespectralSpace.of_isClosedEmbedding _
    (closedEmbedding_of_compact (K := unitInterval) continuous_subtypeVal Subtype.val_injective)
  have : Subsingleton unitInterval := subsingleton_of_preconnected_totallyDisconnected
  exact zero_ne_one (Subsingleton.elim (0 : unitInterval) 1)

/-- Exhaust the line by closed copies of the usual compact intervals. -/
theorem countableDimensional : CountableDimensionalSpace CompactComplement := by
  let K (n : ℕ) := Icc (-(n : ℝ)) (n : ℝ)
  let f (n : ℕ) (x : K n) := ofReal x.val
  refine CountableDimensionalSpace.of_cover (fun n ↦ range (f n)) ?_ fun n ↦ ?_
  · intro x _
    obtain ⟨m, hm⟩ := exists_nat_gt |toReal x|
    exact mem_iUnion.mpr ⟨m, ⟨⟨toReal x, abs_le.mp hm.le⟩, ofReal_toReal _⟩⟩
  · have : CompactSpace (K n) := isCompact_iff_compactSpace.mp isCompact_Icc
    have h : IsClosedEmbedding (f n) :=
      closedEmbedding_of_compact continuous_subtypeVal Subtype.val_injective
    have : EmbeddableInRealLine (range (f n)) :=
      ⟨⟨_, IsEmbedding.subtypeVal.comp h.isEmbedding.toHomeomorph.symm.isEmbedding⟩⟩
    exact PolishSpaces.embeddableInRealLine_countableDimensional

end TopologyByExample.CompactComplement
