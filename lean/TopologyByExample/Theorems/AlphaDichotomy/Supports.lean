/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCopies.Hull

/-!
# Countable supports for a dichotomy from simultaneous infinite intersections

Supports record small sets and tests for finite patterns. Each support
provides a point avoiding the small sets and a set whose intersection
with each named sample preserves a prescribed property. These choices
can be coupled. For the dichotomy of hereditary families, the samples
are infinite members and the choices can be made independently.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.AlphaDichotomy

open SetTheory

universe u

/-- The orthogonal family, given by finite intersection with every member. -/
def Small {X : Type u} (I : Set (Set X)) (A : Set X) : Prop :=
  ∀ B ∈ I, (A ∩ B).Finite

/-- Data needed when no countable cover by small sets exists. -/
structure Setup (X : Type u) where
  /-- The hereditary family. -/
  I : Set (Set X)
  /-- Heredity. -/
  mono : ∀ A B : Set X, A ⊆ B → B ∈ I → A ∈ I
  /-- Choosing a point outside the specified small sets. -/
  away : ∀ F : Set (Set X), F.Countable → ∃ x, ∀ A ∈ F, Small I A → x ∉ A
  /-- A single member meeting every specified infinite member infinitely often. -/
  hit : ∀ F : Set (Set X), F.Countable → ∃ B ∈ I,
    ∀ A ∈ F, A ∈ I → A.Infinite → (A ∩ B).Infinite

/-- Choices used by the support forcing. The small sets govern which
points can be chosen. The good sets are used as samples. -/
structure System (X : Type u) where
  /-- Families which the point must avoid. -/
  small : Set X → Prop
  /-- The property of a sample preserved by intersections. -/
  good : Set X → Prop
  /-- The relation between the point and the chosen set. -/
  valid : X → Set X → Prop
  /-- A support will avoid every previously named point. -/
  one : ∀ x, small {x}
  /-- Good samples contain possible choices. -/
  nonempty : ∀ A, good A → A.Nonempty
  /-- A nonsmall family has a countable good sample. -/
  pick : ∀ A, ¬ small A → ∃ B ⊆ A, B.Countable ∧ good B
  /-- A simultaneous choice with respect to countably many named families. -/
  solve : ∀ F : Set (Set X), F.Countable → ∃ x B, valid x B ∧
    (∀ A ∈ F, small A → x ∉ A) ∧ (∀ A ∈ F, good A → good (A ∩ B))

/-- An instance using infinite sets from a hereditary family. -/
def Setup.system {X : Type u} (D : Setup X) : System X where
  small := Small D.I
  good A := A ∈ D.I ∧ A.Infinite
  valid _ B := B ∈ D.I
  one _ _ _ := (finite_singleton _).subset inter_subset_left
  nonempty _ h := h.2.nonempty
  pick A h := by
    unfold Small at h
    push Not at h
    obtain ⟨B, hb, hi⟩ := h
    have hi' : (A ∩ B).Infinite := hi
    obtain ⟨T, ht, hc, hT⟩ := hi'.exists_subset_countable_infinite
    exact ⟨T, ht.trans inter_subset_left, hc, D.mono _ B (ht.trans inter_subset_right) hb, hT⟩
  solve F hf := by
    obtain ⟨x, hx⟩ := D.away F hf
    obtain ⟨B, hb, hi⟩ := D.hit F hf
    exact ⟨x, B, hb, hx, fun A ha h ↦
      ⟨D.mono _ _ inter_subset_left h.1, hi A ha h.1 h.2⟩⟩

/-- Objects recorded in a support. -/
inductive Code (X : Type u)
  | pt (x : X)
  | test (A : Set X)
  | rule (P : Set X → Prop)
  | rank (α : OmegaOne)
  | model (e : ℕ → Code X)

variable {X : Type u}

open Code

namespace System

variable (D : System X)

theorem exists_sample (A : Set X) :
    ∃ B : Set X, B.Countable ∧ (¬ D.small A → B ⊆ A ∧ D.good B) := by
  by_cases h : D.small A
  · exact ⟨∅, countable_empty, fun hh ↦ (hh h).elim⟩
  obtain ⟨B, hb, hc, hg⟩ := D.pick A h
  exact ⟨B, hc, fun _ ↦ ⟨hb, hg⟩⟩

/-- A countable sample from a nonsmall set. -/
def sample (A : Set X) := (D.exists_sample A).choose

theorem sample_count (A : Set X) : (D.sample A).Countable :=
  (D.exists_sample A).choose_spec.1

theorem sample_spec {A : Set X} (ha : ¬ D.small A) :
    D.sample A ⊆ A ∧ D.good (D.sample A) :=
  (D.exists_sample A).choose_spec.2 ha

/-- A predicate can be attained by a given number of choices when
at each step the possible next choices form a nonsmall set. -/
def attain (P : Set X → Prop) : ℕ → Set X → Prop
  | 0, w => P w
  | n + 1, w => ¬ D.small {x | attain P n (insert x w)}

/-- The set of possible next choices. -/
def choices (P : Set X → Prop) (n : ℕ) (w : Set X) : Set X :=
  {x | D.attain P n (insert x w)}

/-- The support rules for a finite set of codes. -/
def steps (s : Set (Code X)) : Set (Code X) :=
  insert (test ∅) <|
  (⋃ e ∈ model ⁻¹' s, range e) ∪
  ((pt ⁻¹' s).image fun x ↦ test {x}) ∪
  (⋃ A ∈ test ⁻¹' s, insert (test (D.sample A)) (pt '' D.sample A)) ∪
  (⋃ A ∈ test ⁻¹' s, ⋃ B ∈ test ⁻¹' s, {test (A ∩ B)}) ∪
  (⋃ P ∈ rule ⁻¹' s, ⋃ w ∈ {w | Set.Finite w ∧ w ⊆ pt ⁻¹' s},
    range fun n ↦ test (D.choices P n w))

theorem count_steps {s : Set (Code X)} (hs : s.Countable) : (D.steps s).Countable := by
  have hm := hs.preimage (show Function.Injective (@model X) from fun _ _ ↦ model.inj)
  have ht := hs.preimage (show Function.Injective (@test X) from fun _ _ ↦ test.inj)
  have hp := hs.preimage (show Function.Injective (@pt X) from fun _ _ ↦ pt.inj)
  have hr := hs.preimage (show Function.Injective (@rule X) from fun _ _ ↦ rule.inj)
  exact (((((hm.biUnion fun _ _ ↦ countable_range _).union (hp.image _)).union
    (ht.biUnion fun A _ ↦ ((D.sample_count A).image _).insert _)).union
    (ht.biUnion fun _ _ ↦ ht.biUnion fun _ _ ↦ countable_singleton _)).union
    (hr.biUnion fun _ _ ↦ (countable_ofPred_finite_subset hp).biUnion
      fun _ _ ↦ countable_range _)).insert _

/-- Countably many codes closed under all rules with finite premises. -/
structure Support where
  /-- The codes. -/
  val : Set (Code X)
  /-- Countability of the support. -/
  count : val.Countable
  /-- Closure under the support rules. -/
  closed : ∀ s ⊆ val, s.Finite → D.steps s ⊆ val

end System

end TopologyByExample.AlphaDichotomy
