/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompatibility.Intersections
public import TopologyByExample.Theorems.AlphaCompanion.Patterns

/-!
# A compactum for each possible nonempty set of replies

Under 𝔭 = 𝔠 fix the rule which accepts exactly a given set of
replies, independently of the question. The simultaneous realization
of these rules gives a family whose products have α₄ exactly when
there are fewer than continuum many factors and the corresponding
sets have a common member.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Compatibility

open Arity.Uniform Companion CardinalCharacteristics

private def rule (a : Choice) : Rule := fun _ t ↦ t ∈ a.val

private theorem total (a : Choice) : Total (rule a) := fun _ ↦ a.property

private theorem compatible {J : Type} (f : J → Choice) :
    Compatible (rule ∘ f) ↔ ∃ t, ∀ i, t ∈ (f i).val :=
  ⟨fun h ↦ h (fun _ ↦ ∅), fun h _ ↦ h⟩

/-- Realize nonempty sets of replies on one family of countable spaces. -/
theorem countable (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (Y : Choice → Type) (_ : ∀ a, TopologicalSpace (Y a)), (∀ a, Arity.Witness (Y a)) ∧
      ∀ (J : Type) (f : J → Choice),
        Space .four (∀ i, Y (f i)) ↔ #J < 𝔠 ∧ ∃ t, ∀ i, t ∈ (f i).val := by
  obtain ⟨X, u, hw, hp⟩ := realize_rules h
  refine ⟨X ∘ rule, fun _ ↦ u _, fun a ↦ hw _ (total a), fun J f ↦ ?_⟩
  exact (hp J (rule ∘ f)).four.trans (and_congr Iff.rfl (compatible f))

/-- The same nonempty sets of replies can be realized on compacta of height three. -/
theorem compact (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (K : Choice → Type) (_ : ∀ a, TopologicalSpace (K a)), (∀ a, CompactWitness (K a)) ∧
      ∀ (J : Type) (f : J → Choice),
        Space .four (∀ i, K (f i)) ↔ #J < 𝔠 ∧ ∃ t, ∀ i, t ∈ (f i).val := by
  obtain ⟨Y, u, hy, hp⟩ := countable h
  obtain ⟨K, t, hk, ho⟩ := compactify hy hp
  exact ⟨K, t, fun a ↦ (hk a).1, fun J f ↦ (ho J f).2.1⟩

end TopologyByExample.Alpha.Compatibility
