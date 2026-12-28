/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MoreDeletionHit
public import TopologyByExample.Spaces.MoreDeletionLayers
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Unbounded covering dimension after countable deletions

In each finite open cover built here, all members of every open
shrinking intersect. The construction only needs countable tightness
and one large region in the original space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X : Type} [TopologicalSpace X] [CountablyTightSpace X]

/-- Unbounded covering dimension from successive countable sets. -/
theorem not_finite_dimension (h : HasLargeOpen X) :
    ¬ FiniteDimensionalSpace (CountableDeletion X) := by
  intro hfin
  obtain ⟨n, hd⟩ := hfin.out
  obtain ⟨W, hw, hn, hh⟩ := h
  obtain ⟨D, he, hc, ha, hl⟩ := Layers.exists_layers hw hn hh
  let I := Fin (n + 2)
  let U (i : I) := {y : CountableDeletion X | ∀ j : I, out y ∈ D j → j = i}
  have ho (i) : IsOpen (U i) := by
    apply isClosed_compl_iff.mp
    apply isClosedOfCountable
    apply ((countable_iUnion hc).preimage bijective_out.1).mono
    intro y hy
    by_contra hm
    exact hy fun j h ↦ (hm (mem_iUnion.mpr ⟨j.val, h⟩)).elim
  have hU : (⋃ i, U i) = univ := by
    apply eq_univ_of_forall
    intro y
    by_cases h : ∃ i : I, out y ∈ D i
    · obtain ⟨i, hi⟩ := h
      refine mem_iUnion.mpr ⟨i, fun j hj ↦ ?_⟩
      exact Fin.ext (by_contra fun e ↦ disjoint_left.mp (ha e) hj hi)
    exact mem_iUnion.mpr ⟨0, fun j hj ↦ (h ⟨j, hj⟩).elim⟩
  obtain ⟨V, hv, hs, hcov, hsize⟩ := hd (n + 2) U ho hU
  have hm (i : I) : mk '' D i ⊆ V i := by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov.ge (mem_univ (mk x)))
    exact (hs j hj i hx).symm ▸ hj
  obtain ⟨y, hy⟩ := Layers.hit hw he hh hl hv hm
  have heq : {i : Fin (n + 2) | y ∈ V i} = univ := eq_univ_of_forall hy
  have hb := hsize y
  rw [heq, ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin] at hb
  omega

end TopologyByExample.CountableDeletion
