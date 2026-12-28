/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# Finite supports on a nonseparable space

For each finite support assignment there is a countable root R such that
every countable set D admits a point outside its closure whose support
meets D only in R. Otherwise, iteratively enlarge a countable set so that
every point outside the new closure has support meeting the newly added
part. At a point outside the closure of the countable union this is
impossible. Combining the roots for countably many assignments gives
a sequence of supports disjoint outside a common countable set.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CpJapanese

variable {X : Type} [TopologicalSpace X]

private theorem root (hn : ¬ SeparableSpace X) (S : X → Finset X) :
    ∃ R : Set X, R.Countable ∧ ∀ D : Set X, D.Countable →
      ∃ x ∉ closure D, ∀ y ∈ S x, y ∈ D → y ∈ R := by
  classical
  by_contra bad
  let I := {R : Set X // R.Countable}
  have step (R : I) : ∃ D : I, R.val ⊆ D.val ∧
      ∀ x ∉ closure D.val, ∃ y ∈ S x, y ∈ D.val ∧ y ∉ R.val := by
    have h : ¬ ∀ D : Set X, D.Countable → ∃ x ∉ closure D,
        ∀ y ∈ S x, y ∈ D → y ∈ R.val := fun h ↦ bad ⟨R.val, R.property, h⟩
    push Not at h
    obtain ⟨D, hc, hD⟩ := h
    refine ⟨⟨R.val ∪ D, R.property.union hc⟩, subset_union_left, fun x hx ↦ ?_⟩
    obtain ⟨y, hy, hy', hy''⟩ := hD x fun he ↦ hx (closure_mono subset_union_right he)
    exact ⟨y, hy, Or.inr hy', hy''⟩
  choose T hT ht using step
  let A : ℕ → I := Nat.rec ⟨∅, countable_empty⟩ fun _ R ↦ T R
  have hA : Monotone (fun n ↦ (A n).val) :=
    monotone_nat_of_le_succ fun n ↦ hT (A n)
  refine hn ⟨⟨_, countable_iUnion (fun n ↦ (A n).property), fun x ↦ ?_⟩⟩
  by_contra hx
  choose y hy hm ho using fun n ↦ ht (A n) x fun h ↦
    hx (closure_mono (subset_iUnion (fun k ↦ (A k).val) (n + 1)) h)
  have hs : Function.Injective (fun n ↦ (⟨y n, hy n⟩ : ↥(S x))) := by
    have ne (n m : ℕ) (hnm : n < m) : y n ≠ y m :=
      fun he ↦ ho m (he ▸ hA (Nat.succ_le_of_lt hnm) (hm n))
    intro n m h
    have he : y n = y m := congrArg Subtype.val h
    exact le_antisymm (not_lt.mp (fun h ↦ ne m n h he.symm))
      (not_lt.mp (fun h ↦ ne n m h he))
  exact Infinite.not_finite (Finite.of_injective _ hs)

/-- Pick one point for each assignment. Their supports are disjoint outside
the countable root, and every chosen point misses its closure. -/
public theorem petals (hn : ¬ SeparableSpace X) (S : ℕ → X → Finset X) :
    ∃ (R : Set X) (x : ℕ → X), R.Countable ∧ (∀ n, x n ∉ closure R) ∧
      ∀ n m, n < m → ∀ y ∈ S n (x n), y ∈ S m (x m) → y ∈ R := by
  choose B hc hb using fun n ↦ root hn (S n)
  let R := ⋃ n, B n
  have hR : R.Countable := countable_iUnion hc
  have step (m : ℕ) (u : ∀ n : ℕ, n < m → X) : ∃ x ∉ closure R,
      ∀ n (h : n < m), ∀ y ∈ S n (u n h), y ∈ S m x → y ∈ R := by
    let C (n : Iio m) := (S n (u n n.property) : Set X)
    have : Countable (Iio m) := (finite_Iio m).countable.to_subtype
    have hC : (⋃ n, C n).Countable := countable_iUnion fun n ↦ (S _ _).countable_toSet
    obtain ⟨x, hx, h⟩ := hb m _ (hR.union hC)
    refine ⟨x, fun e ↦ hx (closure_mono subset_union_left e), fun n hn y hy hy' ↦ ?_⟩
    exact mem_iUnion.mpr ⟨m, h y hy' (Or.inr (mem_iUnion.mpr ⟨⟨n, hn⟩, hy⟩))⟩
  choose T ht hT using step
  let x : ℕ → X := wellFounded_lt.fix T
  have eq (m : ℕ) : x m = T m (fun n _ ↦ x n) := WellFounded.fix_eq _ _ m
  refine ⟨R, x, hR, fun n ↦ ?_, fun n m h ↦ ?_⟩
  · rw [eq n]
    exact ht _ _
  rw [eq m]
  exact hT m (fun k _ ↦ x k) n h

end TopologyByExample.OpenProblems.Resolved.CpJapanese
