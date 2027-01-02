/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin009
import Mathlib.Order.Interval.Set.Infinite

/-!
# Keeping infinitely many missed cells

The constraints consist of disjoint cells and an infinite set of indices
for each constraint. From an infinite set meeting each cell finitely,
keep infinitely many points while still missing infinitely many of the
specified cells in every constraint.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.Alpha.Transversal.DominatingMad

open CardinalCharacteristics
open Cardinal hiding univ

private theorem strict_escape {I : Type} (hi : #I < dominatingNumber) (f : I → ℕ → ℕ) :
    ∃ z : ℕ → ℕ, StrictMono z ∧ ∀ i, ¬z ≤ᶠ[atTop] f i := by
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt
    (F := range f) (mk_range_le.trans_lt hi)
  let z : ℕ → ℕ := Nat.rec (g 0) fun n v ↦ max (v + 1) (g (n + 1))
  have hz (n : ℕ) : g n ≤ z n := by
    cases n with
    | zero => exact le_rfl
    | succ n => exact le_max_right _ _
  refine ⟨z, strictMono_nat_of_lt_succ (fun n ↦ ?_), fun i he ↦ ?_⟩
  · exact (Nat.lt_succ_self _).trans_le (le_max_left _ _)
  exact hg _ (mem_range_self i) (he.mono fun n hn ↦ (hz n).trans hn)

variable {X I : Type}

/-- Fewer than 𝔡 constraints can be preserved simultaneously. Each constraint
specifies infinitely many cells and asks to miss infinitely many of them. -/
theorem retain (hi : #I < dominatingNumber) (t : I → ℕ → Set X)
    (hd : ∀ i, Pairwise (Disjoint on t i)) (J : I → Set ℕ) (hj : ∀ i, (J i).Infinite)
    {Y : Set X} (hy : Y.Infinite) (hf : ∀ i n, (t i n ∩ Y).Finite) :
    ∃ Z ⊆ Y, Z.Infinite ∧ ∀ i, {n ∈ J i | Disjoint (t i n) Z}.Infinite := by
  let y (k : ℕ) := (hy.natEmbedding Y k).val
  have hy' : Injective y := Subtype.val_injective.comp (hy.natEmbedding Y).injective
  let a (i : I) (m : ℕ) := ((hj i).sdiff (finite_Iic m)).natEmbedding _
  let row (i : I) (m : ℕ) (k : Fin (m + 1)) := (a i m k).val
  have hr (i : I) (m : ℕ) : Injective (row i m) :=
    (Subtype.val_injective.comp (a i m).injective).comp Fin.val_injective
  have hb (i : I) (m : ℕ) :
      (y ⁻¹' ⋃ k, t i (row i m k) ∩ Y).Finite :=
    (finite_iUnion (fun k ↦ hf i (row i m k))).preimage hy'.injOn
  choose f hbound using fun i m ↦ (hb i m).bddAbove
  obtain ⟨z, hz, he⟩ := strict_escape hi f
  refine ⟨range (y ∘ z), range_subset_iff.mpr (fun k ↦ (hy.natEmbedding Y (z k)).property),
    infinite_range_of_injective (hy'.comp hz.injective), fun i ↦ ?_⟩
  by_contra hn
  obtain ⟨N, hN⟩ := (not_infinite.mp hn).bddAbove
  apply he i
  filter_upwards [eventually_ge_atTop N] with m hm
  by_contra! h
  have hit (k : Fin (m + 1)) : ∃ l : Fin m, y (z l) ∈ t i (row i m k) := by
    have hp : row i m k ∈ J i \ Iic m := (a i m k).property
    have hnd : ¬Disjoint (t i (row i m k)) (range (y ∘ z)) :=
      fun h' ↦ hp.2 ((hN ⟨hp.1, h'⟩).trans hm)
    obtain ⟨_, hx, l, rfl⟩ := not_disjoint_iff.mp hnd
    have hle : z l ≤ f i m :=
      hbound i m (mem_iUnion.mpr ⟨k, hx, (hy.natEmbedding Y (z l)).property⟩)
    exact ⟨⟨l, hz.lt_iff_lt.mp (hle.trans_lt h)⟩, hx⟩
  choose l hl using hit
  have hl' : Injective l := by
    intro k k' hkk
    by_contra hne
    exact disjoint_left.mp (hd i (hr i m |>.ne hne)) (hl k)
      (by rw [hkk]; exact hl k')
  have bad := Fintype.card_le_of_injective l hl'
  rw [Fintype.card_fin, Fintype.card_fin] at bad
  exact (Nat.not_succ_le_self m) bad

end TopologyByExample.Alpha.Transversal.DominatingMad
