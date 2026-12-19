/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerSum
import Mathlib.Data.Set.Lattice.Image

/-!
# Operations on ordinal sums of families of sets

Forming unions and intersections of any fixed nonzero arity commutes with
ordinal sums. In particular, the alternating hierarchy of a sum reaches its
union of finite levels at a given stage exactly when all components do so.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
Generalized by Codex (GPT-6, OpenAI's AI model) under the direction of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Miller

variable {ι : Type*} [LinearOrder ι] {X : ι → Type*} {R : ∀ i, Set (Set (X i))}

section

variable {J : Type*} [Nonempty J]

/-- Inserting a slice commutes with nonempty unions. -/
theorem pad_iUnion (i : ι) (f : J → Set (X i)) :
    pad i (⋃ k, f k) = ⋃ k, pad i (f k) := by
  simp only [pad, image_iUnion, union_iUnion]

/-- Inserting a slice commutes with nonempty intersections. -/
theorem pad_iInter (i : ι) (f : J → Set (X i)) :
    pad i (⋂ k, f k) = ⋂ k, pad i (f k) := by
  have hi : Function.Injective (Sigma.mk (β := X) i) := sigma_mk_injective
  have he := Set.InjOn.image_iInter_eq (s := f) hi.injOn
  simp only [pad, he, union_iInter]

/-- Forming unions of fixed nonzero arity commutes with ordinal sums. -/
theorem unions_ordinalSum (J : Type*) [Nonempty J] (h : ∀ i, ContainsEnds (R i)) :
    unions J (ordinalSum R) = ordinalSum (fun i ↦ unions J (R i)) := by
  apply Subset.antisymm
  · rintro _ ⟨f, hf, rfl⟩
    refine ⟨?_, fun i ↦ ⟨fun k ↦ slice i (f k), fun k ↦ (hf k).2 i, preimage_iUnion⟩⟩
    intro i j hij x hx y
    obtain ⟨k, hk⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨k, (hf k).1 hij hk y⟩
  · apply ordinalSum_subset_of_pad h
    · exact fun A ha ↦ ⟨fun _ ↦ A, fun _ ↦ ha, by ext x; simp⟩
    · rintro i _ ⟨f, hf, rfl⟩
      exact ⟨fun k ↦ pad i (f k), fun k ↦ pad_mem h i (hf k), pad_iUnion i f⟩

/-- Forming intersections of fixed nonzero arity commutes with ordinal sums. -/
theorem inters_ordinalSum (J : Type*) [Nonempty J] (h : ∀ i, ContainsEnds (R i)) :
    inters J (ordinalSum R) = ordinalSum (fun i ↦ inters J (R i)) := by
  apply Subset.antisymm
  · rintro _ ⟨f, hf, rfl⟩
    refine ⟨?_, fun i ↦ ⟨fun k ↦ slice i (f k), fun k ↦ (hf k).2 i, preimage_iInter⟩⟩
    intro i j hij x hx y
    exact mem_iInter.mpr fun k ↦ (hf k).1 hij (mem_iInter.mp hx k) y
  · apply ordinalSum_subset_of_pad h
    · exact fun A ha ↦ ⟨fun _ ↦ A, fun _ ↦ ha, by ext x; simp⟩
    · rintro i _ ⟨f, hf, rfl⟩
      exact ⟨fun k ↦ pad i (f k), fun k ↦ pad_mem h i (hf k), pad_iInter i f⟩

end

/-- Closure under countable unions and intersections is a componentwise condition. -/
theorem countablyClosed_ordinalSum_iff (h : ∀ i, ContainsEnds (R i)) :
    CountablyClosed (ordinalSum R) ↔ ∀ i, CountablyClosed (R i) := by
  constructor
  · intro hc i f hf
    obtain ⟨hu, hi⟩ := hc (fun k ↦ pad i (f k)) (fun k ↦ pad_mem h i (hf k))
    rw [← pad_iUnion] at hu
    rw [← pad_iInter] at hi
    simpa only [slice_pad] using And.intro (hu.2 i) (hi.2 i)
  · intro hc f hf
    have hu : (⋃ k, f k) ∈ unions ℕ (ordinalSum R) := ⟨f, hf, rfl⟩
    have hi : (⋂ k, f k) ∈ inters ℕ (ordinalSum R) := ⟨f, hf, rfl⟩
    rw [unions_ordinalSum _ h] at hu
    rw [inters_ordinalSum _ h] at hi
    refine ⟨⟨hu.1, ?_⟩, ⟨hi.1, ?_⟩⟩
    · intro i
      rw [slice, preimage_iUnion]
      exact (hc i (fun k ↦ slice i (f k)) (fun k ↦ (hf k).2 i)).1
    · intro i
      rw [slice, preimage_iInter]
      exact (hc i (fun k ↦ slice i (f k)) (fun k ↦ (hf k).2 i)).2

/-- Each alternating level commutes with the ordinal sum. -/
theorem alt_ordinalSum (h : ∀ i, ContainsEnds (R i)) (n : ℕ) :
    alt (ordinalSum R) n = ordinalSum (fun i ↦ alt (R i) n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    by_cases e : n % 2 = 0
    · simp only [alt_succ, ite_eq_left e, ih]
      exact unions_ordinalSum ℕ (fun i ↦ (h i).alt n)
    · simp only [alt_succ, ite_eq_right e, ih]
      exact inters_ordinalSum ℕ (fun i ↦ (h i).alt n)

/-- Taking the union of all finite levels commutes with the ordinal sum. -/
theorem finiteLevels_ordinalSum (h : ∀ i, ContainsEnds (R i)) :
    finiteLevels (ordinalSum R) = ordinalSum (fun i ↦ finiteLevels (R i)) := by
  unfold finiteLevels
  rw [ordinalSum_iUnion (fun n i ↦ alt (R i) n) (fun n i ↦ (h i).alt n)]
  exact congrArg iUnion (funext (alt_ordinalSum h))

/-- A stage exhausts the sum exactly when it exhausts each component. -/
theorem finiteLevels_eq_alt_ordinalSum_iff (h : ∀ i, ContainsEnds (R i)) (n : ℕ) :
    finiteLevels (ordinalSum R) = alt (ordinalSum R) n ↔
      ∀ i, finiteLevels (R i) = alt (R i) n := by
  rw [finiteLevels_ordinalSum h, alt_ordinalSum h]
  exact ordinalSum_eq_iff (fun i ↦ (h i).finiteLevels) (fun i ↦ (h i).alt n)

/-- The union of the finite levels is countably closed exactly when it is so on each component. -/
theorem countablyClosed_finiteLevels_ordinalSum_iff (h : ∀ i, ContainsEnds (R i)) :
    CountablyClosed (finiteLevels (ordinalSum R)) ↔
      ∀ i, CountablyClosed (finiteLevels (R i)) := by
  rw [finiteLevels_ordinalSum h]
  exact countablyClosed_ordinalSum_iff (fun i ↦ (h i).finiteLevels)

end TopologyByExample.Miller
