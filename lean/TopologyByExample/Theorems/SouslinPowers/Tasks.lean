/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Theorems.SouslinPowers.Requirements

/-!
# The countable tasks for a limit level

A step either raises all branches to a given height or arranges
the meet-or-avoid alternative for one tuple of branches.

The original argument for pairs was written by Claude Opus 5.6 (Anthropic's AI model)
working under the direction of Deklan Webster.

Codex (OpenAI's AI model), working under the direction of David R. MacIver,
adapted that argument here to arbitrary finite tuples.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectivePowers

open Order

open OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {f : Ω → Row} {n : ℕ}

variable {a : Ω}

/-- A row strictly before the new level. -/
abbrev Prior (a : Ω) := {u : Node // u.1 < a}

/-- Raising the branches to a level, or testing a tuple of row numbers. -/
abbrev Task (a : Ω) := Iio a ⊕ (Σ n, Fin n → ℕ)

/-- Apply the list of row numbers to the current branches. -/
def select (p : ℕ → Prior a) (π : Fin n → ℕ) := fun i ↦ (p (π i)).val

/-- One requirement on the current branches. -/
def Met (S : ∀ n, Set (Fin n → Node)) (f : Ω → Row) :
    Task a → (ℕ → Prior a) → Prop
  | .inl b, p => ∀ i, b.val ≤ (p i).val.1
  | .inr ⟨n,π⟩, p => Meets f (S n) (select p π) ∨
    ∀ q, Coherent π q → (∀ i, (q i).1 < a) →
      (∀ i, Le f (select p π i) (q i)) → ¬ Meets f (S n) q

/-- Extend the current branches along a consistent tuple of new rows. -/
theorem extend_tuple (p : ℕ → Prior a) (π : Fin n → ℕ) {q : Fin n → Node}
    (hq : Coherent π q) (hl : ∀ i, (q i).1 < a)
    (hs : ∀ i, Le f (select p π i) (q i)) :
    ∃ r : ℕ → Prior a, (∀ k, Le f (p k).val (r k).val) ∧ select r π = q := by
  have ex (k) : ∃ w : Prior a, Le f (p k).val w.val ∧
      ∀ i, π i = k → w.val = q i := by
    by_cases h : ∃ i, π i = k
    · obtain ⟨i,rfl⟩ := h
      exact ⟨⟨q i,hl i⟩,hs i,fun j hj ↦ hq i j hj.symm⟩
    exact ⟨p k,Le.refl _,fun i hi ↦ (h ⟨i,hi⟩).elim⟩
  choose r hr he using ex
  exact ⟨r,hr,funext fun i ↦ he _ i rfl⟩

/-- Every task admits a solution extending an arbitrary starting state. -/
theorem meet_task (S : ∀ n, Set (Fin n → Node))
    (he : ∀ b < a, ∀ c < b, ∀ k, ∃ m, Agree c (f b m) (f c k))
    (t : Task a) (p : ℕ → Prior a) :
    ∃ r : ℕ → Prior a, (∀ k, Le f (p k).val (r k).val) ∧ Met S f t r := by
  rcases t with b | ⟨n,π⟩
  · have ex (u : Prior a) : ∃ v : Prior a, Le f u.val v.val ∧ b.val ≤ v.val.1 := by
      rcases le_or_gt b.val u.val.1 with h | h
      · exact ⟨u,Le.refl _,h⟩
      obtain ⟨m,hm⟩ := he b.val b.property _ h u.val.2
      exact ⟨⟨(b.val,m),b.property⟩,⟨h.le,hm⟩,le_rfl⟩
    choose g hg hg' using ex
    exact ⟨fun k ↦ g (p k),fun _ ↦ hg _,fun _ ↦ hg' _⟩
  by_cases h : ∃ q, Coherent π q ∧ (∀ i, (q i).1 < a) ∧
      (∀ i, Le f (select p π i) (q i)) ∧ Meets f (S n) q
  · obtain ⟨q,hq,hl,hs,hm⟩ := h
    obtain ⟨r,hr,rfl⟩ := extend_tuple p π hq hl hs
    exact ⟨r,hr,Or.inl hm⟩
  exact ⟨p,fun _ ↦ Le.refl _,Or.inr fun q hq hl hs hm ↦ h ⟨q,hq,hl,hs,hm⟩⟩

end TopologyByExample.ProjectivePowers
