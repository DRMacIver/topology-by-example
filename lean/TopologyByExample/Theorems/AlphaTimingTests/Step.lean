/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTimingTests.Chain
import all TopologyByExample.Axioms.SetTheoryFoundation

/-!
# A binary choice at a selective ultrafilter requirement

Pass to an infinite pseudointersection on which the given function
is either constant or one-to-one. Split it into two disjoint infinite
pieces. Both choices then solve the same requirement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function
open scoped TopologyByExample

namespace TopologyByExample.Alpha.Timing.Ultra.Tree

open CardinalCharacteristics

/-- The selective requirement for a single function. -/
def Decides (f : ℕ → ℕ) (A : Set ℕ) : Prop :=
  (∃ i, ∀ n ∈ A, f n = i) ∨ InjOn f A

/-- Both alternatives pass to subsets. -/
theorem Decides.mono {f : ℕ → ℕ} {A B : Set ℕ} (h : Decides f A) (hs : B ⊆ A) :
    Decides f B :=
  h.imp (fun ⟨i, hi⟩ ↦ ⟨i, fun n hn ↦ hi n (hs hn)⟩) fun hi ↦ hi.mono hs

/-- Use an infinite fibre if one exists. Otherwise the range is infinite
and a transversal suffices. -/
theorem decide_on_infinite (f : ℕ → ℕ) {A : Set ℕ} (ha : A.Infinite) :
    ∃ B ⊆ A, B.Infinite ∧ Decides f B := by
  by_cases hc : ∃ i, (A ∩ f ⁻¹' {i}).Infinite
  · obtain ⟨i, hi⟩ := hc
    exact ⟨_, inter_subset_left, hi, .inl ⟨i, fun _ hn ↦ hn.2⟩⟩
  have hi : (f '' A).Infinite := by
    intro hf
    apply ha
    apply (hf.biUnion (t := fun i ↦ A ∩ f ⁻¹' {i})
      fun i _ ↦ not_infinite.mp fun h ↦ hc ⟨i, h⟩).subset
    exact fun n hn ↦ mem_iUnion₂.mpr ⟨_, mem_image_of_mem f hn, hn, rfl⟩
  obtain ⟨B, hb, hj, he⟩ :=
    (show SurjOn f A (f '' A) from Subset.rfl).exists_subset_injOn_image_eq
  exact ⟨B, hb, fun hf ↦ hi (he ▸ hf.image f), .inr hj⟩

/-- An infinite solution almost below each earlier term. -/
structure Step (f : ℕ → ℕ) (F : Set (Set ℕ)) (A : Set ℕ) : Prop where
  /-- The new term remains infinite. -/
  infinite : A.Infinite
  /-- It decides the current function. -/
  decides : Decides f A
  /-- It respects all earlier choices. -/
  below : ∀ B ∈ F, A ⊆* B

/-- With a pseudointersection available there are two disjoint options. -/
theorem choices (f : ℕ → ℕ) (F : Set (Set ℕ)) (hf : HasPseudoIntersection F) :
    ∃ s : Bool → Set ℕ, (∀ b, Step f F (s b)) ∧ Disjoint (s false) (s true) := by
  obtain ⟨A, ha, ho⟩ := hf
  obtain ⟨B, hb, hi, hd⟩ := decide_on_infinite f ha
  obtain ⟨C, hc, h₀, h₁⟩ := exists_infinite_subset_infinite_sdiff hi
  let s (b : Bool) := cond b (B \ C) C
  have hs (b) : s b ⊆ B := by
    cases b
    · exact hc
    exact sdiff_subset
  refine ⟨s, fun b ↦ ⟨?_, hd.mono (hs b), fun E he ↦ ?_⟩, ?_⟩
  · cases b
    · exact h₀
    exact h₁
  · exact (almostSubset_of_subset ((hs b).trans hb)).trans (ho E he)
  exact disjoint_left.mpr fun _ hm hn ↦ hn.2 hm

end TopologyByExample.Alpha.Timing.Ultra.Tree
