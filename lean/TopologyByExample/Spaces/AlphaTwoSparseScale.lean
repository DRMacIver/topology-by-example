/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.GammaSets
public import TopologyByExample.Theorems.TinyBundle047
public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# A sparse tower of length 𝔟 when 𝔭 = 𝔟

Use the general recursion for towers and the bounding scale. At each
stage require the increasing enumeration of the new set to dominate
the corresponding member of the scale. If a set meets almost every
interval of a fixed partition, its enumeration has an eventual bound
depending only on the partition. This gives the sparse tower condition
used in the proof of the γ-set theorem of Orenshtein and Tsaban.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Cardinal Order

namespace TopologyByExample.Alpha.SparseScale

open CardinalCharacteristics SparseTower

/-- Every countable set of indices is strictly bounded. -/
theorem above {S : Set BoundingIndex} (h : S.Countable) :
    ∃ a : BoundingIndex, ∀ b ∈ S, b < a := by
  have hs : #S < cof BoundingIndex := by
    unfold BoundingIndex
    rw [Ordinal.cof_toType]
    exact h.le_aleph0.trans_lt
      (aleph0_lt_boundingNumber.trans_le isRegular_boundingNumber.le_cof_ord)
  exact not_isCofinal_iff.mp (fun he ↦ hs.not_ge (cof_le he))

private theorem thin (f : ℕ → ℕ) (A : Set ℕ) (ha : A.Infinite) :
    ∃ B ⊆ A, B.Infinite ∧ (A \ B).Infinite ∧
      ∃ u : ℕ → ℕ, StrictMono u ∧ range u = B ∧ ∀ n, f n < u n := by
  obtain ⟨C, hc, hi, hd, -⟩ := exists_sparse_subset ha
    (countable_empty : (∅ : Set (ℕ → ℕ)).Countable)
  choose v hv hv' using fun n ↦ hi.exists_gt n
  let u (n : ℕ) := Nat.rec (motive := fun _ ↦ ℕ) (v (f 0))
    (fun k y ↦ v (max y (f (k + 1)))) n
  have hm : StrictMono u := strictMono_nat_of_lt_succ fun n ↦
    (le_max_left (u n) (f (n + 1))).trans_lt (hv' _)
  have hsub : range u ⊆ C := by
    rintro _ ⟨n, rfl⟩
    cases n with
    | zero => exact hv _
    | succ n => exact hv _
  refine ⟨range u, hsub.trans hc, infinite_range_of_injective hm.injective,
    hd.mono (sdiff_subset_sdiff Subset.rfl hsub), u, hm, rfl, fun n ↦ ?_⟩
  cases n with
  | zero => exact hv' _
  | succ n => exact (le_max_right (u n) (f (n + 1))).trans_lt (hv' _)

private theorem bound {u m : ℕ → ℕ} (hu : StrictMono u) (hm : StrictMono m)
    (hn : {k | MissesInterval (range u) (m k) (m (k + 1))}.Finite) :
    ∀ᶠ n in atTop, u n ≤ m (2 * n) := by
  obtain ⟨b, hb⟩ := hn.bddAbove
  have hex (n : ℕ) : ∃ i, m (b + 1 + n) < u i ∧ u i < m (b + 1 + n + 1) := by
    by_contra h
    refine (show b < b + 1 + n by omega).not_ge (hb ?_)
    rintro _ ⟨i, rfl⟩ hi
    exact h ⟨i, hi⟩
  choose i hi hg using hex
  have hs : StrictMono i :=
    strictMono_nat_of_lt_succ fun n ↦ hu.lt_iff_lt.mp ((hg n).trans (hi (n + 1)))
  filter_upwards [eventually_ge_atTop (b + 2)] with n hn
  exact ((hu.monotone (hs.id_le n)).trans (hg n).le).trans (hm.monotone (by omega))

/-- A sparse tower exists at the bounding number whenever 𝔭 = 𝔟. -/
theorem exists_tower (h : pseudoIntersectionNumber = boundingNumber) :
    ∃ x : BoundingIndex → Set ℕ, IsSparseTower x := by
  obtain ⟨f, -, hf, hu⟩ := exists_bounding_scale
  have ht (i : BoundingIndex) : #(Iio i) < towerNumber :=
    (cardinal_initial_boundingIndex i).trans_le (h.ge.trans pseudoIntersectionNumber_le_towerNumber)
  let P (i : BoundingIndex) (B : Set ℕ) :=
    ∃ u : ℕ → ℕ, StrictMono u ∧ range u = B ∧ ∀ n, f i n < u n
  obtain ⟨x, hx⟩ := exists_almostDecreasing_of_step ht P (fun i ↦ thin (f i))
  have hne {i j} (h : i < j) : x i ≠ x j := by
    intro he
    have hi := ((hx j).2.2 _ h).2
    rw [he] at hi
    exact hi (by simp)
  refine ⟨x, fun i ↦ (hx i).1, fun i j hij ↦ ?_, fun i j he ↦ ?_, fun i m hm ↦ ?_⟩
  · rcases hij.eq_or_lt with rfl | h'
    · exact AlmostSubset.rfl
    exact ((hx j).2.2 i h').1
  · exact le_antisymm (not_lt.mp fun h ↦ hne h he.symm) (not_lt.mp fun h ↦ hne h he)
  by_contra hn
  apply hu
  refine ⟨fun n ↦ m (2 * n), ?_⟩
  rintro _ ⟨a, rfl⟩
  obtain ⟨j, hj⟩ := above ((countable_singleton a).insert i)
  obtain ⟨u, hmono, he, hdom⟩ := (hx j).2.1
  have hfin : {k | MissesInterval (range u) (m k) (m (k + 1))}.Finite := by
    rw [he]
    exact by_contra fun hi ↦ hn ⟨j, hj _ (mem_insert _ _), hi⟩
  filter_upwards [hf a j (hj _ (by simp)), bound hmono hm hfin] with n hlt hbound
  exact (hlt.trans (hdom n)).le.trans hbound

end TopologyByExample.Alpha.SparseScale
