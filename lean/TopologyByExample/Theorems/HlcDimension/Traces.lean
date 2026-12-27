/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Hereditary
public import Mathlib.Topology.Separation.Regular
import Mathlib.Tactic.TypeStar

/-!
# Open representatives of clopen subspace sets

Use complete normality to represent a clopen set of a subspace by
an open subset of the ambient space with no frontier in the subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] {A B U V : Set X} {x y : X}

/-- An open set whose trace is relatively clopen, with no frontier in A. -/
def Trace (A U : Set X) : Prop := IsOpen U ∧ closure U ∩ A ⊆ U

theorem Trace.mono (h : Trace A U) (hs : B ⊆ A) : Trace B U :=
  ⟨h.1, fun _ hz ↦ h.2 ⟨hz.1, hs hz.2⟩⟩

theorem Trace.exterior (h : Trace A U) : Trace A (closure U)ᶜ := by
  refine ⟨isClosed_closure.isOpen_compl, fun z hz hzu ↦ ?_⟩
  have hm := h.2 ⟨hzu, hz.2⟩
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hz.1 _ h.1 hm
  exact hy' (subset_closure hy)

theorem Trace.empty : Trace A (∅ : Set X) :=
  ⟨isOpen_empty, by simp⟩

theorem Trace.frontier (h : Trace A U) : Disjoint (frontier U) A := by
  refine disjoint_left.mpr fun _ hz ha ↦ hz.2 ?_
  rw [h.1.interior_eq]
  exact h.2 ⟨hz.1, ha⟩

/-- Two points belong to the same quasi-component of A when every such
trace containing the first contains the second. -/
def Linked (A : Set X) (x y : X) : Prop :=
  ∀ U, Trace A U → x ∈ U → y ∈ U

theorem Linked.symm (hx : x ∈ A) (h : Linked A x y) : Linked A y x := by
  intro U hu hy
  by_contra hn
  exact (h _ hu.exterior (fun hz ↦ hn (hu.2 ⟨hz, hx⟩))) (subset_closure hy)

theorem linked_of_preconnected (ha : IsPreconnected A) (hs : A ⊆ B)
    (hx : x ∈ A) (hy : y ∈ A) : Linked B x y :=
  fun _ hu hx' ↦ ha.subset_of_closure_inter_subset hu.1 ⟨x, hx, hx'⟩ (hu.mono hs).2 hy

private theorem separated_pieces [CompletelyNormalSpace X] (hu : IsOpen U) (hv : IsOpen V)
    (hd : ¬(A ∩ (U ∩ V)).Nonempty) :
    SeparatedNhds (A ∩ U) (A ∩ V) := by
  apply separatedNhds_iff_disjoint.mpr
  apply completely_normal
  · refine disjoint_left.mpr fun z hz hz' ↦ ?_
    obtain ⟨p, hp, hpa, hpu⟩ := mem_closure_iff.mp hz V hv hz'.2
    exact hd ⟨p, hpa, hpu, hp⟩
  · refine disjoint_left.mpr fun z hz hz' ↦ ?_
    obtain ⟨p, hp, hpa, hpv⟩ := mem_closure_iff.mp hz' U hu hz.2
    exact hd ⟨p, hpa, hp, hpv⟩

/-- To prove preconnectedness, it suffices that every open representative
of a clopen piece containing one fixed point contains all the others. -/
theorem preconnected_of_linked [CompletelyNormalSpace X] (hx : x ∈ A)
    (h : ∀ y ∈ A, Linked A x y) : IsPreconnected A := by
  intro U V hu hv hs h₁ h₂
  by_contra hn
  obtain ⟨P, Q, hp, hq, hup, hvq, hd⟩ := separated_pieces hu hv hn
  have ht : Trace A P := by
    refine ⟨hp, fun z hz ↦ ?_⟩
    rcases hs hz.2 with hu' | hv'
    · exact hup ⟨hz.2, hu'⟩
    obtain ⟨p, hpq, hpp⟩ := mem_closure_iff.mp hz.1 Q hq (hvq ⟨hz.2, hv'⟩)
    exact (disjoint_left.mp hd hpp hpq).elim
  obtain ⟨u, hua, huu⟩ := h₁
  obtain ⟨v, hva, hvv⟩ := h₂
  have hxp := (h _ hua).symm hx _ ht (hup ⟨hua, huu⟩)
  exact disjoint_left.mp hd (h _ hva _ ht hxp) (hvq ⟨hva, hvv⟩)

end TopologyByExample.HlcDimension
