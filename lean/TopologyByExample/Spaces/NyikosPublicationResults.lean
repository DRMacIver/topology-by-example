/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosDowker

/-!
# Combined statements for the Nyikos construction

These statements collect the exact conclusions of the neighbourhood, closure
and separation results, including their normality and compactness assertions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

variable (E : StripEnumeration) (G : GuessingLadderSystem)

/-- The recursively chosen neighbourhood expressed in the original physical coordinates. -/
def physicalBasic (x : PhysicalSpace E G) (n : ℕ) : Set (PhysicalSpace E G) :=
  physicalHomeomorph E G ⁻¹'
    basic E G (physicalHomeomorph E G x).1 (physicalHomeomorph E G x).2 n

/-- Compact clopen neighbourhood bases and the exact open embeddings of earlier stages. -/
theorem compact_clopen_bases_and_stages :
    (∀ x : PhysicalSpace E G,
      (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (physicalBasic E G x) ∧
      ∀ n, IsCompact (physicalBasic E G x n) ∧ IsClopen (physicalBasic E G x n)) ∧
    (∀ a : OmegaOne, IsOpenEmbedding
      ((physicalHomeomorph E G).symm ∘ stageInclusion E G a)) := by
  constructor
  · intro x
    constructor
    · exact (physicalHomeomorph E G).isInducing.nhds_eq_comap x ▸
        (hasBasis_basic E G (physicalHomeomorph E G x).1
          (physicalHomeomorph E G x).2).comap (physicalHomeomorph E G)
    · intro n
      exact ⟨(physicalHomeomorph E G).isCompact_preimage.2 (isCompact_basic E G _ _ n),
        (isClopen_basic E G _ _ n).preimage (physicalHomeomorph E G).continuous⟩
  · intro a
    exact (physicalHomeomorph E G).symm.isOpenEmbedding.comp
      (isOpenEmbedding_stageInclusion E G a)

/-- Countable clopen envelopes together with normality of the whole constructed space. -/
theorem normal_and_countable_envelopes :
    NormalSpace (BlockSpace E G) ∧ HasCountableClopenEnvelopes (BlockSpace E G) :=
  ⟨inferInstance, countableClopenEnvelopes E G⟩

/-- Countable clopen envelopes and normality hold in every finite-height strip. -/
theorem height_normal_and_countable_envelopes (k : ℕ) :
    NormalSpace (HeightSpace E G k) ∧ HasCountableClopenEnvelopes (HeightSpace E G k) :=
  ⟨inferInstance, height_countableClopenEnvelopes E G k⟩

/-- Both the specified-ladder and arbitrary-uncountable-set closure conclusions. -/
theorem ladder_and_uncountable_closures :
    (∀ (a : OmegaOne) (ha : 0 < a.toOrd.val) (k : ℕ),
      {x : BlockSpace E G | blockCoordinate a 0 ≤ (physicalEquiv x).1 ∧ k ≤ x.2.2} ⊆
        closure (ladderRow E G a ha k)) ∧
    (∀ S : Set (BlockSpace E G), ¬ S.Countable → ∃ a : OmegaOne, ∃ k : ℕ,
      {x : BlockSpace E G | blockCoordinate a 0 ≤ (physicalEquiv x).1 ∧ k ≤ x.2.2} ⊆
        closure S) :=
  ⟨upper_rectangle_subset_closure_ladderRow E G, uncountable_closure E G⟩

end TopologyByExample.NyikosDowker
