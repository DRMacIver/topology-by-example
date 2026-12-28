/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Search

/-!
# Encoding partial agreement demands

Suppose a request for a natural-number answer can be met at arbitrarily
large coordinates. Encode at stage n a batch of successful answers on
more than n distinct coordinates beyond n. A correct guess leaves at
least one coordinate untouched by all earlier guesses.

The argument follows the finite partial-function construction in
D. H. Fremlin, *Measure Theory* 5, §522S(b)(ii).

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BooleanCategory

open Point

/-- A batch of assignments of integer values to integer coordinates. -/
abbrev Batch := Finset (ℕ × ℕ)

/-- A batch proposing successful answers to a relation at enough distinct coordinates. -/
def Ready (r : ℕ → ℕ → Prop) (n : ℕ) (a : Batch) : Prop :=
  n < (a.image Prod.fst).card ∧ ∀ p ∈ a, n ≤ p.1 ∧ r p.1 p.2

theorem ready_exists {r : ℕ → ℕ → Prop} (h : ∀ N, ∃ k ≥ N, ∃ v, r k v) (n : ℕ) :
    ∃ a, Ready r n a := by
  have many (m : ℕ) : ∃ a : Batch, (a.image Prod.fst).card = m ∧
      ∀ p ∈ a, n ≤ p.1 ∧ r p.1 p.2 := by
    induction m with
    | zero => exact ⟨∅, by simp⟩
    | succ m ih =>
      obtain ⟨a, ha, hr⟩ := ih
      obtain ⟨k, hk, v, hv⟩ := h (max n (a.sup Prod.fst + 1))
      have hne : k ∉ a.image Prod.fst := by
        intro hm
        obtain ⟨p, hp, he⟩ := Finset.mem_image.mp hm
        have hle : k ≤ a.sup Prod.fst := he ▸ Finset.le_sup hp
        omega
      refine ⟨insert (k, v) a, ?_, fun p hp => ?_⟩
      · rw [Finset.image_insert, Finset.card_insert_of_notMem hne, ha]
      · rcases Finset.mem_insert.mp hp with rfl | hp
        · exact ⟨(le_max_left _ _).trans hk, hv⟩
        · exact hr p hp
  obtain ⟨a, ha, hr⟩ := many (n + 1)
  exact ⟨a, ha.symm ▸ Nat.lt_succ_self n, hr⟩

/-- The total agreement challenge for a partial relation. -/
def request (r : ℕ → ℕ → Prop) (n : ℕ) : ℕ := pack (select (Ready r n))

theorem readable_request {B : Type u} [CompleteBooleanAlgebra B]
    {r : Point B → ℕ → ℕ → Prop} (h : ∀ i j, Represented fun w => r w i j) (n : ℕ) :
    Readable (fun w => request (r w) n) := by
  refine (readable_select (p := fun w => Ready (r w) n) fun a => ?_).map pack
  exact (Represented.const _).conj (Represented.all fun p =>
    (Represented.const _).imp ((Represented.const _).conj (h p.1 p.2)))

/-- Pick one proposal at a coordinate outside the already used set if possible. -/
def pick (u : Finset ℕ) (a : Batch) : ℕ × ℕ :=
  select fun p => p ∈ a ∧ p.1 ∉ u

theorem pick_correct {u : Finset ℕ} {r : ℕ → ℕ → Prop} {n : ℕ} {a : Batch}
    (hu : u.card ≤ n) (hr : Ready r n a) :
    (pick u a).1 ∉ u ∧ n ≤ (pick u a).1 ∧ r (pick u a).1 (pick u a).2 := by
  have h : ∃ p ∈ a, p.1 ∉ u := by
    obtain ⟨k, hk, hk'⟩ := Finset.exists_mem_notMem_of_card_lt_card (hu.trans_lt hr.1)
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hk
    exact ⟨p, hp, hk'⟩
  have hp : pick u a ∈ a ∧ (pick u a).1 ∉ u := select_spec h
  exact ⟨hp.2, hr.2 _ hp.1⟩

end TopologyByExample.Forcing.BooleanCategory
