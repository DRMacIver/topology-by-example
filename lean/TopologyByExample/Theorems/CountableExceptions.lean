/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Omega-Rothberger selection with countably many exceptions

Suppose one can select a single member from each cover so that every point
outside a countable set belongs to all sufficiently late selections, and any
prescribed countable set can be protected from the exceptions. Split into
rows and protect all the exceptions so far in each successive row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.CoverGames

/-- Eventual coverage with countably many exceptions avoiding any prescribed
countable set suffices for ω-Rothberger selection. -/
theorem omegaRothberger_of_countable_exceptions {X : Type*} [TopologicalSpace X]
    (h : ∀ U : ℕ → Set (Set X), (∀ n, Legal .omega (U n)) →
      ∀ A : Set X, A.Countable → ∃ V : ℕ → Set X, ∃ E : Set X,
        (∀ n, V n ∈ U n) ∧ E.Countable ∧
          ∀ x, x ∈ A ∨ x ∉ E → ∀ᶠ n in atTop, x ∈ V n) :
    Wins .omega .one .sequence X := by
  classical
  have pick (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .omega (U n)) :
      ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ ∀ s : Set X, s.Finite → ∃ n, s ⊆ f n := by
    choose V E hv he hl using fun j (A : {s : Set X // s.Countable}) ↦
      h (fun n ↦ U (Nat.pair j n)) (fun _ ↦ hu _) A.val A.property
    let acc : ℕ → {s : Set X // s.Countable} :=
      Nat.rec ⟨∅, countable_empty⟩ fun j A ↦ ⟨A.val ∪ E j A, A.property.union (he j A)⟩
    have hm : Monotone fun j ↦ (acc j).val :=
      monotone_nat_of_le_succ fun _ ↦ subset_union_left
    have hit (x) : ∀ᶠ j in atTop, ∀ᶠ n in atTop, x ∈ V j (acc j) n := by
      by_cases hx : ∃ i, x ∈ (acc i).val
      · obtain ⟨i, hi⟩ := hx
        exact (eventually_ge_atTop i).mono fun j hj ↦ hl j (acc j) x (Or.inl (hm hj hi))
      · exact .of_forall fun j ↦ hl j (acc j) x
          (Or.inr fun he ↦ hx ⟨j + 1, Or.inr he⟩)
    refine ⟨fun i ↦ V i.unpair.1 (acc i.unpair.1) i.unpair.2, fun i ↦ ?_, fun s hs ↦ ?_⟩
    · simpa only [Nat.pair_unpair] using hv i.unpair.1 (acc i.unpair.1) i.unpair.2
    obtain ⟨j, hj⟩ := ((eventually_all_finite hs).mpr fun x _ ↦ hit x).exists
    obtain ⟨n, hn⟩ := ((eventually_all_finite hs).mpr hj).exists
    refine ⟨Nat.pair j n, ?_⟩
    simp only [Nat.unpair_pair]
    exact fun x hx ↦ hn x hx
  choose! f hf hc using pick
  refine ⟨fun U n ↦ {f U n}, ?_, ?_⟩
  · intro U V n he
    rw [show U = V from funext fun i ↦ he i trivial]
  · intro U hu
    refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf U hu n), _, rfl⟩, fun s hs ↦ ?_⟩
    obtain ⟨n, hn⟩ := hc U hu s hs
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, hn⟩

end TopologyByExample.CoverGames
