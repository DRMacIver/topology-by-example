/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PsiExtraction
public import TopologyByExample.Theorems.Separation

/-!
# Discrete subspaces and Q-sets

Complete normality removes the closedness assumption in the extraction
of a Q-set from a separable Fréchet–Urysohn space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers

open Set Topology TopologicalSpace Cardinal PsiPartitions

/-- There is an uncountable Q-set in Cantor space. -/
def LargeQ : Prop := ∃ T : Set Bits, ¬ T.Countable ∧ QSet T

variable {X : Type} [TopologicalSpace X]

/-- Disjoint pieces of a discrete subspace of a completely normal space
have disjoint open neighbourhoods. -/
theorem separated [CompletelyNormalSpace X] {E : Set X} [DiscreteTopology E]
    {A B : Set X} (ha : A ⊆ E) (hb : B ⊆ E) (hd : Disjoint A B) :
    SeparatedNhds A B := by
  refine separatedNhds_iff_disjoint.mpr (completely_normal ?_ ?_)
  · exact disjoint_left.mpr fun _ hx hy ↦ disjoint_left.mp hd
      (closure_inter_subset_of_discreteTopology ha ⟨hx, hb hy⟩) hy
  exact disjoint_left.mpr fun _ hx hy ↦ disjoint_left.mp hd hx
    (closure_inter_subset_of_discreteTopology hb ⟨hy, ha hx⟩)

variable [T2Space X] [FrechetUrysohnSpace X] [SeparableSpace X] [CompletelyNormalSpace X]

/-- A discrete subspace need not be closed for this Q-set bound. -/
theorem qSet {E : Set X} (he : IsDiscrete E) :
    ∃ T : Set Bits, QSet T ∧ #T = #E := by
  have := isDiscrete_iff_discreteTopology.mp he
  obtain ⟨A, ha⟩ := exists_traces E
  refine ⟨A.codes, A.qSet (A.normalSpace_iff.mpr ?_), A.cardinality_codes⟩
  intro S
  exact ha S (separated (E := E) (by rintro _ ⟨i, _, rfl⟩; exact i.property)
    (by rintro _ ⟨i, _, rfl⟩; exact i.property)
    (disjoint_image_of_injective Subtype.val_injective disjoint_compl_right))

/-- In the absence of uncountable Q-sets, the spread is countable. -/
theorem countable_spread (h : ¬ LargeQ) : CountableSpread X := by
  constructor
  intro E hd
  obtain ⟨T, ht, he⟩ := qSet hd
  by_contra hn
  exact h ⟨T, fun hc ↦ hn (le_aleph0_iff_set_countable.mp (he.ge.trans hc.le_aleph0)), ht⟩

end TopologyByExample.GammaTowers
