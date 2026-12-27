/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestBasis
public import TopologyByExample.Theorems.FullPermutationActions

/-!
# Freely permuting the rows with no recorded answers

Every patch requiring one test avoids all the empty records. This
leaves a clopen discrete set of rows, one at each height.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set

variable (D : Data)

open Space

/-- The empty prescription at each height. -/
def blank : ℕ ↪ D.Space where
  toFun n := row ⟨∅, fun _ _ _ h ↦ (Finset.notMem_empty _ h).elim, n⟩
  inj' _ _ he := congrArg Row.height (row.inj he)

theorem blank_avoided (i : D.I) (y : D.Y) (x : D.Space) (hx : x ∈ D.patch y {i} 0) :
    x ∉ range D.blank := by
  rintro ⟨n, rfl⟩
  exact Finset.notMem_empty _ (hx.2 i (Finset.mem_singleton_self i))

variable [Nonempty D.I]

theorem permute_continuous (f : Equiv.Perm D.Space)
    (hf : ∀ x, x ∉ range D.blank → f x = x) : Continuous f := by
  obtain ⟨i⟩ := ‹Nonempty D.I›
  rw [continuous_def]
  intro U ho
  refine D.open_iff.mpr fun y hy ↦ ?_
  have he := hf _ (D.blank_avoided i y _ (D.mem_patch _ _ _))
  obtain ⟨J, k, hj⟩ := D.open_iff.mp ho y (he ▸ show f (tip y) ∈ U from hy)
  classical
  refine ⟨insert i J, k, fun x hx ↦ ?_⟩
  change f x ∈ U
  have hi : ({i} : Finset D.I) ⊆ insert i J := Finset.singleton_subset_iff.mpr
    (Finset.mem_insert_self _ _)
  rw [hf x (D.blank_avoided i y x (D.patch_mono _ hi (Nat.zero_le _) hx))]
  exact hj (D.patch_mono _ (Finset.subset_insert _ _) le_rfl hx)

theorem permutations : FullPermutationActions.Realises ℕ D.Space := by
  refine ⟨D.blank, fun σ ↦ ?_⟩
  let f := σ.viaEmbedding D.blank
  have hf (x) (hx : x ∉ range D.blank) : f x = x :=
    σ.viaEmbedding_apply_of_notMem D.blank x hx
  exact ⟨⟨f, D.permute_continuous f hf, D.permute_continuous f.symm
    fun x hx ↦ f.symm_apply_eq.mpr (hf x hx).symm⟩, σ.viaEmbedding_apply D.blank⟩

theorem not_torsion : ¬ TorsionHomeomorphismGroup D.Space :=
  FullPermutationActions.not_torsion D.permutations

theorem not_abelian : ¬ AbelianHomeomorphismGroup D.Space :=
  FullPermutationActions.not_abelian D.permutations

theorem homeomorphisms_uncountable : ¬ CountableHomeomorphismGroup D.Space :=
  FullPermutationActions.not_countable D.permutations

end TopologyByExample.FiniteTests.Data
