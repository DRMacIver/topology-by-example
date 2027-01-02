/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Pieces.Assembly

/-!
# A closed obstruction to generation of mutual orthogonals

Failure of generation leaves a nonempty closed set of accumulation
points on which both colours are dense. Neither injectivity of the
coding map nor disjointness of the two colours is needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type} [Countable X] {p : X → (ℕ → Bool)}
  {I : Bool → Set (Set X)} {C : Bool → Set (ℕ → Bool)}

/-- If the residue is empty, the entire cube is a region of generation. -/
theorem residue_nonempty_of_not_generated (ho : ∀ i, orth (I i) = I (!i))
    (he : ∀ i A, A ∈ I i ↔ ∀ z, Acc p A z → z ∈ C i)
    (hn : ¬ Generated (I false)) : (residue p I).Nonempty := by
  by_contra h
  exact not_generatedOn_univ p hn (generatedOn_of_monochrome (i := false) ho he
    isClosed_univ fun z hz ↦ (h ⟨z, hz.1⟩).elim)

/-- Every relatively open neighbourhood on the residue meets each colour. -/
theorem residue_dense_colours (ho : ∀ i, orth (I i) = I (!i))
    (he : ∀ i A, A ∈ I i ↔ ∀ z, Acc p A z → z ∈ C i)
    (hc : ∀ z, Acc p univ z → ∃ i, z ∈ C i) (i : Bool) :
    residue p I ⊆ closure (residue p I ∩ C i) := by
  intro z hz
  refine mem_closure_iff.mpr fun W hw hx ↦ ?_
  obtain ⟨V, hv, hvz, hs⟩ := exists_isClopen_mem_of_isOpen hw hx
  by_contra hn
  apply not_generatedOn_of_mem_residue hz hv hvz
  refine generatedOn_of_monochrome (i := !i) ho he hv.isClosed ?_
  rintro y ⟨hy, hm⟩
  obtain ⟨j, hj⟩ := hc y (residue_subset_acc ho hy)
  have hne : j ≠ i := fun h ↦ hn ⟨y, hs hm, hy, h ▸ hj⟩
  exact Bool.eq_not_of_ne hne ▸ hj

/-- Failure of generation produces a nonempty closed set of accumulation
points on which both colours are dense. -/
theorem exists_closed_dense_colours_of_not_generated (ho : ∀ i, orth (I i) = I (!i))
    (he : ∀ i A, A ∈ I i ↔ ∀ z, Acc p A z → z ∈ C i)
    (hc : ∀ z, Acc p univ z → ∃ i, z ∈ C i) (hn : ¬ Generated (I false)) :
    ∃ F : Set (ℕ → Bool), IsClosed F ∧ F.Nonempty ∧ F ⊆ {z | Acc p univ z} ∧
      ∀ i, F ⊆ closure (F ∩ C i) :=
  ⟨residue p I, isClosed_residue p I, residue_nonempty_of_not_generated ho he hn,
    residue_subset_acc ho, residue_dense_colours ho he hc⟩

end TopologyByExample.Alpha.Transversal.Separation
