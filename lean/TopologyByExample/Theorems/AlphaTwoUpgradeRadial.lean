/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoUpgradeCharacter
public import TopologyByExample.Theorems.AlphaTwoUpgradeWeight
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems

/-!
# Small compact subgroups in radial and completely normal groups

Radial or completely normal dyadic compacta are metrizable. Their weight
bound passes back through the Hausdorff reflection. For the α-properties
there is an analogous bound in the absence of βℕ when the bounding number
is maximal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.CompactGroup

open Cardinals CardinalCharacteristics

universe u

variable {G : Type u} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
  {X : Type u} [TopologicalSpace X]

private theorem countable_weight [CompactSpace G] {f : G → X} (hf : IsEmbedding f)
    (h : RadialSpace X ∨ CompletelyNormalSpace X) : weight G ≤ ℵ₀ := by
  obtain ⟨hd, hw, s, -, hs, -⟩ := dyadic_reflection (G := G)
  have he : IsEmbedding (f ∘ s) := hf.comp hs
  have : MetrizableSpace (SeparationQuotient G) := by
    rcases h with h | h
    · have := CompactHausdorff.radial_of_isEmbedding he
      exact CompactHausdorff.dyadic_radial_metrizable
    have := CompactHausdorff.completelyNormal_of_isEmbedding he
    exact CompactHausdorff.dyadic_completelyNormal_metrizable
  rw [hw]
  exact (weight_eq_aleph0_iff.mpr inferInstance).le

private theorem small_of_no_beta [CompactSpace G] {f : G → X} (hf : IsEmbedding f)
    (h : ¬ ContainsBetaNat X) (hb : boundingNumber = 𝔠) :
    weight G < Cardinal.lift.{u} boundingNumber := by
  obtain ⟨hd, hw, s, -, hs, -⟩ := dyadic_reflection (G := G)
  have he : IsEmbedding (f ∘ s) := hf.comp hs
  have hn : ¬ ContainsBetaNat (SeparationQuotient G) := by
    rintro ⟨g, hg⟩
    exact h ⟨_, he.comp hg⟩
  rw [hw]
  exact (CompactHausdorff.dyadic_alpha_iff .one).mp
    (CompactHausdorff.dyadic_one_of_no_beta hn hb)

variable [AdmitsTopologicalGroupStructure X]

/-- Radiality or complete normality gives first countability for groups of
pointwise countable type. -/
theorem first_countable (ht : PointwiseCountableType X)
    (h : RadialSpace X ∨ CompletelyNormalSpace X) : FirstCountableTopology X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  obtain ⟨K, hc, hb⟩ := compact_subgroup ht
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  exact character_eq_aleph0_iff.mp (le_antisymm ((character_le K hb).trans
    (countable_weight IsEmbedding.subtypeVal h)) (aleph0_le_character _))

/-- Every radial ω-bounded group satisfies α₁. -/
theorem one_radial [hr : RadialSpace X]
    (hb : ∀ S : Set X, S.Countable → IsCompact (closure S)) : Space .one X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  apply closed_separable_iff.mpr
  intro C _ _
  obtain ⟨K, hc, hCK⟩ := compact_hull hb C
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  have hw : weight K ≤ ℵ₀ := countable_weight IsEmbedding.subtypeVal (.inl hr)
  have : SecondCountableTopology K :=
    weight_eq_aleph0_iff.mp (le_antisymm hw (aleph0_le_weight _))
  have : Space .one K := firstCountable
  exact of_embedding (IsEmbedding.inclusion hCK)

/-- When the bounding number is maximal, groups of pointwise countable type
without βℕ satisfy α₁. -/
theorem one_local_no_beta (ht : PointwiseCountableType X)
    (h : ¬ ContainsBetaNat X) (hb : boundingNumber = 𝔠) : Space .one X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  obtain ⟨K, hc, hk⟩ := compact_subgroup ht
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  exact one_of_character ((character_le K hk).trans_lt
    (small_of_no_beta IsEmbedding.subtypeVal h hb))

/-- The corresponding implication for ω-bounded groups. -/
theorem one_omega_no_beta (hc : ∀ S : Set X, S.Countable → IsCompact (closure S))
    (h : ¬ ContainsBetaNat X) (hb : boundingNumber = 𝔠) : Space .one X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  apply closed_separable_iff.mpr
  intro C _ _
  obtain ⟨K, hk, hCK⟩ := compact_hull hc C
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : Space .one K := one_of_small_weight
    (small_of_no_beta IsEmbedding.subtypeVal h hb)
  exact of_embedding (IsEmbedding.inclusion hCK)

end TopologyByExample.Alpha.CompactGroup
