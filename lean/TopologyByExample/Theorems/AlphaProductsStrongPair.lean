/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsStrongLimits
public import TopologyByExample.Theorems.AlphaProductsStrongRecursion
import all TopologyByExample.Spaces.LeafBundle013

/-!
# Incompatible selections from simultaneous approximation

Choosing one point from each of infinitely many rows gives an infinite
admissible set after thinning on either single side. Applying the same
approximation to both sides at once gives a row-finite set accumulating
at the pair of corners. No such infinite set can be admissible on both.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter

namespace TopologyByExample.Alpha.Crossed.Strong

open TopologyByExample.Alpha.Matrix

variable {I : Type} {F : Supports I}

/-- A diagonal of the input sets selected on every specified side at once. -/
theorem diagonal (H : Complete F) (B : Set Bool) (A : ℕ → Set D)
    (ha : ∀ n, (A n).Infinite) (ht : ∀ b ∈ B, ∀ n, Avoids (tests F b) (A n)) :
    ∃ (r : ℕ → ℕ) (f : ℕ → D), StrictMono r ∧ (∀ n, f n ∈ A (r n)) ∧
      (∀ n, f n ≠ (0, 0)) ∧ ∀ b ∈ B, ∀ U, Good F b U → ∀ᶠ n in blocks, f n ∈ U := by
  classical
  let e n := ((ha n).sdiff (finite_singleton (0, 0))).natEmbedding _
  let u (n m) := (e n m).val
  have hm (n m) : u n m ∈ A n := (e n m).property.1
  have hn (n m) : u n m ≠ (0, 0) := (e n m).property.2
  let x : Tuple := fun _ ↦ (0, 0)
  let s : Array := fun a i ↦ if i.2 ∈ B then u a.1 a.2 else (0, 0)
  have hs : Feasible F x s := by
    intro n T
    refine Eventually.exists ((Finset.eventually_all (l := (atTop : Filter ℕ)) T).mpr ?_)
    rintro ⟨i, t⟩ _
    by_cases hb : i.2 ∈ B
    · let C := t.elim (F (!i.2)) (fun d ↦ {d})
      have hf : (A n ∩ C).Finite := by
        cases t with
        | inl j => exact ht i.2 hb n _ (H.opposite i.2 j)
        | inr d => exact (finite_singleton d).inter_of_right _
      have hi : Injective (u n) := Subtype.val_injective.comp (e n).injective
      have h : ∀ᶠ m in atTop, u n m ∉ A n ∩ C := by
        rw [← Nat.cofinite_eq_atTop]
        exact (hf.preimage hi.injOn).eventually_cofinite_notMem
      refine h.mono fun m h' ↦ .inr ⟨rfl, ?_⟩
      change s (n, m) i ∉ C
      simpa only [s, ite_eq_left hb] using show u n m ∉ C from fun h ↦ h' ⟨hm _ _, h⟩
    exact Eventually.of_forall fun _ ↦ .inl (show s _ i = x i by simp [s, hb, x])
  obtain ⟨v, hv, hl⟩ := H.limit hs
  refine ⟨fun n ↦ (v n).1, fun n ↦ u (v n).1 (v n).2, hv,
    fun _ ↦ hm _ _, fun _ ↦ hn _ _, fun b hb U hu ↦ ?_⟩
  have h := hl (0, b) (insert (0, 0) U) (mem_insert _ _)
    fun _ _ h ↦ (hu _ h).subset (sdiff_subset_sdiff Subset.rfl (subset_insert _ _))
  refine h.mono fun n h' ↦ ?_
  simp only [s, ite_eq_left hb, mem_insert_iff] at h'
  exact h'.resolve_left (hn _ _)

/-- The required admissible selection exists on each single side. -/
theorem selects (H : Complete F) (b : Bool) (A : ℕ → Set D)
    (ha : ∀ n, (A n).Infinite) (ht : ∀ n, Avoids (tests F b) (A n)) :
    ∃ T ⊆ ⋃ n, A n, T.Infinite ∧ Avoids (tests F b) T ∧ Captures A T .four := by
  obtain ⟨r, f, hr, hm, -, hl⟩ :=
    diagonal H {b} A ha fun _ h ↦ (mem_singleton_iff.mp h).symm ▸ ht
  have ex : ∃ T, Avoids (tests F b) T ∧ (T ∩ range f).Infinite := by
    by_contra hn
    have hg : Good F b (range f)ᶜ := by
      intro T hT
      rw [sdiff_compl]
      exact by_contra fun h ↦ hn ⟨T, hT, h⟩
    obtain ⟨n, hn⟩ := blocks_exists (hl b rfl _ hg)
    exact hn (mem_range_self n)
  obtain ⟨T, hT, hi⟩ := ex
  refine ⟨T ∩ range f, ?_, hi, fun _ h ↦ (hT _ h).subset
    (inter_subset_inter inter_subset_left Subset.rfl), ?_⟩
  · rintro _ ⟨-, n, rfl⟩
    exact mem_iUnion.mpr ⟨_, hm n⟩
  intro he
  apply hi
  apply ((Set.Finite.preimage hr.injective.injOn he).image f).subset
  rintro _ ⟨hz, n, rfl⟩
  exact ⟨n, ⟨f n, hm n, hz, mem_range_self n⟩, rfl⟩

/-- Complete supports yield a pair of incompatible matrix tests. -/
def pair (H : Complete F) : Pair where
  tests := tests F
  rows := H.rows_pass
  select := selects H
  separate A hr h₀ h₁ := by
    have ha : A ∈ tests F false := ⟨hr, fun i ↦ h₁ _ (mem_range_self i)⟩
    simpa only [inter_self] using h₀ _ ha
  witness := by
    obtain ⟨r, f, hr, hm, hn, hl⟩ := diagonal H univ (fun n ↦ row (n + 1))
      (fun n ↦ row_infinite _) (fun b _ n ↦ H.rows_pass b _)
    refine ⟨range f, ?_, ?_, fun U V hu hv ↦ ?_⟩
    · intro k
      apply ((finite_Iic k).image f).subset
      rintro _ ⟨hk, n, rfl⟩
      have he : r n + 1 = k := (show (f n).1 = r n + 1 from hm n).symm.trans hk
      exact ⟨n, (hr.id_le n).trans ((Nat.le_succ _).trans_eq he), rfl⟩
    · rintro ⟨n, he⟩
      exact hn n he
    obtain ⟨n, h⟩ := blocks_exists ((hl false trivial _ hu).and (hl true trivial _ hv))
    exact ⟨_, mem_range_self n, h⟩

end TopologyByExample.Alpha.Crossed.Strong
