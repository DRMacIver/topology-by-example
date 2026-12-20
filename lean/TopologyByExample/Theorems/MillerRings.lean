/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.MillerTrees
public import TopologyByExample.Theorems.MillerLevels

/-!
# Boolean algebras of tests on the leaves

Clopen observations at depth n are closed under finite Boolean operations.
The same holds after allowing arbitrary meagre modifications, and all levels
of the resulting hierarchy have the Baire property.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Miller

/-- Finite Boolean combinations preserve the depth bound. -/
theorem algebra_C (n : ℕ) : Algebra (C n) := by
  cases n with
  | zero =>
    exact ⟨isClopen_empty, fun _ h ↦ IsClopen.compl h,
      fun _ _ h k ↦ IsClopen.union h k, fun _ _ h k ↦ IsClopen.inter h k⟩
  | succ n =>
    refine ⟨Generated.empty, fun _ h ↦ Generated.compl h,
      fun _ _ h k ↦ Generated.union h k, ?_⟩
    intro A B h k
    have hh := Generated.compl (Generated.union
      (Generated.compl (D := C n) (s := A) h) (Generated.compl (s := B) k))
    simp only [compl_union, compl_compl] at hh
    exact hh

/-- Meagre modifications of depth-bounded tests form an algebra. -/
theorem algebra_R (n : ℕ) : Algebra (R n) where
  empty := ⟨∅, (algebra_C n).empty, .rfl⟩
  compl := by
    rintro _ ⟨s, hs, h⟩
    exact ⟨sᶜ, (algebra_C n).compl hs, EventuallyEqSet.compl h⟩
  union := by
    rintro _ _ ⟨s, hs, h⟩ ⟨t, ht, k⟩
    exact ⟨s ∪ t, (algebra_C n).union hs ht, EventuallyEqSet.union h k⟩
  inter := by
    rintro _ _ ⟨s, hs, h⟩ ⟨t, ht, k⟩
    exact ⟨s ∩ t, (algebra_C n).inter hs ht, EventuallyEqSet.inter h k⟩

/-- All levels over the modified tests consist of sets with the Baire property. -/
theorem baire_lev {n r : ℕ} {s : Set Tree} (h : s ∈ Lev (R n) r) : BaireMeasurableSet s := by
  induction r generalizing s with
  | zero =>
    obtain ⟨t, ht, he⟩ := h
    exact (baire_C ht).isOpen.baireMeasurableSet.congr he.symm
  | succ r ih =>
    obtain ⟨f, hf, rfl⟩ := h
    exact BaireMeasurableSet.iUnion fun i ↦ (ih (hf i)).compl

end TopologyByExample.Miller
