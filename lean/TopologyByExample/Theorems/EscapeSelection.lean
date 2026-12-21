/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.LocallyFinite
import Mathlib.Tactic.TypeStar

/-!
# Selecting disjoint closed sets along a decreasing sequence

Choose points from successively smaller closed sets so that the closure of
each chosen point misses all later ones. Local finiteness lets us group
these closures into disjoint closed sets with prescribed incidences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Escape

/-- Suppose every point closure misses some term of a decreasing sequence
of closed sets. Given countably many sets meeting every term, select
pairwise disjoint closed sets meeting them according to any assignment. -/
theorem select {X : Type*} [TopologicalSpace X] {I J : Type*} [Countable I]
    (D : ℕ → Set X) (hd : Antitone D) (hc : ∀ n, IsClosed (D n))
    (he : ∀ x, ∃ n, x ∉ D n) (hp : ∀ x : X, ∃ n, Disjoint (closure {x}) (D n))
    (A : I → Set X) (ha : ∀ i n, (A i ∩ D n).Nonempty) (c : I → J) :
    ∃ F : J → Set X, (∀ j, IsClosed (F j)) ∧ Pairwise (fun i j ↦ Disjoint (F i) (F j)) ∧
      ∀ i, (A i ∩ F (c i)).Nonempty := by
  cases isEmpty_or_nonempty I with
  | inl h =>
    exact ⟨fun _ ↦ ∅, fun _ ↦ isClosed_empty, fun _ _ _ ↦ disjoint_bot_left,
      fun i ↦ isEmptyElim i⟩
  | inr h =>
    obtain ⟨e, he'⟩ := exists_surjective_nat I
    choose z hz using fun n k ↦ ha (e n) k
    choose b hb using hp
    let t : ℕ → ℕ := Nat.rec 0 fun n k ↦ max (k + 1) (b (z n k))
    have ht : StrictMono t := strictMono_nat_of_lt_succ fun n ↦
      Nat.lt_of_succ_le (le_max_left _ _)
    let S (n : ℕ) := closure {z n (t n)}
    have hs (n : ℕ) : S n ⊆ D (t n) :=
      closure_minimal (singleton_subset_iff.mpr (hz n (t n)).2) (hc _)
    have hdis {n m : ℕ} (h : n < m) : Disjoint (S n) (S m) := by
      have hbound : b (z n (t n)) ≤ t (n + 1) := le_max_right _ _
      exact (hb _).mono_right ((hs m).trans (hd (hbound.trans (ht.monotone h))))
    have hfin : LocallyFinite S := by
      intro x
      obtain ⟨k, hk⟩ := he x
      refine ⟨(D k)ᶜ, (hc k).isOpen_compl.mem_nhds hk, (finite_lt_nat k).subset ?_⟩
      rintro n ⟨y, hy, hyk⟩
      exact lt_of_not_ge fun h ↦ hyk (hd (h.trans (ht.id_le n)) (hs n hy))
    refine ⟨fun j ↦ ⋃ n : {n // c (e n) = j}, S n, ?_, ?_, ?_⟩
    · intro j
      exact (hfin.comp_injective Subtype.val_injective).isClosed_iUnion fun n ↦ isClosed_closure
    · intro i j hij
      refine disjoint_left.mpr fun x hx hy ↦ ?_
      obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      obtain ⟨m, hm⟩ := mem_iUnion.mp hy
      rcases lt_trichotomy n.val m.val with h | h | h
      · exact disjoint_left.mp (hdis h) hn hm
      · exact hij (n.property.symm.trans ((congrArg (c ∘ e) h).trans m.property))
      · exact disjoint_left.mp (hdis h) hm hn
    · intro i
      obtain ⟨n, rfl⟩ := he' i
      exact ⟨_, (hz n (t n)).1, mem_iUnion.mpr ⟨⟨n, rfl⟩, subset_closure rfl⟩⟩

end TopologyByExample.Escape
