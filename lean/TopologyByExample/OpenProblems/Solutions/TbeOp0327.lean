/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.WeightBridge
public import TopologyByExample.Spaces.SigmaProduct.PerfectGroup

/-!
# A pseudocompact group with no proper dense pseudocompact subgroup

Take the countable-support subgroup of an uncountable power of a nontrivial finite
perfect group, with the topology inherited from the product of discrete groups. Every
sequence lies in a compact subspace, and every countable set misses some coordinate.

A dense pseudocompact subgroup realizes every countable coordinate pattern of the group.
Given two elements, first match the first element on the support of the second, then
match the second on the support of the first match. The resulting commutator is exactly
the original one. Perfectness and finiteness of the factor now give the whole group. These
general facts are in `SigmaProduct.PerfectGroup`; this file applies them to the catalogue
statement.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter TopologicalSpace
open scoped Cardinal
open TopologyByExample.SigmaProduct

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0327

/-- Countably many elements cannot be dense when the index set is uncountable. -/
theorem uncountable_weight (ι F : Type) [Uncountable ι] [Group F] [TopologicalSpace F]
    [T2Space F] [Nontrivial F] : ℵ₀ < topWeight (sigmaProduct ι F) := by
  by_contra! hw
  have : SecondCountableTopology (sigmaProduct ι F) :=
    CompactAbelian.topWeight_lt_aleph_one_iff.mp (Cardinal.lt_aleph_one_iff.mpr hw)
  obtain ⟨D, hD, hd⟩ := exists_countable_dense (sigmaProduct ι F)
  obtain ⟨s, hs, hx⟩ := common_support hD
  obtain ⟨t, ht⟩ := exists_ne (1 : F)
  apply not_countable_univ (α := ι)
  apply hs.mono
  intro i _
  by_contra hi
  have he : Continuous (fun x : sigmaProduct ι F ↦ x.val i) :=
    (continuous_apply i).comp continuous_subtypeVal
  have h : (diagonalOn (countable_singleton i) t).val i = 1 :=
    hd.denseRange_subtypeVal.induction_on (p := fun x ↦ x.val i = 1) _
      (isClosed_eq he continuous_const) (fun x ↦ by_contra fun hne ↦ hi (hx _ x.property hne))
  exact ht ((mulIndicator_of_mem (mem_singleton i) (fun _ ↦ t)).symm.trans h)

/-- A negative answer to Comfort's Question 2B.1 (TBE-OP-0327), witnessed by the
countable-support subgroup of the power of the alternating group on five letters
indexed by the real numbers. -/
theorem not_comfortNonAbelianPseudocompactProperDenseSubgroup :
    ¬ TopologicalGroups.ComfortNonAbelianPseudocompactProperDenseSubgroup := by
  intro h
  let F := alternatingGroup (Fin 5)
  let : TopologicalSpace F := ⊥
  have : DiscreteTopology F := ⟨rfl⟩
  obtain ⟨H, hne, hd, hp⟩ := h (sigmaProduct ℝ F) inferInstance inferInstance inferInstance
    (uncountable_weight ℝ F)
  have hF : commutator F = ⊤ := commutator_alternatingGroup_eq_top (by simp)
  exact hne (eq_univ_of_dense_pseudocompact hF hd hp)

end TopologyByExample.OpenProblems.Solutions.TbeOp0327
