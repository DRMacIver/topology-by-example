/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColouredSupports

/-!
# Extending a countable almost disjoint family

A set which cannot be covered up to finitely many points by finitely many
earlier supports contains an infinite set almost disjoint from them all.
For the selection step, a countable list of finite requests suffices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Coloured

open OrdinalCombinatorics

/-- The finite union of the supports with the given indices. -/
def parts {ι : Type} (A : ι → Set I) (F : Finset ι) : Set I := ⋃ i ∈ F, A i

/-- Finite unions of members of a range can use finitely many indices. -/
theorem finite_indices {ι : Type} {A : ι → Set I} {F : Finset (Set I)}
    (h : (↑F : Set (Set I)) ⊆ range A) :
    ∃ G : Finset ι, ⋃₀ (↑F : Set (Set I)) ⊆ parts A G := by
  classical
  choose f hf using fun s : F ↦ h s.property
  refine ⟨Finset.univ.image f, fun x hx ↦ ?_⟩
  obtain ⟨s, hs, hxs⟩ := mem_sUnion.mp hx
  refine mem_iUnion₂.mpr ⟨f ⟨s, hs⟩, Finset.mem_image.mpr
    ⟨⟨s, hs⟩, Finset.mem_univ _, rfl⟩, ?_⟩
  rwa [hf]

/-- The diagonal selection avoiding earlier supports. -/
theorem diagonal {ι : Type} [Countable ι] {A : ι → Set I} {B : Set I}
    (h : ∀ F : Finset ι, (B \ parts A F).Infinite) :
    ∃ C ⊆ B, C.Infinite ∧ ∀ i, (C ∩ A i).Finite := by
  classical
  obtain ⟨f, hf⟩ := exists_surjective_nat (Finset ι)
  let G (n : ℕ) := (Finset.range (n+1)).biUnion f
  let s : ℕ → I := WellFounded.fix Nat.lt_wfRel.wf fun n g ↦
    ((h (G n)).exists_notMem_finite (finite_range (fun j : Fin n ↦ g j j.isLt))).choose
  have spec (n : ℕ) : s n ∈ B \ parts A (G n) ∧ s n ∉ range (fun j : Fin n ↦ s j) := by
    have e : s n = ((h (G n)).exists_notMem_finite
        (finite_range (fun j : Fin n ↦ s j))).choose :=
      WellFounded.fix_eq _ _ _
    rw [e]
    exact ((h (G n)).exists_notMem_finite (finite_range (fun j : Fin n ↦ s j))).choose_spec
  have ne {m n : ℕ} (hlt : m < n) : s m ≠ s n :=
    fun e ↦ (spec n).2 ⟨⟨m, hlt⟩, e⟩
  refine ⟨range s, range_subset_iff.mpr (fun n ↦ (spec n).1.1),
    infinite_range_of_injective (fun m n e ↦ le_antisymm
      (le_of_not_gt fun l ↦ ne l e.symm) (le_of_not_gt fun l ↦ ne l e)), fun i ↦ ?_⟩
  obtain ⟨k, hk⟩ := hf {i}
  refine ((finite_lt_nat k).image s).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  refine ⟨n, show n < k from lt_of_not_ge fun hkn ↦ (spec n).1.2 (mem_iUnion₂.mpr ⟨i, ?_, hn⟩), rfl⟩
  exact Finset.mem_biUnion.mpr ⟨k, Finset.mem_range.mpr (by omega), by simp [hk]⟩

end TopologyByExample.Coloured
