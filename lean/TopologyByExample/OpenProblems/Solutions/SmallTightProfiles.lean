/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems

/-!
# Small compacta of countable tightness that fail sequential compactness

The cardinal reduction and exclusions use only the model hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace
open scoped TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions.SmallTightProfiles

open CompactHausdorff

/-- The topological input from the small T-algebra models. -/
@[expose] def Seed : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
    CardinalityAtMostContinuum X ∧ CountablyTightSpace X ∧ ¬ SeqCompactSpace X ∧
    ZeroDimensionalSpace X ∧ SeparableSpace X

open Cardinal FrontierMined

/-- The input from a binary T-algebra of height ω₁. The branch coding, not
the size of the Boolean algebra, is what bounds the cardinality. -/
@[expose] def BranchModel (hs : Bool) : Prop :=
  2 ^ (ℵ₁ : Cardinal.{0}) = 𝔠 ∧
  ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ Infinite X ∧
    Nonempty (X ↪ (OmegaOne → Bool)) ∧ ZeroDimensionalSpace X ∧ SeparableSpace X ∧
    CountablyTightSpace X ∧ ¬ HasNontrivialConvergentSequence X ∧
    (hs = true → HereditarilySeparableSpace X)

/-- Cardinal reduction and the positive sides for TBE-OP-4522 and TBE-OP-4836. -/
theorem branch_reduction {hs : Bool} (h : BranchModel hs) :
    Seed ∧ ChFrontier02CardLeCAndCountTightAndNotSeqCompact ∧
      (hs = true → ChFrontier35CardLeCAndNotSeqCompactAndHsep) := by
  obtain ⟨hp, X, t, hc, ht, hi, ⟨e⟩, hz, hs, hct, hn, hh⟩ := h
  have hcard : CardinalityAtMostContinuum X := by
    apply (Cardinal.mk_le_of_injective e.injective).trans
    simpa [mk_arrow, OmegaOne] using hp.le
  have hns : ¬ SeqCompactSpace X := fun _ ↦
    hn (seqCompact_infinite_hasNontrivialConvergentSequence (not_finite_iff_infinite.mpr hi))
  exact ⟨⟨X, t, hc, ht, hcard, hct, hns, hz, hs⟩, ⟨X, t, hc, ht, hcard, hct, hns⟩,
    fun he ↦ ⟨X, t, hc, ht, hcard, hns, hh he⟩⟩

/-- The opposite side for both questions, in particular under CH. -/
theorem exclude (h : 2 ^ (ℵ₁ : Cardinal.{0}) ≠ 𝔠) :
    ¬ ChFrontier02CardLeCAndCountTightAndNotSeqCompact ∧
      ¬ ChFrontier35CardLeCAndNotSeqCompactAndHsep := by
  constructor
  · rintro ⟨X, _, _, _, hx, _, hn⟩
    exact hn (not_two_pow_aleph_one_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact h hx)
  · rintro ⟨X, _, _, _, hx, hn, _⟩
    exact hn (not_two_pow_aleph_one_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact h hx)

end TopologyByExample.OpenProblems.Solutions.SmallTightProfiles
