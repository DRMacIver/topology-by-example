/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceExtension
public import Mathlib.Order.Interval.Finset.Basic
public import Mathlib.Order.Filter.Cofinite

/-!
# Reserving an infinite trace

When a set of integers has finite intersection with every old trace,
half of it can represent a fresh disjoint member of the family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraces

open Set Filter Function MooreTraces

variable {X I : Type}

/-- Every countable list of members misses a whole nonempty member. -/
def Fresh (B : I → Set X) : Prop :=
  ∀ S : Set I, S.Countable → ∃ i, (B i).Nonempty ∧ ∀ j ∈ S, Disjoint (B i) (B j)

/-- A trace allocated on a fresh member, with infinitely many spare points. -/
structure Reserve (B : I → Set X) (A : I → Set ℕ) (S : Set I) (T : Set ℕ)
    (i : I) (D : Set ℕ) : Prop where
  fresh : i ∉ S
  mem : (B i).Nonempty
  disjoint : ∀ j ∈ S, Disjoint (B i) (B j)
  spare : ∃ x, x ∉ B i ∧ ∀ j ∈ S, x ∉ B j
  finite : ∀ j ∈ S, (T ∩ A j).Finite
  subset : D ⊆ T
  infinite : D.Infinite
  rest : (T \ D).Infinite

variable {B : I → Set X} {A : I → Set ℕ} {S : Set I} {T D : Set ℕ} {i : I}

theorem split (h : T.Infinite) : ∃ D ⊆ T, D.Infinite ∧ (T \ D).Infinite := by
  let e := Set.Infinite.natEmbedding _ h
  let d (n : ℕ) := (e (2 * n)).val
  let r (n : ℕ) := (e (2 * n + 1)).val
  have hd : Injective d := fun _ _ he ↦ by
    have := e.injective (Subtype.ext he)
    omega
  have hr : Injective r := fun _ _ he ↦ by
    have := e.injective (Subtype.ext he)
    omega
  refine ⟨range d, range_subset_iff.mpr (fun n ↦ (e (2 * n)).property),
    infinite_range_of_injective hd, infinite_of_injective_forall_mem hr ?_⟩
  intro n
  refine ⟨(e (2 * n + 1)).property, ?_⟩
  rintro ⟨m, hm⟩
  have := e.injective (Subtype.ext hm)
  omega

theorem reserve (h : Fresh B) (hc : S.Countable) (ht : T.Infinite)
    (hf : ∀ j ∈ S, (T ∩ A j).Finite) : ∃ i D, Reserve B A S T i D := by
  obtain ⟨i, hi, hdis⟩ := h S hc
  have hn : i ∉ S := fun hs ↦ hi.ne_empty (disjoint_self.mp (hdis i hs))
  obtain ⟨k, ⟨x, hx⟩, hk⟩ := h _ (hc.insert i)
  obtain ⟨D, hs, hd, hr⟩ := split ht
  exact ⟨i, D, hn, hi, hdis, ⟨x, disjoint_left.mp (hk i (mem_insert _ _)) hx,
    fun j hj ↦ disjoint_left.mp (hk j (.inr hj)) hx⟩, hf, hs, hd, hr⟩

theorem Reserve.avoids (h : Reserve B A S T i D)
    {U : Set I} (hu : U ⊆ S) (hf : U.Finite) :
    ∀ᶠ n in atTop, n ∈ T → ∀ j ∈ U, n ∉ A j := by
  rw [← Nat.cofinite_eq_atTop]
  have he : ∀ᶠ n in cofinite, ∀ j ∈ U, n ∉ T ∩ A j :=
    hf.eventually_all.mpr fun j hj ↦ (h.finite _ (hu hj)).eventually_cofinite_notMem
  exact he.mono fun n hn ht j hj hj' ↦ hn j hj ⟨ht, hj'⟩

end TopologyByExample.CompactTraces
