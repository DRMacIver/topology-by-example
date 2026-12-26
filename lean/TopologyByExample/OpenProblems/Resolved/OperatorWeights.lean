/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.UltrafilterOperators
public import TopologyByExample.OpenProblems.Resolved.SequenceWeights
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ2Part05
public import TopologyByExample.Spaces.UpperVietorisFinite

/-!
# Weights of compact spaces with the Grothendieck and Nikodým properties when `𝔭 = 𝔠`

Suppose that the pseudo-intersection number is the continuum. The space of ultrafilters on the
natural numbers has weight at most the continuum, no nontrivial convergent sequences, and the
Grothendieck and Nikodým properties. On the other hand, compact spaces without nontrivial
convergent sequences have weight at least the splitting number, which is at least the
pseudo-intersection number. So the four minimal weights `ncs`, `gr`, `ni` and `vhs` are all equal
to `𝔭`. This settles the positive halves of TBE-OP-1783, TBE-OP-1784, TBE-OP-2192, TBE-OP-3766 and
TBE-OP-4096. The Grothendieck and Nikodým properties are classical theorems of Grothendieck and of
Nikodým.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.BetaNatOperators

open SequenceWeights TopologyByExample.CardinalCharacteristics

private theorem infinite_ultrafilter : Infinite (Ultrafilter ℕ) :=
  Infinite.of_injective (pure : ℕ → Ultrafilter ℕ) Ultrafilter.pure_injective

/-- If `𝔭 = 𝔠`, then a class of weights of infinite compact spaces without nontrivial convergent
sequences has minimum `𝔭` as soon as it contains the weight of the space of ultrafilters. -/
private theorem sInf_eq (hp : pseudoIntersectionNumber = 𝔠) {S : Set Cardinal.{0}}
    (hS : ∀ κ ∈ S, CardinalCharacteristics.splittingNumber ≤ κ)
    (h : topWeight (Ultrafilter ℕ) ∈ S) : sInf S = pseudoIntersectionNumber := by
  refine le_antisymm ((csInf_le' h).trans ?_) (le_csInf ⟨_, h⟩ fun κ hκ ↦
    pseudoIntersectionNumber_le_splittingNumber.trans (hS κ hκ))
  rw [hp]
  exact TopologyByExample.OpenProblems.Solutions.TbeOp0791.topWeight_ultrafilter_nat_le

private theorem gr_eq (hp : pseudoIntersectionNumber = 𝔠) :
    CompactaAndHomogeneity.minGrothendieckWeight = pseudoIntersectionNumber := by
  refine sInf_eq hp ?_ ⟨Ultrafilter ℕ, _, inferInstance, inferInstance, infinite_ultrafilter,
    isGrothendieckCK, rfl⟩
  rintro κ ⟨K, _, _, _, _, hK, rfl⟩
  exact splittingNumber_le_topWeight fun hs ↦ not_grothendieck hs hK

private theorem ncs_eq (hp : pseudoIntersectionNumber = 𝔠) :
    CompactaAndHomogeneity.minNoConvSeqWeight = pseudoIntersectionNumber := by
  refine sInf_eq hp ?_ ⟨Ultrafilter ℕ, _, inferInstance, inferInstance, infinite_ultrafilter,
    fun hs ↦ not_grothendieck hs isGrothendieckCK, rfl⟩
  rintro κ ⟨K, _, _, _, _, hK, rfl⟩
  exact splittingNumber_le_topWeight hK

/-- TBE-OP-4096: `gr = 𝔭` when `𝔭 = 𝔠`. -/
theorem op4096_of_eq (hp : pseudoIntersectionNumber = 𝔠) :
    CompactaAndHomogeneity.KoszmiderGrEqP :=
  gr_eq hp

/-- TBE-OP-1783: `ni = 𝔭` when `𝔭 = 𝔠`. -/
theorem op1783_of_eq (hp : pseudoIntersectionNumber = 𝔠) : Opit2Ch38To55.KoszmiderNiEqP := by
  refine sInf_eq hp ?_ ⟨Ultrafilter ℕ, _, inferInstance, inferInstance, inferInstance,
    infinite_ultrafilter, isNikodymCK, rfl⟩
  rintro κ ⟨K, _, _, _, _, _, hK, rfl⟩
  exact splittingNumber_le_topWeight fun hs ↦ not_nikodym hs hK

/-- TBE-OP-1784: `vhs = 𝔭` when `𝔭 = 𝔠`. -/
theorem op1784_of_eq (hp : pseudoIntersectionNumber = 𝔠) : Opit2Ch38To55.KoszmiderVhsEqP := by
  refine sInf_eq hp ?_ ⟨Ultrafilter ℕ, _, inferInstance, inferInstance, inferInstance,
    infinite_ultrafilter, isGrothendieckCK, isNikodymCK, rfl⟩
  rintro κ ⟨K, _, _, _, _, _, hK, _, rfl⟩
  exact splittingNumber_le_topWeight fun hs ↦ not_grothendieck hs hK

/-- TBE-OP-2192: `gr = vhs` when `𝔭 = 𝔠`. -/
theorem op2192_of_eq (hp : pseudoIntersectionNumber = 𝔠) : Opit2Ch38To55.KoszmiderGrEqVhs :=
  (gr_eq hp).trans (op1784_of_eq hp).symm

/-- TBE-OP-3766: `ncs = gr` when `𝔭 = 𝔠`. -/
theorem op3766_of_eq (hp : pseudoIntersectionNumber = 𝔠) :
    CompactaAndHomogeneity.KoszmiderNcsEqGr :=
  (ncs_eq hp).trans (gr_eq hp).symm

end TopologyByExample.OpenProblems.Resolved.BetaNatOperators

end
