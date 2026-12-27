/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingFunctionsReindex
import TopologyByExample.Theorems.CocountableBijection
import Mathlib.Tactic.TypeStar

/-!
# Homotopy types of the finite-range spaces

For uncountable label sets a homotopy equivalence comes, up to homotopy,
from a bijection of labels, hence from a homeomorphism. All countable label
sets give the contractible type.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.BingFunctions

variable {A B : Type*}

open scoped ContinuousMap

private theorem countable_errors {p : A → A}
    (h : (reindex p).Homotopic (ContinuousMap.id _)) : {a | p a ≠ a}.Countable := by
  rw [← reindex_id, reindex_homotopic_iff] at h
  rw [image_id] at h
  exact h.2

/-- Every homotopy equivalence with uncountably many input labels
is represented up to homotopy by a bijection of labels. -/
theorem equiv_reindex [Uncountable A] (e : Space A ≃ₕ Space B) :
    ∃ p : A ≃ B, e.toFun.Homotopic (reindex p) := by
  have : Uncountable B := by
    rw [uncountable_iff_not_countable, ← contractible_iff, ← e.contractibleSpace_iff,
      contractible_iff, ← uncountable_iff_not_countable]
    infer_instance
  obtain ⟨p, hp⟩ := exists_reindex e.toFun
  obtain ⟨q, hq⟩ := exists_reindex e.invFun
  have ha : {a | q (p a) ≠ a}.Countable := by
    apply countable_errors (p := q ∘ p)
    rw [reindex_comp]
    exact (hq.comp hp).symm.trans e.left_inv
  have hb : {b | p (q b) ≠ b}.Countable := by
    apply countable_errors (p := p ∘ q)
    rw [reindex_comp]
    exact (hp.comp hq).symm.trans e.right_inv
  obtain ⟨r, hr⟩ := equiv_of_countable_errors ha hb
  refine ⟨r, hp.trans (ContinuousMap.Homotopic.symm ?_)⟩
  exact (reindex_homotopic_iff _ _).mpr ⟨hr.image _, hr.image _⟩

/-- Which label sets give the same homotopy type? -/
theorem homotopyEquiv_iff :
    Nonempty (Space A ≃ₕ Space B) ↔ (Countable A ∧ Countable B) ∨ Nonempty (A ≃ B) := by
  constructor
  · rintro ⟨e⟩
    by_cases h : Countable A
    · exact Or.inl ⟨h, contractible_iff.mp (e.contractibleSpace_iff.mp (contractible_iff.mpr h))⟩
    have : Uncountable A := by rwa [uncountable_iff_not_countable]
    obtain ⟨p, -⟩ := equiv_reindex e
    exact Or.inr ⟨p⟩
  rintro (⟨ha, hb⟩ | h)
  · obtain ⟨a⟩ := (contractible_iff.mpr ha).hequiv_unit'
    obtain ⟨b⟩ := (contractible_iff.mpr hb).hequiv_unit'
    exact ⟨a.trans b.symm⟩
  obtain ⟨p⟩ := h
  exact ⟨(reindexEquiv p).toHomotopyEquiv⟩

end TopologyByExample.BingFunctions
