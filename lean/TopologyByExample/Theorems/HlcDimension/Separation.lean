/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
import Mathlib.Data.Set.Countable
import Mathlib.Tactic.TypeStar

/-!
# Separation by open sets with countable frontier

A family of closed neighborhoods is assumed to have the property
that any disjoint pair can be separated by an open set of countable
frontier. A related property of individual closed sets asks only for
separation from each exterior point. Such sets are stable under unions
of two sets and arbitrary intersections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] {A B : Set X}

/-- An open set with countable frontier. -/
def OpenSide (A : Set X) : Prop := IsOpen A ∧ (frontier A).Countable

theorem OpenSide.empty : OpenSide (∅ : Set X) :=
  ⟨isOpen_empty, by simp⟩

theorem OpenSide.univ : OpenSide (Set.univ : Set X) :=
  ⟨isOpen_univ, by simp⟩

theorem OpenSide.inter (ha : OpenSide A) (hb : OpenSide B) : OpenSide (A ∩ B) :=
  ⟨ha.1.inter hb.1, (ha.2.union hb.2).mono fun _ h ↦
    (frontier_inter_subset _ _ h).imp And.left And.right⟩

theorem OpenSide.union (ha : OpenSide A) (hb : OpenSide B) : OpenSide (A ∪ B) :=
  ⟨ha.1.union hb.1, (ha.2.union hb.2).mono fun _ h ↦
    (frontier_union_subset _ _ h).imp And.left And.right⟩

theorem OpenSide.exterior (ha : OpenSide A) : OpenSide (closure A)ᶜ :=
  ⟨isClosed_closure.isOpen_compl, by
    rw [frontier_compl]
    exact ha.2.mono frontier_closure_subset⟩

/-- Disjoint basic closed neighborhoods admit a countable closed separator. -/
structure SeparatorBasis (𝓑 : Set (Set X)) : Prop where
  /-- Members of the family are closed. -/
  closed : ∀ A ∈ 𝓑, IsClosed A
  /-- Every open neighborhood contains a closed neighborhood from the family. -/
  small : ∀ x : X, ∀ V : Set X, IsOpen V → x ∈ V → ∃ A ∈ 𝓑, x ∈ interior A ∧ A ⊆ V
  /-- An open side of the separator contains the first member, and the
  exterior of its closure contains the second. -/
  separate : ∀ A ∈ 𝓑, ∀ B ∈ 𝓑, Disjoint A B →
    ∃ U : Set X, OpenSide U ∧ A ⊆ U ∧ Disjoint (closure U) B

/-- Separation from individual exterior points by countable closed sets. -/
def Separated (A : Set X) : Prop :=
  ∀ x ∉ A, ∃ U : Set X, OpenSide U ∧ A ⊆ U ∧ x ∉ closure U

theorem SeparatorBasis.separated {𝓑 : Set (Set X)} (h : SeparatorBasis 𝓑) (ha : A ∈ 𝓑) :
    Separated A := by
  intro x hx
  obtain ⟨B, hb, hxb, hba⟩ := h.small x Aᶜ (h.closed A ha).isOpen_compl hx
  obtain ⟨U, hu, hau, hub⟩ := h.separate A ha B hb (disjoint_left.mpr fun _ hz hz' ↦ hba hz' hz)
  exact ⟨U, hu, hau, fun hxu ↦ disjoint_left.mp hub hxu (interior_subset hxb)⟩

theorem Separated.isClosed (ha : Separated A) : IsClosed A := by
  apply isClosed_of_closure_subset
  intro x hx
  by_contra hn
  obtain ⟨_, _, h, ht⟩ := ha x hn
  exact ht (closure_mono h hx)

theorem Separated.empty : Separated (∅ : Set X) := by
  intro x _
  exact ⟨∅, OpenSide.empty, Subset.rfl, by simp⟩

theorem Separated.univ : Separated (Set.univ : Set X) := fun _ h ↦ (h trivial).elim

theorem Separated.union (ha : Separated A) (hb : Separated B) : Separated (A ∪ B) := by
  intro x h
  obtain ⟨U, hu, hau, hxu⟩ := ha x fun hx ↦ h (Or.inl hx)
  obtain ⟨V, hv, hbv, hxv⟩ := hb x fun hx ↦ h (Or.inr hx)
  exact ⟨U ∪ V, hu.union hv, union_subset_union hau hbv, by
    rw [closure_union]
    exact fun hx ↦ hx.elim hxu hxv⟩

/-- A subset of a separated set is separable from a point outside that set. -/
theorem separated_of_supersets (h : ∀ x ∉ A, ∃ B : Set X, Separated B ∧ A ⊆ B ∧ x ∉ B) :
    Separated A := by
  intro x hx
  obtain ⟨_, hb, hab, hxb⟩ := h x hx
  obtain ⟨U, hu, hbu, hxu⟩ := hb x hxb
  exact ⟨U, hu, hab.trans hbu, hxu⟩

theorem Separated.inter (ha : Separated A) (hb : Separated B) : Separated (A ∩ B) := by
  apply separated_of_supersets
  intro x h
  by_cases hx : x ∈ A
  · exact ⟨B, hb, inter_subset_right, fun hxb ↦ h ⟨hx, hxb⟩⟩
  · exact ⟨A, ha, inter_subset_left, hx⟩

end TopologyByExample.HlcDimension
