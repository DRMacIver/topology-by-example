/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklySigmaDiscrete
public import TopologyByExample.Theorems.LeafBundle013
public import TopologyByExample.Theorems.TinyBundle018
public import TopologyByExample.Theorems.NormalCountablyMetacompact

/-!
# Countable paracompactness of normal weakly σ-discrete spaces

Every finite initial segment has finite Cantor–Bendixson rank. The countable
closed sum theorem for countable metacompactness then applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.WeaklySigmaDiscreteSpace

variable {X : Type*} [TopologicalSpace X]

private theorem finiteRank_initial (D : ℕ → Set X) (hd : ∀ i, IsDiscrete (D i))
    (hc : ∀ i, IsClosed (⋃ j < i, D j)) (n : ℕ) :
    FiniteCantorBendixsonRankSpace (⋃ j < n, D j : Set X) := by
  let F (i : ℕ) := ⋃ j < i, D j
  let A (i : ℕ) := (Subtype.val : F n → X) ⁻¹' F i
  have lower (k : ℕ) (S : Set (F n)) (hs : S ⊆ A (k + 1)) : cbDerivedSet S ⊆ A k := by
    have hd' : IsDiscrete ((Subtype.val : F n → X) ⁻¹' D k) :=
      (hd k).preimage continuous_subtypeVal.continuousOn Subtype.val_injective
    have ha : IsClosed (A k) := (hc k).preimage continuous_subtypeVal
    have he : A (k + 1) = A k ∪ (Subtype.val : F n → X) ⁻¹' D k := by
      simp only [A, F, biUnion_lt_succ, preimage_union]
    rw [he] at hs
    intro x hx
    by_contra h
    obtain ⟨U, hU, hUx⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd' x
      ((hs hx.1).resolve_left h)
    obtain ⟨y, ⟨hyU, hyA⟩, hyS, hyx⟩ :=
      mem_closure_iff.mp hx.2 _ (hU.inter ha.isOpen_compl)
        ⟨(hUx.symm.subset (mem_singleton x)).1, h⟩
    exact hyx (hUx.subset ⟨hyU, (hs hyS).resolve_left hyA⟩)
  have hiter (i k : ℕ) (he : i + k = n) : cbDerivedSetIter i (univ : Set (F n)) ⊆ A k := by
    induction i generalizing k with
    | zero =>
      rw [zero_add] at he
      subst k
      exact fun x _ ↦ x.property
    | succ i ih =>
      exact lower _ _ (ih (k + 1) (by simpa only [Nat.succ_add, Nat.add_succ] using he))
  refine ⟨n, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  have : x.val ∈ ⋃ j < 0, D j := hiter n 0 rfl hx
  simp at this

/-- Every normal weakly σ-discrete space is countably paracompact. -/
theorem countablyParacompact [NormalSpace X] [WeaklySigmaDiscreteSpace X] :
    CountablyParacompactSpace X := by
  obtain ⟨D, hd, hc, he⟩ := out (X := X)
  let F (n : ℕ) := ⋃ i < n, D i
  have : CountablyMetacompactSpace X := by
    refine countablyMetacompactSpace_of_countable_closed_cover F hc ?_ fun n ↦ ?_
    · refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨i, hi⟩ := mem_iUnion.mp (he.symm.subset (mem_univ x))
      exact mem_iUnion.mpr ⟨i + 1, mem_iUnion₂.mpr ⟨i, Nat.lt_succ_self i, hi⟩⟩
    have : NormalSpace (F n) := (hc n).isClosedEmbedding_subtypeVal.normalSpace
    have : FiniteCantorBendixsonRankSpace (F n) := finiteRank_initial D hd hc n
    have : CountablyParacompactSpace (F n) := countablyParacompact_of_normal_finiteRank
    infer_instance
  exact countablyParacompactSpace_of_normal_countablyMetacompact

end TopologyByExample.WeaklySigmaDiscreteSpace
