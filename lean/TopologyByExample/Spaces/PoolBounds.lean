/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PoolSchedule

/-!
# Escaping bounds that read finitely many earlier entries

This condition concerns functions on tables, independently of any space.
Each individual output can be recovered from finitely many entries with
indices below the stage. The set of entries can depend on the table.
We verify this for the bounds that control the sampling times.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order Filter

namespace TopologyByExample.LabelledLadders

/-- A branch records an ordinal and two natural numbers at each entry. -/
abbrev Table := Finset I × ℕ → I × ℕ × ℕ

/-- At every input, knowing a finite part below the stage determines the output. -/
def ReadsBelow (a : I) {α : Type} (f : Table → α) : Prop :=
  ∀ t, ∃ s : Finset (Finset I × ℕ), (∀ q ∈ s, ∀ i ∈ q.1, i < a) ∧
    ∀ t' : Table, (∀ q ∈ s, t' q = t q) → f t' = f t

/-- Stationary escape from bounds computed one coordinate at a time by
finite observations of a branch. -/
def StationaryEscape : Prop :=
  ∀ S : Set I, IsStationary S → ∀ T : I → Table → ℕ → ℕ,
    (∀ a ∈ S, ∀ m, ReadsBelow a (fun t ↦ T a t m)) →
    ∃ g : I → ℕ → ℕ, ∀ t, IsStationary {a ∈ S | ¬(g a ≤ᶠ[atTop] T a t)}

variable {a : I} {α β : Type}

private theorem ReadsBelow.pure (x : α) : ReadsBelow a (fun _ ↦ x) :=
  fun _ ↦ ⟨∅, by simp, fun _ _ ↦ rfl⟩

private theorem ReadsBelow.entry (s : Finset I) (n : ℕ) (hs : ∀ i ∈ s, i < a) :
    ReadsBelow a (fun t ↦ t (s, n)) := by
  intro t
  refine ⟨{(s, n)}, ?_, fun _ h ↦ h _ (Finset.mem_singleton_self _)⟩
  simpa only [Finset.mem_singleton, forall_eq] using hs

private theorem ReadsBelow.bind {f : Table → α} (hf : ReadsBelow a f)
    (g : α → Table → β) (hg : ∀ x, ReadsBelow a (g x)) :
    ReadsBelow a (fun t ↦ g (f t) t) := by
  intro t
  obtain ⟨s, hs, he⟩ := hf t
  obtain ⟨u, hu, he'⟩ := hg (f t) t
  refine ⟨s ∪ u, ?_, fun t' h ↦ ?_⟩
  · intro q hq
    exact (Finset.mem_union.mp hq).elim (hs q) (hu q)
  change g (f t') t' = g (f t) t
  rw [he t' fun q hq ↦ h q (Finset.mem_union_left _ hq)]
  exact he' t' fun q hq ↦ h q (Finset.mem_union_right _ hq)

private theorem ReadsBelow.map {f : Table → α} (hf : ReadsBelow a f) (g : α → β) :
    ReadsBelow a (fun t ↦ g (f t)) :=
  hf.bind (fun x _ ↦ g x) fun _ ↦ .pure _

namespace Schedule

/-- Running maximum of a function on the natural numbers. -/
def majorant (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => f 0
  | n + 1 => max (majorant f n) (f (n + 1))

theorem monotone_majorant (f : ℕ → ℕ) : Monotone (majorant f) :=
  monotone_nat_of_le_succ fun _ ↦ le_max_left _ _

theorem le_majorant (f : ℕ → ℕ) (n : ℕ) : f n ≤ majorant f n := by
  cases n with
  | zero => exact le_rfl
  | succ n => exact le_max_right _ _

private theorem reads_majorant {f : Table → ℕ → ℕ}
    (hf : ∀ n, ReadsBelow a (fun t ↦ f t n)) (n : ℕ) :
    ReadsBelow a (fun t ↦ majorant (f t) n) := by
  induction n with
  | zero => exact hf 0
  | succ n ih =>
    exact ih.bind (fun k t ↦ max k (f t (n + 1))) fun k ↦ (hf _).map (max k)

variable (d : Schedule)

/-- A point first appears at this index in the finite exhaustion. -/
def place (a i : I) : ℕ :=
  if h : i < a then Nat.find (d.exhaust a i h) else 0

theorem mem_place {i : I} (hi : i < a) : i ∈ d.A a (d.place a i) := by
  rw [place, dite_eq_left hi]
  exact Nat.find_spec (d.exhaust a i hi)

/-- A bound on the requested gap and the position of a target point beyond the gate. -/
def w (a : I) (t : Table) := majorant fun n ↦
  let z := t ({d.gate a n}, n)
  max z.2.2 (d.place a z.1)

/-- A bound on all possible next times when the current bound is at most the input. -/
def H (a : I) (t : Table) := majorant fun n ↦ (t (d.A a n, n)).2.1

/-- The bound that compensates for skipping the integers between observations. -/
def bound (a : I) (t : Table) (n : ℕ) := d.w a t (d.H a t (d.w a t n))

theorem reads_bound (ha : a ∈ d.active) (n : ℕ) :
    ReadsBelow a (fun t ↦ d.bound a t n) := by
  have hw (m) : ReadsBelow a (fun t ↦ d.w a t m) := by
    unfold w
    refine reads_majorant (f := fun t k ↦ max (t ({d.gate a k}, k)).2.2
      (d.place a (t ({d.gate a k}, k)).1)) ?_ m
    intro k
    exact (ReadsBelow.entry {d.gate a k} k (by simpa using d.lt a ha k)).map
      (fun z ↦ max z.2.2 (d.place a z.1))
  have hH (m) : ReadsBelow a (fun t ↦ d.H a t m) := by
    refine reads_majorant (f := fun t k ↦ (t (d.A a k, k)).2.1) ?_ m
    intro k
    exact (ReadsBelow.entry (d.A a k) k (d.below a k)).map (fun z ↦ z.2.1)
  exact ((hw n).bind (fun m t ↦ d.H a t m) hH).bind (fun m t ↦ d.w a t m) hw

end Schedule

end TopologyByExample.LabelledLadders
