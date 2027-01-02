/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Moving

/-!
# Tree refinements with arbitrary neighbourhoods and a depth parameter

The refinement rules are those of the choices chapter, with a single
open neighbourhood at each mark in place of the nth member of a
countable local base. The declared equivalence compares directly with
the Lean definition of Next whenever bases exist. The rules adapt
TopologyByExample.Theorems.FirstCountableScottTrees from PR 3098.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.WAnchors

open FirstCountableScott CoherentScott

variable {X : Type} [TopologicalSpace X]

/-- One round of the ordinary refinement rules with no separation relation. -/
inductive Advance (U : X → Set X) : FCTree X → FCTree X → Prop where
  | mk {W : Window X} {p q : Piece W} {a b : X} {F L : List (FCTree X)}
      (refines : q.Refines p) (small : q.carrier ⊆ U a)
      (child : ∃ t, t ∈ L) (keep : ∀ t ∈ F, t ∈ L)
      (g : ∀ f ∈ F, FCTree X) (mem : ∀ f hf, g f hf ∈ L)
      (next : ∀ f hf, Advance U f (g f hf)) :
      Advance U (.node p a F) (.node q b L)

theorem Advance.step {U : X → Set X} {s t : FCTree X} (h : Advance U s t) : Step s t := by
  induction h with
  | mk hr _ hc _ g hm _ ih => exact .mk hr hc g hm ih

theorem advance_iff_next (B : Bases X) (n : ℕ) (s t : FCTree X) :
    Advance (fun x ↦ B.nbhd x n) s t ↔ Tree.Next (fun _ _ ↦ True) B n s t := by
  constructor
  · intro h
    induction h with
    | mk hr hs hc hk g hm _ ih =>
      obtain ⟨f, hf⟩ := hc
      exact .mk hr hs ⟨fun _ ↦ f, fun _ ↦ hf, fun _ _ _ _ ↦ trivial⟩ hk g hm ih
  intro h
  induction h with
  | mk hr hs hp hk g hm _ ih =>
    obtain ⟨f, hf, _⟩ := hp
    exact .mk hr hs ⟨f false, hf false⟩ hk g hm ih

theorem Step.restricts {s t : FCTree X} (h : Step s t) :
    Restricts t.carrier s.carrier := by
  cases h with
  | mk hr _ _ _ _ => exact hr.closed

namespace Passage

-- This class expresses a set-theoretic hypothesis. The positive
-- theorem under MA(ℵ₁) precludes an unconditional instance.
set_option linter.concreteInstances false

variable [Resources]

/-- The window consisting only of the isolated greatest point. -/
def last : Window Space where
  region := {top}
  isOpen := Cap.open_peak
  level _ := {top}
  compact _ := isCompact_singleton
  inside _ := Cap.open_peak.interior_eq.symm.subset
  sub _ := Subset.rfl
  exhausts _ h := ⟨0, h⟩

/-- The one-point piece in the last window. -/
def terminal : Piece last where
  carrier := {top}
  compact := isCompact_singleton
  bound := top
  mem := mem_singleton _
  below _ _ := Cap.greatest _
  covers := fun _ hz _ ↦ ⟨_, hz, specLE_refl _⟩

theorem terminal_strong (T : Window Space) : terminal.Strong T top := by
  refine ⟨⟨mem_singleton _, fun _ _ h ↦
    ⟨terminal, Piece.Refines.refl _, singleton_subset_iff.mpr h⟩⟩, ?_⟩
  intro n z hz _ U _ hu
  refine ⟨terminal, Piece.Refines.refl _, singleton_subset_iff.mpr hu, ?_⟩
  intro r hr
  obtain ⟨x, hx⟩ := r.nonempty
  obtain rfl := mem_singleton_iff.mp (hr.subset hx)
  exact ⟨top, hx, z, interior_subset (T.inside _ hz), specLE_refl _, Cap.greatest _⟩

