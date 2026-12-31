/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCopies.Chains

/-!
# Closing supports under moves of the properness game

A countable hull records a response for every tuple in the support
realized by an end extension in one of the given sets of conditions.
The construction is monotone in the set of moves.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order

namespace TopologyByExample.OrdinalCopies

open SetTheory

universe v

variable {I A : Type v}

/-- A finite subset of an increasing union already lies in a member. -/
theorem finite_stage {s : ℕ → Set A} (hs : Monotone s) {t : Set A}
    (ht : t.Finite) (h : t ⊆ ⋃ n, s n) : ∃ n, t ⊆ s n := by
  induction t, ht using Set.Finite.induction_on with
  | empty => exact ⟨0, empty_subset _⟩
  | @insert a t _ _ ih =>
    obtain ⟨n, hn⟩ := ih ((subset_insert _ _).trans h)
    obtain ⟨m, hm⟩ := mem_iUnion.mp (h (mem_insert a t))
    exact ⟨max n m, insert_subset (hs (le_max_right _ _) hm) (hn.trans (hs (le_max_left _ _)))⟩

/-- Finitary rules taking an auxiliary parameter from a set of indices. -/
structure Rules (I A : Type v) where
  /-- Consequences applicable without an auxiliary parameter. -/
  base : Set A → Set A
  /-- Consequences associated to each parameter. -/
  extra : I → Set A → Set A
  /-- The base rule has countably many consequences for each finite premise. -/
  base_count : ∀ s, s.Finite → (base s).Countable
  /-- Each additional rule has countably many consequences for each finite premise. -/
  extra_count : ∀ i s, s.Finite → (extra i s).Countable

namespace Rules

variable (R : Rules I A) (u : Set A)

/-- All consequences of finite subsets of a set. -/
def step (B : Set I) (s : Set A) : Set A :=
  s ∪ ⋃ t ∈ {t | Set.Finite t ∧ t ⊆ s}, (R.base t ∪ ⋃ i ∈ B, R.extra i t)

theorem step_count {B : Set I} {s : Set A} (hb : B.Countable) (hs : s.Countable) :
    (R.step B s).Countable :=
  hs.union ((countable_ofPred_finite_subset hs).biUnion fun t ht ↦
    (R.base_count t ht.1).union (hb.biUnion fun i _ ↦ R.extra_count i t ht.1))

theorem step_mono {B B' : Set I} {s s' : Set A} (hb : B ⊆ B') (hs : s ⊆ s') :
    R.step B s ⊆ R.step B' s' := by
  refine union_subset_union hs ?_
  refine iUnion₂_mono' fun t ht ↦ ⟨t, ⟨ht.1, ht.2.trans hs⟩, union_subset_union_right _ ?_⟩
  exact iUnion₂_mono' fun i hi ↦ ⟨i, hb hi, Subset.rfl⟩

/-- Iterate the rules starting with a seed. -/
def stage (B : Set I) : ℕ → Set A
  | 0 => u
  | n + 1 => R.step B (stage B n)

theorem stage_mono (B : Set I) : Monotone (R.stage u B) :=
  monotone_nat_of_le_succ fun _ ↦ subset_union_left

/-- A hull containing the seed and respecting all the given rules. -/
def hull (B : Set I) := ⋃ n, R.stage u B n

theorem seed (B : Set I) : u ⊆ R.hull u B :=
  subset_iUnion (R.stage u B) 0

theorem count {u : Set A} {B : Set I} (hu : u.Countable) (hb : B.Countable) :
    (R.hull u B).Countable := by
  refine countable_iUnion fun n ↦ ?_
  induction n with
  | zero => exact hu
  | succ n ih => exact R.step_count hb ih

theorem mono : Monotone (R.hull u) := by
  intro B B' h
  refine iUnion_mono fun n ↦ ?_
  induction n with
  | zero => exact Subset.rfl
  | succ n ih => exact R.step_mono h ih

theorem closed {B : Set I} {s : Set A} (hs : s ⊆ R.hull u B) (hf : s.Finite) :
    R.base s ∪ ⋃ i ∈ B, R.extra i s ⊆ R.hull u B := by
  obtain ⟨n, hn⟩ := finite_stage (R.stage_mono u B) hf hs
  refine Subset.trans ?_ (subset_iUnion (R.stage u B) (n + 1))
  exact fun _ h ↦ Or.inr (mem_iUnion₂.mpr ⟨s, ⟨hf, hn⟩, h⟩)

end Rules

namespace Guide

variable {Y : Type} [TopologicalSpace Y] [CountablyCompactSpace Y] {D : Guide Y}

open Token

