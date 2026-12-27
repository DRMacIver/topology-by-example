/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionIntervals

/-!
# A countable back and forth with controlled secants

The finite interpolation is symmetric in inputs and outputs.
Each step therefore adds a prescribed input and a prescribed
output, retaining every earlier pair.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

variable {D E : Set ℝ}

/-- A finite partial match between the prescribed sets. -/
structure Match (D E : Set ℝ) where
  /-- The graph already assigned. -/
  S : Set (ℝ × ℝ)
  finite : S.Finite
  fits : ∀ p ∈ S, ∀ q ∈ S, Fits p q
  inside : ∀ p ∈ S, p.1 ∈ D ∧ p.2 ∈ E

namespace Match

/-- The initial match, with no assigned pairs. -/
def empty (D E : Set ℝ) : Match D E :=
  ⟨∅, finite_empty, by simp, by simp⟩

/-- Reverse the correspondence for a step in the opposite direction. -/
def rev (m : Match D E) : Match E D where
  S := Prod.swap '' m.S
  finite := m.finite.image _
  fits := by
    rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩
    exact (m.fits p hp q hq).swap
  inside := by
    rintro _ ⟨p, hp, rfl⟩
    exact (m.inside p hp).symm

theorem extend (m : Match D E) (he : Dense E) {x : ℝ} (hx : x ∈ D) :
    ∃ n : Match D E, m.S ⊆ n.S ∧ ∃ y, (x, y) ∈ n.S := by
  by_cases hh : ∃ y, (x, y) ∈ m.S
  · exact ⟨m, Subset.rfl, hh⟩
  have ht (p : ℝ × ℝ) (hp : p ∈ m.S) : x ≠ p.1 :=
    fun h ↦ hh ⟨p.2, by rw [h]; exact hp⟩
  obtain ⟨y, hy, hf⟩ := interpolate m.finite m.fits he x ht
  refine ⟨⟨insert (x, y) m.S, m.finite.insert _, ?_, ?_⟩,
    subset_insert _ _, y, mem_insert _ _⟩
  · rintro p (rfl | hp) q (rfl | hq)
    · exact Or.inl rfl
    · exact hf q hq
    · exact (hf p hp).symm
    · exact m.fits p hp q hq
  · rintro p (rfl | hp)
    · exact ⟨hx, hy⟩
    · exact m.inside p hp

theorem step (m : Match D E) (hd : Dense D) (he : Dense E)
    {x y : ℝ} (hx : x ∈ D) (hy : y ∈ E) :
    ∃ n : Match D E, m.S ⊆ n.S ∧ (∃ z, (x, z) ∈ n.S) ∧ (∃ z, (z, y) ∈ n.S) := by
  obtain ⟨k, hk, z, hz⟩ := m.extend he hx
  obtain ⟨n, hn, w, hw⟩ := k.rev.extend hd hy
  have hs : k.S ⊆ n.rev.S := fun p hp ↦
    ⟨p.swap, hn (mem_image_of_mem Prod.swap hp), rfl⟩
  exact ⟨n.rev, hk.trans hs, ⟨z, hs hz⟩, w, mem_image_of_mem Prod.swap hw⟩

end Match

/-- The increasing union is a compatible relation with both projections
onto the prescribed countable dense sets. -/
theorem relation (hc : D.Countable) (hd : Dense D) (hc' : E.Countable) (he : Dense E) :
    ∃ R : Set (ℝ × ℝ), (∀ p ∈ R, ∀ q ∈ R, Fits p q) ∧
      (∀ x ∈ D, ∃ y ∈ E, (x, y) ∈ R) ∧ ∀ y ∈ E, ∃ x ∈ D, (x, y) ∈ R := by
  obtain ⟨d, hd'⟩ := hc.exists_eq_range hd.nonempty
  obtain ⟨e, he'⟩ := hc'.exists_eq_range he.nonempty
  have hx (n) : d n ∈ D := hd' ▸ mem_range_self n
  have hy (n) : e n ∈ E := he' ▸ mem_range_self n
  choose next hn hu hv using fun (i : ℕ) (m : Match D E) ↦ m.step hd he (hx i) (hy i)
  let s : ℕ → Match D E := Nat.rec (Match.empty D E) next
  have hm : Monotone (fun n ↦ (s n).S) := monotone_nat_of_le_succ fun n ↦ hn n (s n)
  refine ⟨⋃ n, (s n).S, ?_, ?_, ?_⟩
  · intro p hp q hq
    obtain ⟨i, hi⟩ := mem_iUnion.mp hp
    obtain ⟨j, hj⟩ := mem_iUnion.mp hq
    exact (s (max i j)).fits p (hm (le_max_left _ _) hi) q (hm (le_max_right _ _) hj)
  · intro x hx'
    obtain ⟨i, rfl⟩ := show x ∈ range d from hd' ▸ hx'
    obtain ⟨y, hy'⟩ := hu i (s i)
    exact ⟨y, ((s (i+1)).inside _ hy').2, mem_iUnion.mpr ⟨i+1, hy'⟩⟩
  · intro y hy'
    obtain ⟨i, rfl⟩ := show y ∈ range e from he' ▸ hy'
    obtain ⟨x, hx'⟩ := hv i (s i)
    exact ⟨x, ((s (i+1)).inside _ hx').1, mem_iUnion.mpr ⟨i+1, hx'⟩⟩

end TopologyByExample.LeftDeletion
