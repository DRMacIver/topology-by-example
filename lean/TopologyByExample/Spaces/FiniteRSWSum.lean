/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteRSW

/-!
# The disjoint sum of finite-coordinate sections

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRSW

/-- Sections of all positive coordinate lengths as clopen summands. -/
abbrev SumSpace := Σ n : ℕ, Cut (n + 1)

instance (N : ℕ) : CountableDimensionalSpace (Cut N) := by
  obtain ⟨ι, hf, U, hu, hz⟩ := finite_cover N
  obtain ⟨i, _⟩ := mem_iUnion.mp (hu.symm ▸ mem_univ (Classical.arbitrary (Cut N)) :
    Classical.arbitrary (Cut N) ∈ ⋃ i, U i)
  have : Nonempty ι := ⟨i⟩
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  exact ⟨U ∘ e, (he.iUnion_comp U).trans hu, fun n ↦ hz (e n)⟩

/-- The sum is countable-dimensional by assembling the zero-dimensional covers
of its clopen summands. -/
instance : CountableDimensionalSpace SumSpace := by
  choose A ha hz using fun n ↦ CountableDimensionalSpace.out (X := Cut (n + 1))
  let C (p : ℕ × ℕ) : Set SumSpace := Sigma.mk p.1 '' A p.1 p.2
  let B (k : ℕ) : Set SumSpace := C (Nat.unpair k)
  refine ⟨B, eq_univ_of_forall ?_, fun k ↦ ?_⟩
  · rintro ⟨n, x⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp (show x ∈ ⋃ j, A n j by rw [ha]; trivial)
    have h : (⟨n, x⟩ : SumSpace) ∈ Sigma.mk n '' A n m := mem_image_of_mem _ hm
    exact mem_iUnion.mpr ⟨Nat.pair n m, by unfold B; rw [Nat.unpair_pair]; exact h⟩
  have : ZeroDimensionalSpace (A (Nat.unpair k).1 (Nat.unpair k).2) := hz _ _
  have hi : IsEmbedding (@Sigma.mk ℕ (fun n ↦ Cut (n + 1)) (Nat.unpair k).1) :=
    IsEmbedding.sigmaMk
  exact (Homeomorph.zeroDimensionalSpace_iff
    (hi.homeomorphImage (A (Nat.unpair k).1 (Nat.unpair k).2))).mp this

/-- No finite dimension bound can hold on all of the closed summands. -/
theorem not_finiteDimensional : ¬ FiniteDimensionalSpace SumSpace := by
  intro h
  obtain ⟨n, hn⟩ := h.out
  exact not_coveringDimLe n (PolishSpaces.coveringDimLe_of_isClosedEmbedding
    (IsClosedEmbedding.sigmaMk (i := n)) hn)

end TopologyByExample.FiniteRSW