/-- An end extension whose new points form the list `t`. -/
def realizes (p : D.Chain) (t : List Y) (r : D.Chain) : Prop :=
  ∃ L : List D.Label, r.val = p.val ∪ {a | a ∈ L} ∧
    (∀ a ∈ p.val, ∀ b ∈ L, a.ht < b.ht) ∧
    L.Pairwise (fun a b ↦ a.ht < b.ht) ∧ t = L.map Label.x

/-- Tuples appearing above a specified initial segment in a given set. -/
def tuples (E : Set D.Chain) (p : D.Chain) : Set (List Y) :=
  {t | ∃ r ∈ E, realizes p t r}

/-- The codes of a chosen realization, when the tuple is attainable. -/
def realizeCodes (E : Set D.Chain) (p : D.Chain) (t : List Y) : Set (Token Y) :=
  open Classical in
  if h : ∃ r ∈ E, realizes p t r then h.choose.atoms else ∅

theorem count_realizeCodes (E : Set D.Chain) (p : D.Chain) (t : List Y) :
    (realizeCodes E p t).Countable := by
  unfold realizeCodes
  split
  · exact Chain.finite_atoms _ |>.countable
  · exact countable_empty

omit [TopologicalSpace Y] [CountablyCompactSpace Y] in
theorem count_lists {s : Set (Token Y)} (hs : s.Countable) :
    {t : List Y | ∀ y ∈ t, pt y ∈ s}.Countable := by
  let B := pt ⁻¹' s
  have hB : B.Countable := hs.preimage (show Function.Injective (@pt Y) from fun _ _ ↦ pt.inj)
  have := hB.to_subtype
  apply (countable_range fun l : List B ↦ l.map Subtype.val).mono
  intro t ht
  induction t with
  | nil => exact ⟨[], rfl⟩
  | cons y t ih =>
    obtain ⟨l, hl⟩ := ih fun z hz ↦ ht z (List.mem_cons_of_mem _ hz)
    exact ⟨⟨y, ht y List.mem_cons_self⟩ :: l, by simp only [List.map_cons, hl]⟩

/-- The extra recording rules associated to a set of conditions. -/
def records (E : Set D.Chain) (s : Set (Token Y)) : Set (Token Y) :=
  ⋃ p ∈ {p : D.Chain | p.atoms ⊆ s}, insert (tree (tuples E p))
    (⋃ t ∈ {t : List Y | ∀ y ∈ t, pt y ∈ s}, realizeCodes E p t)

/-- Side-condition rules, including the responses required in the game. -/
def gameRules (D : Guide Y) : Rules (Set D.Chain) (Token Y) where
  base := D.rules
  extra := records
  base_count _ h := D.rules_countable h.countable
  extra_count E _ h := (Chain.count_chains h.countable).biUnion fun p _ ↦
    ((count_lists h.countable).biUnion fun t _ ↦ count_realizeCodes E p t).insert _

/-- A support that records the realizations associated to a move. -/
def Records (M : D.Support) (E : Set D.Chain) : Prop :=
  ∀ s ⊆ M.val, s.Finite → records E s ⊆ M.val

theorem Records.tree_mem {M : D.Support} {E : Set D.Chain} (hm : Records M E)
    {p : D.Chain} (hp : p.atoms ⊆ M.val) : tree (tuples E p) ∈ M.val :=
  hm _ hp p.finite_atoms (mem_iUnion₂.mpr ⟨p, Subset.rfl, mem_insert _ _⟩)

theorem Records.witness {M : D.Support} {E : Set D.Chain} (hm : Records M E)
    {p : D.Chain} (hp : p.atoms ⊆ M.val) {t : List Y} (ht : t ∈ tuples E p)
    (hy : ∀ y ∈ t, pt y ∈ M.val) : ∃ r ∈ E, realizes p t r ∧ r.atoms ⊆ M.val := by
  classical
  let s := p.atoms ∪ pt '' {y | y ∈ t}
  have hs : s ⊆ M.val := union_subset hp (image_subset_iff.mpr fun y h ↦ hy y h)
  have hf : s.Finite := p.finite_atoms.union (t.finite_toSet.image pt)
  have hr : realizeCodes E p t ⊆ M.val := by
    refine Subset.trans ?_ (hm s hs hf)
    intro x hx
    exact mem_iUnion₂.mpr ⟨p, subset_union_left, mem_insert_of_mem _ <|
      mem_iUnion₂.mpr ⟨t, (fun y h ↦ Or.inr (mem_image_of_mem pt h)), hx⟩⟩
  have h : ∃ r ∈ E, realizes p t r := ht
  rw [realizeCodes, dite_eq_left h] at hr
  exact ⟨h.choose, h.choose_spec.1, h.choose_spec.2, hr⟩

end Guide

end TopologyByExample.OrdinalCopies
