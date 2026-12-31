/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecMartin.QSet
public import TopologyByExample.Spaces.OmegaOne

/-!
# Disjoint relatively closed rows under Martin's axiom

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecMartin

open Cardinal SetTheory

/-- The first uncountable ordinal as an index type. -/
theorem cardinal : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1).ToType = ℵ₁
  rw [mk_toType, Ordinal.card_omega]

theorem square : #(OmegaOne × OmegaOne) = ℵ₁ := by
  rw [mk_prod, lift_id, cardinal, Cardinal.mul_eq_self aleph0_lt_aleph_one.le]

variable {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y] [T1Space Y]

/-- On a square array of distinct points, each row has an uncountable
part lying in a closed set that misses every other row. -/
theorem row (hm : MartinsAxiomKappa ℵ₁) {e : OmegaOne × OmegaOne → Y}
    (he : Injective e) (i : OmegaOne) :
    ∃ C : Set Y, IsClosed C ∧ ¬ {j : OmegaOne | e (i, j) ∈ C}.Countable ∧
      ∀ p, e p ∈ C → p.1 = i := by
  obtain ⟨C, hc, ht⟩ := closed_cover hm aleph0_lt_aleph_one.le square.le he {p | p.1 = i}
  have h : ∃ n, ¬ {j : OmegaOne | e (i, j) ∈ C n}.Countable := by
    by_contra! hn
    apply not_countable (α := OmegaOne)
    refine countable_univ_iff.mp ((countable_iUnion hn).mono fun j _ ↦ ?_)
    obtain ⟨n, hh⟩ := (ht (i, j)).mp rfl
    exact mem_iUnion.mpr ⟨n, hh⟩
  obtain ⟨n, hn⟩ := h
  exact ⟨C n, hc n, hn, fun p hp ↦ (ht p).mpr ⟨n, hp⟩⟩

/-- Every uncountable subset of a second countable T₁ space has
an uncountable subspace with uncountably many pairwise disjoint
uncountable relatively closed subsets. -/
theorem rows (hm : MartinsAxiomKappa ℵ₁) {S : Set Y} (hs : ¬ S.Countable) :
    ∃ e : OmegaOne × OmegaOne → Y, Injective e ∧ range e ⊆ S ∧
      ∀ i, ∃ C : Set Y, IsClosed C ∧ ¬ {j : OmegaOne | e (i, j) ∈ C}.Countable ∧
        ∀ p, e p ∈ C → p.1 = i := by
  have h : #(OmegaOne × OmegaOne) ≤ #S := by
    rw [square, aleph_one_le_iff, ← not_le, le_aleph0_iff_set_countable]
    exact hs
  obtain ⟨f⟩ := (Cardinal.le_def _ _).mp h
  let e := Subtype.val ∘ f
  have hi : Injective e := Subtype.val_injective.comp f.injective
  exact ⟨e, hi, range_subset_iff.mpr fun p ↦ (f p).property, row hm hi⟩

end TopologyByExample.NodecMartin
