/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TripleBasic
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Data.Set.SymmDiff

/-!
# Homeomorphisms of the triple incidence space

Postcomposing a marker's homeomorphism by a motion of the original space
keeps the tested point of the domain fixed. Taking the symmetric difference
of both test sets with the same set preserves agreement of the tests.
These motions are transitive on each family of markers. Isolated incidences
can be interchanged independently.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set
open scoped symmDiff

namespace TopologyByExample.TripleSpace

open Space

variable {X : Type} [TopologicalSpace X] (h : X ≃ₜ X) (s : Set X)

private def moveMark (p : Mark X) : Mark X :=
  (p.1.trans h, p.2 ∆ s)

private def moveEdge (a : Edge X) : Edge X where
  x := h a.x
  p := moveMark h s a.p
  q := a.q ∆ s
  t := a.t
  rel := by
    simp only [moveMark, Homeomorph.symm_trans_apply, Homeomorph.symm_apply_apply,
      mem_symmDiff, a.rel]

private def move : Space X → Space X
  | old x => old (h x)
  | left p => left (moveMark h s p)
  | right q => right (q ∆ s)
  | edge a => edge (moveEdge h s a)

private theorem mark_inverse (p : Mark X) : moveMark h.symm s (moveMark h s p) = p := by
  refine Prod.ext (Homeomorph.ext fun x ↦ h.symm_apply_apply (p.1 x)) ?_
  exact symmDiff_left_involutive s p.2

private theorem edge_inverse (a : Edge X) : moveEdge h.symm s (moveEdge h s a) = a := by
  cases a
  simp only [moveEdge, Homeomorph.symm_apply_apply, mark_inverse, symmDiff_symmDiff_cancel_right]

private theorem move_inverse : Function.LeftInverse (move h.symm s) (move h s) := by
  intro z
  cases z <;> simp only [move, Homeomorph.symm_apply_apply, mark_inverse, edge_inverse,
    symmDiff_symmDiff_cancel_right]

private theorem continuous_move : Continuous (move h s) := by
  refine continuous_def.mpr fun U hu y hy ↦ ?_
  obtain ⟨V, hV, hyV, hVU⟩ := basis hu hy
  have hi : Function.Injective (moveEdge h s) :=
    (show Function.LeftInverse (moveEdge h.symm s) (moveEdge h s) from edge_inverse h s).injective
  exact ⟨move h s ⁻¹' V, ⟨hV.1.preimage h.continuous, hV.2.preimage hi⟩,
    hyV, preimage_mono hVU⟩

private def motion : Space X ≃ₜ Space X where
  toFun := move h s
  invFun := move h.symm s
  left_inv := move_inverse h s
  right_inv := move_inverse h.symm s
  continuous_toFun := continuous_move h s
  continuous_invFun := continuous_move h.symm s

private theorem swap_edges [T1Space X] (a b : Edge X) :
    ∃ e : Space X ≃ₜ Space X, e (edge a) = edge b := by
  classical
  have hc : Continuous (Equiv.swap (edge a) (edge b)) := by
    refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
    rcases eq_or_ne y (edge a) with rfl | ha
    · exact Filter.mem_of_superset ((open_edge a).mem_nhds rfl) (singleton_subset_iff.mpr hy)
    rcases eq_or_ne y (edge b) with rfl | hb
    · exact Filter.mem_of_superset ((open_edge b).mem_nhds rfl) (singleton_subset_iff.mpr hy)
    rw [mem_preimage, Equiv.swap_apply_of_ne_of_ne ha hb] at hy
    have hf : IsClosed ({edge a, edge b} : Set (Space X)) :=
      ((finite_singleton _).insert _).isClosed
    refine Filter.mem_of_superset ((hu.sdiff hf).mem_nhds ⟨hy, by simp [ha, hb]⟩) ?_
    rintro z ⟨hz, hne⟩
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at hne
    rwa [mem_preimage, Equiv.swap_apply_of_ne_of_ne hne.1 hne.2]
  exact ⟨⟨Equiv.swap _ _, hc, hc⟩, Equiv.swap_apply_left _ _⟩

/-- The old points, each of the two families of markers and the isolated
incidences each meet at most one orbit. -/
public theorem orbits [T1Space X] [HomogeneousSpace X] : FinitelyManyOrbitsSpace (Space X) := by
  let π := Quotient.mk (homeoOrbitSetoid (Space X))
  have small {A : Type} (i : A → Space X)
      (hi : ∀ a b, ∃ e : Space X ≃ₜ Space X, e (i a) = i b) :
      (range (π ∘ i)).Finite := by
    apply Set.Subsingleton.finite
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
    exact Quotient.sound (hi a b)
  have ho := small old fun x y ↦ by
    obtain ⟨e, he⟩ := HomogeneousSpace.out x y
    exact ⟨motion e ∅, congrArg old he⟩
  have hl := small left fun p q ↦ by
    refine ⟨motion (p.1.symm.trans q.1) (p.2 ∆ q.2), congrArg left (Prod.ext ?_ ?_)⟩
    · exact Homeomorph.ext fun x ↦ congrArg q.1 (p.1.symm_apply_apply x)
    · exact symmDiff_right_involutive p.2 q.2
  have hr := small right fun p q ↦
    ⟨motion (Homeomorph.refl X) (p ∆ q), congrArg right (symmDiff_right_involutive p q)⟩
  have he := small edge swap_edges
  refine ⟨finite_univ_iff.mp ((((ho.union hl).union hr).union he).subset ?_)⟩
  rintro z _
  obtain ⟨w, rfl⟩ := Quotient.exists_rep z
  cases w with
  | old x => exact .inl (.inl (.inl ⟨x, rfl⟩))
  | left p => exact .inl (.inl (.inr ⟨p, rfl⟩))
  | right q => exact .inl (.inr ⟨q, rfl⟩)
  | edge a => exact .inr ⟨a, rfl⟩

end TopologyByExample.TripleSpace
