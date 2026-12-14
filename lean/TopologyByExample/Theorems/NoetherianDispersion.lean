/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import Mathlib.Data.Set.Card.Arithmetic
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.NoetherianSemiregular

/-!
# Dispersion sets and biconnectedness in Noetherian spaces

Choose a finite set meeting every nonempty intersection of closures of two open sets.
Every dense set containing those points inherits preconnectedness. Splitting a minimal
infinite closed set into two infinite pieces away from those points gives a forbidden
partition.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [NoetherianSpace X]

/-- Totally disconnected subspaces are finite because each of their finitely many
irreducible components contains at most one point. -/
public theorem IsTotallyDisconnected.finite_of_noetherianSpace {s : Set X}
    (hs : IsTotallyDisconnected s) : s.Finite := by
  have : TotallyDisconnectedSpace s := totallyDisconnectedSpace_subtype_iff.mpr hs
  rw [← finite_coe_iff, ← finite_univ_iff, ← sUnion_irreducibleComponents]
  exact NoetherianSpace.finite_irreducibleComponents.sUnion fun _ h ↦
    h.1.isConnected.isPreconnected.subsingleton.finite

/-- The complement of a countable dispersion set adds only finitely many points. -/
public theorem HasCountableDispersionSet.countable_of_noetherianSpace
    [HasCountableDispersionSet X] : Countable X := by
  obtain ⟨D, hd, hs⟩ := HasCountableDispersionSet.exists_set (X := X)
  rw [← countable_univ_iff, ← union_compl_self D]
  exact hd.union (IsTotallyDisconnected.finite_of_noetherianSpace hs).countable

private theorem finite_preconnected_core [PreconnectedSpace X] :
    ∃ F : Set X, F.Finite ∧ ∀ B : Set X, F ⊆ B → Dense B → IsPreconnected B := by
  let C := {t : Set X | ∃ U, IsOpen U ∧ closure U = t}
  have : Finite ↥C := NoetherianSpace.finite_setOf_closure_of_isOpen.to_subtype
  let I := {p : ↥C × ↥C // (p.1.val ∩ p.2.val).Nonempty}
  let f : I → X := fun p ↦ p.property.choose
  refine ⟨range f, finite_range f, ?_⟩
  rintro B hF hB U V hu hv hcov ⟨x, -, hx⟩ ⟨y, -, hy⟩
  have hcov' : univ ⊆ closure U ∪ closure V := by
    rw [← closure_union, ← hB.closure_eq]
    exact closure_mono hcov
  obtain ⟨z, -, hz⟩ := isPreconnected_closed_iff.mp isPreconnected_univ _ _
    isClosed_closure isClosed_closure hcov' ⟨x, trivial, subset_closure hx⟩
      ⟨y, trivial, subset_closure hy⟩
  let p : I := ⟨(⟨closure U, U, hu, rfl⟩, ⟨closure V, V, hv, rfl⟩), z, hz⟩
  have hp : f p ∈ closure U ∩ closure V := p.property.choose_spec
  have hne : (U ∩ V).Nonempty := by
    rcases hcov (hF (mem_range_self p)) with h | h
    · exact mem_closure_iff.mp hp.2 U hu h
    · rw [inter_comm]
      exact mem_closure_iff.mp hp.1 V hv h
  exact hB.exists_mem_open (hu.inter hv) hne

/-- Every biconnected Noetherian space is finite. -/
public theorem BiconnectedSpace.finite_of_noetherianSpace [BiconnectedSpace X] :
    Finite X := by
  by_contra! hi
  obtain ⟨F, hF, hcore⟩ := finite_preconnected_core (X := X)
  obtain ⟨S, hS, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := Closeds X))
    {S : Closeds X | (S : Set X).Infinite} ⟨⊤, infinite_univ⟩
  change (S : Set X).Infinite at hS
  have hsmall (U : Set X) (hu : IsOpen U) (hne : ((S : Set X) ∩ U).Nonempty) :
      ((S : Set X) ∩ Uᶜ).Finite := by
    obtain ⟨x, hx, hxu⟩ := hne
    by_contra hinf
    apply hmin (S ⊓ ⟨Uᶜ, hu.isClosed_compl⟩) hinf
    exact lt_of_le_not_ge inf_le_left (fun h ↦ (h hx).2 hxu)
  obtain ⟨A, E, heq, hd, hcard⟩ := (hS.sdiff hF).exists_union_disjoint_cardinal_eq_of_infinite
  have hiff : A.Infinite ↔ E.Infinite := by
    rw [← Cardinal.aleph0_le_mk_set, ← Cardinal.aleph0_le_mk_set, hcard]
  have hA : A.Infinite := by
    have hu : (A ∪ E).Infinite := heq.symm ▸ hS.sdiff hF
    exact (infinite_union.mp hu).elim id hiff.mpr
  have hE := hiff.mp hA
  have hsub : A ∪ E ⊆ (S : Set X) \ F := heq.le
  have hAC : IsPreconnected A := by
    rintro U V hu hv - ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
    obtain ⟨z, hz, h⟩ := hA.exists_notMem_finite
      ((hsmall U hu ⟨x, (hsub (Or.inl hx)).1, hxu⟩).union
        (hsmall V hv ⟨y, (hsub (Or.inl hy)).1, hyv⟩))
    have hzS := (hsub (Or.inl hz)).1
    exact ⟨z, hz, by_contra fun hn ↦ h (Or.inl ⟨hzS, hn⟩),
      by_contra fun hn ↦ h (Or.inr ⟨hzS, hn⟩)⟩
  have hBC : IsPreconnected Aᶜ := by
    refine hcore Aᶜ (fun x hx ha ↦ (hsub (Or.inl ha)).2 hx) ?_
    intro x
    by_cases hx : x ∈ A
    · refine mem_closure_iff.mpr fun U hu hxu ↦ ?_
      obtain ⟨y, hy, hn⟩ := hE.exists_notMem_finite
        (hsmall U hu ⟨x, (hsub (Or.inl hx)).1, hxu⟩)
      exact ⟨y, by_contra fun h ↦ hn ⟨(hsub (Or.inr hy)).1, h⟩,
        fun ha ↦ disjoint_left.mp hd ha hy⟩
    · exact subset_closure (show x ∈ Aᶜ from hx)
  rcases BiconnectedSpace.partition_subsingleton A Aᶜ hAC hBC disjoint_compl_right
    (union_compl_self A) with h | h
  · exact hA h.finite
  · exact hE (h.finite.subset fun _ hy ha ↦ disjoint_left.mp hd ha hy)

end TopologyByExample
