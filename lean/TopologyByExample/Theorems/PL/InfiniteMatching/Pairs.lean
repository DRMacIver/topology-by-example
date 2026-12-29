/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Combinatorics.Hall.Basic
public import Mathlib.SetTheory.Cardinal.SchroederBernstein
import Mathlib.Logic.Equiv.Set

/-!
# Infinite matchings from two finite Hall bounds

For a locally finite symmetric relation on a set with a bipartition,
test Hall's inequality on finite families on each side. Infinite Hall
gives two injections along the relation. The relation-preserving form
of the Schröder–Bernstein theorem combines these into an equivalence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset Function

namespace TopologyByExample.PL.InfiniteMatching

variable {α : Type*} {L R : Set α} {r : α → α → Prop}

/-- Any finite set containing all the neighbours of a finite test family
on the opposite side is at least as large as the test family. -/
def HallBound (L R : Set α) (r : α → α → Prop) : Prop :=
  ∀ A B : Finset α, ↑A ⊆ L → ↑B ⊆ R →
    (∀ a ∈ A, ∀ b ∈ R, r a b → b ∈ B) → #A ≤ #B

/-- A one-sided Hall bound gives an injection along the relation. -/
theorem HallBound.injection (h : HallBound L R r)
    (hf : ∀ a ∈ L, {b | b ∈ R ∧ r a b}.Finite) :
    ∃ f : L → R, Injective f ∧ ∀ a, r a.val (f a).val := by
  classical
  let t : L → Finset R := fun a ↦ (hf a.val a.property).toFinset.subtype (· ∈ R)
  have ht (a : L) (b : R) : b ∈ t a ↔ r a.val b.val := by
    simp only [t, mem_subtype, Set.Finite.mem_toFinset, Set.mem_ofPred_eq, and_iff_right b.property]
  have hh : ∀ A : Finset L, #A ≤ #(A.biUnion t) := by
    intro A
    rw [← card_map (f := Embedding.subtype (· ∈ L)) (s := A),
      ← card_map (f := Embedding.subtype (· ∈ R)) (s := A.biUnion t)]
    refine h _ _ (map_subtype_subset A) (map_subtype_subset _) ?_
    intro a ha b hb hab
    obtain ⟨x, hx, rfl⟩ := mem_map.mp ha
    exact mem_map.mpr ⟨⟨b, hb⟩, mem_biUnion.mpr ⟨x, hx, (ht x _).mpr hab⟩, rfl⟩
  obtain ⟨f, hi, hr⟩ := (all_card_le_biUnion_card_iff_exists_injective t).mp hh
  exact ⟨f, hi, fun a ↦ (ht a _).mp (hr a)⟩

/-- A perfect pairing of two disjoint sets, expressed as an involution of their union. -/
theorem involution_of_equiv (hd : Disjoint L R) (hs : ∀ a b, r a b → r b a)
    (f : L ≃ R) (h : ∀ a, r a.val (f a).val) :
    ∃ m : ↥(L ∪ R) → ↥(L ∪ R), Involutive m ∧ ∀ x, r x.val (m x).val := by
  classical
  let j := Equiv.Set.union hd
  let u : L ⊕ R → L ⊕ R := Sum.elim (Sum.inr ∘ f) (Sum.inl ∘ f.symm)
  have hu : Involutive u := by
    rintro (x | y)
    · exact congrArg Sum.inl (f.symm_apply_apply x)
    · exact congrArg Sum.inr (f.apply_symm_apply y)
  have hr (z : L ⊕ R) : r (j.symm z).val (j.symm (u z)).val := by
    rcases z with x | y
    · exact h x
    · apply hs
      change r (f.symm y).val y.val
      simpa only [Equiv.apply_symm_apply] using h (f.symm y)
  refine ⟨fun x ↦ j.symm (u (j x)), fun x ↦ ?_, fun x ↦ ?_⟩
  · simp only [Equiv.apply_symm_apply, hu _, Equiv.symm_apply_apply]
  · simpa only [Equiv.symm_apply_apply] using hr (j x)

/-- A locally finite symmetric relation on two disjoint parts admits a perfect
matching if it satisfies Hall's bound from both sides. -/
theorem involution_of_hall (hd : Disjoint L R) (hs : ∀ a b, r a b → r b a)
    (hl : ∀ a ∈ L, {b | b ∈ R ∧ r a b}.Finite)
    (hr : ∀ b ∈ R, {a | a ∈ L ∧ r b a}.Finite)
    (h : HallBound L R r) (h' : HallBound R L r) :
    ∃ m : ↥(L ∪ R) → ↥(L ∪ R), Involutive m ∧ ∀ x, r x.val (m x).val := by
  obtain ⟨f, hf, hf'⟩ := h.injection hl
  obtain ⟨g, hg, hg'⟩ := h'.injection hr
  obtain ⟨u, hu, he⟩ := Embedding.schroeder_bernstein_of_rel hf hg
    (fun a b ↦ r a.val b.val) hf' (fun b ↦ hs _ _ (hg' b))
  exact involution_of_equiv hd hs (Equiv.ofBijective u hu) he

end TopologyByExample.PL.InfiniteMatching
