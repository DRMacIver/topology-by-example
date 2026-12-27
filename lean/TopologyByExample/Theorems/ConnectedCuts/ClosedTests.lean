/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.Basic

/-!
# Closed tests for connected components

A test keeps the first of two relatively clopen sides containing a
designated point. The test is expressed by two ambient closed sets, so
that its validity on a subspace can later be checked pointwise.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Components

variable {X : Type*} [TopologicalSpace X]

/-- A pair of ambient closed sets defining a partition on a subspace.
The first side contains the designated point. -/
structure Test (x : X) (S : Set X) (p : Set X × Set X) : Prop where
  left : IsClosed p.1
  right : IsClosed p.2
  keep : x ∈ p.1
  sides : ∀ z ∈ S, z ∈ p.1 ↔ z ∉ p.2

variable {x : X} {S C : Set X} {p : Set X × Set X}

theorem Test.clopen (h : Test x S p) : IsClopen (Subtype.val ⁻¹' p.1 : Set S) := by
  refine ⟨h.left.preimage continuous_subtypeVal, ?_⟩
  have he : (Subtype.val ⁻¹' p.1 : Set S) = Subtype.val ⁻¹' p.2ᶜ := by
    ext z
    exact h.sides z z.property
  rw [he]
  exact h.right.isOpen_compl.preimage continuous_subtypeVal

theorem Test.survives (h : Test x S p) (hc : IsPreconnected C) (hs : C ⊆ S)
    (hx : x ∈ C) : C ⊆ p.1 := by
  have hu : C ⊆ p.1 ∪ p.2 := fun y hy ↦ or_iff_not_imp_right.mpr (h.sides y (hs hy)).mpr
  intro y hy
  rw [h.sides y (hs hy)]
  intro hn
  obtain ⟨z, hz, hl, hr⟩ := isPreconnected_closed_iff.mp hc p.1 p.2 h.left h.right hu
    ⟨x, hx, h.keep⟩ ⟨y, hy, hn⟩
  exact (h.sides z (hs hz)).mp hl hr

theorem exists_nontrivial_test (hx : x ∈ S) (hn : ¬ IsPreconnected S) :
    ∃ p, Test x S p ∧ ¬ S ⊆ p.1 := by
  rw [isPreconnected_closed_iff] at hn
  push Not at hn
  obtain ⟨A, B, ha, hb, hu, ⟨a, has, haa⟩, ⟨b, hbs, hbb⟩, hd⟩ := hn
  have hdis (z : X) (hz : z ∈ S) (hzA : z ∈ A) (hzB : z ∈ B) : False :=
    not_nonempty_iff_eq_empty.mpr hd ⟨z, hz, hzA, hzB⟩
  rcases hu hx with hx | hx
  · exact ⟨(A, B), ⟨ha, hb, hx, fun z hz ↦
      ⟨hdis z hz, fun h ↦ (hu hz).resolve_right h⟩⟩, fun h ↦ hdis b hbs (h hbs) hbb⟩
  exact ⟨(B, A), ⟨hb, ha, hx, fun z hz ↦
    ⟨fun hzB hzA ↦ hdis z hz hzA hzB, fun h ↦ (hu hz).resolve_left h⟩⟩,
    fun h ↦ hdis a has haa (h has)⟩

theorem exists_test (x : X) (S : Set X) :
    ∃ p, Test x S p ∧ (x ∈ S → S ⊆ p.1 → IsPreconnected S) := by
  by_cases h : x ∈ S ∧ ¬ IsPreconnected S
  · obtain ⟨p, hp, hn⟩ := exists_nontrivial_test h.1 h.2
    exact ⟨p, hp, fun _ hs ↦ (hn hs).elim⟩
  exact ⟨(univ, ∅), ⟨isClosed_univ, isClosed_empty, mem_univ _,
    fun _ _ ↦ ⟨fun _ ↦ notMem_empty _, fun _ ↦ mem_univ _⟩⟩,
    fun hx _ ↦ Classical.byContradiction fun hn ↦ h ⟨hx, hn⟩⟩

/-- Pick a test removing some point whenever the survivor is disconnected. -/
def chooseTest (x : X) (S : Set X) := (exists_test x S).choose

theorem chooseTest_spec (x : X) (S : Set X) :
    Test x S (chooseTest x S) ∧ (x ∈ S → S ⊆ (chooseTest x S).1 → IsPreconnected S) :=
  (exists_test x S).choose_spec

end Components

end TopologyByExample.ConnectedCuts
