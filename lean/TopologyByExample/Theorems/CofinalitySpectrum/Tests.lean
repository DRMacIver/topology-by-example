/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Word

/-!
# Definable restrictions on a word

A prefix test excludes configurations of at most three letters using comparisons of
coordinates with one another and parameters. Only universal quantification over letters
occurring in the prefix is needed, so each test is inherited by shorter prefixes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

variable {X : Type u}

/-- Coordinate maps on the alphabet, with parameters. -/
inductive Coord : (Entry X → X) → Prop
  | x : Coord Entry.x
  | y : Coord Entry.y
  | q : Coord Entry.q
  | d : Coord Entry.d
  | param (x : X) : Coord (fun _ ↦ x)

/-- A coordinate of one of three letters, or a parameter. -/
inductive Term : (Entry X → Entry X → Entry X → X) → Prop
  | a {f} (h : Coord f) : Term (fun r _ _ ↦ f r)
  | b {f} (h : Coord f) : Term (fun _ s _ ↦ f s)
  | c {f} (h : Coord f) : Term (fun _ _ t ↦ f t)

/-- A quantifier-free comparison formula with three free letters. -/
inductive Comparison [LinearOrder X] : (Entry X → Entry X → Entry X → Prop) → Prop
  | le {f g} (hf : Term f) (hg : Term g) : Comparison (fun r s t ↦ f r s t ≤ g r s t)
  | eq {f g} (hf : Term f) (hg : Term g) : Comparison (fun r s t ↦ f r s t = g r s t)
  | and {p q} (hp : Comparison p) (hq : Comparison q) :
      Comparison (fun r s t ↦ p r s t ∧ q r s t)
  | or {p q} (hp : Comparison p) (hq : Comparison q) :
      Comparison (fun r s t ↦ p r s t ∨ q r s t)
  | imp {p q} (hp : Comparison p) (hq : Comparison q) :
      Comparison (fun r s t ↦ p r s t → q r s t)

variable [LinearOrder X]

/-- A universal condition on at most three entries expressible by coordinate comparisons. -/
def Test (P : Set (Entry X) → Prop) : Prop :=
  ∃ Q, Comparison Q ∧ ∀ A, P A ↔ ∀ r ∈ A, ∀ s ∈ A, ∀ t ∈ A, Q r s t

namespace Test

theorem one {Q : Entry X → Prop} (h : Comparison (fun r _ _ ↦ Q r)) :
    Test (fun A ↦ ∀ r ∈ A, Q r) := by
  refine ⟨_, h, fun A ↦ ⟨fun p r hr _ _ _ _ ↦ p r hr, ?_⟩⟩
  exact fun p r hr ↦ p r hr r hr r hr

theorem two {Q : Entry X → Entry X → Prop} (h : Comparison (fun r s _ ↦ Q r s)) :
    Test (fun A ↦ ∀ r ∈ A, ∀ s ∈ A, Q r s) := by
  refine ⟨_, h, fun A ↦ ⟨fun p r hr s hs _ _ ↦ p r hr s hs, ?_⟩⟩
  exact fun p r hr s hs ↦ p r hr s hs r hr

theorem three {Q : Entry X → Entry X → Entry X → Prop} (h : Comparison Q) :
    Test (fun A ↦ ∀ r ∈ A, ∀ s ∈ A, ∀ t ∈ A, Q r s t) :=
  ⟨_, h, fun _ ↦ Iff.rfl⟩

variable {P : Set (Entry X) → Prop}

theorem empty (h : Test P) : P ∅ := by
  obtain ⟨_, _, h⟩ := h
  exact (h _).2 (by simp)

theorem mono (h : Test P) {A C : Set (Entry X)} (hAC : A ⊆ C) (hp : P C) : P A := by
  obtain ⟨_, _, h⟩ := h
  exact (h _).2 fun r hr s hs t ht ↦
    (h _).1 hp r (hAC hr) s (hAC hs) t (hAC ht)

end Test

end TopologyByExample.CofinalitySpectrum
