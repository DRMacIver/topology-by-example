/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Hyperplane.BlockDomain
public import Mathlib.Basic.Denumerable

/-!
# Countable closure under finite initial codes

Each finite initial code can prescribe countably many additional
labels. Starting from any countably infinite family, close under
these prescriptions in countably many steps. The resulting code
can be approximated by chosen representatives which respect this
closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Banach.Hyperplane

variable {I : Type*} {A : Assignment I}

/-- The finite tuples using only labels from a countable set. -/
theorem countable_entries {s : Set I} (hs : s.Countable) (n : ℕ) :
    {p : Fin n → Entry I | ∀ i, (p i).label ∈ s}.Countable := by
  let _ : Countable s := hs
  let f (p : Fin n → s × Finset ℕ) (i : Fin n) : Entry I := ⟨(p i).1, (p i).2⟩
  apply (countable_range f).mono
  intro p hp
  exact ⟨fun i ↦ (⟨(p i).label, hp i⟩, (p i).block), rfl⟩

variable [Infinite I]

/-- Close the range of a code under countable prescriptions
indexed by arbitrary finite lists of its entries. -/
theorem Assignment.exists_closed_code (A : Assignment I)
    (P : ∀ n, (Fin n → Entry I) → Set I) (hp : ∀ n p, (P n p).Countable) :
    ∃ c : Codes A, ∀ n, P n (initial n c) ⊆ range (labels c) := by
  classical
  let extend (s : Set I) := s ∪ ⋃ n, ⋃ p ∈ {p : Fin n → Entry I | ∀ i, (p i).label ∈ s}, P n p
  have hcount (s : Set I) (hs : s.Countable) : (extend s).Countable :=
    hs.union (countable_iUnion fun n ↦ (countable_entries hs n).biUnion fun p _ ↦ hp n p)
  let a := Infinite.natEmbedding I
  let S : ℕ → Set I := Nat.rec (range a) fun _ s ↦ extend s
  have hmono : Monotone S := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  let J := ⋃ n, S n
  have hJ : J.Countable := by
    refine countable_iUnion fun n ↦ ?_
    induction n with
    | zero => exact countable_range _
    | succ n ih => exact hcount _ ih
  have hi : J.Infinite := (infinite_range_of_injective a.injective).mono
    (show range a ⊆ J from subset_iUnion S 0)
  have : Infinite J := hi.to_subtype
  have : Countable J := hJ
  obtain ⟨e⟩ : Nonempty (ℕ ≃ J) := nonempty_equiv_of_countable
  obtain ⟨c, hc⟩ := A.exists_code (Subtype.val_injective.comp e.injective)
  have he : range (labels c) = J := by
    rw [hc, e.surjective.range_comp, Subtype.range_coe]
  refine ⟨c, fun n ↦ ?_⟩
  rw [he]
  have hev (i : Fin n) : ∀ᶠ b in atTop, (initial n c i).label ∈ S b := by
    have h : (initial n c i).label ∈ J := he ▸ (mem_range_self i.val : labels c i.val ∈ _)
    obtain ⟨b, hb⟩ := mem_iUnion.mp h
    exact (eventually_ge_atTop b).mono fun _ hl ↦ hmono hl hb
  obtain ⟨b, hb⟩ := (eventually_all.mpr hev).exists
  exact fun i hi ↦ mem_iUnion.mpr ⟨b + 1,
    Or.inr (mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨initial n c, hb, hi⟩⟩)⟩

/-- Given countably many labels associated with each code, some
code is in the closure of those whose labels stay within its range. -/
theorem Assignment.exists_approximated_code (A : Assignment I)
    (P : Codes A → Set I) (hp : ∀ c, (P c).Countable) :
    ∃ c : Codes A, c ∈ closure {d : Codes A | P d ⊆ range (labels c)} := by
  classical
  have hex (n) (p : Fin n → Entry I) :
      ∃ S : Set I, S.Countable ∧ ((∃ c : Codes A, initial n c = p) →
        ∃ d : Codes A, initial n d = p ∧ P d ⊆ S) := by
    by_cases h : ∃ c : Codes A, initial n c = p
    · obtain ⟨c, hc⟩ := h
      exact ⟨P c, hp c, fun _ ↦ ⟨c, hc, Subset.rfl⟩⟩
    exact ⟨∅, countable_empty, fun e ↦ (h e).elim⟩
  choose S hs h using hex
  obtain ⟨c, hc⟩ := A.exists_closed_code S hs
  refine ⟨c, mem_closure_iff_nhds.mpr fun U hu ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_initial_mem hu
  obtain ⟨d, hd, he⟩ := h n (initial n c) ⟨c, rfl⟩
  exact ⟨d, hn d hd, he.trans (hc n)⟩

end TopologyByExample.Banach.Hyperplane
