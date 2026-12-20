/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle027
import all TopologyByExample.Theorems.LeafBundle027

/-!
# Countable boxes of bounded multiplicity

A countable colouring of pairs witnesses disjointness of boxes. The partition
argument for spread makes one coordinate witness uncountably many pairwise
disjoint open sets if the family is too large. Intersecting the largest
compatible subfamilies gives the same bound for finite multiplicity.

The proof of disjoint_boxes adapts the partition argument in David R. MacIver's
PiBounds.spread in LeafBundle027.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.PiBounds

open CardinalFunctions.SuccessorStages

universe u

variable {X : Type*} [TopologicalSpace X] {I : Type u}

variable (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable)

include hccc

/-- The ccc bounds an indexed disjoint family of nonempty open sets. -/
theorem countable_index (U : I → Set X) (ho : ∀ i, IsOpen (U i) ∧ (U i).Nonempty)
    (hd : ∀ i j, i ≠ j → Disjoint (U i) (U j)) : Countable I := by
  have hc : (range U).Countable := by
    apply hccc _ (forall_mem_range.mpr ho)
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
    exact hd i j (fun e ↦ h (congrArg U e))
  have : Countable (range U) := hc.to_subtype
  apply Function.Injective.countable (f := Set.rangeFactorization U)
  intro i j h
  by_contra hn
  obtain ⟨x, hx⟩ := (ho i).2
  exact disjoint_left.mp (hd i j hn) hx ((show U i = U j from congrArg Subtype.val h) ▸ hx)

/-- Pairwise disjoint boxes in the countable box power of a ccc space. -/
theorem disjoint_boxes (B : I → ℕ → Set X)
    (ho : ∀ i n, IsOpen (B i n) ∧ (B i n).Nonempty)
    (hd : ∀ i j, i ≠ j → ∃ n, Disjoint (B i n) (B j n)) : #I ≤ 𝔠 := by
  classical
  rcases isEmpty_or_nonempty I with h | h
  · exact mk_le_aleph0.trans aleph0_le_continuum
  by_contra hn
  choose! k hk using hd
  obtain ⟨x, y, -, hc⟩ := pattern (fun i j ↦ (k i j, 0)) hn
  let J := Stage (ℵ₀ : Cardinal.{u})
  let A (n : ℕ) := {i : J | k (x i) y = n}
  have ha (n : ℕ) : (A n).Countable := by
    apply countable_coe_iff.mp
    apply countable_index hccc (fun i : A n ↦ B (x i) n) (fun _ ↦ ho _ _)
    have aux (i j : A n) (hij : i < j) : Disjoint (B (x i) n) (B (x j) n) := by
      have he : k (x i) (x j) = n := (congrArg Prod.fst (hc _ _ hij).2).trans i.property
      have hh := hk _ _ (hc _ _ hij).1
      rw [he] at hh
      exact hh
    intro i j hij
    exact (lt_or_gt_of_ne hij).elim (aux i j) fun h ↦ (aux j i h).symm
  have hall : (univ : Set J).Countable := (countable_iUnion ha).mono fun i _ ↦
    mem_iUnion.mpr ⟨k (x i) y, rfl⟩
  have hle := le_aleph0_iff_set_countable.mpr hall
  rw [mk_univ, cardinal_stage] at hle
  exact (Order.lt_succ _).not_ge hle

/-- For boxes of uniformly bounded finite multiplicity in the countable box power
of a ccc space, the index set has size at most continuum. -/
theorem bounded_boxes (B : I → ℕ → Set X)
    (ho : ∀ i n, IsOpen (B i n) ∧ (B i n).Nonempty) (d : ℕ)
    (hd : ∀ t : Finset I, (∀ n, ∃ z, ∀ i ∈ t, z ∈ B i n) → t.card ≤ d) : #I ≤ 𝔠 := by
  classical
  let meets (t : Finset I) := ∀ n, ∃ z, ∀ i ∈ t, z ∈ B i n
  suffices ∀ S : Set I, (∀ t : Finset I, ↑t ⊆ S → meets t → t.card ≤ d) → #S ≤ 𝔠 by
    simpa only [mk_univ] using this univ (fun t _ ↦ hd t)
  clear hd
  induction d with
  | zero =>
    intro S hS
    have he : S = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro i hi
      have h := hS {i} (by simpa only [Finset.coe_singleton, singleton_subset_iff]) (by
        intro n
        obtain ⟨z, hz⟩ := (ho i n).2
        exact ⟨z, fun j hj ↦ (Finset.mem_singleton.mp hj).symm ▸ hz⟩)
      rw [Finset.card_singleton] at h
      exact Nat.not_succ_le_zero 0 h
    rw [he, mk_eq_zero]
    exact zero_le
  | succ d ih =>
    intro S hS
    let T := {t : Finset I | ↑t ⊆ S ∧ meets t ∧ t.card = d + 1}
    let U (t : T) (n : ℕ) := ⋂ i ∈ t.val, B i n
    have ht : #T ≤ 𝔠 := by
      apply disjoint_boxes hccc U
      · intro t n
        obtain ⟨z, hz⟩ := t.property.2.1 n
        exact ⟨isOpen_biInter_finset fun i _ ↦ (ho i n).1, z, mem_iInter₂.mpr hz⟩
      intro s t hne
      by_contra! h
      have hst : meets (s.val ∪ t.val) := by
        intro n
        obtain ⟨z, hs, ht⟩ := not_disjoint_iff.mp (h n)
        exact ⟨z, fun i hi ↦ (Finset.mem_union.mp hi).elim (mem_iInter₂.mp hs i)
          (mem_iInter₂.mp ht i)⟩
      have hle := hS _ (by rw [Finset.coe_union]; exact union_subset s.property.1 t.property.1) hst
      apply hne
      apply Subtype.ext
      exact (Finset.eq_of_subset_of_card_le Finset.subset_union_left
        (hle.trans_eq s.property.2.2.symm)).trans
          (Finset.eq_of_subset_of_card_le Finset.subset_union_right
            (hle.trans_eq t.property.2.2.symm)).symm
    let R := ⋃ t : T, (t.val : Set I)
    have hr : #R ≤ 𝔠 := union_size ht _ fun t ↦
      (le_aleph0_iff_set_countable.mpr t.val.finite_toSet.countable).trans aleph0_le_continuum
    have hs : #↥(S \ R) ≤ 𝔠 := by
      apply ih
      intro t hsub hm
      by_contra! h
      have he := le_antisymm (hS t (hsub.trans sdiff_subset) hm) h
      let u : T := ⟨t, hsub.trans sdiff_subset, hm, he⟩
      obtain ⟨i, hi⟩ := Finset.card_pos.mp (show 0 < t.card by rw [he]; exact Nat.succ_pos d)
      exact (hsub hi).2 (mem_iUnion.mpr ⟨u, hi⟩)
    have hsub : S ⊆ (S \ R) ∪ R := fun i hi ↦ or_iff_not_imp_right.mpr fun h ↦ ⟨hi, h⟩
    exact (mk_le_mk_of_subset hsub).trans ((mk_union_le _ _).trans
      ((add_le_add hs hr).trans_eq continuum_add_self))

end TopologyByExample.PiBounds
