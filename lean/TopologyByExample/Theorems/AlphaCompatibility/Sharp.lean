/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompatibility.Countable
public import TopologyByExample.Theorems.AlphaCompatibility.Powerset

/-!
# The exact number of tests needed to compare α₄ productivity

The upper bound uses countable tests in the fourth gap. Even allowing
arbitrary tests and requiring comparison only on the compact examples,
one needs two to the continuum many tests under 𝔭 = 𝔠. The crucial
point is that one test cannot distinguish the full label set from
two different one-element deletions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Compatibility

open Replacement CardinalCharacteristics

universe u

variable {U I : Type} {X : Set U → Type} {Y : U → Type}
  [∀ E, TopologicalSpace (X E)] [∀ i, TopologicalSpace (Y i)]
  {T : I → Type u} [∀ i, TopologicalSpace (T i)]

/-- A weak requirement on tests. For compacta of the prescribed
fourth-gap type, agreement must be visible to every countable witness. -/
def Distinguishes (T : I → Type*) [∀ i, TopologicalSpace (T i)] : Prop :=
  ∀ (A B : Type) [TopologicalSpace A] [TopologicalSpace B], Fourth A → Fourth B →
    (∀ i, Space .four (T i × A) ↔ Space .four (T i × B)) →
      ∀ (Z : Type) [TopologicalSpace Z], Arity.Witness Z →
        (Space .four (Z × A) ↔ Space .four (Z × B))

/-- A single partner can distinguish at most one deletion from the full set. -/
theorem Powerset.unique_deletion (h : Powerset.{u} X Y) (Z : Type u) [TopologicalSpace Z]
    {i j : U} (hi : Space .four (Z × X {i}ᶜ)) (hj : Space .four (Z × X {j}ᶜ))
    (hn : ¬Space .four (Z × X univ)) : i = j := by
  by_contra he
  apply hn
  obtain ⟨ha, hb⟩ := (h.tests Z _).mp hi
  have hc := ((h.tests Z _).mp hj).2
  apply (h.tests Z univ).mpr
  refine ⟨ha, fun k _ ↦ ?_⟩
  by_cases hk : k = i
  · subst k
    exact hc i he
  exact hb k hk

/-- Every distinguishing family has at least as many members as the label set. -/
theorem Powerset.lower (h : Powerset.{u} X Y) (ht : Distinguishes T) : #U ≤ #I := by
  have he (i : U) : ∃ j, Space .four (T j × X {i}ᶜ) ∧ ¬Space .four (T j × X univ) := by
    by_contra! hh
    have ha (j) : Space .four (T j × X {i}ᶜ) ↔ Space .four (T j × X univ) := by
      refine ⟨hh j, fun hs ↦ ?_⟩
      obtain ⟨hf, hg⟩ := (h.tests _ _).mp hs
      exact (h.tests _ _).mpr ⟨hf, fun k _ ↦ hg k (mem_univ _)⟩
    have hb := ht _ _ (h.fourth _) (h.fourth _) ha _ (h.countable i)
    exact (h.detects i univ).mp (hb.mp ((h.detects i _).mpr (fun e ↦ e rfl))) (mem_univ _)
  choose g hg hn using he
  exact mk_le_of_injective (f := g) fun i j hij ↦
    h.unique_deletion (T (g i)) (hg i) (hij.symm ▸ hg j) (hn i)

/-- Lower bound even with no size or separation restriction on the test spaces. -/
theorem lower (h : pseudoIntersectionNumber = 𝔠) (ht : Distinguishes T) : 2 ^ 𝔠 ≤ #I := by
  obtain ⟨_, _, _, _, hs⟩ := powerset.{u} h family_size.le
  exact family_size.ge.trans (hs.lower ht)

/-- The essential compactified Ψ-spaces suffice in ZFC. -/
theorem compact_upper : Distinguishes (fun i : Essential ↦ Piece i.val) := by
  intro A B _ _ ha hb ht Z _ _
  have := ha.infinite
  have := hb.infinite
  exact compare_iff ha.four hb.four ht Z

/-- An equally small family of countable fourth-gap partners suffices in ZFC. -/
theorem countable_upper :
    ∃ (T : Essential → Type) (_ : ∀ i, TopologicalSpace (T i)),
      (∀ i, Arity.Witness (T i)) ∧ Distinguishes T := by
  obtain ⟨T, t, hw, hp⟩ := countable_comparison
  refine ⟨T, t, hw, fun A B _ _ ha hb ht Z _ _ ↦ ?_⟩
  have := ha.infinite
  have := hb.infinite
  exact ⟨hp _ _ hb.four (fun i ↦ (ht i).mp) Z, hp _ _ ha.four (fun i ↦ (ht i).mpr) Z⟩

/-- Exact size of the testing problem. Both the large compact family
and the countable representatives attain this size. -/
theorem sharp (h : pseudoIntersectionNumber = 𝔠) :
    #Essential = 2 ^ 𝔠 ∧
    (∃ (T : Essential → Type) (_ : ∀ i, TopologicalSpace (T i)),
      (∀ i, Arity.Witness (T i)) ∧ Distinguishes T) ∧
    ∀ (I : Type) (T : I → Type) [∀ i, TopologicalSpace (T i)], Distinguishes T → 2 ^ 𝔠 ≤ #I :=
  ⟨le_antisymm essential_size (lower h compact_upper), countable_upper, fun _ _ _ ↦ lower h⟩

end TopologyByExample.Alpha.Compatibility
