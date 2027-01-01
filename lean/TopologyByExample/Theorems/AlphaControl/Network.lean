/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Regions

/-!
# A countable family of tests from all finite refinements

Start at the original support and consider all regions reachable by
successive finite subdivisions from the chosen countable families.
The missed parts form a countable family of tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Alpha.Control

/-- Starting at a point and iterating a countably branching relation
reaches only countably many points. -/
theorem reachable {Y : Type*} (a : Y) (L : Y → Set Y) (hl : ∀ y, (L y).Countable) :
    ∃ R : Set Y, R.Countable ∧ a ∈ R ∧ ∀ y ∈ R, L y ⊆ R := by
  let T : ℕ → Set Y := Nat.rec {a} (fun _ V ↦ ⋃ y ∈ V, L y)
  have ht (n : ℕ) : (T n).Countable := by
    induction n with
    | zero => exact countable_singleton _
    | succ n ih => exact ih.biUnion fun y _ ↦ hl y
  refine ⟨⋃ n, T n, countable_iUnion ht, mem_iUnion.mpr ⟨0, rfl⟩, ?_⟩
  intro y hy z hz
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  exact mem_iUnion.mpr ⟨n + 1, mem_iUnion₂.mpr ⟨y, hn, hz⟩⟩

variable {X : Type*} [TopologicalSpace X] {x : X} {D : Set X} {B : Param → Set X}

/-- At every region in R the tests E allow a next subdivision requiring
any given point and fixing the prescribed coordinate. -/
def RefinesWith (x : X) (D : Set X) (B : Param → Set X) (R : Set (Region X))
    (E : Set (Set X)) : Prop :=
  ∀ s ∈ R, Valid x D B s → ∀ n, ∀ z ∈ s.1, ∃ F : Set (Region X),
    F.Finite ∧ gap s F ∈ E ∧
      ∀ t ∈ F, t ∈ R ∧ Valid x D B t ∧ Refines B s n z t.2

/-- All refinements can be made inside a countable family of regions
with a countable family of orthogonal remainders. -/
theorem network (h : Diagonals x D) (ho : ∀ z ∈ D, IsOpen {p | z ∈ B p}) :
    ∃ (R : Set (Region X)) (E : Set (Set X)),
      R.Countable ∧ E.Countable ∧ E ⊆ Tests.testFamily x D ∧
      (D, univ) ∈ R ∧ RefinesWith x D B R E := by
  choose L hl hs hc using countable_subdivisions x D B
  obtain ⟨R, hr, hroot, hnext⟩ := reachable (D, univ) (fun s ↦ ⋃₀ L s)
    (fun s ↦ (hl s).sUnion fun F hf ↦ (hs s F hf).1.countable)
  let E := ⋃ s ∈ R, gap s '' L s
  refine ⟨R, E, hr, hr.biUnion fun s _ ↦ (hl s).image _, ?_, hroot, ?_⟩
  · intro W hw
    obtain ⟨s, -, F, hf, rfl⟩ := mem_iUnion₂.mp hw
    exact (hs s F hf).2.2
  intro s hsr hv n z hz
  obtain ⟨F, hf, hv'⟩ := hv.refine h ho n hz
  obtain ⟨G, hg, he⟩ := hc s F hf
  refine ⟨G, (hs s G hg).1, mem_iUnion₂.mpr ⟨s, hsr, mem_image_of_mem _ hg⟩,
    fun t ht ↦ ⟨hnext s hsr ⟨G, hg, ht⟩, (hs s G hg).2.1 t ht, ?_⟩⟩
  exact hv' _ (he.subset (mem_image_of_mem _ ht))

end TopologyByExample.Alpha.Control
