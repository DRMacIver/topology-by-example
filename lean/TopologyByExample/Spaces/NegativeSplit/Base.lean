/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitCompactum.Traces

/-!
# The splitting compactum with negative coordinate tests

Isolate the natural points. At all other points retain only the tests
for absence of finitely many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.NegativeSplit

open SplitCompactum

/-- A copy of the splitting compactum with fewer open sets. -/
structure Space where
  /-- The corresponding point of the compact Hausdorff space. -/
  val : Point

/-- The natural points. -/
def nat (n : ℕ) : Space := ⟨principal n⟩

/-- The test for absence of a coordinate. -/
def miss (i : Set ℕ) : Set Space := {p | test i p.val ≠ true}

/-- Simultaneously exclude all the prescribed coordinates. -/
def avoid (F : Set (Set ℕ)) : Set Space := {p | ∀ i ∈ F, p ∈ miss i}

instance : TopologicalSpace Space where
  IsOpen U := ∀ p ∈ U, p ∉ range nat → ∃ F, F.Finite ∧ p ∈ avoid F ∧ avoid F ⊆ U
  isOpen_univ := fun _ _ _ ↦ ⟨∅, finite_empty, fun _ h ↦ h.elim, subset_univ _⟩
  isOpen_inter _ _ hu hv := by
    intro p hp hn
    obtain ⟨F, hf, hx, hs⟩ := hu p hp.1 hn
    obtain ⟨G, hg, hy, ht⟩ := hv p hp.2 hn
    refine ⟨F ∪ G, hf.union hg, fun i hi ↦ hi.elim (hx i) (hy i), fun _ h ↦ ?_⟩
    exact ⟨hs (fun i hi ↦ h i (Or.inl hi)), ht (fun i hi ↦ h i (Or.inr hi))⟩
  isOpen_sUnion S hs := by
    rintro p ⟨U, hu, hp⟩ hn
    obtain ⟨F, hf, hx, h⟩ := hs U hu p hp hn
    exact ⟨F, hf, hx, h.trans (subset_sUnion_of_mem hu)⟩

/-- Outside the naturals there is a neighbourhood base of finite tests. -/
theorem basis {p : Space} {U : Set Space} (hu : IsOpen U) (hp : p ∈ U) (hn : p ∉ range nat) :
    ∃ F, F.Finite ∧ p ∈ avoid F ∧ avoid F ⊆ U :=
  hu p hp hn

/-- Finite tests are open. -/
theorem open_avoid {F : Set (Set ℕ)} (hf : F.Finite) : IsOpen (avoid F) :=
  fun _ h _ ↦ ⟨F, hf, h, Subset.rfl⟩

/-- A single negative test is open. -/
theorem open_miss (i : Set ℕ) : IsOpen (miss i) :=
  fun _ h _ ↦ ⟨{i}, finite_singleton _, fun _ hi ↦ (mem_singleton_iff.mp hi).symm ▸ h,
    fun _ hx ↦ hx i rfl⟩

/-- The natural points are isolated. -/
theorem open_nat (n : ℕ) : IsOpen {nat n} := by
  rintro _ rfl hn
  exact (hn (mem_range_self n)).elim

/-- A point off the naturals lies over a nonprincipal point. -/
theorem off {p : Space} (hp : p ∉ range nat) : p.val ∉ range principal := by
  obtain ⟨x⟩ := p
  rintro ⟨n, h⟩
  exact hp ⟨n, congrArg Space.mk h⟩

/-- Forgetting positive tests gives a continuous surjection. -/
theorem continuous_mk : Continuous Space.mk := by
  apply continuous_def.mpr
  intro U hu
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  by_cases hn : Space.mk x ∈ range nat
  · obtain ⟨n, he⟩ := hn
    obtain rfl : principal n = x := congrArg Space.val he
    exact Filter.mem_of_superset ((open_principal n).mem_nhds rfl) (singleton_subset_iff.mpr hx)
  obtain ⟨F, hf, hm, hs⟩ := basis hu hx hn
  have eq : Space.mk ⁻¹' avoid F = ⋂ i ∈ F, {y | test i y ≠ true} := by
    ext
    simp [avoid, miss]
  have ho : IsOpen (Space.mk ⁻¹' avoid F) := by
    rw [eq]
    exact hf.isOpen_biInter fun i _ ↦ isClosed_singleton.isOpen_compl.preimage (continuous_test i)
  exact Filter.mem_of_superset (ho.mem_nhds hm) (preimage_mono hs)

/-- The isolated points remain dense. -/
theorem dense : DenseRange nat :=
  (show Function.Surjective Space.mk from fun p ↦ ⟨p.val, rfl⟩).denseRange.comp
    dense_principal continuous_mk

end TopologyByExample.NegativeSplit
