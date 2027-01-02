/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Towers.Basic
public import TopologyByExample.Theorems.Transversal.Towers.Large
import Mathlib.Data.Nat.Nth

/-!
# Omitting intervals from the lists of base labels

At a successful comparison, a base label outside the indicated
finite set must have a late delay. This gives a lower bound on
every occurrence of that label in the active lists.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal Filter Function

namespace TopologyByExample.Forcing.RowBounds

open CardinalCharacteristics Alpha Alpha.RowGraphs

variable {b : ℕ → Index} {e : Index → ℕ → Index} {g : Index → ℕ → ℕ}

private theorem omitted {S : Set Index} {j : S → ℕ → ℕ} {r : ℕ → ℕ}
    (hj : ∀ (s : S) k, e s (j s k) = b k) (hb : Injective b)
    (hg : Bounds b e g) (x : S → ℕ → ℕ)
    (hx : ∀ s : S, range (x s) ⊆ r '' {k | g s (j s k) < r k}) :
    OmitsIntervals x := by
  intro a ha
  let start (n : ℕ) (A : Finset Index) := max n (A.sup (r ∘ invFun b)) + 1
  obtain ⟨d, hd⟩ := hg (fun n A ↦ a (start n A + 1))
  choose n hn A hA using hd
  let l (m : ℕ) := start (n m) (A m)
  have hl (m : ℕ) : m < l m :=
    (hn m).trans_le ((le_max_left _ _).trans (Nat.le_succ _))
  have hc := countable_iUnion fun m ↦ (A m).finite_toSet.countable
  refine ⟨range l, infinite_iff_exists_gt.mpr (fun m ↦ ⟨_, mem_range_self m, hl m⟩),
    _, hc.preimage (show Injective (Subtype.val : S → Index) from Subtype.val_injective), ?_⟩
  intro s hs
  refine ((finite_Iio (d s.val)).biUnion
    (t := fun m ↦ Ico (a (l m)) (a (l m + 1))) fun _ _ ↦ finite_Ico _ _).subset ?_
  intro p hp
  obtain ⟨k, hk, rfl⟩ := hx s hp.1
  obtain ⟨_, ⟨m, rfl⟩, h⟩ := mem_iUnion₂.mp hp.2
  refine mem_iUnion₂.mpr ⟨m, mem_Iio.mpr (lt_of_not_ge fun hms ↦ ?_), h⟩
  have hbk : b k ∉ A m := by
    intro hm
    have hle : r k ≤ (A m).sup (r ∘ invFun b) := by
      simpa only [comp_apply, leftInverse_invFun hb k] using
        (Finset.le_sup (f := r ∘ invFun b) hm)
    exact (Nat.lt_succ_of_le (hle.trans (le_max_right _ _))).not_ge
      ((ha.id_le (l m)).trans h.1)
  have hlt : n m < d (e s (j s k)) := by
    rw [hj]
    exact lt_of_not_ge fun h' ↦ (hA m (b k) h' hbk).1 (mem_range_self k)
  have hsm : s.val ∉ A m := fun hm ↦ hs (mem_iUnion.mpr ⟨m, hm⟩)
  have hge := (hA m s (hms.trans (hn m).le) hsm).2 _ (.inr hlt)
  exact h.2.not_ge (hge.trans hk.le)

/-- Each infinite set occurs at only countably many indices, so the
omitted intervals survive passage to ℵ₂ distinct sets. -/
private theorem size_of_omits {I : Type} {x : I → ℕ → ℕ} (hi : #I = ℵ_ 2)
    (hx : ∀ i, StrictMono (x i)) (h : OmitsIntervals x) : #(range x) = ℵ_ 2 := by
  apply (mk_range_le.trans_eq hi).antisymm
  by_contra! hn
  let F (y : range x) := {i | x i = y.val}
  have hc : #(⋃ y, F y) < ℵ_ 2 := by
    apply (card_iUnion_lt_iff_forall_of_isRegular regular_index hn).mpr
    rintro ⟨_, i, rfl⟩
    exact (h.countable_fibre hx i).le_aleph0.trans_lt
      (aleph0_lt_aleph_one.trans (aleph_lt_aleph.mpr one_lt_two))
  have he : (⋃ y, F y) = Set.univ :=
    eq_univ_of_forall fun i ↦ mem_iUnion.mpr ⟨⟨_, mem_range_self i⟩, rfl⟩
  rw [he, mk_univ, hi] at hc
  exact (lt_irrefl _) hc

/-- The bounds on earlier labels yield an ℵ₁-generalized tower of size ℵ₂. -/
theorem Principle.tower (h : Principle) :
    ∃ X : Set (ℕ → ℕ), #X = ℵ_ 2 ∧ GeneralizedTower X := by
  have hbound := h.boundingNumber_eq
  obtain ⟨b, hb, e, he, g, hg⟩ := h
  obtain ⟨S, hc, j, hj, r, hr, hu⟩ := he.escapes hbound g
  let x (s : S) := r ∘ Nat.nth (fun k ↦ g s (j s k) < r k)
  have hx (s : S) : StrictMono (x s) := hr.comp (Nat.nth_strictMono (hu s))
  have ho : OmitsIntervals x := by
    apply omitted (r := r) hj hb hg
    rintro s _ ⟨k, rfl⟩
    exact ⟨_, Nat.nth_mem_of_infinite (hu s) k, rfl⟩
  have hh := size_of_omits hc hx ho
  exact ⟨_, hh, ho.range hx ((aleph_lt_aleph.mpr one_lt_two).le.trans_eq hh.symm)⟩

end TopologyByExample.Forcing.RowBounds
