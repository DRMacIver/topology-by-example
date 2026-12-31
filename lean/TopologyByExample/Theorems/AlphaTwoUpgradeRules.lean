/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoUpgradeDensity
public import TopologyByExample.Theorems.AlphaTwoUpgradeCovers
import TopologyByExample.Theorems.AlphaProductsCopies
import TopologyByExample.Theorems.CountableChainCondition
import all TopologyByExample.Theorems.AlphaTwoDyadic

/-!
# The character threshold and its consequences

For groups of pointwise countable type,
the five α-properties have exactly the same character threshold. The same
argument bounds the weight of every weakly Lindelöf subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.CompactGroup

open Cardinals CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X] [AdmitsTopologicalGroupStructure X]

/-- The exact character criterion for all five α-properties. -/
theorem character_iff (h : PointwiseCountableType X) (k : Kind) :
    Space k X ↔ character X < Cardinal.lift.{u} boundingNumber := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  refine ⟨fun hk ↦ ?_, fun hχ ↦ of_one (one_of_character hχ)⟩
  have : Space .four X := by
    cases k with
    | one => exact of_one hk
    | half => exact three_four (two_three (half_two hk))
    | two => exact three_four (two_three hk)
    | three => exact three_four hk
    | four => exact hk
  exact small_character h

/-- The weakest α-property implies the strongest. -/
theorem one_of_local [hfour : Space .four X]
    (h : PointwiseCountableType X) : Space .one X :=
  (character_iff h .one).mpr ((character_iff h .four).mp hfour)

/-- Every weakly Lindelöf group of pointwise countable type is k-Lindelöf. -/
theorem cover_of_admits [WeaklyLindelofSpace X] (h : PointwiseCountableType X) :
    CoverGames.CountableSubcover .compact X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  exact k_lindelof h

/-- The α₄ bound controls weight under weak Lindelöfness. -/
theorem weight_of_local [WeaklyLindelofSpace X] [Space .four X]
    (h : PointwiseCountableType X) :
    WeightAtMostContinuum X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  have hw : weight X ≤ character X := weight_le_character IsInducing.id
  exact weight_le_continuum_iff.mp
    ((hw.trans (small_character h).le).trans CompactHausdorff.lift_bounding_le)

/-- Weight at most continuum gives separability under weak Lindelöfness. -/
theorem separable_of_local [WeaklyLindelofSpace X] [WeightAtMostContinuum X]
    (h : PointwiseCountableType X) :
    SeparableSpace X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  exact separable h

omit [AdmitsTopologicalGroupStructure X] in
private theorem exclude_beta (h : ∀ C : Set X, SeparableSpace C →
    weight C < Cardinal.lift.{u} boundingNumber) : ¬ ContainsBetaNat X := by
  rintro ⟨f, hf⟩
  have he : IsEmbedding (rangeFactorization f) :=
    ⟨IsEmbedding.subtypeVal.isInducing.of_comp_iff.mp hf.isInducing,
      fun _ _ he ↦ hf.injective (congrArg Subtype.val he)⟩
  have hd : DenseRange (pure : ℕ → Ultrafilter ℕ) := denseRange_pure
  have : SeparableSpace (Ultrafilter ℕ) := hd.separableSpace'
  have hs : SeparableSpace (range f) :=
    rangeFactorization_surjective.denseRange.separableSpace he.continuous
  exact (h _ hs).not_ge (CompactHausdorff.lift_bounding_le.trans
    (CompactHausdorff.beta_lower ⟨_, he⟩))

/-- The local character bound excludes copies of βℕ. -/
theorem no_beta [Space .four X]
    (h : PointwiseCountableType X) : ¬ ContainsBetaNat X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  apply exclude_beta
  intro C _
  have : WeaklyLindelofSpace C :=
    WeaklyLindelofSpace.of_ccc countableChainCondition_of_separableSpace
  exact (weight_le_character (f := (Subtype.val : C → X))
    IsEmbedding.subtypeVal.isInducing).trans_lt (small_character h)

/-- An ω-bounded group with α₄ contains no copy of βℕ. -/
theorem no_beta_omega [Space .four X]
    (hb : ∀ S : Set X, S.Countable → IsCompact (closure S)) : ¬ ContainsBetaNat X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  exact exclude_beta fun C _ ↦ small_subspace hb C

end TopologyByExample.Alpha.CompactGroup
