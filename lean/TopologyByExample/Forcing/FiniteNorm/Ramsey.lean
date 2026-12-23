/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Prod
import Mathlib.Combinatorics.Pigeonhole
import Mathlib.Data.Finset.Max
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# A finite form of Ramsey's theorem with explicit bounds

If the pairs and the elements of a finite set of natural numbers of size at least
`(q + 1) ^ (q * q' * n)` are coloured with `q` and `q'` colours, then there is a subset of size at
least `n` on which both colourings are constant.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.FiniteNorm

variable {α γ : Type*}

/-- A large set has a subset of a given size in which the colour of a pair depends only on the
smaller element. -/
theorem exists_end_homogeneous (T : Finset α) (hT : T.Nonempty) (col : ℕ → ℕ → α) (t : ℕ) :
    ∀ I : Finset ℕ, (∀ l ∈ I, ∀ l' ∈ I, l < l' → col l l' ∈ T) → (T.card + 1) ^ t ≤ I.card →
      ∃ J ⊆ I, J.card = t ∧ ∃ d : ℕ → α, (∀ l ∈ J, d l ∈ T) ∧
        ∀ l ∈ J, ∀ l' ∈ J, l < l' → col l l' = d l := by
  classical
  induction t with
  | zero => exact fun I _ _ ↦ ⟨∅, by simp, rfl, fun _ ↦ hT.choose, by simp, by simp⟩
  | succ t ih =>
    intro I hI hc
    have hpos : 0 < (T.card + 1) ^ t := Nat.pow_pos (by omega)
    have hne : I.Nonempty := Finset.card_pos.mp (by rw [pow_succ] at hc; nlinarith)
    obtain ⟨i, hi, hmin⟩ : ∃ i ∈ I, ∀ l ∈ I, i ≤ l := ⟨I.min' hne, I.min'_mem hne, I.min'_le⟩
    obtain ⟨a, ha, hcard⟩ := Finset.exists_le_card_fiber_of_mul_le_card_of_maps_to
      (s := I.erase i) (t := T) (f := col i) (n := (T.card + 1) ^ t) (fun l hl ↦
        hI i hi l (Finset.mem_of_mem_erase hl) (lt_of_le_of_ne
          (hmin l (Finset.mem_of_mem_erase hl)) (Finset.ne_of_mem_erase hl).symm)) hT (by
      rw [Finset.card_erase_of_mem hi]
      rw [pow_succ] at hc
      have : (T.card + 1) ^ t * (T.card + 1) = T.card * (T.card + 1) ^ t + (T.card + 1) ^ t := by
        ring
      omega)
    have hsub : (I.erase i).filter (fun l ↦ col i l = a) ⊆ I :=
      (Finset.filter_subset _ _).trans (Finset.erase_subset _ _)
    obtain ⟨J, hJ, hJc, d, hdT, hd⟩ := ih _
      (fun l hl l' hl' ↦ hI l (hsub hl) l' (hsub hl')) hcard
    have hiJ : i ∉ J := fun h ↦ by simpa using hJ h
    refine ⟨insert i J, Finset.insert_subset hi (hJ.trans hsub),
      by rw [Finset.card_insert_of_notMem hiJ, hJc], fun l ↦ if l = i then a else d l, ?_, ?_⟩
    · intro l hl
      dsimp only
      split_ifs with h
      · exact ha
      · exact hdT l ((Finset.mem_insert.mp hl).resolve_left h)
    · intro l hl l' hl' hlt
      have hl'i : l' ≠ i := by
        rintro rfl
        exact absurd hlt (Nat.not_lt.mpr (hmin l (Finset.insert_subset hi (hJ.trans hsub) hl)))
      have hl'J := (Finset.mem_insert.mp hl').resolve_left hl'i
      dsimp only
      split_ifs with h
      · subst h
        exact (Finset.mem_filter.mp (hJ hl'J)).2
      · exact hd l ((Finset.mem_insert.mp hl).resolve_left h) l' hl'J hlt

/-- **Finite Ramsey theorem.** Colourings of the pairs and of the elements of a large finite set
are constant on a subset of given size. -/
theorem exists_homogeneous_subset (T : Finset α) (T' : Finset γ) (hT : T.Nonempty)
    (hT' : T'.Nonempty) (col : ℕ → ℕ → α) (v : ℕ → γ) (n : ℕ) (I : Finset ℕ)
    (hI : ∀ l ∈ I, ∀ l' ∈ I, l < l' → col l l' ∈ T) (hv : ∀ l ∈ I, v l ∈ T')
    (hc : (T.card + 1) ^ (T.card * T'.card * n) ≤ I.card) :
    ∃ J ⊆ I, n ≤ J.card ∧ ∃ a, ∃ a', (∀ l ∈ J, v l = a') ∧
      ∀ l ∈ J, ∀ l' ∈ J, l < l' → col l l' = a := by
  classical
  obtain ⟨J, hJ, hJc, d, hdT, hd⟩ := exists_end_homogeneous T hT col _ I hI hc
  obtain ⟨⟨a, a'⟩, -, hn⟩ := Finset.exists_le_card_fiber_of_mul_le_card_of_maps_to
    (s := J) (t := T ×ˢ T') (f := fun l ↦ (d l, v l)) (n := n)
    (fun l hl ↦ Finset.mem_product.mpr ⟨hdT l hl, hv l (hJ hl)⟩) (hT.product hT')
    (by rw [Finset.card_product, hJc])
  refine ⟨_, (Finset.filter_subset _ J).trans hJ, hn, a, a', fun l hl ↦ ?_, fun l hl l' hl' h ↦ ?_⟩
  · exact (Prod.ext_iff.mp (Finset.mem_filter.mp hl).2).2
  · exact (hd l (Finset.mem_filter.mp hl).1 l' (Finset.mem_filter.mp hl').1 h).trans
      (Prod.ext_iff.mp (Finset.mem_filter.mp hl).2).1

end TopologyByExample.Forcing.FiniteNorm
