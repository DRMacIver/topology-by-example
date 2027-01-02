/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaChoice.Static
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# The two-dimensional timing condition

Index the offers by a grid. Between requiring a reply everywhere and
allowing an arbitrary infinite set of replies is a third rule. Require
infinitely many replies in each of infinitely many columns. The three
rules give α₂, α₃ and α₄ respectively.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.Choice

/-- The positive sets for the Fubini square of the finite-set ideal. -/
def Grid (I : Set ℕ) : Prop := {i | {j | Nat.pair i j ∈ I}.Infinite}.Infinite

/-- Replying everywhere is allowed. -/
theorem grid_univ : Grid univ :=
  infinite_univ.mono fun _ _ ↦ infinite_univ.mono fun _ _ ↦ mem_univ _

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X}

/-- Take one point each from infinitely many rows, keeping the set of
chosen points convergent. -/
private theorem infinite_choice (h : Selects .four x) (hs : Rows x s)
    (hd : Pairwise (Disjoint on s)) :
    ∃ b : ℕ → ℕ, Injective b ∧ ∃ u : ℕ → X, Injective u ∧ Converges x (range u) ∧
      ∀ n, u n ∈ s (b n) := by
  obtain ⟨A, ha, hi⟩ := selects_iff_disjoint.mp h _ hs hd
  change {n | (s n ∩ A).Nonempty}.Infinite at hi
  let e := hi.natEmbedding _
  let b i := (e i).val
  have hb : Injective b := Subtype.val_injective.comp e.injective
  choose u hu using fun i ↦ show (s (b i) ∩ A).Nonempty from (e i).property
  refine ⟨b, hb, u, ?_, ha.subset (range_subset_iff.mpr fun i ↦ (hu i).2), fun i ↦ (hu i).1⟩
  intro i j he
  exact by_contra fun hn ↦ disjoint_left.mp (hd (hb.ne hn)) (hu i).1 (he.symm ▸ (hu j).1)

private theorem pair_injective (i : ℕ) : Injective (Nat.pair i) :=
  fun _ _ he ↦ (Prod.mk.inj (Nat.pairEquiv.injective he)).2

/-- α₃ guarantees a two-dimensional set of hits. -/
theorem grid_hits (h : Selects .three x) (hs : Rows x s) (hd : Pairwise (Disjoint on s)) :
    ∃ I ∈ rowIdeal .hit x s, Grid I := by
  have h4 : Selects .four x := h.weaken (by decide)
  choose b hb u hu hc hm using fun i ↦ infinite_choice h4 (hs.reindex (Nat.pair i))
    (fun _ _ h ↦ hd ((pair_injective i).ne h))
  let t i := range (u i)
  have ht : Rows x t := fun i ↦ ⟨countable_range _, infinite_range_of_injective (hu i), hc i⟩
  obtain ⟨A, -, -, -, ha, hi⟩ := h _ ht (by simp only [reduceCtorEq, false_implies])
  let I := {i | (s i ∩ A).Nonempty}
  refine ⟨I, ⟨A, ha, fun _ h ↦ h⟩, hi.mono fun i h ↦ ?_⟩
  have hj : {j | u i j ∈ A}.Infinite := by
    intro hf
    refine h ((hf.image (u i)).subset ?_)
    rintro _ ⟨⟨j, rfl⟩, hj⟩
    exact ⟨j, hj, rfl⟩
  refine (hj.image (hb i).injOn).mono ?_
  rintro _ ⟨j, hj, rfl⟩
  exact ⟨u i j, hm i j, hj⟩

/-- Any fixed grid of offers can be answered on a set positive for the
Fubini square if and only if α₃ holds. -/
theorem static_grid : Static x Grid ↔ Selects .three x := by
  rw [static_iff grid_univ]
  refine ⟨fun h ↦ ?_, fun h _ hs hd ↦ grid_hits h hs hd⟩
  refine selects_iff_disjoint.mpr fun s hs _ ↦ ?_
  obtain ⟨t, ht, hd, he⟩ := (hs.reindex (fun n ↦ n.unpair.1)).split
  obtain ⟨I, ⟨A, ha, hm⟩, hi⟩ := h _ ht hd
  refine ⟨A, ha, hi.mono fun i hij ↦ ?_⟩
  let J := {j | Nat.pair i j ∈ I}
  have ex (j : J) : (t (Nat.pair i j) ∩ A).Nonempty := hm _ j.property
  choose u hu using ex
  have hu' : Injective u := by
    intro j k h
    exact Subtype.ext ((pair_injective i) (by_contra fun hn ↦
      disjoint_left.mp (hd hn) (hu j).1 (h.symm ▸ (hu k).1)))
  have : Infinite J := Set.infinite_coe_iff.mpr hij
  refine (infinite_range_of_injective hu').mono ?_
  rintro _ ⟨j, rfl⟩
  exact ⟨by simpa only [comp_apply, Nat.unpair_pair] using he _ (hu j).1, (hu j).2⟩

end TopologyByExample.Alpha.Choice
