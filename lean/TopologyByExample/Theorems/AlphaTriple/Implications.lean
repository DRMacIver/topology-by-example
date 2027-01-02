/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Rules
public import TopologyByExample.Theorems.AlphaTriple.Realization

/-!
# Arbitrary joint implications between timing rules

Under 𝔭 = 𝔠 we can replace points of arbitrary spaces by nested triples
of ideals on the naturals. For tail timing alone one ideal suffices,
using the disjoint subunion test.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set
open scoped Cardinal

namespace TopologyByExample.Alpha.Triple

open Choice CardinalCharacteristics

/-- Test implications on individual triples to prove them in every space.
No hypothesis on the cardinal characteristics is needed in this direction. -/
theorem of_tests {R : Set Rule} {q : Rule}
    (h : ∀ B H T, Nested B H T → (∀ r ∈ R, Rule.Test r B H T) → q.Test B H T)
    {X : Type*} [TopologicalSpace X] {x : X} (hr : ∀ r ∈ R, Rule.Holds r x) :
    q.Holds x :=
  q.holds_iff.mpr fun _ _ _ hd ↦ h _ _ _ hd.nested fun r hm ↦
    r.holds_iff.mp (hr r hm) _ _ _ hd

/-- All joint implications between α-properties, cofinite timing rules
and infinite-intersection timing rules are determined by the three ideal
tests. The set of hypotheses may have any size. -/
theorem implication_iff (h : pseudoIntersectionNumber = 𝔠) (R : Set Rule) (q : Rule) :
    (∀ (X : Type) [TopologicalSpace X] (x : X), (∀ r ∈ R, Rule.Holds r x) → q.Holds x) ↔
      ∀ B H T, Nested B H T → (∀ r ∈ R, Rule.Test r B H T) → q.Test B H T := by
  refine ⟨fun hi _ _ _ hc hr ↦ ?_, fun hi _ _ _ ↦ of_tests hi⟩
  obtain ⟨X, _, x, -, ho⟩ := realize h hc
  exact (ho.holds_iff q).mp (hi X x fun r hm ↦ (ho.holds_iff r).mpr (hr r hm))

/-- When only tails are involved the exact implication criterion uses
disjoint subunions in just one ideal. -/
theorem tails_implication_iff (h : pseudoIntersectionNumber = 𝔠)
    (R : Set (Set ℕ → Prop)) (Q : Set ℕ → Prop) :
    (∀ (X : Type) [TopologicalSpace X] (x : X), (∀ P ∈ R, StaticTails x P) → StaticTails x Q) ↔
      ∀ B, WeakLaw B → (∀ P ∈ R, Subunions B P) → Subunions B Q := by
  constructor
  · intro hi B hb hr
    have hc : Nested B univ univ := ⟨hb, full, full, subset_univ _, Subset.rfl⟩
    obtain ⟨X, _, x, -, ho⟩ := realize h hc
    have hq := hi X x fun P hm ↦ ho.tails P (.inr ⟨rfl, hr P hm⟩)
    obtain ⟨s, hs, hd, rfl, -, -⟩ := ho.displays
    exact subunions hq hs hd
  intro hi X _ x hr
  exact staticTails_iff_subunions.mpr fun s hs hd ↦
    hi _ (weakLaw hs _) fun P hm ↦ subunions (hr P hm) hs hd

end TopologyByExample.Alpha.Triple