/-- The initial segment of towers of heights strictly less than n. -/
def forest : ℕ → List (FCTree Space)
  | 0 => []
  | n+1 => FirstCountableScott.Tree.node terminal top (forest n) :: forest n

/-- The tree supported at the greatest point with the prescribed depth. -/
def tower (n : ℕ) := FirstCountableScott.Tree.node terminal top (forest n)

theorem mem_forest {t : FCTree Space} {n : ℕ} :
    t ∈ forest n ↔ ∃ m < n, t = tower m := by
  induction n with
  | zero => simp [forest]
  | succ n ih =>
    rw [forest, List.mem_cons, ih]
    constructor
    · rintro (h | ⟨m, hm, h⟩)
      · exact ⟨n, Nat.lt_succ_self _, h⟩
      exact ⟨m, Nat.lt_succ_of_lt hm, h⟩
    rintro ⟨m, hm, rfl⟩
    rcases (Nat.le_of_lt_succ hm).eq_or_lt with rfl | h
    · exact Or.inl rfl
    exact Or.inr ⟨m, h, rfl⟩

/-- All dense open requirements here are vacuous. -/
def G (_ : ℕ) := (univ : Set Space)

theorem tower_valid {J : Set (Set Space)} (hj : Avoidable univ J) (n i : ℕ)
    (T : Window Space) : Tree.Valid J G i T (tower n) := by
  induction n using Nat.strong_induction_on generalizing i T with
  | ind n ih =>
    refine .mk (viable hj _) (subset_univ _) (terminal_strong _) ?_ ?_
    · intro f hf
      obtain ⟨m, _, rfl⟩ := mem_forest.mp hf
      exact Cap.greatest _
    intro f hf
    obtain ⟨m, hm, rfl⟩ := mem_forest.mp hf
    exact ih m hm _ _

variable {U : Space → Set Space}

theorem grow {T : Window Space} {p q : Piece T} {y z : Space} (n : ℕ)
    (hp : q.Refines p) (hs : q.carrier ⊆ U y)
    (ih : ∀ m < n, Advance U (tower m) (tower (m + 1))) :
    Advance U (.node p y (forest n)) (.node q z (forest (n + 1))) := by
  have h (t) (ht : t ∈ forest n) :
      ∃ s ∈ forest (n+1), Advance U t s := by
    obtain ⟨m, hm, rfl⟩ := mem_forest.mp ht
    exact ⟨_, mem_forest.mpr ⟨_, Nat.succ_lt_succ hm, rfl⟩, ih _ hm⟩
  choose f hf hf' using h
  exact .mk hp hs ⟨tower n, List.mem_cons_self⟩
    (fun _ ht ↦ List.mem_cons_of_mem _ ht) f hf hf'

theorem tower_grow (hu : top ∈ U top) (n : ℕ) :
    Advance U (tower n) (tower (n + 1)) := by
  induction n using Nat.strong_induction_on with
  | ind n ih => exact grow n (Piece.Refines.refl _) (singleton_subset_iff.mpr hu) ih

/-- Any refinement grows in depth, even without the precision and
retention requirements. -/
theorem depth {T : Window Space} {p q : Piece T} {y z : Space} {n m : ℕ}
    (h : Step (.node p y (forest n)) (.node q z (forest m))) : n < m := by
  induction n generalizing m T y z with
  | zero =>
    cases h with
    | mk _ hc _ _ _ =>
      obtain ⟨f, hf⟩ := hc
      obtain ⟨k, hk, _⟩ := mem_forest.mp hf
      exact (Nat.zero_le _).trans_lt hk
  | succ n ih =>
    cases h with
    | mk _ _ g hm hn =>
      have ht : tower n ∈ forest (n + 1) := List.mem_cons_self
      obtain ⟨k, hk, e⟩ := mem_forest.mp (hm _ ht)
      have he := hn _ ht
      rw [e] at he
      exact Nat.lt_of_le_of_lt (Nat.succ_le_of_lt (ih he)) hk

end Passage

end TopologyByExample.WAnchors
